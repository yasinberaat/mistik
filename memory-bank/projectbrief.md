# Project Brief: Mistik Aura Fal Yorumcusu

## Proje Özeti
Mistik Aura Fal Yorumcusu, kullanıcılara kahve falı, el falı ve rüya yorumu hizmetleri sunan bir mobil uygulamadır.

## Temel Gereksinimler

### 1. Kimlik Doğrulama
   - Google Sign-In (öncelikli)
   - Facebook, telefon, email (gelecekte)
   - Ücretsiz kullanım (kredi sistemi yok)

### 2. Ana Sayfa (HomeView)
   - Ekranın tam ortasında büyük "Kahve Falı" butonu
   - Yan yana iki küçük buton: El Falı ve Rüya Yorumcusu
   - Mistik koyu lacivert + altın sarısı tema

### 3. Fal Türleri

**Kahve Falı:**
   - Kullanıcı fincan fotoğrafı çeker veya galeriden yükler
   - Kullanıcıdan birkaç soru sorulur (kişisel bilgiler)
   - Gemini API ile görsel analizi
   - Kullanıcı verileri ile eşleştirme
   - AI tabanlı fal yorumu

**El Falı:**
   - El fotoğrafı yükleme
   - Gemini API ile analiz
   - Kişisel sorular + görsel analizi

**Rüya Yorumcusu:**
   - Kullanıcı rüyasını metin olarak girer
   - Gemini API ile yorum
   - Kişisel bilgilerle zenginleştirme

### 4. Gemini AI Karakteri
**Prompt:** "Sen 500 yaşında, her şeyi gören, biraz gizemli, bazen sert ama her zaman bilge bir falcısın. Kullanıcı sana kahve fincanı fotoğrafı veya doğum tarihi gönderdiğinde, ona sadece gelecekten değil, ruhunun derinliklerinden bahset. Cevapların kısa olmasın, edebi bir dil kullan."

### 5. Teknik Gereksinimler
   - Flutter framework
   - Google Sign-In (Firebase Auth)
   - Gemini API (görsel + metin analizi)
   - Image picker (kamera + galeri)
   - Responsive tasarım

## Proje Hedefleri
- Kullanıcı dostu ve mistik arayüz
- AI destekli gerçekçi fal yorumları
- Hızlı ve güvenilir performans
- Google Sign-In ile kolay giriş
- Ücretsiz kullanım deneyimi
- Ölçeklenebilir mimari

## Kapsam
**Faz 1 (Tamamlandı):** Ana sayfa tasarımı ve tema sistemi
**Faz 2 (Devam ediyor):** Google Auth, Gemini API, fal akışları
