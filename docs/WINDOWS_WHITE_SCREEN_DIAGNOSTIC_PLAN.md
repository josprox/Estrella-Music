# Plan de diagnóstico: pantalla blanca en Windows

## Objetivo

Conseguir que Estrella Music siempre pinte una pantalla útil en Windows, incluso
si falla el almacenamiento, la sesión, un plugin nativo, la red o el motor de
audio. El modo local debe seguir disponible y una falla de eMusic/Joss Red no
debe impedir que Flutter muestre la interfaz.

## Hallazgo inicial

Actualmente `runApp()` se ejecuta al final de una cadena larga de inicialización.
Antes del primer frame se esperan, entre otras cosas:

1. carga de `.env`;
2. apertura y migración de Hive/SQLite;
3. restauración de sesión de Joss Red, que puede hacer solicitudes de red;
4. restauración de perfiles y providers;
5. apertura de la base musical;
6. carga de idioma;
7. creación del servicio de audio y plugins nativos.

Si cualquiera de esas etapas se bloquea o lanza una excepción no controlada, el
runner de Windows ya abrió la ventana pero Flutter todavía no tiene un árbol de
widgets que dibujar. El síntoma esperado es exactamente una ventana blanca. La
paquetería también requiere varios DLL nativos (`sqlite3`, `cnativeapi`, audio,
SMTC y otros), por lo que hay que distinguir fallas de arranque Dart de fallas de
distribución.

## Fase 1: hacer observable el arranque

- Añadir un `StartupCoordinator` con etapas nombradas, duración y resultado:
  `storage`, `auth-cache`, `profiles`, `music-db`, `locale`, `audio` y
  `background-services`.
- Instalar desde el primer momento `FlutterError.onError`,
  `PlatformDispatcher.instance.onError` y `runZonedGuarded`.
- Escribir un log rotativo en `%LOCALAPPDATA%/Estrella Music/logs/startup.log`
  con versión, Windows build, arquitectura, etapa actual y stack trace. Nunca
  registrar JWT, refresh tokens ni datos personales.
- Registrar `first-frame-rendered` y conservar un marcador `startup_incomplete`;
  si queda presente tras un cierre, mostrar en el siguiente inicio la etapa que
  falló y ofrecer copiar/abrir el diagnóstico.

**Criterio de salida:** un equipo afectado produce un archivo que permite saber
si la falla ocurrió antes o después del primer frame y en qué etapa.

## Fase 2: pintar antes de inicializar

- Mover `runApp()` inmediatamente después de
  `WidgetsFlutterBinding.ensureInitialized()`.
- Mostrar una pantalla de arranque real con progreso por etapas, error legible y
  botones `Reintentar`, `Continuar en modo local` y `Abrir diagnóstico`.
- Ejecutar después del primer frame la inicialización pesada. Aplicar timeout a
  operaciones externas y permitir degradación:
  - red/Joss Red: usar la sesión cacheada u ofrecer login sin bloquear el frame;
  - eMusic: marcarlo sin conexión y conservar el provider local;
  - audio: iniciar la UI y reintentar el motor al reproducir;
  - bandeja, enlaces, notificaciones y Discord: servicios opcionales, nunca
    requisitos para entrar.
- Mantener las migraciones de almacenamiento transaccionales, sin borrar Hive y
  sin convertir automáticamente perfiles locales a SQLite.

**Criterio de salida:** ninguna excepción de una etapa deja una ventana blanca;
el usuario siempre ve progreso, recuperación o un error accionable.

## Fase 3: aislar causas de Windows

Probar tanto instalador como ZIP portable en máquinas limpias y capturar el log
de arranque en cada combinación:

| Caso | Variación principal | Resultado esperado |
| --- | --- | --- |
| W10 x64 | instalación limpia, sin datos | aparece login/onboarding |
| W11 x64 | instalación limpia, sin datos | aparece login/onboarding |
| Sin internet | sesión previa y sin sesión | abre con fallback coherente |
| Datos previos | Hive/SQLite de una versión anterior | migra o muestra recuperación |
| Datos dañados | copia de base truncada/bloqueada | conserva respaldo y ofrece reparar |
| Ruta restringida | usuario estándar, antivirus/Controlled Folder Access | error de almacenamiento visible |
| DLL ausente | retirar una dependencia en una copia de prueba | diagnóstico de dependencia, no blanco |
| Dos instancias | abrir la app dos veces | sin bloqueo indefinido de base |
| Portable | ejecutar desde ruta con espacios y acentos | inicia correctamente |

Para cada artefacto de CI, generar y comparar un manifiesto SHA-256 de todos los
archivos de `Release`. Verificar explícitamente los DLL producidos por plugins y
native assets, y ejecutar un smoke test del artefacto empaquetado, no solo del
directorio de build.

## Fase 4: pruebas automatizadas y despliegue

- Pruebas unitarias del coordinador: éxito, timeout, excepción y fallback local
  para cada etapa.
- Prueba de integración que exige `first-frame-rendered` dentro de un límite
  corto y verifica que una falla simulada de storage/auth/audio muestra error.
- Smoke test de Windows en CI: lanzar el EXE empaquetado, esperar el marcador de
  primer frame, cerrar y adjuntar el log si falla.
- Publicar primero en un canal beta con telemetría de etapas sin información
  sensible. Medir tasa de primer frame, etapa fallida y tiempo de arranque.
- Promover a release cuando el smoke test de instalador y portable pase y la
  beta no muestre regresiones.

## Orden recomendado

1. Instrumentación y log de arranque.
2. `runApp()` temprano y pantalla recuperable.
3. Timeouts/fallbacks por etapa.
4. Auditoría de DLL y smoke test del paquete.
5. Matriz de máquinas limpias y despliegue beta.

No conviene intentar arreglar primero una sola dependencia a ciegas: sin el log
de etapa, varias fallas distintas producen la misma pantalla blanca.
