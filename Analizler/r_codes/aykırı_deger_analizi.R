library(dplyr)

# 1. Sadece sayisal degiskenleri sec
numeric_vars <- data %>%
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
    Weekly_Footfall,
    Energy_Cost_Monthly_EUR,
    Online_Order_Percentage,
    Local_Supplier_Percentage
  )

# 2. Her degisken icin aykiri gozlem sayisini hesapla
outlier_summary <- numeric_vars %>%
  summarise(across(everything(), ~{
    Q1 <- quantile(., 0.25, na.rm = TRUE)
    Q3 <- quantile(., 0.75, na.rm = TRUE)
    IQR_value <- Q3 - Q1
    lower <- Q1 - 1.5 * IQR_value
    upper <- Q3 + 1.5 * IQR_value
    sum(. < lower | . > upper, na.rm = TRUE)
  }))

print(outlier_summary)
