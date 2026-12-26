# Pardus Otomatik Güncelleme

> **Sorumluluk beyanı:** Bu, resmi bir Pardus/TÜBİTAK paketi değildir. Kişisel kullanım için hazırlanmıştır ve "olduğu gibi", hiçbir garanti olmadan sunulur. Kullanımdan doğacak sonuçlar kullanıcıya aittir.

Pardus 25 için **şifre sormayan, günlük otomatik güncelleme** paketi. Debian'ın `unattended-upgrades` aracını Pardus depolarına göre ayarlar.

## Ne yapar?

- Her gün güncelleme listesini yeniler, yeni paketleri arka planda indirip kurar.
- Güncellenen depolar: **Pardus** (güvenlik dahil), Google Chrome, VS Code, Claude (kuruluysa).
- **NVIDIA sürücüsü hariç** tutulur: oturum açıkken güncellenirse ekran bozulabilir, elle güncelleyin.
- Bilgisayarı **kendiliğinden yeniden başlatmaz**.
- Dizüstü **pildeyken güncelleme yapmaz**.
- Eski çekirdekleri ve gereksiz paketleri temizler.

## Kurulum

1. [Releases](../../releases/latest) sayfasından `pardus-otomatik-guncelleme_*_all.deb` dosyasını indirin.
2. Çift tıklayın, Pardus Paket Yükleyici ile **Kur**'a basın (şifre bir kez sorulur).

Terminalden:

```sh
sudo apt install ./pardus-otomatik-guncelleme_1.0.0_all.deb
```

## Kaldırma

Paketi kaldırmak otomatik güncellemeyi kapatır:

```sh
sudo apt remove pardus-otomatik-guncelleme
```

## Kontrol

```sh
sudo unattended-upgrade --dry-run -d     # deneme
cat /var/log/unattended-upgrades/unattended-upgrades.log   # geçmiş
```

## Yeniden başlatma gerekir mi?

Çoğu güncelleme yeniden başlatma istemez; güncellenen program bir sonraki açılışta yeni sürümle çalışır. Yalnızca **çekirdek** (linux-image) veya temel sistem kütüphaneleri güncellendiğinde yeniden başlatma gerekir. Bu durumda `/var/run/reboot-required` dosyası oluşur; uygun bir zamanda bilgisayarı yeniden başlatmanız yeterlidir.

## Dosyalar

- `/etc/apt/apt.conf.d/52unattended-upgrades-pardus`: depolar, NVIDIA hariç listesi, yeniden başlatma/pil ayarları
- `/etc/apt/apt.conf.d/21pardus-otomatik-guncelleme`: günlük çalışma ayarları

## Derleme

```sh
sh derle.sh
```

`v*` etiketi gönderildiğinde GitHub Actions paketi derleyip sürüme ekler.

## Lisans

MIT
