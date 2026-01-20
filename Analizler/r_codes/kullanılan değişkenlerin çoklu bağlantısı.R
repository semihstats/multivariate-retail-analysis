library(car)
model <- lm(
  Store_Size_m2 ~ 
  Inventory_Turnover + 
    Supply_Cost_EUR +
    Customer_Satisfaction +
    Avg_Transaction_Value_EUR +
    sqrt(Online_Order_Percentage),
  data = data
)
vif(model)
