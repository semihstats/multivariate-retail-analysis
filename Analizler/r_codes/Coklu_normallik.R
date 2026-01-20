# Gerekli kutuphaneler
library(dplyr)
library(MVN)

# 1. Analizde kullanilacak surekli degiskenlerin secilmesi
# Weekly_Footfall ve Local_Supplier_Percentage cikarildi
# Farkli gruplar i??in normallikten sapmalari bulunan Energy_Cost_Monthly_EUR, Annual_Sales_EUR, Shelf_Fill_Rate degiskenleri ??ikarildi
# Online_Order_Percentage karekok donusumu ile ekleniyor
numeric_vars_mvnorm <- data %>%
  dplyr::select(
    Store_Size_m2,
    Employees,
    Inventory_Turnover,
    Avg_Delivery_Time_days,
    Supply_Cost_EUR,
    Spoilage_Rate,
    Customer_Satisfaction,
    Avg_Transaction_Value_EUR,
    Online_Order_Percentage
  ) %>%
  mutate(
    SQRT_Online_Order_Percentage = sqrt(Online_Order_Percentage)
  )

# 2. Cok degikenli normallik testi
# Weekly_Footfall ve Local_Supplier_Percentage degiskenleri, Online_Order_Percentage karek??k donusumu kullaniliyor
mvnorm_result_2 <- mshapiro_test(
  numeric_vars_mvnorm %>%
    dplyr::select(
      Store_Size_m2,
      Employees,
      Inventory_Turnover,
      Avg_Delivery_Time_days,
      Supply_Cost_EUR,
      Spoilage_Rate,
      Customer_Satisfaction,
      Avg_Transaction_Value_EUR,
      SQRT_Online_Order_Percentage
    )
)

# 3. Sonucu goruntuleme
mvnorm_result_2