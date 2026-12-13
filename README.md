# 🍔 Swiggy Food Delivery Sales Analysis (SQL)

End-to-end SQL project analyzing **197K+ Swiggy food delivery records** (Jan–Aug 2025) across **28 states and 28 cities**. It covers data cleaning, star schema modeling, KPI development and business insights.

---

## 📌 Business Objective
Turn raw food delivery data into clear answers for questions like:
- Which cities, states and restaurants drive the most orders and revenue?
- How do orders and revenue trend by month, quarter and day of week?
- What price range do customers spend in most?
- How are dishes and categories rated?

---

## 🛠️ Tools & Skills
| Area | Details |
|---|---|
| Database | MySQL |
| SQL concepts | Joins, CTEs, Window Functions (`ROW_NUMBER`), Aggregations, `CASE WHEN`, Subqueries |
| Modeling | Star Schema (dimension and fact tables) |
| Analysis | KPI development, trend analysis, customer spend segmentation |

---

## 📂 Dataset
| Item | Value |
|---|---|
| Raw records | 197,430 |
| Clean records (after dedup) | 197,403 |
| Period | Jan 2025 – Aug 2025 |
| States / Cities | 28 / 28 |
| Restaurants | 993 |
| Unique dishes | 59,064 |

**Columns:** State, City, Order Date, Restaurant Name, Location, Category, Dish Name, Price (INR), Rating, Rating Count

---

## 🧹 Step 1: Data Cleaning & Validation
| Check | Result |
|---|---|
| Null values (all 10 columns) | 0 |
| Blank / empty strings | 0 |
| Duplicate groups | 27 |
| Duplicates removed (`ROW_NUMBER()`) | 27 rows |

---

## ⭐ Step 2: Star Schema
**Dimension tables:** `dim_date`, `dim_location`, `dim_restaurant`, `dim_category`, `dim_dish`
**Fact table:** `fact_swiggy_orders` (price, rating, rating count and foreign keys to all dimensions)

| Table | Rows |
|---|---|
| dim_date | 243 |
| dim_location | 995 |
| dim_restaurant | 993 |
| dim_category | 4,972 |
| dim_dish | 59,064 |
| fact_swiggy_orders | 197,403 |

---

## 📊 Step 3: KPIs
| KPI | Value |
|---|---|
| Total Orders | 197,403 |
| Total Revenue | INR 53.0M |
| Average Dish Price | INR 268.5 |
| Average Rating | 4.3 |

---

## 🔍 Step 4: Business Analysis

**Date-based:** monthly, quarterly and day-of-week trends
**Location-based:** top and bottom 10 cities, revenue by state
**Food performance:** top restaurants, categories and dishes, category orders vs rating
**Customer spend:** order distribution across price buckets
**Ratings:** distribution of dish ratings

### Key Insights

**📅 Time trends**
- Orders were steady month to month (23K–25K); **January was the peak** at 25.4K orders.
- **Q2 had the highest revenue** (INR 19.9M). Q3 is partial (Jul–Aug only).
- **Saturday and Sunday are the busiest days** (about 28.9K and 28.5K orders).

**📍 Location**
- **Bengaluru is the #1 city** with 20,072 orders (about 10% of all orders), followed by Mumbai (10.5K) and Hyderabad (10.3K).
- **Karnataka leads revenue** at INR 5.46M (10.3%), followed by Uttar Pradesh (3.12M) and Telangana (3.02M).
- Lowest-volume cities: Gangtok, Kohima and Aizawl.

**🍽️ Food performance**
- **McDonald's (13.5K) and KFC (13.0K)** are the most ordered restaurants, followed by Burger King, Pizza Hut and Domino's.
- Top dishes: **Choco Lava Cake, Veg Fried Rice and Chicken Sausage**.

**💰 Customer spend**
| Price range | Orders | Share |
|---|---|---|
| Under 100 | 26,796 | 13.6% |
| 100–199 | 56,369 | 28.6% |
| 200–299 | 54,773 | 27.7% |
| 300–499 | 43,768 | 22.2% |
| 500+ | 15,697 | 8.0% |

Customers mostly spend in the **INR 100–299 range (56% of orders)**.

**⭐ Ratings**
- About **96% of orders are rated 4 or above**, so customer satisfaction is high.

---

## 💡 Recommendations
- Focus marketing and delivery capacity on Bengaluru and Karnataka, which lead on volume and revenue.
- Run weekend promotions, since Saturday and Sunday are peak days.
- Price the menu and combo offers around the INR 100–299 range, where most customers order.
- Consider growth campaigns for low-volume northeastern cities.

---

## ⚠️ Data Notes
- The data covers 2025 only (Jan–Aug), so year-over-year growth can't be measured.
- `Category` holds menu sections (e.g. "Recommended", "Main Course"), not strict cuisine types.

---

## 📁 Repository Files
| File | Description |
|---|---|
| `DATA_ANALYST_SQL_PROJECT.sql` | Cleaning, schema creation and all analysis queries |
| `Business_Requirements.docx` | Project requirements and star schema (ERD) |
| `Swiggy_Data.csv` | Raw dataset |

---

## ▶️ How to Run
1. Create a MySQL database: `CREATE DATABASE swiggy_db;`
2. Import `Swiggy_Data.csv` into a table named `swiggy_data`.
3. Run `DATA_ANALYST_SQL_PROJECT.sql` from top to bottom.

---

## 👤 Author
**Mungamuri Venkata Gopi Raju**
[LinkedIn](https://www.linkedin.com/in/mungamuri-venkata-gopi-raju-1922802a2/) | [GitHub](https://github.com/mungamurivenkatagopiraju-art)
