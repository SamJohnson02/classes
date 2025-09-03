stock <- read_excel("Code/Stats/stock.xlsx")

stock$Date <- as.Date(stock$Date, origin = "1899-12-30")

mean_Kohls = mean(stock$Kohls)
sd_Kohls = sd(stock$Kohls)
mean_BP = mean(stock$BP)
sd_BP = sd(stock$BP)
mean_Target = mean(stock$Target)
sd_Target = sd(stock$Target)
mean_SNP500 = mean(stock$SNP500)
sd_SNP500 = sd(stock$SNP500)

plot(stock$Kohls ~ stock$Date)
kohls_reg = lm(stock$Kohls ~ stock$Date)
abline(kohls_reg)

plot(stock$BP ~ stock$Date)
BP_reg = lm(stock$BP ~ stock$Date)
abline(BP_reg)

plot(stock$Target ~ stock$Date)
Target_reg = lm(stock$Target ~ stock$Date)
abline(Target_reg)

plot(stock$SNP500 ~ stock$Date)
SNP_reg = lm(stock$SNP500 ~ stock$Date)
abline(SNP_reg)

Kohls_model = lm(Kohls ~ SNP500, data = stock)
summary(Kohls_model)

BP_model = lm(BP ~ SNP500, data = stock)
summary(BP_model)

Target_model = lm(Target ~ SNP500, data = stock)
summary(Target_model)











