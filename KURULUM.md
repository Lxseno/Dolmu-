# Dolmuş Şoförü - iOS kurulumu

## A) Mac yoksa (GitHub ile IPA)
1. github.com'da boş bir depo aç.
2. ZIP'i çıkar, içindeki her şeyi depoya yükle (gizli `.github` klasörü dahil; Windows'ta GitHub Desktop kullanmak en kolayı).
3. Depoda **Actions** > **iOS IPA** işleminin bitmesini bekle.
4. Sayfanın altındaki **DolmusSoforu-ipa** dosyasını indir ve ZIP'ten çıkar.
5. Bilgisayara **Sideloadly** kur, iPhone'u kabloyla bağla, IPA'yı seç, Apple ID ile imzalayıp yükle.
6. iPhone: Ayarlar > Genel > VPN ve Aygıt Yönetimi > Apple ID'ne güven. İstenirse Gizlilik ve Güvenlik > Geliştirici Modu'nu aç.

Ücretsiz Apple ID ile uygulama 7 gün çalışır, sonra yeniden yüklemen gerekir.

## B) Mac varsa
Node 22 ve Xcode 16+ (CocoaPods kurulu) gerekir.

    npm install
    npx cap add ios
    sh ios-ayar.sh
    npx cap sync ios
    npx cap open ios

Xcode'da Signing & Capabilities > Team seç, iPhone'u bağla, Run'a bas.
App Store için ücretli Apple Developer hesabı gerekir.

## C) En kolayı: ana ekrana ekle
`www` klasörünü HTTPS destekli bir yere yükle (ör. GitHub Pages, Netlify). Safari'de aç, **Paylaş** > **Ana Ekrana Ekle**. İlk açılıştan sonra internetsiz çalışır.

Not: Ses gelmiyorsa telefonun sessiz modunu kapat.
