# 🐝 Laser vs Bees

**Laser vs Bees**, Swift ve SpriteKit kullanılarak geliştirilmiş eğlenceli bir **shooting arcade oyunu**dur. Oyuncunun amacı, sınırlı süre içinde düşmanları vurarak en yüksek skoru elde etmektir.  

---

## 🚀 Özellikler
- 🔫 **Dokunma yönüne göre mermi fırlatma**: Ekrana dokunduğunuz yön doğrultusunda mermi hareket eder.  
- 🐝 **Rastgele düşman spawnlama**: Her vurulan düşman yerine rastgele konumda yeni düşman gelir.  
- ⏱ **Zaman sayacı**: Oyun süresi 15 saniye ile sınırlıdır.  
- 🏆 **Skor ve highscore sistemi**: Skor anlık olarak güncellenir; highscore, cihazda saklanır ve sonraki oyunlarda gösterilir.  
- 🔄 **Oyun tekrar oynama (Retry button)**: Süre dolduğunda Retry butonuyla oyunu baştan başlatabilirsiniz.  
- 🧩 **SpriteKit fizik motoru kullanımı**: Mermi ve düşman çarpışmaları, hız ve yön hesaplamaları SpriteKit fizik motoru ile yapılır.  

---

## 🎮 Nasıl Oynanır?
1. Oyunu başlatın.  
2. **Mermi fırlatmak için ekrana dokunun**; mermi dokunduğunuz yön doğrultusunda hareket eder.  
3. **Düşmanı vurduğunuzda skor artar** ve yeni düşman rastgele spawnlanır.  
4. Süre bittiğinde oyun durur ve **Retry** butonu görünür.  
5. Highscore, UserDefaults üzerinden saklanır ve sonraki oyunlarda gösterilir.  

---

## 🖼 Oyun Ekranı
- Ekranın üst kısmında **skor ve highscore**  
- Orta kısımda **man karakteri ve düşmanlar**  
- Alt veya yan kısımda **zaman sayacı**  
- Oyun bitince **Retry** butonu aktif olur  

💡 **Örnek Oyun Akışı:**
1. Ekrana sağ üstten dokunarak mermi fırlatın.  
2. Mermi düşmana çarptığında skor artar ve düşman kaybolur.  
3. Yeni düşman rastgele ekranda belirir.  
4. 15 saniye sonunda oyun durur; Retry butonuna basarak tekrar oynayabilirsiniz.  

---

## 📂 Proje Yapısı
```plaintext
GunvsBee/
│
├── GameScene.swift     # Oyun mekaniği, mermi ve düşman yönetimi
├── Assets.xcassets     # Man, bullet, enemy görselleri
├── GameScene.sks       # Sahne tasarımı, man ve enemy konumları
└── Main.storyboard     # Başlangıç view controller (opsiyonel)
