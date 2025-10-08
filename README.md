# 🧹 Data Cleaning in SQL — Nashville Housing Project

## 📄 Overview
This project demonstrates **data cleaning and preprocessing using SQL Server** on a real-world dataset: *Nashville Housing Data*.  
The goal is to standardize, correct, and organize raw data into a clean and analysis-ready format.

---

## 🧠 Objectives
- Standardize inconsistent data formats  
- Handle missing or null values  
- Split and organize address data into separate columns  
- Normalize categorical variables  
- Remove duplicate records  
- Drop unnecessary columns for analysis  

---

## 🗂 Dataset
**Table:** `PortfolioProject.dbo.NashvilleHousing`

Each record represents a real estate transaction in the Nashville area, including details such as:
- Property address and owner address  
- Sale date and sale price  
- Land use and legal reference information  
- Ownership and sale condition (Sold as Vacant)

---

## 🛠 Steps Performed

### 1️⃣ Standardize Date Format
```sql
ALTER TABLE NashvilleHousing
ADD SaleDateConverted DATE;

UPDATE NashvilleHousing
SET SaleDateConverted = CONVERT(Date, SaleDate);
