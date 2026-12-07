# Configuración de entorno para Flutter

La única fuente de configuración de Estrella Music es `./.env`, ubicada en la
raíz del repositorio. La aplicación usa esa misma fuente en Android, iOS,
Windows, macOS, Linux y web. No se debe crear `assets/config.env` ni mantener
copias por plataforma.

## Desarrollo local

El archivo debe existir antes de ejecutar `flutter pub get`, `flutter run` o
`flutter build`:

```powershell
Copy-Item -LiteralPath .env.example -Destination .env
# Editar .env con los endpoints correctos.
flutter clean
flutter pub get
flutter run
```

`pubspec.yaml` declara `./.env` como asset. Si se crea o reemplaza mientras una
compilación ya está ejecutándose, hay que detenerla, limpiar y reconstruir para
que el nuevo archivo entre al artefacto.

En Android, Flutter 3.50.0 registra los assets mediante AGP y el patrón
predeterminado de Android excluye archivos cuyo nombre comienza con punto. La
configuración de `android/app/build.gradle.kts` conserva `./.env` dentro del APK
sin renombrarlo ni crear otra fuente. Este ajuste puede mantenerse cuando se
actualice Flutter: solo permite los dotfiles que Flutter haya incluido
explícitamente en su bundle.

Los flujos de CI generan `./.env` desde el secreto `ENV_FILE_CONTENT` antes de
resolver dependencias y compilar. Cuando el secreto no está disponible, crean
un `.env` vacío/comentado y la aplicación arranca sin servicios remotos en vez
de fallar antes de mostrar la interfaz.

## Variables

```dotenv
JOSSRED=https://joss-red.example
JOSSRED_API=client-application-token
DEBUG=false
UPDATE_CHECK_URL=https://updates.example/update-check.json
```

- `JOSSRED` y `JOSSRED_API` habilitan identidad y cuenta.
- La URL de eMusic no vive en `.env`: cada usuario la configura en su perfil
  musical y se guarda como `settings.serverUrl`.
- `DEBUG=true` usa endpoints locales especiales y no debe utilizarse en un
  teléfono físico salvo que esos endpoints sean accesibles.
- `UPDATE_CHECK_URL` es opcional.

Todo asset incluido en una aplicación cliente puede inspeccionarse. El `.env`
solo debe contener configuración y credenciales de aplicación aptas para
distribución; nunca secretos administrativos o claves privadas.
