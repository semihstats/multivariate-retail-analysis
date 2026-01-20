# Gerekli kutuphaneler
library(dplyr)
library(MVN)

# 1. Analizde kullanilacak surekli degiskenlerin secilmesi

numeric_vars_mvnorm <- data %>%
  dplyr::select(
    Store_Size_m2,
    Employees,
    Inventory_Turnover,
    Avg_Delivery_Time_days,
    Supply_Cost_EUR,
    Shelf_Fill_Rate,
    Spoilage_Rate,
    Annual_Sales_EUR,
    Customer_Satisfaction,
    Avg_Transaction_Value_EUR,
    Energy_Cost_Monthly_EUR,
    Online_Order_Percentage,
    Local_Supplier_Percentage,
    Weekly_Footfall
  )

# 2. Cok degiskenli normallik testi (Shapiro-Wilk Multivariate)
mvnorm_result <- mshapiro_test(
  numeric_vars_mvnorm %>%
    dplyr::select(
      Store_Size_m2,
      Employees,
      Inventory_Turnover,
      Avg_Delivery_Time_days,
      Supply_Cost_EUR,
      Shelf_Fill_Rate,
      Spoilage_Rate,
      Annual_Sales_EUR,
      Customer_Satisfaction,
      Avg_Transaction_Value_EUR,
      Energy_Cost_Monthly_EUR,
      Online_Order_Percentage
    )
)

# 3. Sonucu goruntuleme
mvnorm_result
