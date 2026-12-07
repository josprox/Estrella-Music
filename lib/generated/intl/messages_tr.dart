// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a tr locale. All the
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
  String get localeName => 'tr';

  static String m0(songTitle) => "İndiriliyor: ${songTitle}";

  static String m1(count) => "Albümler: ${count}";

  static String m2(count) => "Sanatçılar: ${count}";

  static String m3(count) => "Favoriler: ${count}";

  static String m4(count) => "Oynatma listeleri: ${count}";

  static String m5(count) => "Şarkılar: ${count}";

  static String m6(source) =>
      "Taşıma işlemi ${source} tarihinden itibaren tamamlandı.";

  static String m7(error) =>
      "Yeniden oluşturma sırasında bir hata oluştu: ${error}";

  static String m8(title) => "${title} benzeri";

  static String m9(current) => "Adım ${current} / 3";

  static String m10(count) => "${count} değişiklik yapıldı.";

  static String m11(count) => "${count} senkronize edilmiş değişiklikler.";

  static String m12(path) => "Kurtarma yedekleme: ${path}";

  static String m13(statusCode) => "Kullanıcılar aranamadı (${statusCode}).";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "CreateNewPlaylist": MessageLookupByLibrary.simpleMessage(
      "Çalma Listesi Oluştur",
    ),
    "Piped": MessageLookupByLibrary.simpleMessage("Piped Instance"),
    "about": MessageLookupByLibrary.simpleMessage("Hakkında"),
    "add5Minutes": MessageLookupByLibrary.simpleMessage("5 dakika ekle"),
    "addMultipleSongs": MessageLookupByLibrary.simpleMessage(
      "Çalma listesine şarkı ekle",
    ),
    "addToLibrary": MessageLookupByLibrary.simpleMessage("Kitaplığa ekle"),
    "addToPlaylist": MessageLookupByLibrary.simpleMessage(
      "Çalma listesine ekle",
    ),
    "album": MessageLookupByLibrary.simpleMessage("Albüm"),
    "albumBookmarkAddAlert": MessageLookupByLibrary.simpleMessage(
      "Albüm kitaplığa eklendi!",
    ),
    "albumBookmarkRemoveAlert": MessageLookupByLibrary.simpleMessage(
      "Albüm kitaplıktan kaldırıldı!",
    ),
    "albums": MessageLookupByLibrary.simpleMessage("Albümler"),
    "albumsByTaste": MessageLookupByLibrary.simpleMessage("Zevklerinize göre"),
    "allFieldsReqMsg": MessageLookupByLibrary.simpleMessage(
      "Alanların hepsi gerekli",
    ),
    "androidBackupWarning": MessageLookupByLibrary.simpleMessage(
      "Test edilmedi: 60\'tan fazla dosya indirdikten sonra onay kutusunu seçmek, işlem büyük miktarda bellek tüketebilir ve telefonun veya uygulamanın çökmesine neden olabilir. Kendi riskinizle devam edin.",
    ),
    "appInfo": MessageLookupByLibrary.simpleMessage("Uygulama Hakkında"),
    "artistBookmarkAddAlert": MessageLookupByLibrary.simpleMessage(
      "Sanatçı kitaplığa eklendi!",
    ),
    "artistBookmarkRemoveAlert": MessageLookupByLibrary.simpleMessage(
      "Sanatçı kitaplıktan kaldırıldı!",
    ),
    "artistDesNotAvailable": MessageLookupByLibrary.simpleMessage(
      "Açıklama mevcut değil!",
    ),
    "artists": MessageLookupByLibrary.simpleMessage("Sanatçılar"),
    "artistsByTaste": MessageLookupByLibrary.simpleMessage("Zevklerinize göre"),
    "audioCodec": MessageLookupByLibrary.simpleMessage("Ses Kod Çözücü"),
    "auth_2fa_code": MessageLookupByLibrary.simpleMessage(
      "Kimlik doğrulama kodu",
    ),
    "auth_2fa_invalid": MessageLookupByLibrary.simpleMessage(
      "6 haneli geçerli bir kod girin veya tekrar oturum açın.",
    ),
    "auth_2fa_subtitle": MessageLookupByLibrary.simpleMessage(
      "Kimlik doğrulayıcı uygulamanızdan 6 haneli kodu girin. Bu erişimin süresi 5 dakika içinde dolacaktır.",
    ),
    "auth_2fa_title": MessageLookupByLibrary.simpleMessage(
      "İki faktörlü kimlik doğrulama",
    ),
    "auth_2fa_verify": MessageLookupByLibrary.simpleMessage(
      "Kontrol edip devam edin",
    ),
    "auth_agree_personal_data": MessageLookupByLibrary.simpleMessage(
      "Yanlış verileri kabul ediyoruz...",
    ),
    "auth_brand_description_1": MessageLookupByLibrary.simpleMessage(
      "Önceki projedeki kullanıcı adı, kayıt ve şifre kurtarma bilgilerini bu müzik uygulamasına uyarladık.",
    ),
    "auth_brand_description_2": MessageLookupByLibrary.simpleMessage(
      "Oturumunuz güvenli bir depolama alanında bulunur ve halihazırda kullanmakta olduğunuz arka uçla doğrulanır.",
    ),
    "auth_brand_not_configured": MessageLookupByLibrary.simpleMessage(
      "Kimlik doğrulama arka ucuna bağlanmak için .env dosyasının yapılandırılması gerekir.",
    ),
    "auth_btn_login": MessageLookupByLibrary.simpleMessage("Giriş yapmak"),
    "auth_btn_register": MessageLookupByLibrary.simpleMessage("Kayıt olmak"),
    "auth_btn_send_email": MessageLookupByLibrary.simpleMessage("Posta gönder"),
    "auth_confirm_password": MessageLookupByLibrary.simpleMessage(
      "Şifreyi Onayla",
    ),
    "auth_error_invalid_credentials": MessageLookupByLibrary.simpleMessage(
      "Yanlış e-posta veya şifre.",
    ),
    "auth_error_invalid_email": MessageLookupByLibrary.simpleMessage(
      "Geçerli bir e-posta girin.",
    ),
    "auth_error_not_configured": MessageLookupByLibrary.simpleMessage(
      ".env dosyasında yapılandırılacak kimlik doğrulama arka ucu eksik.",
    ),
    "auth_error_not_verified": MessageLookupByLibrary.simpleMessage(
      "Hesabınız henüz doğrulanmadı.",
    ),
    "auth_error_unknown": MessageLookupByLibrary.simpleMessage(
      "Operasyonu tamamlamak mümkün olmadı.",
    ),
    "auth_first_name": MessageLookupByLibrary.simpleMessage("İlk adı"),
    "auth_forgot_password": MessageLookupByLibrary.simpleMessage(
      "Şifremi unuttum",
    ),
    "auth_forgot_password_subtitle": MessageLookupByLibrary.simpleMessage(
      "Talimatları hesap e-postanıza göndereceğiz.",
    ),
    "auth_hint_email": MessageLookupByLibrary.simpleMessage("isim@mail.com"),
    "auth_last_name": MessageLookupByLibrary.simpleMessage("Soy isim"),
    "auth_login_success": MessageLookupByLibrary.simpleMessage(
      "Başarıyla giriş yapıldı",
    ),
    "auth_recovery_email_error": MessageLookupByLibrary.simpleMessage(
      "E-postayı göndermek mümkün olmadı.",
    ),
    "auth_recovery_email_sent": MessageLookupByLibrary.simpleMessage(
      "E-posta gönderildi.",
    ),
    "auth_register_error": MessageLookupByLibrary.simpleMessage(
      "Hesap oluşturulamadı.",
    ),
    "auth_register_success": MessageLookupByLibrary.simpleMessage(
      "Hesap başarıyla oluşturuldu.",
    ),
    "auth_welcome_subtitle": MessageLookupByLibrary.simpleMessage(
      "Estrella Music\'e hoş geldiniz",
    ),
    "auth_welcome_title": MessageLookupByLibrary.simpleMessage(
      "Estrella Music\'e hoş geldiniz",
    ),
    "autoDownFavSong": MessageLookupByLibrary.simpleMessage(
      "Favori şarkıları otomatik indir",
    ),
    "autoDownFavSongDes": MessageLookupByLibrary.simpleMessage(
      "Favorilere eklendiğinde favori şarkıları otomatik olarak indir",
    ),
    "autoOpenPlayer": MessageLookupByLibrary.simpleMessage(
      "Oynatıcı ekranını otomatik olarak aç",
    ),
    "autoOpenPlayerDes": MessageLookupByLibrary.simpleMessage(
      "Çalmak için şarkı seçildiğinde oynatıcının otomatik olarak tam ekran açılmasını etkinleştir",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Geri dönmek"),
    "backFilesFound": MessageLookupByLibrary.simpleMessage(
      "veri tabanları bulundu",
    ),
    "backgroundPlay": MessageLookupByLibrary.simpleMessage(
      "Arka planda müzik çal",
    ),
    "backgroundPlayDes": MessageLookupByLibrary.simpleMessage(
      "Arka planda müzik çalmayı etkinleştirin/devre dışı bırakın (Uygulama arka planda çalışırken sistem tepsisinden uygulamaya erişilebilir)",
    ),
    "backup": MessageLookupByLibrary.simpleMessage("Yedekle"),
    "backupAppData": MessageLookupByLibrary.simpleMessage(
      "Uygulama verilerini yedekle",
    ),
    "backupInProgress": MessageLookupByLibrary.simpleMessage(
      "Yedekleme devam ediyor...",
    ),
    "backupMsg": MessageLookupByLibrary.simpleMessage(
      "Yedekleme başarıyla kaydedildi!",
    ),
    "backupSettingsAndPlaylists": MessageLookupByLibrary.simpleMessage(
      "Yedekleme Ayarları ve Çalma Listeleri",
    ),
    "backupSettingsAndPlaylistsDes": MessageLookupByLibrary.simpleMessage(
      "Tüm ayarları, çalma listelerini ve oturum açma verilerini bir yedekleme dosyasına kaydeder",
    ),
    "backup_auth_required": MessageLookupByLibrary.simpleMessage(
      "Aktif bir oturuma ihtiyacınız var...",
    ),
    "backup_btn_restart": MessageLookupByLibrary.simpleMessage(
      "Uygulamayı yeniden başlat",
    ),
    "backup_btn_upload": MessageLookupByLibrary.simpleMessage(
      "Yedeği şimdi yükle",
    ),
    "backup_confirm_question": MessageLookupByLibrary.simpleMessage(
      "Yedekleme yapmak istiyor musunuz?",
    ),
    "backup_delete_success": MessageLookupByLibrary.simpleMessage(
      "Yedekleme silindi.",
    ),
    "backup_no_backups": MessageLookupByLibrary.simpleMessage(
      "Henüz yedek yok...",
    ),
    "backup_restore_success": MessageLookupByLibrary.simpleMessage(
      "Yedekleme geri yüklendi. Uygulamayı yeniden başlatın.",
    ),
    "backup_select_folder_dialog": MessageLookupByLibrary.simpleMessage(
      "Yedekleme için klasörü seçin",
    ),
    "backup_selection_prompt": MessageLookupByLibrary.simpleMessage(
      "Hangi verilerin yedekleneceğini seçin",
    ),
    "backup_upload_success": MessageLookupByLibrary.simpleMessage(
      "Yedekleme doğru şekilde yüklendi.",
    ),
    "basedOnLast": MessageLookupByLibrary.simpleMessage(
      "Son etkileşime dayalı",
    ),
    "bitrate": MessageLookupByLibrary.simpleMessage("Bit Hızı"),
    "blacklistPipedPlaylist": MessageLookupByLibrary.simpleMessage(
      "Çalma listesi kara listesi",
    ),
    "blacklistPlstResetAlert": MessageLookupByLibrary.simpleMessage(
      "Sıfırlama başarılı!",
    ),
    "by": MessageLookupByLibrary.simpleMessage("Şu kişinin ürünü,"),
    "cacheHomeScreenData": MessageLookupByLibrary.simpleMessage(
      "Ana ekran içeriği verilerini önbelleğe al",
    ),
    "cacheHomeScreenDataDes": MessageLookupByLibrary.simpleMessage(
      "Ana ekran içeriği verilerini önbelleğe alma etkinleştirildiğinde ana ekran anında yüklenecektir",
    ),
    "cacheSongs": MessageLookupByLibrary.simpleMessage(
      "Şarkıları önbelleğe al",
    ),
    "cacheSongsDes": MessageLookupByLibrary.simpleMessage(
      "Çevrimdışı oynatma için çalınmakta olan şarkıları önbelleğe al, cihazınızda ek alan kaplayacaktır",
    ),
    "cachedOrOffline": MessageLookupByLibrary.simpleMessage(
      "Önbelleğe Alınmış/Çevrimdışı",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("İptal et"),
    "cancelTimer": MessageLookupByLibrary.simpleMessage(
      "Zamanlayıcıyı iptal et",
    ),
    "cancelTimerAlert": MessageLookupByLibrary.simpleMessage(
      "Uyku zamanlayıcısı iptal edildi",
    ),
    "channelPrerelease": MessageLookupByLibrary.simpleMessage(
      "Ön sürüm (Prerelease)",
    ),
    "channelPrereleaseDes": MessageLookupByLibrary.simpleMessage(
      "Resmi lansmandan önce en yeni özelliklere sahip test sürümleri",
    ),
    "channelRelease": MessageLookupByLibrary.simpleMessage("Kararlı (Sürüm)"),
    "channelReleaseDes": MessageLookupByLibrary.simpleMessage(
      "Genel halk için kararlı ve önerilen sürümler",
    ),
    "clearImgCache": MessageLookupByLibrary.simpleMessage(
      "Resim önbelleğini temizle",
    ),
    "clearImgCacheAlert": MessageLookupByLibrary.simpleMessage(
      "Resim önbelleği başarıyla temizlendi",
    ),
    "clearImgCacheDes": MessageLookupByLibrary.simpleMessage(
      "Önbelleğe alınan küçük resimleri/görselleri temizlemek için buraya tıklayın. (Önbelleğe alınan resim verilerini yenilemek istemiyorsanız tavsiye edilmez)",
    ),
    "close": MessageLookupByLibrary.simpleMessage("Kapalı"),
    "closeApp": MessageLookupByLibrary.simpleMessage("Uygulamayı Kapat"),
    "cloudLibraryFound": MessageLookupByLibrary.simpleMessage(
      "Bulut kitaplığı bulundu.",
    ),
    "cloudLibraryFoundDeviceWillDownload": MessageLookupByLibrary.simpleMessage(
      "Bir bulut kitaplığı bulundu. Bu cihaz, üzerine yazmadan indirecektir.",
    ),
    "cloudModeReadyOfflineCache": MessageLookupByLibrary.simpleMessage(
      "Bulut modu hazır. Bu cihaz çevrimdışı bir önbellek olarak çalışacak.",
    ),
    "cloud_b1": MessageLookupByLibrary.simpleMessage(
      "Joss Red hesabınızı kullanarak güvenli bir şekilde oturum açın.",
    ),
    "cloud_b2": MessageLookupByLibrary.simpleMessage(
      "Çalma listelerinize, favorilerinize ve geçmişinize herhangi bir cihazdan (Windows, Android vb.) anında erişin.",
    ),
    "cloud_b3": MessageLookupByLibrary.simpleMessage(
      "Akıllı Senkronizasyon: Çevrimdışı çalışın ve interneti kurtardığınızda değişiklikleri otomatik olarak yükleyin.",
    ),
    "cloud_btn": MessageLookupByLibrary.simpleMessage(
      "Bulut senkronizasyonunu etkinleştir",
    ),
    "cloud_subtitle": MessageLookupByLibrary.simpleMessage(
      "Joss Red ile gerçek zamanlı senkronizasyon",
    ),
    "cloud_title": MessageLookupByLibrary.simpleMessage(
      "Bulut Modu (Önerilen)",
    ),
    "collaborativePlaylistDescription": MessageLookupByLibrary.simpleMessage(
      "Ortak Çalma Listesi",
    ),
    "collaboratorsInstruction": MessageLookupByLibrary.simpleMessage(
      "Bu oynatma listesini görebilecek ve düzenleyebilecek arkadaşlarınızı seçin:",
    ),
    "collaboratorsUpdated": MessageLookupByLibrary.simpleMessage(
      "Ortak çalışanlar doğru şekilde güncellendi.",
    ),
    "communityplaylists": MessageLookupByLibrary.simpleMessage(
      "Topluluk Çalma Listeleri",
    ),
    "content": MessageLookupByLibrary.simpleMessage("İçerik"),
    "copyrightNotice": MessageLookupByLibrary.simpleMessage(
      "© 2026 JOSPROX. GPL Lisansı v3.0",
    ),
    "create": MessageLookupByLibrary.simpleMessage("Oluştur"),
    "createnAdd": MessageLookupByLibrary.simpleMessage("Oluştur ve ekle"),
    "customIns": MessageLookupByLibrary.simpleMessage("Özel Instance"),
    "customInsSelectMsg": MessageLookupByLibrary.simpleMessage(
      "Lütfen özel Instance\'ı seçin",
    ),
    "dailyDiscover": MessageLookupByLibrary.simpleMessage("Günlük keşif"),
    "dark": MessageLookupByLibrary.simpleMessage("Koyu"),
    "delete": MessageLookupByLibrary.simpleMessage("Sil"),
    "deleteDownloadData": MessageLookupByLibrary.simpleMessage(
      "İndirilenlerden kaldır",
    ),
    "deleteDownloadedDataAlert": MessageLookupByLibrary.simpleMessage(
      "İndirmelerden başarıyla kaldırıldı!",
    ),
    "developedBy": MessageLookupByLibrary.simpleMessage(
      "Joss Estrada (JOSPROX) Tarafından Geliştirildi ve Korundu",
    ),
    "disableTransitionAnimation": MessageLookupByLibrary.simpleMessage(
      "Geçiş animasyonunu devre dışı bırak",
    ),
    "disableTransitionAnimationDes": MessageLookupByLibrary.simpleMessage(
      "Sekme geçiş animasyonunu devre dışı bırakmak için bu seçeneği etkinleştirin",
    ),
    "disabled": MessageLookupByLibrary.simpleMessage("Devre dışı"),
    "discover": MessageLookupByLibrary.simpleMessage("Keşfet"),
    "dismiss": MessageLookupByLibrary.simpleMessage("Vazgeç"),
    "done": MessageLookupByLibrary.simpleMessage("Hazır"),
    "dontShowInfoAgain": MessageLookupByLibrary.simpleMessage(
      "Bunu artık gösterme",
    ),
    "downFilesFound": MessageLookupByLibrary.simpleMessage(
      "indirilen dosyalar bulundu",
    ),
    "download": MessageLookupByLibrary.simpleMessage("İndir"),
    "downloadAlbumSongs": MessageLookupByLibrary.simpleMessage(
      "Albümdeki şarkıları indirin",
    ),
    "downloadError2": MessageLookupByLibrary.simpleMessage(
      "Sunucu kısıtlaması nedeniyle istenen şarkı indirilemiyor. Tekrar deneyiniz",
    ),
    "downloadError3": MessageLookupByLibrary.simpleMessage(
      "Ağ/akış hatası nedeniyle indirme başarısız oldu! Lütfen tekrar deneyin",
    ),
    "downloadLocation": MessageLookupByLibrary.simpleMessage("İndirme Konumu"),
    "downloadNotificationChannelDescription":
        MessageLookupByLibrary.simpleMessage(
          "Müzik indirmelerinizi arka planda aktif tutar.",
        ),
    "downloadNotificationChannelName": MessageLookupByLibrary.simpleMessage(
      "müzik indirmeleri",
    ),
    "downloadNotificationPreparing": MessageLookupByLibrary.simpleMessage(
      "İndirmeleriniz hazırlanıyor…",
    ),
    "downloadNotificationSong": m0,
    "downloadNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "Müzik indiriliyor",
    ),
    "downloadPlaylist": MessageLookupByLibrary.simpleMessage(
      "Çalma listesini indir",
    ),
    "downloadingFormat": MessageLookupByLibrary.simpleMessage(
      "İndirilen dosyanın formatı",
    ),
    "downloadingFormatDes": MessageLookupByLibrary.simpleMessage(
      "İndirilen dosya biçimini seçin. \"Opus\" en iyi kaliteyi sağlar",
    ),
    "downloads": MessageLookupByLibrary.simpleMessage("İndirilenler"),
    "duration": MessageLookupByLibrary.simpleMessage("Süre"),
    "dynamic": MessageLookupByLibrary.simpleMessage("Albüm kapağına göre"),
    "email": MessageLookupByLibrary.simpleMessage("E-posta"),
    "emptyPlaylist": MessageLookupByLibrary.simpleMessage(
      "Bu çalma listesi boş!",
    ),
    "enableBottomNav": MessageLookupByLibrary.simpleMessage(
      "Alt gezinme çubuğu",
    ),
    "enableBottomNavDes": MessageLookupByLibrary.simpleMessage(
      "Alt gezinme çubuğuna geç",
    ),
    "enableSlidableAction": MessageLookupByLibrary.simpleMessage(
      "Kaydırma eylemlerini aç",
    ),
    "enableSlidableActionDes": MessageLookupByLibrary.simpleMessage(
      "Şarkı döşemesinde kaydırılabilir eylemleri etkinleştir",
    ),
    "enabled": MessageLookupByLibrary.simpleMessage("Devrede"),
    "endOfThisSong": MessageLookupByLibrary.simpleMessage(
      "Bu şarkının sonunda",
    ),
    "enqueueAlbumSongs": MessageLookupByLibrary.simpleMessage(
      "Albüm şarkılarını sıraya ekleyin",
    ),
    "enqueueAll": MessageLookupByLibrary.simpleMessage("Tümünü kuyruğa al"),
    "enqueueSong": MessageLookupByLibrary.simpleMessage("Sıraya koy"),
    "enqueueSongs": MessageLookupByLibrary.simpleMessage(
      "Şarkıları sıraya ekleyin",
    ),
    "episodes": MessageLookupByLibrary.simpleMessage("Bölümler"),
    "equalizer": MessageLookupByLibrary.simpleMessage("Ekolayzır"),
    "equalizerDes": MessageLookupByLibrary.simpleMessage(
      "Sistem ekolayzırını aç",
    ),
    "errorOccuredAlert": MessageLookupByLibrary.simpleMessage(
      "Bir hata oluştu!",
    ),
    "errorOccurred": MessageLookupByLibrary.simpleMessage("Bir hata oluştu"),
    "errorPlayingTrack": MessageLookupByLibrary.simpleMessage("Oynarken hata:"),
    "export": MessageLookupByLibrary.simpleMessage("Dışarı aktar"),
    "exportDowloadedFiles": MessageLookupByLibrary.simpleMessage(
      "İndirilen dosyaları dışa aktar",
    ),
    "exportDowloadedFilesDes": MessageLookupByLibrary.simpleMessage(
      "İndirilen dosyayı uygulama dizininden harici dizine aktarmak için buraya tıklayın",
    ),
    "exportError": MessageLookupByLibrary.simpleMessage(
      "Çalma listesini dışa aktarırken hata",
    ),
    "exportErrorFormat": MessageLookupByLibrary.simpleMessage(
      "Çalma listesini biçimlendirirken hata oluştu",
    ),
    "exportErrorPermission": MessageLookupByLibrary.simpleMessage(
      "Çalma listesi dışarı aktarılırken izin reddedildi",
    ),
    "exportErrorStorage": MessageLookupByLibrary.simpleMessage(
      "Yeterli depolama alanı yok",
    ),
    "exportMsg": MessageLookupByLibrary.simpleMessage(
      "Dosyalar başarıyla dışa aktarıldı",
    ),
    "exportPlaylist": MessageLookupByLibrary.simpleMessage(
      "Çalma Listesini Dışa Aktar",
    ),
    "exportPlaylistCsv": MessageLookupByLibrary.simpleMessage(
      "Çalma Listesini CSV olarak Dışa Aktar",
    ),
    "exportPlaylistCsvSubtitle": MessageLookupByLibrary.simpleMessage(
      "Buraya aktarılamaz",
    ),
    "exportPlaylistJson": MessageLookupByLibrary.simpleMessage(
      "Çalma listesini JSON olarak dışa aktar",
    ),
    "exportPlaylistJsonSubtitle": MessageLookupByLibrary.simpleMessage(
      "Bu format içe aktarılabilir",
    ),
    "exportToOnlineMusic": MessageLookupByLibrary.simpleMessage(
      "Online Music\'e aktar",
    ),
    "exportToOnlineMusicSubtitle": MessageLookupByLibrary.simpleMessage(
      "Çalma listenizdeki 50 şarkıdan kısa olanları mevcut kuyruğa ekleyecek, MusicService\'te açtıktan sonra çalma listesine eklemeyi/kaydetmeyi unutmayın",
    ),
    "exportedFileLocation": MessageLookupByLibrary.simpleMessage(
      "İndirilen dosya dışa aktarma konumu",
    ),
    "exporting": MessageLookupByLibrary.simpleMessage("Dışa aktarılıyor..."),
    "exportingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Çalma listesi dışarı aktarılıyor...",
    ),
    "favorites": MessageLookupByLibrary.simpleMessage("Favoriler"),
    "featuredplaylists": MessageLookupByLibrary.simpleMessage(
      "Öne Çıkan Listeler",
    ),
    "fileNotFound": MessageLookupByLibrary.simpleMessage("Dosya bulunamadı"),
    "follow": MessageLookupByLibrary.simpleMessage("Devam etmek"),
    "followedArtists": MessageLookupByLibrary.simpleMessage("takip edildi"),
    "following": MessageLookupByLibrary.simpleMessage("Takip etme"),
    "for1": MessageLookupByLibrary.simpleMessage("şunun için"),
    "forgottenFavorites": MessageLookupByLibrary.simpleMessage(
      "unutulmuş favoriler",
    ),
    "friendFallback": MessageLookupByLibrary.simpleMessage("Arkadaş"),
    "friendRequestAccepted": MessageLookupByLibrary.simpleMessage(
      "Arkadaşlık isteği kabul edildi",
    ),
    "friendRequestSent": MessageLookupByLibrary.simpleMessage(
      "Arkadaşlık isteği gönderildi",
    ),
    "friends": MessageLookupByLibrary.simpleMessage("Arkadaşlar"),
    "friendsLoginRequired": MessageLookupByLibrary.simpleMessage(
      "Arkadaş bulmak için oturum açın.",
    ),
    "friendshipRemoved": MessageLookupByLibrary.simpleMessage(
      "Arkadaşlık kaldırıldı",
    ),
    "genericAlbum": MessageLookupByLibrary.simpleMessage("Albüm"),
    "genericError": MessageLookupByLibrary.simpleMessage("Hata"),
    "genre_electronic": MessageLookupByLibrary.simpleMessage("Elektronik"),
    "genre_hiphop": MessageLookupByLibrary.simpleMessage("hip hop"),
    "genre_jazz": MessageLookupByLibrary.simpleMessage("Caz"),
    "genre_latin": MessageLookupByLibrary.simpleMessage("Latince"),
    "genre_pop": MessageLookupByLibrary.simpleMessage("Pop"),
    "genre_rock": MessageLookupByLibrary.simpleMessage("Kaynak"),
    "gesture": MessageLookupByLibrary.simpleMessage("Jest"),
    "github": MessageLookupByLibrary.simpleMessage("GitHub"),
    "githubDes": MessageLookupByLibrary.simpleMessage(
      "Kaynak kodunu GitHub\'da incele\nBu projeyi sevdiysen, ⭐lamayı ihmal etme",
    ),
    "goToAlbum": MessageLookupByLibrary.simpleMessage("Albüme git"),
    "goToDownloadPage": MessageLookupByLibrary.simpleMessage(
      "Buradan indirme sayfasına gidin",
    ),
    "helloWorld": MessageLookupByLibrary.simpleMessage("Merhaba dünya"),
    "high": MessageLookupByLibrary.simpleMessage("Yüksek"),
    "hintApiUrl": MessageLookupByLibrary.simpleMessage(
      "API URL\'i Piped instance\'ına ver",
    ),
    "home": MessageLookupByLibrary.simpleMessage("Ana sayfa"),
    "homeContentCount": MessageLookupByLibrary.simpleMessage(
      "Ana sayfadaki içerik sayısı",
    ),
    "homeContentCountDes": MessageLookupByLibrary.simpleMessage(
      "Ana sayfadaki içerik sayısını seçin (yaklaşık olarak). Daha az içerik daha hızlı yükleme sağlar",
    ),
    "id": MessageLookupByLibrary.simpleMessage("Kimlik"),
    "identifySongMetadata": MessageLookupByLibrary.simpleMessage("Metadata"),
    "ignoreBatOpt": MessageLookupByLibrary.simpleMessage(
      "Pil iyileştirmesine aldırma",
    ),
    "ignoreBatOptDes": MessageLookupByLibrary.simpleMessage(
      "Şayet bildirim sorunuyla karşılaşırsan veya çalma sistem tarafından durdurulursa bu tercihi lütfen işaretle",
    ),
    "importError": MessageLookupByLibrary.simpleMessage(
      "Çalma listesini içeri aktarırken hata",
    ),
    "importErrorDatabase": MessageLookupByLibrary.simpleMessage(
      "Veritabanına kaydedilirken hata oluştu",
    ),
    "importErrorFileAccess": MessageLookupByLibrary.simpleMessage(
      "Seçilen dosyaya erişilemedi",
    ),
    "importErrorFormat": MessageLookupByLibrary.simpleMessage(
      "Geçersiz dosya biçimi",
    ),
    "importLargeFileNote": MessageLookupByLibrary.simpleMessage(
      "Not: Büyük çalma listelerinin içe aktarılması daha uzun sürebilir",
    ),
    "importPlaylist": MessageLookupByLibrary.simpleMessage(
      "Çalma Listesini İçe Aktar",
    ),
    "importPlaylistDesc": MessageLookupByLibrary.simpleMessage(
      "Daha önce dışa aktarılmış bir çalma listesi JSON dosyasını seçin",
    ),
    "imported": MessageLookupByLibrary.simpleMessage("İthal"),
    "importedFromJossMusic": MessageLookupByLibrary.simpleMessage(
      "Joss Music Kotlin\'den içe aktarıldı",
    ),
    "importedPlaylist": MessageLookupByLibrary.simpleMessage(
      "İçe aktarılan oynatma listesi",
    ),
    "importingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Çalma listesi içeri aktarılıyor...",
    ),
    "in_app_storage": MessageLookupByLibrary.simpleMessage(
      "Dahili depolama dizini",
    ),
    "includeDownloadedFiles": MessageLookupByLibrary.simpleMessage(
      "İndirilen şarkı dosyalarını dahil et",
    ),
    "infoNotAvailable": MessageLookupByLibrary.simpleMessage(
      "Bilgi mevcut değil",
    ),
    "invalidPlaylistFile": MessageLookupByLibrary.simpleMessage(
      "Geçersiz çalma listesi dosya yapısı",
    ),
    "invalidServerResponse": MessageLookupByLibrary.simpleMessage(
      "Geçersiz sunucu yanıtı.",
    ),
    "invalidSessionToken": MessageLookupByLibrary.simpleMessage(
      "Oturum geçerli bir belirteç içermiyor.",
    ),
    "items": MessageLookupByLibrary.simpleMessage("Öğeler"),
    "keepListening": MessageLookupByLibrary.simpleMessage("dinlemeye devam et"),
    "keepScreenOnWhilePlaying": MessageLookupByLibrary.simpleMessage(
      "Müzik çalarken ekranı açık tut",
    ),
    "keepScreenOnWhilePlayingDes": MessageLookupByLibrary.simpleMessage(
      "Etkinleştirildiğinde, müzik çalarken cihazın ekranı açık kalır",
    ),
    "language": MessageLookupByLibrary.simpleMessage("Dil seçimi"),
    "languageDes": MessageLookupByLibrary.simpleMessage("Uygulama dilini seç"),
    "latestRelease": MessageLookupByLibrary.simpleMessage("En son sürüm"),
    "latestVersion": MessageLookupByLibrary.simpleMessage(
      "Mevcut En Son Sürüm",
    ),
    "letsStrart": MessageLookupByLibrary.simpleMessage("Başlayalım..."),
    "libAlbums": MessageLookupByLibrary.simpleMessage("Kitaplık Albümleri"),
    "libArtists": MessageLookupByLibrary.simpleMessage("Kitaplık Sanatçıları"),
    "libPlaylists": MessageLookupByLibrary.simpleMessage(
      "Kitaplık Çalma Listeleri",
    ),
    "libSongs": MessageLookupByLibrary.simpleMessage("Kitaplık Şarkıları"),
    "library": MessageLookupByLibrary.simpleMessage("Kitaplık"),
    "libraryPlaylistDescription": MessageLookupByLibrary.simpleMessage(
      "Kütüphane Çalma Listesi",
    ),
    "light": MessageLookupByLibrary.simpleMessage("Aydınlık"),
    "link": MessageLookupByLibrary.simpleMessage("Bağla"),
    "linkAlert": MessageLookupByLibrary.simpleMessage("Başarı ile bağlandı!"),
    "linkCopied": MessageLookupByLibrary.simpleMessage(
      "Bağlantı panoya kopyalandı",
    ),
    "linkPipedDes": MessageLookupByLibrary.simpleMessage(
      "Çalma listeleri için piped\'a bağla",
    ),
    "listenNow": MessageLookupByLibrary.simpleMessage("Şimdi dinle"),
    "listeningToEnvironment": MessageLookupByLibrary.simpleMessage(
      "Çevreyi dinlemek...",
    ),
    "loadInfoUpdate": MessageLookupByLibrary.simpleMessage(
      "Güncelleme bilgileri yüklenemedi",
    ),
    "local": MessageLookupByLibrary.simpleMessage("Yerel"),
    "local_b1": MessageLookupByLibrary.simpleMessage(
      "Giriş yapmanıza gerek kalmadan çalışır.",
    ),
    "local_b2": MessageLookupByLibrary.simpleMessage(
      "Kitaplığınızın tamamı kesinlikle bu bilgisayarda kalır.",
    ),
    "local_b3": MessageLookupByLibrary.simpleMessage(
      "Not: Manuel bulut yedeklemesi yoktur. Cihazınızı kaybederseniz veya uygulamayı kaldırırsanız verileriniz kurtarılamaz.",
    ),
    "local_btn": MessageLookupByLibrary.simpleMessage(
      "Yalnızca bu cihazda kullanın",
    ),
    "local_subtitle": MessageLookupByLibrary.simpleMessage(
      "Cihazınızda mutlak gizlilik",
    ),
    "local_title": MessageLookupByLibrary.simpleMessage("Yerel Mod"),
    "loudnessDb": MessageLookupByLibrary.simpleMessage("Ses Yüksekliği (Db)"),
    "loudnessNormalization": MessageLookupByLibrary.simpleMessage(
      "Ses yüksekliği normalizasyonu",
    ),
    "loudnessNormalizationDes": MessageLookupByLibrary.simpleMessage(
      "Tüm şarkılar için aynı ses yüksekliği seviyesini ayarlar (Deneysel) (Önceki sürümde (< v1.10.0) indirilen şarkılarda çalışmaz)",
    ),
    "low": MessageLookupByLibrary.simpleMessage("Düşük"),
    "lyrics": MessageLookupByLibrary.simpleMessage("Mektuplar"),
    "lyricsNotAvailable": MessageLookupByLibrary.simpleMessage(
      "Şarkı sözleri mevcut değil!",
    ),
    "manageCollaborators": MessageLookupByLibrary.simpleMessage(
      "Ortak çalışanları (arkadaşlar) yönetin",
    ),
    "metadataApplySuccess": MessageLookupByLibrary.simpleMessage(
      "Metadata yerel dosyada gömüldü.",
    ),
    "metadataNoResults": MessageLookupByLibrary.simpleMessage(
      "Hiçbir maç bulunamadı. Farklı bir arama deneyin.",
    ),
    "metadataOperationFailed": MessageLookupByLibrary.simpleMessage(
      "Metadata operasyonu başarısız oldu.",
    ),
    "metadataOverwriteWarning": MessageLookupByLibrary.simpleMessage(
      "Bu, gömülü başlığı, sanatçı, albümünü yazacak ve maçın sağlamadığı herhangi bir alanı korurken kapsayacak.",
    ),
    "metadataSearchDescription": MessageLookupByLibrary.simpleMessage(
      "Adına, sanatçıya, albüme sahip olmak için doğru maçı seçin.",
    ),
    "metadataSearchHint": MessageLookupByLibrary.simpleMessage(
      "Song or artist name",
    ),
    "metadataSearchTitle": MessageLookupByLibrary.simpleMessage(
      "Şarkıyı tanımlamak",
    ),
    "micInstruction": MessageLookupByLibrary.simpleMessage(
      "Müziğin mikrofonunuzun yakınında yeterince yüksek sesle çalındığından emin olun.",
    ),
    "migratedAlbum": MessageLookupByLibrary.simpleMessage("Taşınan albüm"),
    "migratedLibrary": MessageLookupByLibrary.simpleMessage("Taşınan kitaplık"),
    "migratedPlaylist": MessageLookupByLibrary.simpleMessage(
      "Taşınan Oynatma Listesi",
    ),
    "migrationAlreadyRunning": MessageLookupByLibrary.simpleMessage(
      "Halihazırda devam eden bir taşıma işlemi var.",
    ),
    "migrationAnalyzingLocal": MessageLookupByLibrary.simpleMessage(
      "Yerel kütüphane analiz ediliyor...",
    ),
    "migrationCheckingCloud": MessageLookupByLibrary.simpleMessage(
      "EMusic Cloud\'un zaten bir kitaplığı olup olmadığı kontrol ediliyor...",
    ),
    "migrationCompleted": MessageLookupByLibrary.simpleMessage(
      "Taşıma tamamlandı.",
    ),
    "migrationCreatingBackup": MessageLookupByLibrary.simpleMessage(
      "Buluta bağlanmadan önce yerel bir yedekleme oluşturuluyor...",
    ),
    "migrationFailedLocalPreserved": MessageLookupByLibrary.simpleMessage(
      "Taşıma başarısız oldu. Yerel verileriniz değiştirilmedi.",
    ),
    "migrationLoginRequired": MessageLookupByLibrary.simpleMessage(
      "Geçiş yapmadan önce Joss Red\'de oturum açın.",
    ),
    "migrationPreparingCloud": MessageLookupByLibrary.simpleMessage(
      "EMusic Cloud\'da geçiş hazırlanıyor...",
    ),
    "migrationStartFailed": MessageLookupByLibrary.simpleMessage(
      "EMusic Cloud geçişi başlatamadı.",
    ),
    "migrationUploadIncomplete": MessageLookupByLibrary.simpleMessage(
      "Tüm veriler yüklenemedi. Yerel desteğinizi sürdürüyoruz.",
    ),
    "migrationUploadingData": MessageLookupByLibrary.simpleMessage(
      "Çalma listeleri, favoriler ve geçmiş yükleniyor...",
    ),
    "migrationValidationFailed": MessageLookupByLibrary.simpleMessage(
      "EMusic Cloud geçişi doğrulayamadı.",
    ),
    "migrationVerifyingIntegrity": MessageLookupByLibrary.simpleMessage(
      "EMusic Cloud\'da bütünlük doğrulanıyor...",
    ),
    "migration_btn_select": MessageLookupByLibrary.simpleMessage(
      "Dosyayı seçin ve içe aktarın",
    ),
    "migration_select_file_dialog": MessageLookupByLibrary.simpleMessage(
      "Song.db veya yedek bir .backup seçin",
    ),
    "migration_success": MessageLookupByLibrary.simpleMessage(
      "Taşıma başarıyla tamamlandı.",
    ),
    "migration_summary_albums": m1,
    "migration_summary_artists": m2,
    "migration_summary_favorites": m3,
    "migration_summary_playlists": m4,
    "migration_summary_songs": m5,
    "migration_summary_start": m6,
    "minutes": MessageLookupByLibrary.simpleMessage("dakika"),
    "misc": MessageLookupByLibrary.simpleMessage("Diğer"),
    "mostListenedSong": MessageLookupByLibrary.simpleMessage(
      "En çok dinlenen şarkı",
    ),
    "musicAndPlayback": MessageLookupByLibrary.simpleMessage("Müzik & Oynatma"),
    "musicRecognition": MessageLookupByLibrary.simpleMessage("Müzik Tanıma"),
    "networkError": MessageLookupByLibrary.simpleMessage(
      "Ağ hatası! Ağ bağlantınızı kontrol edin.",
    ),
    "networkError1": MessageLookupByLibrary.simpleMessage("Oops ağ hatası!"),
    "newVersionAvailable": MessageLookupByLibrary.simpleMessage(
      "Yeni sürüm mevcut!",
    ),
    "news_btn_app": MessageLookupByLibrary.simpleMessage(
      "Joss Red Uygulaması (Play Store)",
    ),
    "news_btn_dismiss": MessageLookupByLibrary.simpleMessage("Anlaşıldı"),
    "news_btn_web": MessageLookupByLibrary.simpleMessage("Joss Kırmızı Ağı"),
    "news_card_subtitle": MessageLookupByLibrary.simpleMessage(
      "Joss Red ile %100 senkronizasyon, arkadaşlarla çalma listeleri ve çok daha fazlası. Yenilikleri görmek için dokunun.",
    ),
    "news_card_title": MessageLookupByLibrary.simpleMessage(
      "Estrella Müzik gelişti!",
    ),
    "news_dialog_friends_desc": MessageLookupByLibrary.simpleMessage(
      "Arkadaş eklemek, istekleri kabul etmek veya güvenlik profilinizi yönetmek için lütfen Joss Red\'i resmi platformlarında kullanın:",
    ),
    "news_dialog_section_friends": MessageLookupByLibrary.simpleMessage(
      "Arkadaşlar ve Hesap Yönetimi:",
    ),
    "news_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Estrella Müzik Haberleri",
    ),
    "news_item_collab_desc": MessageLookupByLibrary.simpleMessage(
      "Arkadaşlarınızla çalma listeleri oluşturun! Bir çalma listesi oluştururken İşbirliği onay kutusunu seçin ve birlikte düzenleyeceğiniz arkadaşlarınızı seçin.",
    ),
    "news_item_collab_title": MessageLookupByLibrary.simpleMessage(
      "Ortak Çalma Listeleri",
    ),
    "news_item_sync_desc": MessageLookupByLibrary.simpleMessage(
      "Çalma listeleriniz ve favorileriniz artık ana Joss Red hesabınızla otomatik olarak buluta kaydediliyor ve senkronize ediliyor.",
    ),
    "news_item_sync_title": MessageLookupByLibrary.simpleMessage(
      "Joss Red ile Tam Entegrasyon",
    ),
    "news_item_trans_desc": MessageLookupByLibrary.simpleMessage(
      "Artık manuel senkronizasyon düğmelerine tıklamanıza gerek yok; Yeni motor, viteslerin otomatik olarak yukarı ve aşağı kaydırılmasından sorumludur.",
    ),
    "news_item_trans_title": MessageLookupByLibrary.simpleMessage(
      "Şeffaf Senkronizasyon",
    ),
    "no": MessageLookupByLibrary.simpleMessage("Hayır"),
    "noBookmarks": MessageLookupByLibrary.simpleMessage("Yer işaretleri yok!"),
    "noJossRedFriends": MessageLookupByLibrary.simpleMessage(
      "Joss Red\'de eklenmiş arkadaşın yok.",
    ),
    "noLibPlaylist": MessageLookupByLibrary.simpleMessage(
      "Kitaplıkta hiç çalma listesi yok!",
    ),
    "noMatchInstruction": MessageLookupByLibrary.simpleMessage(
      "Kaydedilen ses dosyasında herhangi bir şarkı bulunamadı",
    ),
    "noMatchesFound": MessageLookupByLibrary.simpleMessage("Eşleşme Yok"),
    "noOfflineSong": MessageLookupByLibrary.simpleMessage(
      "Çevrimdışı şarkı yok!",
    ),
    "noSongsInCollection": MessageLookupByLibrary.simpleMessage(
      "Bu koleksiyonda şarkı yok",
    ),
    "nomatch": MessageLookupByLibrary.simpleMessage("Şunun için eşleşme yok,"),
    "notAuthenticated": MessageLookupByLibrary.simpleMessage(
      "Kimliği doğrulanmadı",
    ),
    "notaSongVideo": MessageLookupByLibrary.simpleMessage(
      "Bu bir Şarkı/Müzik videosu değil!",
    ),
    "notaValidLink": MessageLookupByLibrary.simpleMessage("Link geçersiz!"),
    "openIn": MessageLookupByLibrary.simpleMessage("Uygulamada aç"),
    "operationFailed": MessageLookupByLibrary.simpleMessage(
      "İşlem başarısız oldu",
    ),
    "password": MessageLookupByLibrary.simpleMessage("Parola"),
    "password_text": MessageLookupByLibrary.simpleMessage("Şifre"),
    "permissionDenied": MessageLookupByLibrary.simpleMessage("İzin reddedildi"),
    "permissionsAllow": MessageLookupByLibrary.simpleMessage("İzin vermek"),
    "permissionsConsentDescription": MessageLookupByLibrary.simpleMessage(
      "Estrella Music, müziğinizi yönetmek ve tüm oynatma özelliklerini sunmak için bu izinlere ihtiyaç duyar.",
    ),
    "permissionsConsentTitle": MessageLookupByLibrary.simpleMessage(
      "Başlamak için izinler",
    ),
    "permissionsContinueButton": MessageLookupByLibrary.simpleMessage(
      "Gerekli izinleri verin",
    ),
    "permissionsMicrophoneDescription": MessageLookupByLibrary.simpleMessage(
      "Yalnızca etrafınızda çalan bir şarkıyı tanımlamayı seçtiğinizde kullanılır.",
    ),
    "permissionsMicrophoneTitle": MessageLookupByLibrary.simpleMessage(
      "Mikrofon",
    ),
    "permissionsNotificationsDescription": MessageLookupByLibrary.simpleMessage(
      "Oynatma kontrollerini, indirme ilerlemesini ve önemli uygulama bildirimlerini gösterir.",
    ),
    "permissionsNotificationsTitle": MessageLookupByLibrary.simpleMessage(
      "Bildirimler",
    ),
    "permissionsOpenSettings": MessageLookupByLibrary.simpleMessage("Ayarlar"),
    "permissionsRequiredNotice": MessageLookupByLibrary.simpleMessage(
      "Devam etmek için üç iznin de alınması gerekiyor. Bunları daha sonra sistem ayarlarından değiştirebilirsiniz.",
    ),
    "permissionsStorageDescription": MessageLookupByLibrary.simpleMessage(
      "Müzik çalmanıza, indirilenleri kaydetmenize, çalma listelerini dışa aktarmanıza ve güncellemeler hazırlamanıza olanak tanır.",
    ),
    "permissionsStorageTitle": MessageLookupByLibrary.simpleMessage(
      "Müzik ve depolama",
    ),
    "personalisation": MessageLookupByLibrary.simpleMessage("Kişiselleştirme"),
    "pipedPlaylistDescription": MessageLookupByLibrary.simpleMessage(
      "Borulu Çalma Listesi",
    ),
    "pipedplstSyncAlert": MessageLookupByLibrary.simpleMessage(
      "Piped oynatma listesi senkronize edildi!",
    ),
    "plain": MessageLookupByLibrary.simpleMessage("Normal"),
    "play": MessageLookupByLibrary.simpleMessage("Oyna"),
    "playNext": MessageLookupByLibrary.simpleMessage("Bundan sonra çal"),
    "playNow": MessageLookupByLibrary.simpleMessage("Şimdi Oyna"),
    "playbackSpeed": MessageLookupByLibrary.simpleMessage("Oynatma hızı"),
    "playerUi": MessageLookupByLibrary.simpleMessage("Oynatıcı arayüzü"),
    "playerUiDes": MessageLookupByLibrary.simpleMessage(
      "Oynatıcı arayüzünü seç",
    ),
    "playingRecognizedTrack": MessageLookupByLibrary.simpleMessage(
      "Oynanıyor:",
    ),
    "playingfromAlbum": MessageLookupByLibrary.simpleMessage(
      "ALBÜMDEN ÇALINIYOR",
    ),
    "playingfromArtist": MessageLookupByLibrary.simpleMessage(
      "SANATÇILARDAN ÇALINIYOR",
    ),
    "playingfromPlaylist": MessageLookupByLibrary.simpleMessage(
      "OYNATMA LİSTESİNDEN ÇALINIYOR",
    ),
    "playingfromSelection": MessageLookupByLibrary.simpleMessage(
      "SEÇKİLERDEN ÇALINIYOR",
    ),
    "playlist": MessageLookupByLibrary.simpleMessage("Çalma listesi"),
    "playlistBlacklistAlert": MessageLookupByLibrary.simpleMessage(
      "Çalma listesi kara listeye alındı!",
    ),
    "playlistBookmarkAddAlert": MessageLookupByLibrary.simpleMessage(
      "Çalma listesi kitaplığa eklendi!",
    ),
    "playlistBookmarkRemoveAlert": MessageLookupByLibrary.simpleMessage(
      "Çalma listesi kitaplıktan kaldırıldı!",
    ),
    "playlistCollaboratorsTitle": MessageLookupByLibrary.simpleMessage(
      "Oynatma listesine katkıda bulunanlar",
    ),
    "playlistCreatedAlert": MessageLookupByLibrary.simpleMessage(
      "Çalma listesi oluşturuldu!",
    ),
    "playlistCreatednsongAddedAlert": MessageLookupByLibrary.simpleMessage(
      "Çalma listesi oluşturuldu ve şarkı eklendi!",
    ),
    "playlistExportedMsg": MessageLookupByLibrary.simpleMessage(
      "Çalma listesi başarılı bir şekilde dışa aktarıldı",
    ),
    "playlistImportedMsg": MessageLookupByLibrary.simpleMessage(
      "Çalma listesi başarılı bir şekilde içeri aktarıldı",
    ),
    "playlistRemovedAlert": MessageLookupByLibrary.simpleMessage(
      "Çalma listesi silindi!",
    ),
    "playlistRenameAlert": MessageLookupByLibrary.simpleMessage(
      "Ad başarı ile değiştirildi!",
    ),
    "playlists": MessageLookupByLibrary.simpleMessage("Çalma Listeleri"),
    "playnextMsg": MessageLookupByLibrary.simpleMessage("Sırada"),
    "podcasts": MessageLookupByLibrary.simpleMessage("Podcast\'ler"),
    "popularTracks": MessageLookupByLibrary.simpleMessage("Popüler parçalar"),
    "processFiles": MessageLookupByLibrary.simpleMessage(
      "Dosyalar işleniyor...",
    ),
    "processingAudio": MessageLookupByLibrary.simpleMessage("Ses işleniyor..."),
    "profiles": MessageLookupByLibrary.simpleMessage("Profiller"),
    "queueLoop": MessageLookupByLibrary.simpleMessage("Sıra döngüsü"),
    "queueLoopNotDisMsg1": MessageLookupByLibrary.simpleMessage(
      "Sıra döngüsü, karma modu devrede iken devre dışı bırakılamıyor.",
    ),
    "queueLoopNotDisMsg2": MessageLookupByLibrary.simpleMessage(
      "Sırayı döndür, radyo modunda kullanılamıyor.",
    ),
    "queueShufflingDeniedMsg": MessageLookupByLibrary.simpleMessage(
      "Karıştırma modu etkinleştirildiğinde kuyruk karıştırılamaz",
    ),
    "queuerearrangingDeniedMsg": MessageLookupByLibrary.simpleMessage(
      "Karışık oynatma aktifken kuyruktaki şarkılar düzenlenemez",
    ),
    "quickPics": MessageLookupByLibrary.simpleMessage("Hızlı seçim"),
    "quickpicks": MessageLookupByLibrary.simpleMessage("Hızlı Seçimler"),
    "radioNotAvailable": MessageLookupByLibrary.simpleMessage(
      "Bu sanatçı için radyo mevcut değil!",
    ),
    "randomRadio": MessageLookupByLibrary.simpleMessage("Rastgele Radyo"),
    "randomSelection": MessageLookupByLibrary.simpleMessage("Rastgele Seçim"),
    "reArrangePlaylist": MessageLookupByLibrary.simpleMessage(
      "Çalma listesini yeniden düzenle",
    ),
    "reArrangeSongs": MessageLookupByLibrary.simpleMessage(
      "Şarkıları yeniden düzenle",
    ),
    "readMore": MessageLookupByLibrary.simpleMessage("Devamını oku"),
    "recentSearches": MessageLookupByLibrary.simpleMessage("Son aramalar"),
    "recentlyPlayed": MessageLookupByLibrary.simpleMessage("Son Çalınan"),
    "recommend_cloud": MessageLookupByLibrary.simpleMessage(
      "Spotify benzeri bir deneyim için Bulut Modunu etkinleştirmenizi öneririz: tüm cihazlarınız arasında gerçek zamanlı senkronizasyon ve hiçbir şey yapmanıza gerek kalmadan otomatik yedekleme.",
    ),
    "recommendedAlbums": MessageLookupByLibrary.simpleMessage("Tavsiye edilen"),
    "recommendedArtists": MessageLookupByLibrary.simpleMessage(
      "Tavsiye edilen",
    ),
    "removeFromCache": MessageLookupByLibrary.simpleMessage("Cache\'ten al"),
    "removeFromLib": MessageLookupByLibrary.simpleMessage(
      "Kitaplık şarkılarından kaldır",
    ),
    "removeFromLibrary": MessageLookupByLibrary.simpleMessage(
      "Kitaplıktan sil",
    ),
    "removeFromPlaylist": MessageLookupByLibrary.simpleMessage(
      "Çalma listesinden çıkar",
    ),
    "removeFromQueue": MessageLookupByLibrary.simpleMessage("Sıradan kaldır"),
    "removeMultiple": MessageLookupByLibrary.simpleMessage(
      "Birden fazla şarkıyı kaldır",
    ),
    "removePlaylist": MessageLookupByLibrary.simpleMessage(
      "Çalma Listesini Kaldır",
    ),
    "rename": MessageLookupByLibrary.simpleMessage("Yeniden adlandır"),
    "renamePlaylist": MessageLookupByLibrary.simpleMessage(
      "Çalma Listesini Yeniden Adlandır",
    ),
    "reproducedBy": MessageLookupByLibrary.simpleMessage(
      "Tarafından çoğaltılmıştır",
    ),
    "reset": MessageLookupByLibrary.simpleMessage("Sıfırla"),
    "resetToDefault": MessageLookupByLibrary.simpleMessage(
      "Varsayılan ayarları geri yükle",
    ),
    "resetToDefaultDes": MessageLookupByLibrary.simpleMessage(
      "Uygulama ayarlarını varsayılana sıfırla (Yeniden başlatma gerekir)",
    ),
    "resetToDefaultMsg": MessageLookupByLibrary.simpleMessage(
      "Ayarlar varsayılana sıfırlandı, lütfen uygulamayı yeniden başlatın",
    ),
    "resetblacklistedplaylist": MessageLookupByLibrary.simpleMessage(
      "Çalma listeleri için kara listeyi sıfırla",
    ),
    "resetblacklistedplaylistDes": MessageLookupByLibrary.simpleMessage(
      "Piped kara listesinin hepsini sıfırla",
    ),
    "restartApp": MessageLookupByLibrary.simpleMessage(
      "Uygulamayı yeniden başlat",
    ),
    "restore": MessageLookupByLibrary.simpleMessage("Geri Yükle"),
    "restoreAppData": MessageLookupByLibrary.simpleMessage(
      "Uygulama verilerini geri yükle",
    ),
    "restoreLastPlaybackSession": MessageLookupByLibrary.simpleMessage(
      "Son çalma oturumunu geri yükle",
    ),
    "restoreLastPlaybackSessionDes": MessageLookupByLibrary.simpleMessage(
      "Uygulama başlatıldığında son çalma oturumunu otomatik olarak geri yükle",
    ),
    "restoreMsg": MessageLookupByLibrary.simpleMessage(
      "Başarıyla geri yüklendi!\nDeğişiklikler yeniden başlatıldığında uygulanır",
    ),
    "restoreSettingsAndPlaylists": MessageLookupByLibrary.simpleMessage(
      "Ayarları ve Çalma Listelerini Geri Yükle",
    ),
    "restoreSettingsAndPlaylistsDes": MessageLookupByLibrary.simpleMessage(
      "Tüm ayarları, oturum açma verilerini ve çalma listelerini bir yedekleme dosyasından geri yükler. Mevcut tüm verilerin üzerine yazar",
    ),
    "restore_select_file_dialog": MessageLookupByLibrary.simpleMessage(
      "Yedekleme dosyasını seçin",
    ),
    "restoring": MessageLookupByLibrary.simpleMessage("Geri yükleniyor..."),
    "results": MessageLookupByLibrary.simpleMessage("Sonuç"),
    "retry": MessageLookupByLibrary.simpleMessage("Yeniden dene!"),
    "save": MessageLookupByLibrary.simpleMessage("Kale"),
    "savedAlbums": MessageLookupByLibrary.simpleMessage("Kaydedildi"),
    "scanning": MessageLookupByLibrary.simpleMessage("Taranıyor..."),
    "search": MessageLookupByLibrary.simpleMessage("Ara"),
    "searchDes": MessageLookupByLibrary.simpleMessage(
      "Şarkılar, Çalma Listesi, Albüm ya da Sanatçı",
    ),
    "searchInLibrary": MessageLookupByLibrary.simpleMessage("Kütüphanede Ara"),
    "searchRes": MessageLookupByLibrary.simpleMessage("Arama sonucu"),
    "search_recent_title": MessageLookupByLibrary.simpleMessage("Son aramalar"),
    "selectAll": MessageLookupByLibrary.simpleMessage("Tümünü Seç"),
    "selectAuthIns": MessageLookupByLibrary.simpleMessage(
      "Yetki Instance\'ını seç",
    ),
    "selectAuthInsMsg": MessageLookupByLibrary.simpleMessage(
      "Lütfen Yetki Instance\'ını seçin!",
    ),
    "selectFile": MessageLookupByLibrary.simpleMessage("Dosya Seç"),
    "selectSongs": MessageLookupByLibrary.simpleMessage("Şarkıları seçin"),
    "selectedFileNotFound": MessageLookupByLibrary.simpleMessage(
      "Seçilen dosya bulunamadı.",
    ),
    "sessionExpiredLoginAgain": MessageLookupByLibrary.simpleMessage(
      "Oturumunuzun süresi doldu. Tekrar oturum açın.",
    ),
    "setDiscoverContent": MessageLookupByLibrary.simpleMessage(
      "Keşfet içeriğini seç",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Ayarlar"),
    "settings_about_desc": MessageLookupByLibrary.simpleMessage(
      "Estrella Müzik Hakkında",
    ),
    "settings_about_sub": MessageLookupByLibrary.simpleMessage(
      "Sürüm, açık kaynak proje ve GitHub.",
    ),
    "settings_account_desc": MessageLookupByLibrary.simpleMessage(
      "Hesap ve Senkronizasyon",
    ),
    "settings_account_sub": MessageLookupByLibrary.simpleMessage(
      "Bulut modu, yedeklemeler, arkadaş listesi ve geçişler.",
    ),
    "settings_appearance_desc": MessageLookupByLibrary.simpleMessage(
      "Tema, dil ve arayüz animasyonları.",
    ),
    "settings_cloud_backup": MessageLookupByLibrary.simpleMessage(
      "Bulut yedekleme",
    ),
    "settings_cloud_backup_desc": MessageLookupByLibrary.simpleMessage(
      "Yükleyin, geri yükleyin ve yönetin...",
    ),
    "settings_cloud_backup_dialog_desc": MessageLookupByLibrary.simpleMessage(
      "Uygulamanın .hmb yedeğini sunucuya yükleyin ve gerekirse kaydedilen yedeklerden herhangi birini geri yükleyin.",
    ),
    "settings_content_desc": MessageLookupByLibrary.simpleMessage(
      "Filtreleri, Piped ve önbelleklerle entegrasyonu keşfedin.",
    ),
    "settings_downloads_desc": MessageLookupByLibrary.simpleMessage(
      "İndirmeler ve Depolama",
    ),
    "settings_downloads_sub": MessageLookupByLibrary.simpleMessage(
      "Ses formatları, klasörler ve otomatik indirmeler.",
    ),
    "settings_general_section": MessageLookupByLibrary.simpleMessage("Genel"),
    "settings_local_cloud_desc": MessageLookupByLibrary.simpleMessage(
      "Joss Red ile senkronizasyon durumunu seçin, taşıyın veya inceleyin.",
    ),
    "settings_local_cloud_title": MessageLookupByLibrary.simpleMessage(
      "Yerel Mod / EMusic Cloud",
    ),
    "settings_logout": MessageLookupByLibrary.simpleMessage("Oturumu kapat"),
    "settings_migration_desc": MessageLookupByLibrary.simpleMessage(
      "Çalma listelerini, şarkıları içe aktarın...",
    ),
    "settings_migration_title": MessageLookupByLibrary.simpleMessage(
      "Joss Music Kotlin\'den geçiş",
    ),
    "settings_my_friends": MessageLookupByLibrary.simpleMessage("arkadaşlarım"),
    "settings_my_friends_desc": MessageLookupByLibrary.simpleMessage(
      "Joss Red arkadaşlarınızı doğrudan yönetin.",
    ),
    "settings_playback_desc": MessageLookupByLibrary.simpleMessage(
      "Akış kalitesi, normalleştirme, sessizlikler ve pil.",
    ),
    "settings_refresh_visitor_desc": MessageLookupByLibrary.simpleMessage(
      "Keşfet içeriği yüklenmezse Online Müzik Kimliğinizi yeniden oluşturun.",
    ),
    "settings_refresh_visitor_title": MessageLookupByLibrary.simpleMessage(
      "Kimliği Yenile (Ziyaretçi Kimliği)",
    ),
    "settings_visitor_error": MessageLookupByLibrary.simpleMessage("Hata"),
    "settings_visitor_error_desc": MessageLookupByLibrary.simpleMessage(
      "Yeni bir tanımlayıcı oluşturulamadı. Lütfen daha sonra tekrar deneyin.",
    ),
    "settings_visitor_exception": m7,
    "settings_visitor_updated": MessageLookupByLibrary.simpleMessage(
      "Güncellenmiş tanımlayıcı",
    ),
    "settings_visitor_updated_desc": MessageLookupByLibrary.simpleMessage(
      "Yeni bir Ziyaretçi Kimliği başarıyla oluşturuldu.",
    ),
    "shareAlbum": MessageLookupByLibrary.simpleMessage("Albümü paylaş"),
    "sharePlaylist": MessageLookupByLibrary.simpleMessage(
      "Çalma listesini paylaş",
    ),
    "shareSong": MessageLookupByLibrary.simpleMessage("Paylaş"),
    "shazamSearching": MessageLookupByLibrary.simpleMessage(
      "Eşleşmeler için Shazam veritabanında arama yapılıyor...",
    ),
    "shuffle": MessageLookupByLibrary.simpleMessage("Rastgele"),
    "shuffleQueue": MessageLookupByLibrary.simpleMessage("Karma Sırası"),
    "similarToTitle": m8,
    "singles": MessageLookupByLibrary.simpleMessage("Single\'lar"),
    "skipSilence": MessageLookupByLibrary.simpleMessage("Sessizliği atla"),
    "skipSilenceDes": MessageLookupByLibrary.simpleMessage(
      "Şarkı çalma sırasında sessizlik atlanacak",
    ),
    "sleepTimeSetAlert": MessageLookupByLibrary.simpleMessage(
      "Uyku zamanlayıcınız ayarlandı",
    ),
    "sleepTimer": MessageLookupByLibrary.simpleMessage("Uyku zamanlayıcısı"),
    "slide_indicator": m9,
    "songAddedToPlaylistAlert": MessageLookupByLibrary.simpleMessage(
      "Şarkı çalma listesine eklendi!",
    ),
    "songAlreadyExists": MessageLookupByLibrary.simpleMessage(
      "Bu şarkı zaten var!",
    ),
    "songAlreadyOfflineAlert": MessageLookupByLibrary.simpleMessage(
      "Şarkı zaten önbellekte çevrimdışı",
    ),
    "songEnqueueAlert": MessageLookupByLibrary.simpleMessage(
      "Şarkı sıraya eklendi!",
    ),
    "songFound": MessageLookupByLibrary.simpleMessage("Şarkı Bulundu!"),
    "songInfo": MessageLookupByLibrary.simpleMessage("Şarkı Bilgileri"),
    "songNotPlayable": MessageLookupByLibrary.simpleMessage(
      "Şarkı sunucu kısıtlaması nedeniyle çalınamıyor!",
    ),
    "songPitch": MessageLookupByLibrary.simpleMessage("şarkı sesi"),
    "songRemovedAlert": MessageLookupByLibrary.simpleMessage(
      "Şuradan çıkarıldı",
    ),
    "songRemovedfromQueue": MessageLookupByLibrary.simpleMessage(
      "Sıradan kaldırıldı!",
    ),
    "songRemovedfromQueueCurrSong": MessageLookupByLibrary.simpleMessage(
      "Çalmakta olanı kaldıramazsınız",
    ),
    "songs": MessageLookupByLibrary.simpleMessage("Şarkılar"),
    "songsImportedFromJossMusic": MessageLookupByLibrary.simpleMessage(
      "Joss Music Kotlin\'den içe aktarılan şarkılar",
    ),
    "sortAscendNDescend": MessageLookupByLibrary.simpleMessage(
      "Artan/azalan sıralama",
    ),
    "sortByDate": MessageLookupByLibrary.simpleMessage("Tarihe göre sırala"),
    "sortByDuration": MessageLookupByLibrary.simpleMessage(
      "Süreye göre sırala",
    ),
    "sortByName": MessageLookupByLibrary.simpleMessage("Ada göre sırala"),
    "speedAndPitch": MessageLookupByLibrary.simpleMessage("Hız ve Pitch"),
    "standard": MessageLookupByLibrary.simpleMessage("Standart"),
    "startRadio": MessageLookupByLibrary.simpleMessage("Radyo başlat"),
    "startupScreen": MessageLookupByLibrary.simpleMessage("Başlangıçta aç"),
    "startupScreenDescription": MessageLookupByLibrary.simpleMessage(
      "Estrella Music\'in ilk açacağı bölümü seçin",
    ),
    "status": MessageLookupByLibrary.simpleMessage("Durum"),
    "stopMusicOnTaskClear": MessageLookupByLibrary.simpleMessage(
      "Uygulamayı kapatma halinde müziği durdur",
    ),
    "stopMusicOnTaskClearDes": MessageLookupByLibrary.simpleMessage(
      "Müzik son uygulamalar listesinin temizlenmesi halinde dursun",
    ),
    "streamingQuality": MessageLookupByLibrary.simpleMessage("Akış kalitesi"),
    "streamingQualityDes": MessageLookupByLibrary.simpleMessage(
      "Şarkı akışının kalitesi",
    ),
    "subscribers": MessageLookupByLibrary.simpleMessage("Aboneler"),
    "swipe_prompt": MessageLookupByLibrary.simpleMessage(
      "Seçenekleri keşfetmek için kaydırın ➔",
    ),
    "syncChangesConfirmed": m10,
    "syncChangesSynced": m11,
    "syncCloudDownloadingExisting": MessageLookupByLibrary.simpleMessage(
      "Bulut modu etkinleştirildi. Mevcut kitaplığın indirilmesi.",
    ),
    "syncCloudMigrationComplete": MessageLookupByLibrary.simpleMessage(
      "Bulut modu etkinleştirildi. Taşınan kütüphane.",
    ),
    "syncCloudModeActive": MessageLookupByLibrary.simpleMessage(
      "Bulut modu etkin",
    ),
    "syncCloudPending": MessageLookupByLibrary.simpleMessage(
      "Bulut modu etkin. Senkronizasyon bekleniyor.",
    ),
    "syncDownloadFailed": MessageLookupByLibrary.simpleMessage(
      "Senkronizasyon indirilemedi.",
    ),
    "syncDownloading": MessageLookupByLibrary.simpleMessage(
      "EMusic değişiklikleri indiriliyor...",
    ),
    "syncForceReplaceBackupSaved": m12,
    "syncForceReplaceConfirmAction": MessageLookupByLibrary.simpleMessage(
      "Reemplazar y subir",
    ),
    "syncForceReplaceConfirmBody": MessageLookupByLibrary.simpleMessage(
      "Primero se creará un respaldo de recuperación. Después, las çalma listeleri, favoritos, historial, álbumes, artistas y ajustes musicales de EMusic Cloud se reemplazarán con los datos actuales de este dispositivo. No puede deshacer desde el servidor.",
    ),
    "syncForceReplaceConfirmTitle": MessageLookupByLibrary.simpleMessage(
      "¿Reemplazar la biblioteca müzikal remota?",
    ),
    "syncForceReplaceCountMismatch": MessageLookupByLibrary.simpleMessage(
      "Yüklenen sayılar yerel kütüphaneyle eşleşmez. Uzaktan yedek onaylanmadı.",
    ),
    "syncForceReplaceCreatingBackup": MessageLookupByLibrary.simpleMessage(
      "Bulut verilerini değiştirmeden önce bir kurtarma yedeklemesi oluşturmak...",
    ),
    "syncForceReplaceDescription": MessageLookupByLibrary.simpleMessage(
      "Pausa la sincronización pendiente y reemplaza a la fuerza tu biblioteca musical remota con los datos actuales de este dispositivo. Las descargas permanentecen locales.",
    ),
    "syncForceReplaceFailed": MessageLookupByLibrary.simpleMessage(
      "EMüzik Bulut uzak kütüphaneyi değiştiremedi.",
    ),
    "syncForceReplaceFailedLocalPreserved":
        MessageLookupByLibrary.simpleMessage(
          "Uzak yedek başarısız oldu. Yerel verileriniz ve kurtarma yedeklemeniz korunmuştu.",
        ),
    "syncForceReplaceFailedTitle": MessageLookupByLibrary.simpleMessage(
      "Yükleme tamamlanmadı",
    ),
    "syncForceReplaceInProgress": MessageLookupByLibrary.simpleMessage(
      "Pausing senkronizasyonu, bir yedek oluşturmak ve yerel kütüphaneyi yüklemek...",
    ),
    "syncForceReplacePauseFailed": MessageLookupByLibrary.simpleMessage(
      "Mevcut senkronizasyon güvenli bir şekilde durdurulamadı. Bir anda tekrar deneyin.",
    ),
    "syncForceReplaceSuccess": MessageLookupByLibrary.simpleMessage(
      "Uzak müzik kütüphanesi bu cihazın mevcut verileri ile değiştirildi.",
    ),
    "syncForceReplaceSuccessTitle": MessageLookupByLibrary.simpleMessage(
      "Yükleme tamamlandı",
    ),
    "syncForceReplaceTitle": MessageLookupByLibrary.simpleMessage(
      "Cancelar sincronización y subir esta üssü",
    ),
    "syncForceReplaceValidating": MessageLookupByLibrary.simpleMessage(
      "Bulut verilerini değiştirmeden önce yüklenen kütüphaneyi doğrulamak...",
    ),
    "syncLibrarySynced": MessageLookupByLibrary.simpleMessage(
      "Senkronize kütüphane.",
    ),
    "syncLibraryUpToDate": MessageLookupByLibrary.simpleMessage(
      "Kütüphane güncel.",
    ),
    "syncLocalChangesFirst": MessageLookupByLibrary.simpleMessage(
      "Yeni yerel değişiklikler var. İndirmeden önce yüklenecekler.",
    ),
    "syncLocalDeviceOnly": MessageLookupByLibrary.simpleMessage(
      "Verileriniz yalnızca bu cihazda tutuluyor.",
    ),
    "syncLocalModeActive": MessageLookupByLibrary.simpleMessage(
      "Yerel mod etkin",
    ),
    "syncOfflinePending": MessageLookupByLibrary.simpleMessage(
      "Çevrimdışı. Değişiklikler beklemede.",
    ),
    "syncOfflineRetry": MessageLookupByLibrary.simpleMessage(
      "Çevrimdışı. Değişiklikler yeniden denenmek üzere kaydedildi.",
    ),
    "syncPlaylistSongs": MessageLookupByLibrary.simpleMessage(
      "Çalma listesi şarkılarını senkronize et",
    ),
    "syncUnconfirmedRetry": MessageLookupByLibrary.simpleMessage(
      "EMusic tüm değişiklikleri onaylamadı. Yeniden yargılanacaklar.",
    ),
    "syncUploadRetry": MessageLookupByLibrary.simpleMessage(
      "Kalkamadım. Daha sonra tekrar denenecektir.",
    ),
    "syncUploadSuccess": MessageLookupByLibrary.simpleMessage(
      "Değişiklikler doğru şekilde yüklendi.",
    ),
    "syncUploadSuccessWs": MessageLookupByLibrary.simpleMessage(
      "Değişiklikler başarıyla yüklendi (WS).",
    ),
    "syncUploadWsRetry": MessageLookupByLibrary.simpleMessage(
      "WS kullanılarak yüklenemedi. Daha sonra tekrar denenecektir.",
    ),
    "syncUploading": MessageLookupByLibrary.simpleMessage(
      "Değişiklikler EMusic\'e yükleniyor...",
    ),
    "synced": MessageLookupByLibrary.simpleMessage("Senkron"),
    "syncedLyricsNotAvailable": MessageLookupByLibrary.simpleMessage(
      "Senkronize şarkı sözleri kullanılamıyor!",
    ),
    "systemDefault": MessageLookupByLibrary.simpleMessage("Sistem varsayılanı"),
    "themeMode": MessageLookupByLibrary.simpleMessage("Tema tarzı"),
    "title": MessageLookupByLibrary.simpleMessage("Başlık"),
    "topMusicVid": MessageLookupByLibrary.simpleMessage(
      "En iyi müzik videoları",
    ),
    "topmusicvideos": MessageLookupByLibrary.simpleMessage(
      "En Üst Sıradaki Videolar",
    ),
    "trending": MessageLookupByLibrary.simpleMessage("Trendler"),
    "unLink": MessageLookupByLibrary.simpleMessage("Bağı kes"),
    "unlinkAlert": MessageLookupByLibrary.simpleMessage(
      "Bağlantı başarı ile kesildi!",
    ),
    "untitledSong": MessageLookupByLibrary.simpleMessage("İsimsiz şarkı"),
    "upNext": MessageLookupByLibrary.simpleMessage("Sıradaki"),
    "updateApp": MessageLookupByLibrary.simpleMessage("Uygulamayı Güncelle"),
    "updateChannel": MessageLookupByLibrary.simpleMessage(
      "Güncelleyici seçimi",
    ),
    "updateChannelDes": MessageLookupByLibrary.simpleMessage(
      "Uygulama güncellemelerini almak istediğiniz kanal",
    ),
    "urlSearchDes": MessageLookupByLibrary.simpleMessage(
      "URL algılandı, ilgili içeriği açmak/oynatmak için üzerine tıklayın",
    ),
    "useThisMetadata": MessageLookupByLibrary.simpleMessage(
      "Bu metadata kullanın",
    ),
    "userBlocked": MessageLookupByLibrary.simpleMessage("Kullanıcı engellendi"),
    "userListMissing": MessageLookupByLibrary.simpleMessage(
      "Yanıt, kullanıcıların listesini içermiyor.",
    ),
    "userSearchFailed": m13,
    "userUnblocked": MessageLookupByLibrary.simpleMessage(
      "Kilidi açılmış kullanıcı",
    ),
    "username": MessageLookupByLibrary.simpleMessage("Kullanıcı adı"),
    "video": MessageLookupByLibrary.simpleMessage("Video"),
    "videos": MessageLookupByLibrary.simpleMessage("Videolar"),
    "viewAll": MessageLookupByLibrary.simpleMessage("Hepsine bak"),
    "viewArtist": MessageLookupByLibrary.simpleMessage("Sanatçıya bak"),
    "welcome_intro": MessageLookupByLibrary.simpleMessage(
      "Platformumuzu modernleştirdik. Manuel yedeklemelerin yüklenmesine ilişkin eski sistem devre dışı bırakıldı. Artık müzik kitaplığınızı yönetmenin iki net yolu var.",
    ),
    "welcome_subtitle": MessageLookupByLibrary.simpleMessage(
      "Artık Estrella Music\'i nasıl deneyimlemek istediğinizi seçin.",
    ),
    "welcome_title": MessageLookupByLibrary.simpleMessage(
      "Sizin müziğiniz, sizin tarzınız",
    ),
  };
}
