# 1,3 kHz Aktif Alçak Geçiren Filtre Tasarımı (Butterworth, n = 2)

Kesim frekansı 1,3 kHz olan 2. dereceden Butterworth aktif alçak geçiren filtrenin (AGF) üç farklı araçla tasarlanıp doğrulanması. Proje, Konya Teknik Üniversitesi Elektrik-Elektronik Mühendisliği Filtre Tasarım dersinin final ödevi olarak hazırlandı.

**Araçlar:** TI FilterPro · Proteus (741 op-amp) · MATLAB


## Tasarım

FilterPro'da birim kazançlı **Sallen-Key** topolojisi seçildi.
<img width="808" height="541" alt="Ekran görüntüsü 2026-12-12 184515" src="https://github.com/user-attachments/assets/f6f04bc8-eb97-4ed8-b290-631c91704171" />

<img width="711" height="420" alt="Ekran görüntüsü 2026-12-12 184338" src="https://github.com/user-attachments/assets/9ba803d7-178a-41cb-b2c1-ece38e68164e" />

| Eleman | Değer |
| --- | --- |
| R1 = R2 | 8,66 kΩ |
| C (toprağa) | 10 nF |
| C (geri besleme) | 20 nF |
| Op-amp | 741 (gerilim izleyici), ±15 V |

```
fc = 1 / (2π·√(R1·R2·C1·C2)) ≈ 1299,5 Hz
Q  = 0,707  (Butterworth)
```

MATLAB'da elde edilen transfer fonksiyonu:

```
H(s) = 6,672·10⁷ / (s² + 11551·s + 6,672·10⁷)
```

## Sonuçlar

<img width="808" height="541" alt="Ekran görüntüsü 2026-12-12 184515" src="https://github.com/user-attachments/assets/accf4353-a40e-450a-bd82-42a50465ec99" />

Gerilim kazancı (V/V), kesim frekansının 0,25–3 katı aralığında üç yöntemle karşılaştırıldı:

| Frekans | FilterPro | Proteus | MATLAB |
| --- | --- | --- | --- |
| 325 Hz | 0,998 | 1,000 | 0,998 |
| 975 Hz | 0,871 | 0,850 | 0,871 |
| **1,3 kHz** | **0,707** | **0,700** | **0,707** |
| 1,95 kHz | 0,406 | 0,400 | 0,406 |
| 2,6 kHz | 0,242 | 0,225 | 0,242 |
| 3,9 kHz | 0,110 | 0,100 | 0,110 |

- FilterPro ve MATLAB ideal transfer fonksiyonunu kullandığı için sonuçları birebir aynı.
- Proteus'taki kesim frekansı yaklaşık **1287 Hz**. Tasarım değerinden sapma yaklaşık %1 (≈ –13 Hz). Fark, 741 modelinin sonlu kazanç-bant genişliği çarpımından ve osiloskop imleç okumalarının sınırlı hassasiyetinden kaynaklanıyor.
- 1,95 kHz ile 3,9 kHz arasındaki bir oktavda kazanç yaklaşık 12 dB düşüyor. Bu, 2. dereceden bir filtrenin beklenen 40 dB/dekad (12 dB/oktav) eğimiyle uyumlu.

## Dosyalar

| Klasör | İçerik |
| --- | --- |
| `rapor/` | Tasarım raporu (PDF) |
| `matlab/butterworth_agf.m` | Transfer fonksiyonu, genlik ve faz cevabı, ölçüm frekanslarındaki kazanç |

MATLAB kodunu çalıştırmak için Signal Processing Toolbox gerekir (`butter`, `freqs`).
