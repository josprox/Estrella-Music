// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a it locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'it';

  static String m0(songTitle) => "Download in corso: ${songTitle}";

  static String m1(count) => "Album: ${count}";

  static String m2(count) => "Artisti: ${count}";

  static String m3(count) => "Preferiti: ${count}";

  static String m4(count) => "Playlist: ${count}";

  static String m5(count) => "Canzoni: ${count}";

  static String m6(source) => "Migrazione completata da ${source}.";

  static String m7(error) =>
      "Si è verificato un errore durante la rigenerazione: ${error}";

  static String m8(title) => "Simile a ${title}";

  static String m9(current) => "Passaggio ${current} di 3";

  static String m10(count) => "${count} modifiche apportate.";

  static String m11(count) => "${count} modifiche sincronizzate.";

  static String m12(path) => "Backup di recupero: ${path}";

  static String m13(statusCode) =>
      "Impossibile cercare gli utenti (${statusCode}).";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "CreateNewPlaylist": MessageLookupByLibrary.simpleMessage(
      "Crea una nuova Playlist",
    ),
    "Piped": MessageLookupByLibrary.simpleMessage("Piped"),
    "about": MessageLookupByLibrary.simpleMessage("Di"),
    "add5Minutes": MessageLookupByLibrary.simpleMessage("Aggiungi 5 minuti"),
    "addMultipleSongs": MessageLookupByLibrary.simpleMessage(
      "Aggiungi canzoni alla playlist",
    ),
    "addToLibrary": MessageLookupByLibrary.simpleMessage(
      "Aggiungi alla libreria",
    ),
    "addToPlaylist": MessageLookupByLibrary.simpleMessage(
      "Aggiungi alla playlist",
    ),
    "album": MessageLookupByLibrary.simpleMessage("Album"),
    "albumBookmarkAddAlert": MessageLookupByLibrary.simpleMessage(
      "Album inserito nei segnalibri!",
    ),
    "albumBookmarkRemoveAlert": MessageLookupByLibrary.simpleMessage(
      "Segnalibro dell\'album rimosso!",
    ),
    "albums": MessageLookupByLibrary.simpleMessage("Album"),
    "albumsByTaste": MessageLookupByLibrary.simpleMessage(
      "Secondo i tuoi gusti",
    ),
    "allFieldsReqMsg": MessageLookupByLibrary.simpleMessage(
      "Tutti i campi sono obbligatori",
    ),
    "androidBackupWarning": MessageLookupByLibrary.simpleMessage(
      "Non testato: Selezionando la casella di controllo dopo aver scaricato più di 60 file, il processo potrebbe consumare una grande quantità di memoria e causare il blocco del telefono o dell\'applicazione. Procedere a proprio rischio e pericolo.",
    ),
    "appInfo": MessageLookupByLibrary.simpleMessage("Informazioni App"),
    "artistBookmarkAddAlert": MessageLookupByLibrary.simpleMessage(
      "Artista aggiunto ai preferiti!",
    ),
    "artistBookmarkRemoveAlert": MessageLookupByLibrary.simpleMessage(
      "Rimosso il segnalibro dell\'artista!",
    ),
    "artistDesNotAvailable": MessageLookupByLibrary.simpleMessage(
      "Descrizione non disponibile!",
    ),
    "artists": MessageLookupByLibrary.simpleMessage("Artisti"),
    "artistsByTaste": MessageLookupByLibrary.simpleMessage(
      "Secondo i tuoi gusti",
    ),
    "audioCodec": MessageLookupByLibrary.simpleMessage("Codec Audio"),
    "auth_2fa_code": MessageLookupByLibrary.simpleMessage(
      "Codice di autenticazione",
    ),
    "auth_2fa_invalid": MessageLookupByLibrary.simpleMessage(
      "Inserisci un codice valido di 6 cifre o accedi nuovamente.",
    ),
    "auth_2fa_subtitle": MessageLookupByLibrary.simpleMessage(
      "Inserisci il codice di 6 cifre dalla tua app di autenticazione. Questo accesso scade tra 5 minuti.",
    ),
    "auth_2fa_title": MessageLookupByLibrary.simpleMessage(
      "Autenticazione a due fattori",
    ),
    "auth_2fa_verify": MessageLookupByLibrary.simpleMessage(
      "Controlla e continua",
    ),
    "auth_agree_personal_data": MessageLookupByLibrary.simpleMessage(
      "Accetto utilizzare i miei dati...",
    ),
    "auth_brand_description_1": MessageLookupByLibrary.simpleMessage(
      "Abbiamo portato il login, la registrazione e il recupero della password dal progetto precedente, adattati per questa app musicale.",
    ),
    "auth_brand_description_2": MessageLookupByLibrary.simpleMessage(
      "La tua sessione risiede in un archivio sicuro ed è convalidata con lo stesso backend che stavi già utilizzando.",
    ),
    "auth_brand_not_configured": MessageLookupByLibrary.simpleMessage(
      "Il file .env deve essere configurato per connettere il backend di autenticazione.",
    ),
    "auth_btn_login": MessageLookupByLibrary.simpleMessage("Login"),
    "auth_btn_register": MessageLookupByLibrary.simpleMessage("Registro"),
    "auth_btn_send_email": MessageLookupByLibrary.simpleMessage("Invia posta"),
    "auth_confirm_password": MessageLookupByLibrary.simpleMessage(
      "Conferma password",
    ),
    "auth_error_invalid_credentials": MessageLookupByLibrary.simpleMessage(
      "E-mail o password errati.",
    ),
    "auth_error_invalid_email": MessageLookupByLibrary.simpleMessage(
      "Inserisci un\'e-mail valida.",
    ),
    "auth_error_not_configured": MessageLookupByLibrary.simpleMessage(
      "Manca il backend di autenticazione da configurare nel file .env.",
    ),
    "auth_error_not_verified": MessageLookupByLibrary.simpleMessage(
      "Il tuo account non è ancora verificato.",
    ),
    "auth_error_unknown": MessageLookupByLibrary.simpleMessage(
      "Non è stato possibile completare l\'operazione.",
    ),
    "auth_first_name": MessageLookupByLibrary.simpleMessage(
      "Nome di battesimo",
    ),
    "auth_forgot_password": MessageLookupByLibrary.simpleMessage(
      "Ho dimenticato la password",
    ),
    "auth_forgot_password_subtitle": MessageLookupByLibrary.simpleMessage(
      "Ti invieremo le istruzioni all\'e-mail del tuo account.",
    ),
    "auth_hint_email": MessageLookupByLibrary.simpleMessage("nome@mail.com"),
    "auth_last_name": MessageLookupByLibrary.simpleMessage("Cognome"),
    "auth_login_success": MessageLookupByLibrary.simpleMessage(
      "Accesso effettuato con successo",
    ),
    "auth_recovery_email_error": MessageLookupByLibrary.simpleMessage(
      "Non è stato possibile inviare l\'e-mail.",
    ),
    "auth_recovery_email_sent": MessageLookupByLibrary.simpleMessage(
      "E-mail inviata.",
    ),
    "auth_register_error": MessageLookupByLibrary.simpleMessage(
      "Impossibile creare l\'account.",
    ),
    "auth_register_success": MessageLookupByLibrary.simpleMessage(
      "Account creato con successo.",
    ),
    "auth_welcome_subtitle": MessageLookupByLibrary.simpleMessage(
      "Benvenuti a Estrella Musica",
    ),
    "auth_welcome_title": MessageLookupByLibrary.simpleMessage(
      "Benvenuti a Estrella Musica",
    ),
    "autoDownFavSong": MessageLookupByLibrary.simpleMessage(
      "Scarica automaticamente le canzoni preferite",
    ),
    "autoDownFavSongDes": MessageLookupByLibrary.simpleMessage(
      "Scarica automaticamente i brani preferiti quando vengono aggiunti ai preferiti",
    ),
    "autoOpenPlayer": MessageLookupByLibrary.simpleMessage(
      "Apri il player automaticamente",
    ),
    "autoOpenPlayerDes": MessageLookupByLibrary.simpleMessage(
      "Abilita/disabilita l\'apertura automatica del player in full screen all\'avvio della riproduzione di una canzone",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Ritorno"),
    "backFilesFound": MessageLookupByLibrary.simpleMessage("database trovati"),
    "backgroundPlay": MessageLookupByLibrary.simpleMessage(
      "Riproduzione musica Background",
    ),
    "backgroundPlayDes": MessageLookupByLibrary.simpleMessage(
      "Abilitare/disabilitare la riproduzione della musica in background (l\'app è accessibile dalla barra delle applicazioni quando è in esecuzione in background)",
    ),
    "backup": MessageLookupByLibrary.simpleMessage("Backup"),
    "backupAppData": MessageLookupByLibrary.simpleMessage(
      "Backup dei dati dell\'app",
    ),
    "backupInProgress": MessageLookupByLibrary.simpleMessage(
      "Backup in corso...",
    ),
    "backupMsg": MessageLookupByLibrary.simpleMessage(
      "Il backup è stato salvato con successo!",
    ),
    "backupSettingsAndPlaylists": MessageLookupByLibrary.simpleMessage(
      "Impostazioni di backup e playlist",
    ),
    "backupSettingsAndPlaylistsDes": MessageLookupByLibrary.simpleMessage(
      "Salva tutte le impostazioni, le playlist e i dati di accesso in un file di backup",
    ),
    "backup_auth_required": MessageLookupByLibrary.simpleMessage(
      "Hai bisogno di una sessione attiva...",
    ),
    "backup_btn_restart": MessageLookupByLibrary.simpleMessage(
      "Riavvia l\'app",
    ),
    "backup_btn_upload": MessageLookupByLibrary.simpleMessage(
      "Carica il backup ora",
    ),
    "backup_confirm_question": MessageLookupByLibrary.simpleMessage(
      "Vuoi eseguire un backup?",
    ),
    "backup_delete_success": MessageLookupByLibrary.simpleMessage(
      "Backup eliminato.",
    ),
    "backup_no_backups": MessageLookupByLibrary.simpleMessage(
      "Non ci sono ancora backup...",
    ),
    "backup_restore_success": MessageLookupByLibrary.simpleMessage(
      "Backup ripristinato. Riavvia l\'app.",
    ),
    "backup_select_folder_dialog": MessageLookupByLibrary.simpleMessage(
      "Seleziona la cartella per il backup",
    ),
    "backup_selection_prompt": MessageLookupByLibrary.simpleMessage(
      "Scegli di quali dati eseguire il backup",
    ),
    "backup_upload_success": MessageLookupByLibrary.simpleMessage(
      "Backup caricato correttamente.",
    ),
    "basedOnLast": MessageLookupByLibrary.simpleMessage(
      "Basato sull\'ultima interazione",
    ),
    "bitrate": MessageLookupByLibrary.simpleMessage("Bitrate"),
    "blacklistPipedPlaylist": MessageLookupByLibrary.simpleMessage(
      "Lista nera delle playlist",
    ),
    "blacklistPlstResetAlert": MessageLookupByLibrary.simpleMessage(
      "Reset eseguito correttamente!",
    ),
    "by": MessageLookupByLibrary.simpleMessage("da"),
    "cacheHomeScreenData": MessageLookupByLibrary.simpleMessage(
      "Cache dei dati del contenuto della schermata iniziale",
    ),
    "cacheHomeScreenDataDes": MessageLookupByLibrary.simpleMessage(
      "Abilita la memorizzazione nella cache dei dati del contenuto della schermata iniziale; se l\'opzione è attivata, la schermata iniziale verrà caricata istantaneamente",
    ),
    "cacheSongs": MessageLookupByLibrary.simpleMessage("Canzoni nella cache"),
    "cacheSongsDes": MessageLookupByLibrary.simpleMessage(
      "Inserire canzoni nella cache durante la riproduzione per ascoltarle in futuro o in modalità offline, userà spazio aggiuntivo nel tuo dispositivo",
    ),
    "cachedOrOffline": MessageLookupByLibrary.simpleMessage(
      "Salvati nella cache/Offline",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Annulla"),
    "cancelTimer": MessageLookupByLibrary.simpleMessage("Elimina Timer"),
    "cancelTimerAlert": MessageLookupByLibrary.simpleMessage(
      "Timer di riposo annullato",
    ),
    "channelPrerelease": MessageLookupByLibrary.simpleMessage(
      "Pre-lancio (Prerelease)",
    ),
    "channelPrereleaseDes": MessageLookupByLibrary.simpleMessage(
      "Versioni di prova con le funzionalità più recenti prima del lancio ufficiale",
    ),
    "channelRelease": MessageLookupByLibrary.simpleMessage(
      "Stabile (Rilascio)",
    ),
    "channelReleaseDes": MessageLookupByLibrary.simpleMessage(
      "Versioni stabili e consigliate per il pubblico generale",
    ),
    "clearImgCache": MessageLookupByLibrary.simpleMessage(
      "Elimina cache immagini",
    ),
    "clearImgCacheAlert": MessageLookupByLibrary.simpleMessage(
      "Cache immagini eliminate correttamente",
    ),
    "clearImgCacheDes": MessageLookupByLibrary.simpleMessage(
      "Fare clic qui per cancellare le miniature/immagini memorizzate nella cache. (Non è consigliabile, a meno che non si vogliano aggiornare i dati delle immagini nella cache)",
    ),
    "close": MessageLookupByLibrary.simpleMessage("Vicino"),
    "closeApp": MessageLookupByLibrary.simpleMessage("Chiudi App"),
    "cloudLibraryFound": MessageLookupByLibrary.simpleMessage(
      "Libreria cloud trovata.",
    ),
    "cloudLibraryFoundDeviceWillDownload": MessageLookupByLibrary.simpleMessage(
      "È stata trovata una libreria cloud. Questo dispositivo lo scaricherà senza sovrascriverlo.",
    ),
    "cloudModeReadyOfflineCache": MessageLookupByLibrary.simpleMessage(
      "La modalità cloud è pronta. Questo dispositivo funzionerà come cache offline.",
    ),
    "cloud_b1": MessageLookupByLibrary.simpleMessage(
      "Accedi in modo sicuro utilizzando il tuo account Joss Red.",
    ),
    "cloud_b2": MessageLookupByLibrary.simpleMessage(
      "Accedi istantaneamente alle tue playlist, ai preferiti e alla cronologia da qualsiasi dispositivo (Windows, Android, ecc.).",
    ),
    "cloud_b3": MessageLookupByLibrary.simpleMessage(
      "Smart Sync: lavora offline e carica automaticamente le modifiche quando ripristini Internet.",
    ),
    "cloud_btn": MessageLookupByLibrary.simpleMessage(
      "Attiva la sincronizzazione sul cloud",
    ),
    "cloud_subtitle": MessageLookupByLibrary.simpleMessage(
      "Sincronizzazione in tempo reale con Joss Red",
    ),
    "cloud_title": MessageLookupByLibrary.simpleMessage(
      "Modalità cloud (consigliata)",
    ),
    "collaborativePlaylistDescription": MessageLookupByLibrary.simpleMessage(
      "Playlist collaborativa",
    ),
    "collaboratorsInstruction": MessageLookupByLibrary.simpleMessage(
      "Seleziona gli amici che potranno vedere e modificare questa playlist:",
    ),
    "collaboratorsUpdated": MessageLookupByLibrary.simpleMessage(
      "Collaboratori aggiornati correttamente.",
    ),
    "communityplaylists": MessageLookupByLibrary.simpleMessage(
      "Playlist della community",
    ),
    "content": MessageLookupByLibrary.simpleMessage("Contenuto"),
    "copyrightNotice": MessageLookupByLibrary.simpleMessage(
      "© 2026 JOSPROX. Licenza GPL v3.0",
    ),
    "create": MessageLookupByLibrary.simpleMessage("Crea"),
    "createnAdd": MessageLookupByLibrary.simpleMessage("Crea & aggiungi"),
    "customIns": MessageLookupByLibrary.simpleMessage("Istanza personalizzata"),
    "customInsSelectMsg": MessageLookupByLibrary.simpleMessage(
      "Selezionare l\'istanza personalizzata",
    ),
    "dailyDiscover": MessageLookupByLibrary.simpleMessage(
      "Scoperta quotidiana",
    ),
    "dark": MessageLookupByLibrary.simpleMessage("Scuro"),
    "delete": MessageLookupByLibrary.simpleMessage("Elimina"),
    "deleteDownloadData": MessageLookupByLibrary.simpleMessage(
      "Rimuovi dagli scaricati",
    ),
    "deleteDownloadedDataAlert": MessageLookupByLibrary.simpleMessage(
      "Correttamente rimossa dai file scaricati!",
    ),
    "developedBy": MessageLookupByLibrary.simpleMessage(
      "Sviluppato e gestito da Joss Estrada (JOSPROX)",
    ),
    "disableTransitionAnimation": MessageLookupByLibrary.simpleMessage(
      "Disabilita le animazioni di transizione",
    ),
    "disableTransitionAnimationDes": MessageLookupByLibrary.simpleMessage(
      "Attivare questa opzione per disabilitare l\'animazione di transizione delle schede",
    ),
    "disabled": MessageLookupByLibrary.simpleMessage("Disabilitato"),
    "discover": MessageLookupByLibrary.simpleMessage("Scopri"),
    "dismiss": MessageLookupByLibrary.simpleMessage("Chiudi"),
    "done": MessageLookupByLibrary.simpleMessage("Pronto"),
    "dontShowInfoAgain": MessageLookupByLibrary.simpleMessage(
      "Non mostrare questa informazione di nuovo",
    ),
    "downFilesFound": MessageLookupByLibrary.simpleMessage(
      "File scaricati trovati",
    ),
    "download": MessageLookupByLibrary.simpleMessage("Download"),
    "downloadAlbumSongs": MessageLookupByLibrary.simpleMessage(
      "Scarica brani dall\'album",
    ),
    "downloadError2": MessageLookupByLibrary.simpleMessage(
      "Il brano richiesto non è scaricabile a causa di una restrizione del server. È possibile riprovare",
    ),
    "downloadError3": MessageLookupByLibrary.simpleMessage(
      "Download fallito a causa di un errore di rete/connessione! Riprovare",
    ),
    "downloadLocation": MessageLookupByLibrary.simpleMessage(
      "Locazione download",
    ),
    "downloadNotificationChannelDescription":
        MessageLookupByLibrary.simpleMessage(
          "Mantiene attivi i download di musica in background.",
        ),
    "downloadNotificationChannelName": MessageLookupByLibrary.simpleMessage(
      "download di musica",
    ),
    "downloadNotificationPreparing": MessageLookupByLibrary.simpleMessage(
      "Preparazione dei download...",
    ),
    "downloadNotificationSong": m0,
    "downloadNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "Download di musica",
    ),
    "downloadPlaylist": MessageLookupByLibrary.simpleMessage(
      "Scarica playlist",
    ),
    "downloadingFormat": MessageLookupByLibrary.simpleMessage(
      "Formato di Download File",
    ),
    "downloadingFormatDes": MessageLookupByLibrary.simpleMessage(
      "Seleziona il formato di download file, \"Opus\" fornirà la miglior qualità",
    ),
    "downloads": MessageLookupByLibrary.simpleMessage("Scaricati"),
    "duration": MessageLookupByLibrary.simpleMessage("Durata"),
    "dynamic": MessageLookupByLibrary.simpleMessage("Dinamico"),
    "email": MessageLookupByLibrary.simpleMessage("E-mail"),
    "emptyPlaylist": MessageLookupByLibrary.simpleMessage("Playlist vuota!"),
    "enableBottomNav": MessageLookupByLibrary.simpleMessage(
      "Barra di navigazione inferiore",
    ),
    "enableBottomNavDes": MessageLookupByLibrary.simpleMessage(
      "Abilita la barra di navigazione inferiore",
    ),
    "enableSlidableAction": MessageLookupByLibrary.simpleMessage(
      "Abilita le azioni scorrevoli",
    ),
    "enableSlidableActionDes": MessageLookupByLibrary.simpleMessage(
      "Abilita le azioni scorrevoli sul riquadro del brano",
    ),
    "enabled": MessageLookupByLibrary.simpleMessage("Abilitato"),
    "endOfThisSong": MessageLookupByLibrary.simpleMessage("Fine della canzone"),
    "enqueueAlbumSongs": MessageLookupByLibrary.simpleMessage(
      "Aggiungi brani dell\'album alla coda",
    ),
    "enqueueAll": MessageLookupByLibrary.simpleMessage("Metti in coda tutte"),
    "enqueueSong": MessageLookupByLibrary.simpleMessage(
      "Metti in coda la canzone",
    ),
    "enqueueSongs": MessageLookupByLibrary.simpleMessage(
      "Aggiungi brani alla coda",
    ),
    "episodes": MessageLookupByLibrary.simpleMessage("Episodi"),
    "equalizer": MessageLookupByLibrary.simpleMessage("Equalizzatore"),
    "equalizerDes": MessageLookupByLibrary.simpleMessage(
      "Apri l\'equalizzatore di sistema",
    ),
    "errorOccuredAlert": MessageLookupByLibrary.simpleMessage(
      "C\'è stato un errore!",
    ),
    "errorOccurred": MessageLookupByLibrary.simpleMessage(
      "Si è verificato un errore",
    ),
    "errorPlayingTrack": MessageLookupByLibrary.simpleMessage(
      "Errore durante la riproduzione:",
    ),
    "export": MessageLookupByLibrary.simpleMessage("Esporta"),
    "exportDowloadedFiles": MessageLookupByLibrary.simpleMessage(
      "Esporta file scaricati",
    ),
    "exportDowloadedFilesDes": MessageLookupByLibrary.simpleMessage(
      "Clicca qui per esportare i file scaricati da una cartalla inApp ad una cartella esterna",
    ),
    "exportError": MessageLookupByLibrary.simpleMessage(
      "Errore nell\'esportazione della playlist",
    ),
    "exportErrorFormat": MessageLookupByLibrary.simpleMessage(
      "Errore nel formattare dati playlist",
    ),
    "exportErrorPermission": MessageLookupByLibrary.simpleMessage(
      "Permesso negato durante l\'esportazione",
    ),
    "exportErrorStorage": MessageLookupByLibrary.simpleMessage(
      "Spazio non sufficiente",
    ),
    "exportMsg": MessageLookupByLibrary.simpleMessage(
      "File esportati correttamente",
    ),
    "exportPlaylist": MessageLookupByLibrary.simpleMessage("Esporta Playlist"),
    "exportPlaylistCsv": MessageLookupByLibrary.simpleMessage(
      "Esporta playlist come CSV",
    ),
    "exportPlaylistCsvSubtitle": MessageLookupByLibrary.simpleMessage(
      "Impossibile importare qui",
    ),
    "exportPlaylistJson": MessageLookupByLibrary.simpleMessage(
      "Esporta playlist come JSON",
    ),
    "exportPlaylistJsonSubtitle": MessageLookupByLibrary.simpleMessage(
      "Questo formato non può essere importato",
    ),
    "exportToOnlineMusic": MessageLookupByLibrary.simpleMessage(
      "Esporta verso Online Music",
    ),
    "exportToOnlineMusicSubtitle": MessageLookupByLibrary.simpleMessage(
      "Sposterà la tua playlist (meno di 50 brani) nella coda corrente, non dimenticare di aggiungere alla playlist/salvare dopo aver aperto MusicServiceusic",
    ),
    "exportedFileLocation": MessageLookupByLibrary.simpleMessage(
      "Locazione dei file scaricati esportati",
    ),
    "exporting": MessageLookupByLibrary.simpleMessage("In Esportazione..."),
    "exportingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Esportando la playlist...",
    ),
    "favorites": MessageLookupByLibrary.simpleMessage("Preferiti"),
    "featuredplaylists": MessageLookupByLibrary.simpleMessage(
      "Playlist in evidenza",
    ),
    "fileNotFound": MessageLookupByLibrary.simpleMessage("File non trovato"),
    "follow": MessageLookupByLibrary.simpleMessage("Continuare"),
    "followedArtists": MessageLookupByLibrary.simpleMessage("seguito"),
    "following": MessageLookupByLibrary.simpleMessage("Seguente"),
    "for1": MessageLookupByLibrary.simpleMessage("per"),
    "forgottenFavorites": MessageLookupByLibrary.simpleMessage(
      "preferiti dimenticati",
    ),
    "friendFallback": MessageLookupByLibrary.simpleMessage("Amico"),
    "friendRequestAccepted": MessageLookupByLibrary.simpleMessage(
      "Richiesta di amicizia accettata",
    ),
    "friendRequestSent": MessageLookupByLibrary.simpleMessage(
      "Richiesta di amicizia inviata",
    ),
    "friends": MessageLookupByLibrary.simpleMessage("Amici"),
    "friendsLoginRequired": MessageLookupByLibrary.simpleMessage(
      "Accedi per trovare amici.",
    ),
    "friendshipRemoved": MessageLookupByLibrary.simpleMessage(
      "Amicizia rimossa",
    ),
    "genericAlbum": MessageLookupByLibrary.simpleMessage("Album"),
    "genericError": MessageLookupByLibrary.simpleMessage("Errore"),
    "genre_electronic": MessageLookupByLibrary.simpleMessage("Elettronica"),
    "genre_hiphop": MessageLookupByLibrary.simpleMessage("hip-hop"),
    "genre_jazz": MessageLookupByLibrary.simpleMessage("Jazz"),
    "genre_latin": MessageLookupByLibrary.simpleMessage("latino"),
    "genre_pop": MessageLookupByLibrary.simpleMessage("Pop"),
    "genre_rock": MessageLookupByLibrary.simpleMessage("Roccia"),
    "gesture": MessageLookupByLibrary.simpleMessage("Gesto"),
    "github": MessageLookupByLibrary.simpleMessage("GitHub"),
    "githubDes": MessageLookupByLibrary.simpleMessage(
      "Vedi il codice sorgente su GitHub.\nSe ti piace il progetto, non dimenticare di lasciare una ⭐",
    ),
    "goToAlbum": MessageLookupByLibrary.simpleMessage("Vai all\'album"),
    "goToDownloadPage": MessageLookupByLibrary.simpleMessage(
      "Clicca qui per andare alla pagina file scaricati",
    ),
    "helloWorld": MessageLookupByLibrary.simpleMessage("Ciao mondo"),
    "high": MessageLookupByLibrary.simpleMessage("Alto"),
    "hintApiUrl": MessageLookupByLibrary.simpleMessage(
      "API URL dell\'istanza Piped",
    ),
    "home": MessageLookupByLibrary.simpleMessage("Pagina principale"),
    "homeContentCount": MessageLookupByLibrary.simpleMessage(
      "Numero di contenuti in Home",
    ),
    "homeContentCountDes": MessageLookupByLibrary.simpleMessage(
      "Seleziona il numero di contenuti nella Home (approssimativo). Meno contenuti porterà ad avere un loading più veloce",
    ),
    "id": MessageLookupByLibrary.simpleMessage("Id"),
    "identifySongMetadata": MessageLookupByLibrary.simpleMessage(
      "Identificare i metadati",
    ),
    "ignoreBatOpt": MessageLookupByLibrary.simpleMessage(
      "Ignora ottimizzazioni batteria",
    ),
    "ignoreBatOptDes": MessageLookupByLibrary.simpleMessage(
      "In caso di problemi con notifiche o la riproduzione si interrompe a causa dell\'ottimizzazione sistema, abilita questa funzione",
    ),
    "importError": MessageLookupByLibrary.simpleMessage(
      "Errore nell\'importazione della playlist",
    ),
    "importErrorDatabase": MessageLookupByLibrary.simpleMessage(
      "Errore nel salvataggio sul database",
    ),
    "importErrorFileAccess": MessageLookupByLibrary.simpleMessage(
      "Accesso negato al file selezionato",
    ),
    "importErrorFormat": MessageLookupByLibrary.simpleMessage(
      "Formato file invalido",
    ),
    "importLargeFileNote": MessageLookupByLibrary.simpleMessage(
      "Nota: Playlist grandi potrebbero richiedere più tempo per importare",
    ),
    "importPlaylist": MessageLookupByLibrary.simpleMessage("Importa Playlist"),
    "importPlaylistDesc": MessageLookupByLibrary.simpleMessage(
      "Seleziona un file playlist JSON esportato precedentemente da importare",
    ),
    "imported": MessageLookupByLibrary.simpleMessage("Importato"),
    "importedFromJossMusic": MessageLookupByLibrary.simpleMessage(
      "Importato da Joss Music Kotlin",
    ),
    "importedPlaylist": MessageLookupByLibrary.simpleMessage(
      "Playlist importata",
    ),
    "importingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Importando la playlist...",
    ),
    "in_app_storage": MessageLookupByLibrary.simpleMessage(
      "Directory di archiviazione interna",
    ),
    "includeDownloadedFiles": MessageLookupByLibrary.simpleMessage(
      "Includere i file dei brani scaricati",
    ),
    "infoNotAvailable": MessageLookupByLibrary.simpleMessage(
      "Informazioni non disponibili",
    ),
    "invalidPlaylistFile": MessageLookupByLibrary.simpleMessage(
      "Struttura file playlist invalida",
    ),
    "invalidServerResponse": MessageLookupByLibrary.simpleMessage(
      "Risposta del server non valida.",
    ),
    "invalidSessionToken": MessageLookupByLibrary.simpleMessage(
      "La sessione non contiene un token valido.",
    ),
    "items": MessageLookupByLibrary.simpleMessage("elementi"),
    "keepListening": MessageLookupByLibrary.simpleMessage(
      "continua ad ascoltare",
    ),
    "keepScreenOnWhilePlaying": MessageLookupByLibrary.simpleMessage(
      "Mantieni lo schermo attivo durante la riproduzione",
    ),
    "keepScreenOnWhilePlayingDes": MessageLookupByLibrary.simpleMessage(
      "Se abilitato, lo schermo del dispositivo resterà acceso mentre la musica viene riprodotta",
    ),
    "language": MessageLookupByLibrary.simpleMessage("Lingua"),
    "languageDes": MessageLookupByLibrary.simpleMessage("Seleziona lingua App"),
    "latestRelease": MessageLookupByLibrary.simpleMessage("Ultima versione"),
    "latestVersion": MessageLookupByLibrary.simpleMessage(
      "Ultima versione disponibile",
    ),
    "letsStrart": MessageLookupByLibrary.simpleMessage("Iniziamo.."),
    "libAlbums": MessageLookupByLibrary.simpleMessage("Album della libreria"),
    "libArtists": MessageLookupByLibrary.simpleMessage(
      "Artisti della libreria",
    ),
    "libPlaylists": MessageLookupByLibrary.simpleMessage(
      "Playlist della libreria",
    ),
    "libSongs": MessageLookupByLibrary.simpleMessage("Brani della libreria"),
    "library": MessageLookupByLibrary.simpleMessage("Libreria"),
    "libraryPlaylistDescription": MessageLookupByLibrary.simpleMessage(
      "Playlist della libreria",
    ),
    "light": MessageLookupByLibrary.simpleMessage("Chiaro"),
    "link": MessageLookupByLibrary.simpleMessage("Collega"),
    "linkAlert": MessageLookupByLibrary.simpleMessage(
      "Collegato correttamente!",
    ),
    "linkCopied": MessageLookupByLibrary.simpleMessage(
      "Link copiato negli appunti",
    ),
    "linkPipedDes": MessageLookupByLibrary.simpleMessage(
      "Collegamento con piped per le playlist",
    ),
    "listenNow": MessageLookupByLibrary.simpleMessage("Ascolta adesso"),
    "listeningToEnvironment": MessageLookupByLibrary.simpleMessage(
      "Ascoltare l\'ambiente...",
    ),
    "loadInfoUpdate": MessageLookupByLibrary.simpleMessage(
      "Impossibile caricare le informazioni sull\'aggiornamento",
    ),
    "local": MessageLookupByLibrary.simpleMessage("Locale"),
    "local_b1": MessageLookupByLibrary.simpleMessage(
      "Funziona senza bisogno di effettuare il login.",
    ),
    "local_b2": MessageLookupByLibrary.simpleMessage(
      "La tua intera libreria rimane rigorosamente su questo computer.",
    ),
    "local_b3": MessageLookupByLibrary.simpleMessage(
      "Nota: nessun backup manuale sul cloud. Se perdi il tuo dispositivo o disinstalli l\'app, i tuoi dati non potranno essere recuperati.",
    ),
    "local_btn": MessageLookupByLibrary.simpleMessage(
      "Utilizzare solo su questo dispositivo",
    ),
    "local_subtitle": MessageLookupByLibrary.simpleMessage(
      "Privacy assoluta sul tuo dispositivo",
    ),
    "local_title": MessageLookupByLibrary.simpleMessage("Modalità locale"),
    "loudnessDb": MessageLookupByLibrary.simpleMessage("LoudnessDb"),
    "loudnessNormalization": MessageLookupByLibrary.simpleMessage(
      "Normalizzazione del volume",
    ),
    "loudnessNormalizationDes": MessageLookupByLibrary.simpleMessage(
      "Imposta lo stesso livello di loudness per tutti i brani (sperimentale) (non funziona con i brani scaricati con la versione precedente (< v1.10.0))",
    ),
    "low": MessageLookupByLibrary.simpleMessage("Basso"),
    "lyrics": MessageLookupByLibrary.simpleMessage("Lettere"),
    "lyricsNotAvailable": MessageLookupByLibrary.simpleMessage(
      "Testo non disponibile!",
    ),
    "manageCollaborators": MessageLookupByLibrary.simpleMessage(
      "Gestire i collaboratori (amici)",
    ),
    "metadataApplySuccess": MessageLookupByLibrary.simpleMessage(
      "I metadati sono stati incorporati nel file locale.",
    ),
    "metadataNoResults": MessageLookupByLibrary.simpleMessage(
      "Nessun riscontro trovato. Prova una ricerca diversa.",
    ),
    "metadataOperationFailed": MessageLookupByLibrary.simpleMessage(
      "L\'operazione dei metadati è fallita.",
    ),
    "metadataOverwriteWarning": MessageLookupByLibrary.simpleMessage(
      "Questo sovrascriverà il titolo, l\'artista, l\'album e coprirà pur mantenendo tutti i campi che la partita non fornisce.",
    ),
    "metadataSearchDescription": MessageLookupByLibrary.simpleMessage(
      "Scegliere la corrispondenza corretta per incorporare il suo titolo, artista, album e copertina nel file locale.",
    ),
    "metadataSearchHint": MessageLookupByLibrary.simpleMessage(
      "Nome di canzone o artista",
    ),
    "metadataSearchTitle": MessageLookupByLibrary.simpleMessage(
      "Identificare la canzone",
    ),
    "micInstruction": MessageLookupByLibrary.simpleMessage(
      "Assicurati che la musica venga riprodotta a un volume sufficientemente alto vicino al microfono.",
    ),
    "migratedAlbum": MessageLookupByLibrary.simpleMessage("Album migrato"),
    "migratedLibrary": MessageLookupByLibrary.simpleMessage("Libreria migrata"),
    "migratedPlaylist": MessageLookupByLibrary.simpleMessage(
      "Playlist migrata",
    ),
    "migrationAlreadyRunning": MessageLookupByLibrary.simpleMessage(
      "È già in corso una migrazione.",
    ),
    "migrationAnalyzingLocal": MessageLookupByLibrary.simpleMessage(
      "Analizzando la biblioteca locale...",
    ),
    "migrationCheckingCloud": MessageLookupByLibrary.simpleMessage(
      "Verifica se EMusic Cloud ha già una libreria...",
    ),
    "migrationCompleted": MessageLookupByLibrary.simpleMessage(
      "Migrazione completata.",
    ),
    "migrationCreatingBackup": MessageLookupByLibrary.simpleMessage(
      "Creazione di un backup locale prima della connessione al cloud...",
    ),
    "migrationFailedLocalPreserved": MessageLookupByLibrary.simpleMessage(
      "La migrazione non è riuscita. I tuoi dati locali non sono stati modificati.",
    ),
    "migrationLoginRequired": MessageLookupByLibrary.simpleMessage(
      "Accedi a Joss Red prima della migrazione.",
    ),
    "migrationPreparingCloud": MessageLookupByLibrary.simpleMessage(
      "Preparazione della migrazione in EMusic Cloud...",
    ),
    "migrationStartFailed": MessageLookupByLibrary.simpleMessage(
      "EMusic Cloud non ha potuto avviare la migrazione.",
    ),
    "migrationUploadIncomplete": MessageLookupByLibrary.simpleMessage(
      "Non è stato possibile caricare tutti i dati. Manteniamo il tuo supporto locale.",
    ),
    "migrationUploadingData": MessageLookupByLibrary.simpleMessage(
      "Caricamento di playlist, preferiti e cronologia...",
    ),
    "migrationValidationFailed": MessageLookupByLibrary.simpleMessage(
      "EMusic Cloud non ha potuto convalidare la migrazione.",
    ),
    "migrationVerifyingIntegrity": MessageLookupByLibrary.simpleMessage(
      "Verifica dell\'integrità in EMusic Cloud...",
    ),
    "migration_btn_select": MessageLookupByLibrary.simpleMessage(
      "Seleziona il file e importa",
    ),
    "migration_select_file_dialog": MessageLookupByLibrary.simpleMessage(
      "Seleziona song.db o un file .backup di backup",
    ),
    "migration_success": MessageLookupByLibrary.simpleMessage(
      "Migrazione completata con successo.",
    ),
    "migration_summary_albums": m1,
    "migration_summary_artists": m2,
    "migration_summary_favorites": m3,
    "migration_summary_playlists": m4,
    "migration_summary_songs": m5,
    "migration_summary_start": m6,
    "minutes": MessageLookupByLibrary.simpleMessage("minuti"),
    "misc": MessageLookupByLibrary.simpleMessage("Varie"),
    "mostListenedSong": MessageLookupByLibrary.simpleMessage(
      "La canzone più ascoltata",
    ),
    "musicAndPlayback": MessageLookupByLibrary.simpleMessage(
      "Musica e riproduzione",
    ),
    "musicRecognition": MessageLookupByLibrary.simpleMessage(
      "Riconoscimento musicale",
    ),
    "networkError": MessageLookupByLibrary.simpleMessage(
      "Errore di rete! Controllare la connessione di rete.",
    ),
    "networkError1": MessageLookupByLibrary.simpleMessage(
      "Oops errore di rete!",
    ),
    "newVersionAvailable": MessageLookupByLibrary.simpleMessage(
      "Nuova versione disponibile!",
    ),
    "news_btn_app": MessageLookupByLibrary.simpleMessage(
      "Applicazione Joss Red (Play Store)",
    ),
    "news_btn_dismiss": MessageLookupByLibrary.simpleMessage("Inteso"),
    "news_btn_web": MessageLookupByLibrary.simpleMessage("Joss Red Web"),
    "news_card_subtitle": MessageLookupByLibrary.simpleMessage(
      "Sincronizzazione al 100% con Joss Red, playlist con gli amici e molto altro. Tocca per vedere le novità.",
    ),
    "news_card_title": MessageLookupByLibrary.simpleMessage(
      "Estrella Music si è evoluta!",
    ),
    "news_dialog_friends_desc": MessageLookupByLibrary.simpleMessage(
      "Per aggiungere amici, accettare richieste o gestire il tuo profilo di sicurezza, utilizza Joss Red sulle sue piattaforme ufficiali:",
    ),
    "news_dialog_section_friends": MessageLookupByLibrary.simpleMessage(
      "Amici e gestione dell\'account:",
    ),
    "news_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Notizie sulla musica di Estrella",
    ),
    "news_item_collab_desc": MessageLookupByLibrary.simpleMessage(
      "Crea playlist con i tuoi amici! Quando crei una playlist, seleziona la casella di controllo Collaborativa e scegli i tuoi amici da modificare insieme.",
    ),
    "news_item_collab_title": MessageLookupByLibrary.simpleMessage(
      "Playlist collaborative",
    ),
    "news_item_sync_desc": MessageLookupByLibrary.simpleMessage(
      "Le tue playlist e i tuoi preferiti vengono ora salvati e sincronizzati automaticamente nel cloud con il tuo account Joss Red principale.",
    ),
    "news_item_sync_title": MessageLookupByLibrary.simpleMessage(
      "Integrazione completa con Joss Red",
    ),
    "news_item_trans_desc": MessageLookupByLibrary.simpleMessage(
      "Non è più necessario fare clic sui pulsanti di sincronizzazione manuale; Il nuovo motore è responsabile del cambio marcia su e giù automaticamente.",
    ),
    "news_item_trans_title": MessageLookupByLibrary.simpleMessage(
      "Sincronizzazione trasparente",
    ),
    "no": MessageLookupByLibrary.simpleMessage("No"),
    "noBookmarks": MessageLookupByLibrary.simpleMessage("Nessun segnalibro!"),
    "noJossRedFriends": MessageLookupByLibrary.simpleMessage(
      "Non hai aggiunto amici su Joss Red.",
    ),
    "noLibPlaylist": MessageLookupByLibrary.simpleMessage(
      "Non hai una nessuna lib per le playlist!",
    ),
    "noMatchInstruction": MessageLookupByLibrary.simpleMessage(
      "Impossibile trovare brani nell\'audio registrato",
    ),
    "noMatchesFound": MessageLookupByLibrary.simpleMessage(
      "Nessuna corrispondenza",
    ),
    "noOfflineSong": MessageLookupByLibrary.simpleMessage(
      "Nessun brano offline!",
    ),
    "noSongsInCollection": MessageLookupByLibrary.simpleMessage(
      "Non ci sono canzoni in questa raccolta",
    ),
    "nomatch": MessageLookupByLibrary.simpleMessage(
      "Nessuna corrispondenza trovata",
    ),
    "notAuthenticated": MessageLookupByLibrary.simpleMessage("Non autenticato"),
    "notaSongVideo": MessageLookupByLibrary.simpleMessage(
      "Non è una canzone/Video musicale!",
    ),
    "notaValidLink": MessageLookupByLibrary.simpleMessage(
      "Non è un link valido!",
    ),
    "openIn": MessageLookupByLibrary.simpleMessage("Apri in"),
    "operationFailed": MessageLookupByLibrary.simpleMessage(
      "Operazione fallita",
    ),
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "password_text": MessageLookupByLibrary.simpleMessage("Password"),
    "permissionDenied": MessageLookupByLibrary.simpleMessage(
      "Autorizzazione negata",
    ),
    "permissionsAllow": MessageLookupByLibrary.simpleMessage("Permettere"),
    "permissionsConsentDescription": MessageLookupByLibrary.simpleMessage(
      "Estrella Music ha bisogno di queste autorizzazioni per gestire la tua musica e offrire tutte le funzionalità di riproduzione.",
    ),
    "permissionsConsentTitle": MessageLookupByLibrary.simpleMessage(
      "Autorizzazioni per iniziare",
    ),
    "permissionsContinueButton": MessageLookupByLibrary.simpleMessage(
      "Concedi le autorizzazioni necessarie",
    ),
    "permissionsMicrophoneDescription": MessageLookupByLibrary.simpleMessage(
      "Viene utilizzato solo quando scegli di identificare una canzone che sta suonando intorno a te.",
    ),
    "permissionsMicrophoneTitle": MessageLookupByLibrary.simpleMessage(
      "Microfono",
    ),
    "permissionsNotificationsDescription": MessageLookupByLibrary.simpleMessage(
      "Mostra i controlli di riproduzione, l\'avanzamento del download e avvisi importanti sull\'app.",
    ),
    "permissionsNotificationsTitle": MessageLookupByLibrary.simpleMessage(
      "Notifiche",
    ),
    "permissionsOpenSettings": MessageLookupByLibrary.simpleMessage(
      "Impostazioni",
    ),
    "permissionsRequiredNotice": MessageLookupByLibrary.simpleMessage(
      "Per continuare sono necessari tutti e tre i permessi. Potrai modificarli successivamente nelle impostazioni di sistema.",
    ),
    "permissionsStorageDescription": MessageLookupByLibrary.simpleMessage(
      "Ti consente di riprodurre musica, salvare download, esportare playlist e preparare aggiornamenti.",
    ),
    "permissionsStorageTitle": MessageLookupByLibrary.simpleMessage(
      "Musica e archiviazione",
    ),
    "personalisation": MessageLookupByLibrary.simpleMessage(
      "Personalizzazione",
    ),
    "pipedPlaylistDescription": MessageLookupByLibrary.simpleMessage(
      "Playlist trasmessa",
    ),
    "pipedplstSyncAlert": MessageLookupByLibrary.simpleMessage(
      "Piped playlist sincronizzata!",
    ),
    "plain": MessageLookupByLibrary.simpleMessage("Semplice"),
    "play": MessageLookupByLibrary.simpleMessage("Gioca"),
    "playNext": MessageLookupByLibrary.simpleMessage("Riproduci il prossimo"),
    "playNow": MessageLookupByLibrary.simpleMessage("Gioca ora"),
    "playbackSpeed": MessageLookupByLibrary.simpleMessage(
      "Velocità di riproduzione",
    ),
    "playerUi": MessageLookupByLibrary.simpleMessage(
      "Interfaccia utente del lettore",
    ),
    "playerUiDes": MessageLookupByLibrary.simpleMessage(
      "Seleziona l\'interfaccia utente del lettore",
    ),
    "playingRecognizedTrack": MessageLookupByLibrary.simpleMessage("Giocando:"),
    "playingfromAlbum": MessageLookupByLibrary.simpleMessage("DALL\'ALBUM"),
    "playingfromArtist": MessageLookupByLibrary.simpleMessage("DALL\'ARTISTA"),
    "playingfromPlaylist": MessageLookupByLibrary.simpleMessage(
      "DALLA PLAYLIST",
    ),
    "playingfromSelection": MessageLookupByLibrary.simpleMessage(
      "DALLA SELEZIONE",
    ),
    "playlist": MessageLookupByLibrary.simpleMessage("Playlist"),
    "playlistBlacklistAlert": MessageLookupByLibrary.simpleMessage(
      "Playlist inserita nella lista di blocco!",
    ),
    "playlistBookmarkAddAlert": MessageLookupByLibrary.simpleMessage(
      "Playlist salvata nei segnalibri!",
    ),
    "playlistBookmarkRemoveAlert": MessageLookupByLibrary.simpleMessage(
      "Segnalibro della playlist rimosso!",
    ),
    "playlistCollaboratorsTitle": MessageLookupByLibrary.simpleMessage(
      "Collaboratori alla playlist",
    ),
    "playlistCreatedAlert": MessageLookupByLibrary.simpleMessage(
      "Playlist creata!",
    ),
    "playlistCreatednsongAddedAlert": MessageLookupByLibrary.simpleMessage(
      "Playlist creata & canzone aggiunta!",
    ),
    "playlistExportedMsg": MessageLookupByLibrary.simpleMessage(
      "Playlist esportata con successo a",
    ),
    "playlistImportedMsg": MessageLookupByLibrary.simpleMessage(
      "Playlist importata con successo",
    ),
    "playlistRemovedAlert": MessageLookupByLibrary.simpleMessage(
      "Playlist rimossa!",
    ),
    "playlistRenameAlert": MessageLookupByLibrary.simpleMessage(
      "Rinominata correttamente!",
    ),
    "playlists": MessageLookupByLibrary.simpleMessage("Playlist"),
    "playnextMsg": MessageLookupByLibrary.simpleMessage("Prossimo brano"),
    "podcasts": MessageLookupByLibrary.simpleMessage("Podcast"),
    "popularTracks": MessageLookupByLibrary.simpleMessage("Tracce popolari"),
    "processFiles": MessageLookupByLibrary.simpleMessage(
      "Elaborazione dei file...",
    ),
    "processingAudio": MessageLookupByLibrary.simpleMessage(
      "Elaborazione dell\'audio...",
    ),
    "profiles": MessageLookupByLibrary.simpleMessage("Profili"),
    "queueLoop": MessageLookupByLibrary.simpleMessage("Ciclo di coda"),
    "queueLoopNotDisMsg1": MessageLookupByLibrary.simpleMessage(
      "La modalità di riproduzione in loop non può essere disattivata quando è abilitata la modalità casuale.",
    ),
    "queueLoopNotDisMsg2": MessageLookupByLibrary.simpleMessage(
      "La modalità loop di coda non può essere abilitata in modalità radio.",
    ),
    "queueShufflingDeniedMsg": MessageLookupByLibrary.simpleMessage(
      "La coda non può essere rimescolata quando è attivata la modalità shuffle",
    ),
    "queuerearrangingDeniedMsg": MessageLookupByLibrary.simpleMessage(
      "La coda non può essere riorganizzata quando è attivata la modalità shuffle",
    ),
    "quickPics": MessageLookupByLibrary.simpleMessage("Selezione rapida"),
    "quickpicks": MessageLookupByLibrary.simpleMessage("Selezioni rapide"),
    "radioNotAvailable": MessageLookupByLibrary.simpleMessage(
      "La radio non è disponibile per questo artista!",
    ),
    "randomRadio": MessageLookupByLibrary.simpleMessage("Radio casuale"),
    "randomSelection": MessageLookupByLibrary.simpleMessage(
      "Selezione casuale",
    ),
    "reArrangePlaylist": MessageLookupByLibrary.simpleMessage(
      "Riordina Playlist",
    ),
    "reArrangeSongs": MessageLookupByLibrary.simpleMessage("Riordina canzoni"),
    "readMore": MessageLookupByLibrary.simpleMessage("Per saperne di più"),
    "recentSearches": MessageLookupByLibrary.simpleMessage("Ricerche recenti"),
    "recentlyPlayed": MessageLookupByLibrary.simpleMessage(
      "Ascoltati di recente",
    ),
    "recommend_cloud": MessageLookupByLibrary.simpleMessage(
      "Ti consigliamo di attivare la Modalità Cloud per un\'esperienza simile a Spotify: sincronizzazione in tempo reale tra tutti i tuoi dispositivi e backup automatico senza che tu debba fare nulla.",
    ),
    "recommendedAlbums": MessageLookupByLibrary.simpleMessage("Raccomandato"),
    "recommendedArtists": MessageLookupByLibrary.simpleMessage("Raccomandato"),
    "removeFromCache": MessageLookupByLibrary.simpleMessage(
      "Rimuovi dalla cache",
    ),
    "removeFromLib": MessageLookupByLibrary.simpleMessage(
      "Rimuovi dalla Libreria Canzoni",
    ),
    "removeFromLibrary": MessageLookupByLibrary.simpleMessage(
      "Elimina dalla libreria",
    ),
    "removeFromPlaylist": MessageLookupByLibrary.simpleMessage(
      "Rimuovi dalla playlist",
    ),
    "removeFromQueue": MessageLookupByLibrary.simpleMessage(
      "Rimuovi dalla coda",
    ),
    "removeMultiple": MessageLookupByLibrary.simpleMessage(
      "Rimuovi multiple canzoni",
    ),
    "removePlaylist": MessageLookupByLibrary.simpleMessage("Rimuovi Playlist"),
    "rename": MessageLookupByLibrary.simpleMessage("Rinomina"),
    "renamePlaylist": MessageLookupByLibrary.simpleMessage("Rinomina Playlist"),
    "reproducedBy": MessageLookupByLibrary.simpleMessage("Riprodotto da"),
    "reset": MessageLookupByLibrary.simpleMessage("Reset"),
    "resetToDefault": MessageLookupByLibrary.simpleMessage(
      "Ripristina le impostazioni iniziali",
    ),
    "resetToDefaultDes": MessageLookupByLibrary.simpleMessage(
      "Ripristina le impostazioni dell\'app ai valori iniziali (riavvio necessario)",
    ),
    "resetToDefaultMsg": MessageLookupByLibrary.simpleMessage(
      "Ripristino impostazioni completato. Riavviare l\'app",
    ),
    "resetblacklistedplaylist": MessageLookupByLibrary.simpleMessage(
      "Ripristino delle playlist in blacklist",
    ),
    "resetblacklistedplaylistDes": MessageLookupByLibrary.simpleMessage(
      "Azzeramento di tutte le playlist in blacklist",
    ),
    "restartApp": MessageLookupByLibrary.simpleMessage("Riavvi App"),
    "restore": MessageLookupByLibrary.simpleMessage("Ripristina"),
    "restoreAppData": MessageLookupByLibrary.simpleMessage(
      "Ripristino dei dati dell\'app",
    ),
    "restoreLastPlaybackSession": MessageLookupByLibrary.simpleMessage(
      "Ripristina l\'ultima sessione di riproduzione",
    ),
    "restoreLastPlaybackSessionDes": MessageLookupByLibrary.simpleMessage(
      "Ripristina automaticamente l\'ultima sessione di riproduzione all\'avvio app",
    ),
    "restoreMsg": MessageLookupByLibrary.simpleMessage(
      "Ripristino riuscito!\nLe modifiche vengono applicate al riavvio",
    ),
    "restoreSettingsAndPlaylists": MessageLookupByLibrary.simpleMessage(
      "Ripristina impostazioni e playlist",
    ),
    "restoreSettingsAndPlaylistsDes": MessageLookupByLibrary.simpleMessage(
      "Ripristina tutte le impostazioni, i dati di accesso e le playlist da un file di backup. Sovrascrive tutti i dati attuali",
    ),
    "restore_select_file_dialog": MessageLookupByLibrary.simpleMessage(
      "Seleziona il file di backup",
    ),
    "restoring": MessageLookupByLibrary.simpleMessage("Ripristino..."),
    "results": MessageLookupByLibrary.simpleMessage("Risultati"),
    "retry": MessageLookupByLibrary.simpleMessage("Riprova!"),
    "save": MessageLookupByLibrary.simpleMessage("Mantenere"),
    "savedAlbums": MessageLookupByLibrary.simpleMessage("Salvato"),
    "scanning": MessageLookupByLibrary.simpleMessage("In Scansione..."),
    "search": MessageLookupByLibrary.simpleMessage("Cerca"),
    "searchDes": MessageLookupByLibrary.simpleMessage(
      "Canzoni, Playlist, Album o Artisti",
    ),
    "searchInLibrary": MessageLookupByLibrary.simpleMessage(
      "Cerca in Biblioteca",
    ),
    "searchRes": MessageLookupByLibrary.simpleMessage("Risultati ricerca"),
    "search_recent_title": MessageLookupByLibrary.simpleMessage(
      "Ricerche recenti",
    ),
    "selectAll": MessageLookupByLibrary.simpleMessage("Seleziona Tutto"),
    "selectAuthIns": MessageLookupByLibrary.simpleMessage(
      "Selezionare l\'istanza di autorizzazione",
    ),
    "selectAuthInsMsg": MessageLookupByLibrary.simpleMessage(
      "Selezionare l\'istanza di autenticazione!",
    ),
    "selectFile": MessageLookupByLibrary.simpleMessage("Seleziona File"),
    "selectSongs": MessageLookupByLibrary.simpleMessage("Seleziona canzoni"),
    "selectedFileNotFound": MessageLookupByLibrary.simpleMessage(
      "Il file selezionato non è stato trovato.",
    ),
    "sessionExpiredLoginAgain": MessageLookupByLibrary.simpleMessage(
      "La tua sessione è scaduta. Accedi di nuovo.",
    ),
    "setDiscoverContent": MessageLookupByLibrary.simpleMessage(
      "Impostare la scoperta dei contenuti",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Impostazioni"),
    "settings_about_desc": MessageLookupByLibrary.simpleMessage(
      "Informazioni su Estrella Music",
    ),
    "settings_about_sub": MessageLookupByLibrary.simpleMessage(
      "Versione, progetto open source e GitHub.",
    ),
    "settings_account_desc": MessageLookupByLibrary.simpleMessage(
      "Conto e sincronizzazione",
    ),
    "settings_account_sub": MessageLookupByLibrary.simpleMessage(
      "Modalità cloud, backup, lista amici e migrazioni.",
    ),
    "settings_appearance_desc": MessageLookupByLibrary.simpleMessage(
      "Tema, linguaggio e animazioni dell\'interfaccia.",
    ),
    "settings_cloud_backup": MessageLookupByLibrary.simpleMessage(
      "Backup sul cloud",
    ),
    "settings_cloud_backup_desc": MessageLookupByLibrary.simpleMessage(
      "Carica, ripristina e gestisci...",
    ),
    "settings_cloud_backup_dialog_desc": MessageLookupByLibrary.simpleMessage(
      "Carica un backup .hmb dell\'app sul server e, se necessario, ripristina uno qualsiasi dei backup salvati.",
    ),
    "settings_content_desc": MessageLookupByLibrary.simpleMessage(
      "Scopri filtri, integrazione con Piped e cache.",
    ),
    "settings_downloads_desc": MessageLookupByLibrary.simpleMessage(
      "Download e archiviazione",
    ),
    "settings_downloads_sub": MessageLookupByLibrary.simpleMessage(
      "Formati audio, cartelle e download automatici.",
    ),
    "settings_general_section": MessageLookupByLibrary.simpleMessage(
      "Generale",
    ),
    "settings_local_cloud_desc": MessageLookupByLibrary.simpleMessage(
      "Scegli, migra o rivedi lo stato della sincronizzazione con Joss Red.",
    ),
    "settings_local_cloud_title": MessageLookupByLibrary.simpleMessage(
      "Modalità locale/EMusic Cloud",
    ),
    "settings_logout": MessageLookupByLibrary.simpleMessage("Esci"),
    "settings_migration_desc": MessageLookupByLibrary.simpleMessage(
      "Importa playlist, brani...",
    ),
    "settings_migration_title": MessageLookupByLibrary.simpleMessage(
      "Migrare da Joss Music Kotlin",
    ),
    "settings_my_friends": MessageLookupByLibrary.simpleMessage("i miei amici"),
    "settings_my_friends_desc": MessageLookupByLibrary.simpleMessage(
      "Gestisci direttamente i tuoi amici Joss Red.",
    ),
    "settings_playback_desc": MessageLookupByLibrary.simpleMessage(
      "Qualità dello streaming, normalizzazione, silenzi e batteria.",
    ),
    "settings_refresh_visitor_desc": MessageLookupByLibrary.simpleMessage(
      "Rigenera il tuo ID Online Music se i contenuti di Discover non vengono caricati.",
    ),
    "settings_refresh_visitor_title": MessageLookupByLibrary.simpleMessage(
      "Aggiorna ID (ID visitatore)",
    ),
    "settings_visitor_error": MessageLookupByLibrary.simpleMessage("Errore"),
    "settings_visitor_error_desc": MessageLookupByLibrary.simpleMessage(
      "Non è stato possibile generare un nuovo identificatore. Per favore riprova più tardi.",
    ),
    "settings_visitor_exception": m7,
    "settings_visitor_updated": MessageLookupByLibrary.simpleMessage(
      "Identificatore aggiornato",
    ),
    "settings_visitor_updated_desc": MessageLookupByLibrary.simpleMessage(
      "Un nuovo ID visitatore è stato generato correttamente.",
    ),
    "shareAlbum": MessageLookupByLibrary.simpleMessage("Condividi l\'album"),
    "sharePlaylist": MessageLookupByLibrary.simpleMessage("Condividi playlist"),
    "shareSong": MessageLookupByLibrary.simpleMessage("Condividi la canzone"),
    "shazamSearching": MessageLookupByLibrary.simpleMessage(
      "Ricerca di corrispondenze nel database di Shazam...",
    ),
    "shuffle": MessageLookupByLibrary.simpleMessage("Casuale"),
    "shuffleQueue": MessageLookupByLibrary.simpleMessage(
      "Coda di riproduzione casuale",
    ),
    "similarToTitle": m8,
    "singles": MessageLookupByLibrary.simpleMessage("Singoli"),
    "skipSilence": MessageLookupByLibrary.simpleMessage("Salta Silenzio"),
    "skipSilenceDes": MessageLookupByLibrary.simpleMessage(
      "Il silenzio sarà saltato nella riproduzione musicale",
    ),
    "sleepTimeSetAlert": MessageLookupByLibrary.simpleMessage(
      "Il timer del riposo è impostato",
    ),
    "sleepTimer": MessageLookupByLibrary.simpleMessage("Timer spegnimento"),
    "slide_indicator": m9,
    "songAddedToPlaylistAlert": MessageLookupByLibrary.simpleMessage(
      "Canzone aggiunta alla playlist!",
    ),
    "songAlreadyExists": MessageLookupByLibrary.simpleMessage(
      "Canzone già esistente!",
    ),
    "songAlreadyOfflineAlert": MessageLookupByLibrary.simpleMessage(
      "Canzone già immessa offline tramite cache",
    ),
    "songEnqueueAlert": MessageLookupByLibrary.simpleMessage(
      "Canzone messa in coda!",
    ),
    "songFound": MessageLookupByLibrary.simpleMessage("Canzone trovata!"),
    "songInfo": MessageLookupByLibrary.simpleMessage("Info sulla canzone"),
    "songNotPlayable": MessageLookupByLibrary.simpleMessage(
      "La canzone non è riproducibile a causa di una restrizione del server!",
    ),
    "songPitch": MessageLookupByLibrary.simpleMessage("tono della canzone"),
    "songRemovedAlert": MessageLookupByLibrary.simpleMessage("Rimossa da"),
    "songRemovedfromQueue": MessageLookupByLibrary.simpleMessage(
      "Rimossa dalla coda!",
    ),
    "songRemovedfromQueueCurrSong": MessageLookupByLibrary.simpleMessage(
      "Non puoi rimuovere la canzone attualmente in riproduzione",
    ),
    "songs": MessageLookupByLibrary.simpleMessage("Canzoni"),
    "songsImportedFromJossMusic": MessageLookupByLibrary.simpleMessage(
      "Canzoni importate da Joss Music Kotlin",
    ),
    "sortAscendNDescend": MessageLookupByLibrary.simpleMessage(
      "Ordinamento ascendente/discendente",
    ),
    "sortByDate": MessageLookupByLibrary.simpleMessage("Ordina per data"),
    "sortByDuration": MessageLookupByLibrary.simpleMessage("Ordina per durata"),
    "sortByName": MessageLookupByLibrary.simpleMessage("Ordina per nome"),
    "speedAndPitch": MessageLookupByLibrary.simpleMessage("Velocità e passo"),
    "standard": MessageLookupByLibrary.simpleMessage("Standard"),
    "startRadio": MessageLookupByLibrary.simpleMessage("Inizia Radio"),
    "startupScreen": MessageLookupByLibrary.simpleMessage("Apri all\'avvio"),
    "startupScreenDescription": MessageLookupByLibrary.simpleMessage(
      "Scegli la sezione che Estrella Music aprirà per prima",
    ),
    "status": MessageLookupByLibrary.simpleMessage("Stato"),
    "stopMusicOnTaskClear": MessageLookupByLibrary.simpleMessage(
      "Arresto della musica quand il processo viene chiuso",
    ),
    "stopMusicOnTaskClearDes": MessageLookupByLibrary.simpleMessage(
      "La riproduzione musicale si interrompe quando l\'app terminata dal task manager",
    ),
    "streamingQuality": MessageLookupByLibrary.simpleMessage(
      "Qualità streaming",
    ),
    "streamingQualityDes": MessageLookupByLibrary.simpleMessage(
      "Qualità dello streaming musica",
    ),
    "subscribers": MessageLookupByLibrary.simpleMessage("Iscritti"),
    "swipe_prompt": MessageLookupByLibrary.simpleMessage(
      "Scorri per esplorare le opzioni ➔",
    ),
    "syncChangesConfirmed": m10,
    "syncChangesSynced": m11,
    "syncCloudDownloadingExisting": MessageLookupByLibrary.simpleMessage(
      "Modalità cloud attivata. Download della libreria esistente.",
    ),
    "syncCloudMigrationComplete": MessageLookupByLibrary.simpleMessage(
      "Modalità cloud attivata. Libreria migrata.",
    ),
    "syncCloudModeActive": MessageLookupByLibrary.simpleMessage(
      "Modalità cloud attiva",
    ),
    "syncCloudPending": MessageLookupByLibrary.simpleMessage(
      "Modalità cloud attiva. Sincronizzazione in sospeso.",
    ),
    "syncDownloadFailed": MessageLookupByLibrary.simpleMessage(
      "Impossibile scaricare la sincronizzazione.",
    ),
    "syncDownloading": MessageLookupByLibrary.simpleMessage(
      "Il download di EMusic cambia...",
    ),
    "syncForceReplaceBackupSaved": m12,
    "syncForceReplaceConfirmAction": MessageLookupByLibrary.simpleMessage(
      "Reemplazar y subir",
    ),
    "syncForceReplaceConfirmBody": MessageLookupByLibrary.simpleMessage(
      "Primero se creará un respaldo de recuperación. Después, las playlists, favoritos, historial, álbumes, artistas y ajustes musicales de EMusic Cloud se reemplazarán con los datos actuales de este dispositivo. No se puede deshacer desde el servidor.",
    ),
    "syncForceReplaceConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "¿Reemplazar la biblioteca musical remota?",
    ),
    "syncForceReplaceCountMismatch": MessageLookupByLibrary.simpleMessage(
      "I conti caricati non corrispondono alla biblioteca locale. La sostituzione remota non potrebbe essere confermata.",
    ),
    "syncForceReplaceCreatingBackup": MessageLookupByLibrary.simpleMessage(
      "Creazione di un backup di recupero prima di sostituire i dati cloud...",
    ),
    "syncForceReplaceDescription": MessageLookupByLibrary.simpleMessage(
      "Pausa la sincronización pendiente y reemplaza a la fuerza tu biblioteca musical remota con los datos actuales de este dispositivo. Las descargas permanecen locales.",
    ),
    "syncForceReplaceFailed": MessageLookupByLibrary.simpleMessage(
      "EMusic Cloud non poteva sostituire la libreria remota.",
    ),
    "syncForceReplaceFailedLocalPreserved":
        MessageLookupByLibrary.simpleMessage(
          "La sostituzione remota non è riuscita. I dati locali e il backup di recupero sono stati conservati.",
        ),
    "syncForceReplaceFailedTitle": MessageLookupByLibrary.simpleMessage(
      "Caricamento non completato",
    ),
    "syncForceReplaceInProgress": MessageLookupByLibrary.simpleMessage(
      "Pausing sync, creare un backup e caricare la libreria locale...",
    ),
    "syncForceReplacePauseFailed": MessageLookupByLibrary.simpleMessage(
      "La sincronizzazione attuale non poteva essere sospesa in modo sicuro. Riprova tra un attimo.",
    ),
    "syncForceReplaceSuccess": MessageLookupByLibrary.simpleMessage(
      "La libreria musicale remota è stata sostituita con i dati attuali di questo dispositivo.",
    ),
    "syncForceReplaceSuccessTitle": MessageLookupByLibrary.simpleMessage(
      "Caricamento completato",
    ),
    "syncForceReplaceTitle": MessageLookupByLibrary.simpleMessage(
      "Cancelar sincronización y subir ESTA base",
    ),
    "syncForceReplaceValidating": MessageLookupByLibrary.simpleMessage(
      "Convalida della libreria caricata prima di sostituire i dati cloud...",
    ),
    "syncLibrarySynced": MessageLookupByLibrary.simpleMessage(
      "Libreria sincronizzata.",
    ),
    "syncLibraryUpToDate": MessageLookupByLibrary.simpleMessage(
      "Biblioteca aggiornata.",
    ),
    "syncLocalChangesFirst": MessageLookupByLibrary.simpleMessage(
      "Ci sono nuovi cambiamenti locali. Verranno caricati prima del download.",
    ),
    "syncLocalDeviceOnly": MessageLookupByLibrary.simpleMessage(
      "I tuoi dati vengono conservati solo su questo dispositivo.",
    ),
    "syncLocalModeActive": MessageLookupByLibrary.simpleMessage(
      "Modalità locale attiva",
    ),
    "syncOfflinePending": MessageLookupByLibrary.simpleMessage(
      "Non in linea. Le modifiche sono in sospeso.",
    ),
    "syncOfflineRetry": MessageLookupByLibrary.simpleMessage(
      "Non in linea. Modifiche salvate per riprovare.",
    ),
    "syncPlaylistSongs": MessageLookupByLibrary.simpleMessage(
      "Sincronizza i brani della playlist",
    ),
    "syncUnconfirmedRetry": MessageLookupByLibrary.simpleMessage(
      "EMusic non ha confermato tutte le modifiche. Verranno ritentati.",
    ),
    "syncUploadRetry": MessageLookupByLibrary.simpleMessage(
      "Non potevo alzarmi. Verrà riprovato più tardi.",
    ),
    "syncUploadSuccess": MessageLookupByLibrary.simpleMessage(
      "Modifiche caricate correttamente.",
    ),
    "syncUploadSuccessWs": MessageLookupByLibrary.simpleMessage(
      "Modifiche caricate correttamente (WS).",
    ),
    "syncUploadWsRetry": MessageLookupByLibrary.simpleMessage(
      "Impossibile caricare utilizzando WS. Verrà riprovato più tardi.",
    ),
    "syncUploading": MessageLookupByLibrary.simpleMessage(
      "Caricamento modifiche su EMusic...",
    ),
    "synced": MessageLookupByLibrary.simpleMessage("Sincronizzato"),
    "syncedLyricsNotAvailable": MessageLookupByLibrary.simpleMessage(
      "Testo sincronizzato non disponibile!",
    ),
    "systemDefault": MessageLookupByLibrary.simpleMessage("Default di sistema"),
    "themeMode": MessageLookupByLibrary.simpleMessage("Modalità tema"),
    "title": MessageLookupByLibrary.simpleMessage("Titolo"),
    "topMusicVid": MessageLookupByLibrary.simpleMessage(
      "I migliori video musicali",
    ),
    "topmusicvideos": MessageLookupByLibrary.simpleMessage(
      "Top video musicali",
    ),
    "trending": MessageLookupByLibrary.simpleMessage("Tendenza"),
    "unLink": MessageLookupByLibrary.simpleMessage("Scollega"),
    "unlinkAlert": MessageLookupByLibrary.simpleMessage(
      "Scollegato correttamente!",
    ),
    "untitledSong": MessageLookupByLibrary.simpleMessage(
      "Canzone senza titolo",
    ),
    "upNext": MessageLookupByLibrary.simpleMessage("Successive"),
    "updateApp": MessageLookupByLibrary.simpleMessage("Aggiorna applicazione"),
    "updateChannel": MessageLookupByLibrary.simpleMessage(
      "Selezione dell\'aggiornatore",
    ),
    "updateChannelDes": MessageLookupByLibrary.simpleMessage(
      "Canale da cui desideri ricevere gli aggiornamenti dell\'app",
    ),
    "urlSearchDes": MessageLookupByLibrary.simpleMessage(
      "Url rilevato Cliccando su di esso si apre/riproduce il contenuto associato",
    ),
    "useThisMetadata": MessageLookupByLibrary.simpleMessage(
      "Utilizzare questi metadati",
    ),
    "userBlocked": MessageLookupByLibrary.simpleMessage("Utente bloccato"),
    "userListMissing": MessageLookupByLibrary.simpleMessage(
      "La risposta non contiene un elenco di utenti.",
    ),
    "userSearchFailed": m13,
    "userUnblocked": MessageLookupByLibrary.simpleMessage("Utente sbloccato"),
    "username": MessageLookupByLibrary.simpleMessage("Nome utente"),
    "video": MessageLookupByLibrary.simpleMessage("Video"),
    "videos": MessageLookupByLibrary.simpleMessage("Video"),
    "viewAll": MessageLookupByLibrary.simpleMessage("Vedi tutti"),
    "viewArtist": MessageLookupByLibrary.simpleMessage("Vedi Artista"),
    "welcome_intro": MessageLookupByLibrary.simpleMessage(
      "Abbiamo modernizzato la nostra piattaforma. Il vecchio sistema di caricamento dei backup manuali è stato disabilitato. Ora hai due modi chiari per gestire la tua libreria musicale.",
    ),
    "welcome_subtitle": MessageLookupByLibrary.simpleMessage(
      "Scegli come vuoi vivere Estrella Music da ora in poi.",
    ),
    "welcome_title": MessageLookupByLibrary.simpleMessage(
      "La tua musica, a modo tuo",
    ),
  };
}
