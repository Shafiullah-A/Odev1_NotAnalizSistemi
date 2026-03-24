% Not Analiz Sistemi - Ödev 1
clc;
clear;

% --- BAŞLATMA ---
toplam_puan = 0; 
en_yuksek_puan = 0;
en_dusuk_puan = 100;
gecen_sayisi = 0;
kalan_sayisi = 0;
aa_sayisi = 0;
ff_sayisi = 0;

% --- GİRİŞ AŞAMASI ---
ogrenci_sayisi = input('Sınıftaki öğrenci sayısını giriniz: ');

% --- ANA İŞLEM DÖNGÜSÜ ---
for i = 1:ogrenci_sayisi
    fprintf('\n--- ÖĞRENCİ %d ---\n', i);
    
    ogrenci_bilgisi = input('Öğrenci Adı-Soyadı veya Numarası: ', 's');
    
    % Kısa Sınav Notu Girişi ve Doğrulama
    kisa_sinav = input('Kısa sınav notunu giriniz (0-100): ');
    while kisa_sinav < 0 || kisa_sinav > 100
        kisa_sinav = input('Geçersiz! Kısa sınav notunu tekrar giriniz (0-100): ');
    end
    
    % Ara Sınav Notu Girişi ve Doğrulama
    ara_sinav = input('Ara sınav notunu giriniz (0-100): ');
    while ara_sinav < 0 || ara_sinav > 100
        ara_sinav = input('Geçersiz! Ara sınav notunu tekrar giriniz (0-100): ');
    end
    
    % Final Notu Girişi ve Doğrulama
    final = input('Final notunu giriniz (0-100): ');
    while final < 0 || final > 100
        final = input('Geçersiz! Final notunu tekrar giriniz (0-100): ');
    end
    
    % --- HESAPLAMALAR ---
    basari_puani = (kisa_sinav * 0.20) + (ara_sinav * 0.30) + (final * 0.50);
    toplam_puan = toplam_puan + basari_puani;
    
    % --- HARF NOTU MANTIĞI ---
    if basari_puani >= 85
        harf_notu = 'AA';
        aa_sayisi = aa_sayisi + 1;
    elseif basari_puani >= 70
        harf_notu = 'BB';
    elseif basari_puani >= 60
        harf_notu = 'CC';
    elseif basari_puani >= 50
        harf_notu = 'DD';
    else
        harf_notu = 'FF';
        ff_sayisi = ff_sayisi + 1;
    end
    
    % --- GEÇME KOŞULU ---
    if basari_puani >= 60 && final >= 50
        durum = 'GEÇTİ';
        gecen_sayisi = gecen_sayisi + 1;
    else
        durum = 'KALDI';
        kalan_sayisi = kalan_sayisi + 1;
    end
    
    % --- EN YÜKSEK/EN DÜŞÜK GÜNCELLEMELERİ ---
    if basari_puani > en_yuksek_puan
        en_yuksek_puan = basari_puani;
    end
    if basari_puani < en_dusuk_puan
        en_dusuk_puan = basari_puani;
    end
    
    % Öğrenci Sonuçlarını Yazdırma
    fprintf('Öğrenci: %s | Puan: %.2f | Not: %s | Durum: %s\n', ...
            ogrenci_bilgisi, basari_puani, harf_notu, durum);
end

% --- GENEL SINIF ÖZETİ ---
sinif_ortalamasi = toplam_puan / ogrenci_sayisi;

fprintf('\n--- SINIF GENEL İSTATİSTİKLERİ ---\n');
fprintf('Sınıf Ortalaması: %.2f\n', sinif_ortalamasi);
fprintf('En Yüksek Puan: %.2f\n', en_yuksek_puan);
fprintf('En Düşük Puan: %.2f\n', en_dusuk_puan);
fprintf('Geçen Öğrenci Sayısı: %d\n', gecen_sayisi);
fprintf('Kalan Öğrenci Sayısı: %d\n', kalan_sayisi);
fprintf('Toplam AA: %d | Toplam FF: %d\n', aa_sayisi, ff_sayisi);