# Kontrol Hizmetleri Puantaj Cetveli

Tarım ve Orman Bakanlığına bağlı veteriner hekimlerin aylık resmi kontrol/puantaj kayıtlarını bilgisayarda düzenlemek, saklamak, yedeklemek ve PDF çıktısı almak için geliştirilmiş Windows masaüstü uygulaması.

> **Not:** Bu proje bağımsız bir yardımcı yazılımdır. Tarım ve Orman Bakanlığının resmi yazılımı veya resmi ürünü değildir.

## Özellikler

- Yıl ve ay seçimi
- Seçilen yıl ve aya göre günlerin otomatik oluşturulması
- Resmi Kontrol Türü (1) alanı
- Açıklama (3) alanı
- Çalışma saati alanı
- Dolu günlerin otomatik sayılması ve `TOPLAM ... Gün (7)` gösterimi
- Boş hafta sonlarının gri gösterilmesi
- Hafta sonuna veri girildiğinde satırın normal beyaz görünüme dönmesi
- Veteriner hekim adı ve unvanının değiştirilebilmesi
- Onaylayan birim amiri adı ve unvanının değiştirilebilmesi
- SQLite ile yerel veri saklama
- Günlük otomatik `.db` yedeği
- Manuel yedek alma ve yedekten geri yükleme
- A4 dikey tek sayfa PDF/yazdırma düzeni
- İnternet bağlantısı olmadan çalışma
- İlk açılışta bir kez teşekkür bildirimi
- Kalıcı `JustBesa · GitHub` geliştirici bağlantısı

## Veri Konumu

Veriler uygulamanın yanında tutulmaz.

Windows üzerinde:

```text
%APPDATA%\KontrolHizmetleriPuantaj
```

Ana veritabanı:

```text
kontrol-puantaj.db
```

Yedekler:

```text
%APPDATA%\KontrolHizmetleriPuantaj\Yedekler
```

## Kullanım

1. Uygulamayı açın.
2. Yılı ve ayı seçin.
3. Günlük `Resmi Kontrol Türü`, `Açıklama` ve `Çalışma Saati` bilgilerini girin.
4. Kayıtlar otomatik olarak SQLite veritabanına yazılır.
5. `Yazdır / PDF` ile seçili ayı A4 dikey tek sayfa olarak yazdırın.
6. `SQLite Yedeği Al` ile manuel yedek oluşturabilirsiniz.

## Kaynak Koddan Derleme

Go 1.23 veya daha yeni bir sürüm gereklidir.

Önce test:

```powershell
go test ./...
```

Windows ikonu için `rsrc`:

```powershell
go install github.com/akavel/rsrc@latest
& "$(go env GOPATH)\bin\rsrc.exe" -arch amd64 -ico .\icon.ico -o .\rsrc_windows_amd64.syso
```

Derleme:

```powershell
go build -trimpath -ldflags="-H=windowsgui -s -w" -o "Kontrol-Hizmetleri-Puantaj-Cetveli.exe" .
```

Alternatif olarak Windows'ta `uygulama-olustur.bat` dosyasına çift tıklayabilirsiniz.

## Kullanılan Teknolojiler

- Go
- HTML
- CSS
- JavaScript
- SQLite / Windows `winsqlite3.dll`

## Geliştirici

**JustBesa**

GitHub: https://github.com/JustBesa
