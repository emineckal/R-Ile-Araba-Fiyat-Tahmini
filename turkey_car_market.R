library(tidyverse)
library(caret)

araba_veri <- turkey_car_market_csv

colnames(araba_veri) <- c("Ilan_Tarihi", "Marka", "Arac_Tip_Grubu", "Arac_Tip", "Model_Yil", 
                          "Yakit_Turu", "Vites", "CCM", "Beygir_Gucu", "Renk", 
                          "Kasa_Tipi", "Kimden", "Durum", "KM", "Fiyat")

araba_veri_temiz <- araba_veri %>%
  mutate(Fiyat = as.numeric(Fiyat),
         KM = as.numeric(KM),
         Model_Yil = as.numeric(Model_Yil)) %>%
  drop_na() %>%
  filter(Fiyat > 10000, 
         KM < 1000000)

nrow(araba_veri_temiz)

ggplot(araba_veri_temiz, aes(x = Fiyat)) +
  geom_histogram(fill = "steelblue", bins = 50) +
  labs(title = "İkinci El Araç Fiyat Dağılımı",
       x = "Fiyat (TL)",
       y = "Araç Sayısı") +
  scale_x_continuous(labels = scales::comma)

ggplot(araba_veri_temiz, aes(x = KM, y = Fiyat)) +
  geom_point(alpha = 0.5, color = "darkred") +
  geom_smooth(method = "lm", color = "blue") +
  labs(title = "Kilometre vs Fiyat İlişkisi",
       x = "Kilometre",
       y = "Fiyat (TL)") +
  scale_y_continuous(labels = scales::comma)

populer_markalar <- araba_veri_temiz %>%
  count(Marka, sort = TRUE) %>%
  top_n(10) %>%
  pull(Marka)

araba_veri_temiz %>%
  filter(Marka %in% populer_markalar) %>%
  ggplot(aes(x = reorder(Marka, Fiyat), y = Fiyat, fill = Marka)) +
  geom_boxplot() +
  coord_flip() +
  labs(title = "Markalara Göre Fiyat Dağılımı (Top 10)",
       x = "Marka",
       y = "Fiyat") +
  theme(legend.position = "none")

set.seed(123)
indeks <- createDataPartition(araba_veri_temiz$Fiyat, p = 0.8, list = FALSE)

train_set <- araba_veri_temiz[indeks, ]
test_set  <- araba_veri_temiz[-indeks, ]

model_lm <- lm(Fiyat ~ Model_Yil + KM + Vites + Yakit_Turu + Kimden + Marka, 
               data = train_set)

summary(model_lm)

options(scipen = 999)
ozet <- summary(model_lm)
print(ozet$coefficients)

yeni_araba <- data.frame(
  Model_Yil = 2018,
  KM = 50000,
  Vites = "Otomatik Vites",
  Yakit_Turu = "Dizel",
  Kimden = "Sahibinden",
  Marka = "BMW"
)

tahmin <- predict(model_lm, yeni_araba)
print(paste("Bu özelliklerdeki BMW'nin Tahmini Fiyatı:", round(tahmin), "TL"))