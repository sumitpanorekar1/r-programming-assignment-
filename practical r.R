df <- data.frame(
  name = c("Raj","Amit","Neha","raj","Amit"),
  marks = c("80","90",NA,"85","90"), 
  city = c("Pune","pune","Mumbai","PUNE","Mumbai")
)
df$name <- trimws(df$name)
print(df)
df$name <- tolower(df$name)
print(df)


df$marks <- as.numeric(df$marks)

df$marks[is.na(df$marks)] <- mean(df$marks, na.rm = TRUE)

print(df)
 

df$city <- tolower(df$city)

print(df)


df$grade <- ifelse(df$marks >= 85, "A", "B")

print(df)

set.seed(100)

sales <- data.frame(
  product = sample(c("laptop", "mobile", "tablet"), 50, replace = TRUE),
  city = sample(c("Pune", "Mumbai", "delhi"), 50, replace = TRUE),
  quantity = sample(1:5, 50, replace = TRUE),
  price = sample(seq(10000, 50000, 5000), 50, replace = TRUE)
)

# Create Revenue column
sales$Revenue <- sales$quantity * sales$price

print(sales)

# 1. Show records where Revenue > 100000
high_revenue <- sales[sales$Revenue > 100000, ]
print(high_revenue)

# 2. Sort data by Revenue in descending order
sorted_data <- sales[order(-sales$Revenue), ]
print(sorted_data)

# 3. Find total revenue by city
city_revenue <- aggregate(Revenue ~ city, data = sales, sum)
print(city_revenue)

# 4. Find average price by product
avg_price <- aggregate(price ~ product, data = sales, mean)
print(avg_price)

# 5. Identify product with highest total revenue
product_revenue <- aggregate(Revenue ~ product, data = sales, sum)

highest_product <- product_revenue[
  which.max(product_revenue$Revenue), 
]

print(highest_product)