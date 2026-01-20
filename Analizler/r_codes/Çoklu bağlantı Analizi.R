# Gerekli kutuphaneler
library(car)

# Coklu baglanti analizi icin ornek dogrusal model
# (Bagimli degisken: ornegin Annual_Sales_EUR, digerleri bagimsiz)
vif_model <- lm(Annual_Sales_EUR ~ Store_Size_m2 + Employees + Inventory_Turnover +
                  Avg_Delivery_Time_days + Supply_Cost_EUR + Shelf_Fill_Rate +
                  Spoilage_Rate + Customer_Satisfaction +
                  Avg_Transaction_Value_EUR + Energy_Cost_Monthly_EUR +
                  Online_Order_Percentage + Local_Supplier_Percentage,
                data = data)

# VIF (Variance Inflation Factor) degerlerini hesapla
vif_values <- car::vif(vif_model)
vif_values
