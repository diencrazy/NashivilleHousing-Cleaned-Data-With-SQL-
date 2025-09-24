/*

CLeaning Data in SQL Queries

*/

Select *
From PorfolioProject.dbo.NashvillleHousing 

----------------------------------------------------------------------------------

-- Standardize Date Format

Select SaleDateCoverted, CONVERT(Date, SaleDate)
From PorfolioProject.dbo.NashvillleHousing 

Update NashvillleHousing
SET SaleDate = CONVERT(Date, SaleDate)

ALTER TABLE NashvillleHousing
Add SaleDateCoverted Date;

Update NashvillleHousing
SET SaleDateCoverted = CONVERT(Date, SaleDate)

----------------------------------------------------------------------------------

-- Populate Property Address data

Select *
From PorfolioProject.dbo.NashvillleHousing
-- Where PropertyAddress is null
Order By ParcelID


Select a.ParcelID,a.PropertyAddress, b.ParcelID, b.PropertyAddress, ISNULL(a.PropertyAddress,b.PropertyAddress)
From PorfolioProject.dbo.NashvillleHousing a
Join PorfolioProject.dbo.NashvillleHousing b
ON a.ParcelID = b.ParcelID AND a.[UniqueID ] <> b.[UniqueID ]
WHERE a.PropertyAddress is null

Update a
SET PropertyAddress = ISNULL(a.PropertyAddress,b.PropertyAddress)
From PorfolioProject.dbo.NashvillleHousing a
Join PorfolioProject.dbo.NashvillleHousing b
ON a.ParcelID = b.ParcelID AND a.[UniqueID ] <> b.[UniqueID ]
WHERE a.PropertyAddress is null


----------------------------------------------------------------------------------

-- Breaking out Address into Individual Columns (Address, City, State)

Select PropertyAddress
From PorfolioProject.dbo.NashvillleHousing
-- Where PropertyAddress is null
-- Order By ParcelID

SELECT
SUBSTRING(PropertyAddress, 1, CHARINDEX(',', PropertyAddress)-1) as Address,
SUBSTRING(PropertyAddress, CHARINDEX(',', PropertyAddress)+1, LEN(PropertyAddress)) as City
FROM PorfolioProject.dbo.NashvillleHousing

ALTER TABLE NashvillleHousing
Add PropertySplitAddress Nvarchar(255);

Update NashvillleHousing
SET PropertySplitAddress = SUBSTRING(PropertyAddress, 1, CHARINDEX(',', PropertyAddress)-1)

ALTER TABLE NashvillleHousing
Add PropertySplitCity Nvarchar(255);

Update NashvillleHousing
SET PropertySplitCity = SUBSTRING(PropertyAddress, CHARINDEX(',', PropertyAddress)+1, LEN(PropertyAddress))

SELECT *
FROM PorfolioProject.dbo.NashvillleHousing

SELECT OwnerAddress
FROM PorfolioProject.dbo.NashvillleHousing

SELECT 
PARSENAME(REPLACE(OwnerAddress, ',', '.'),1),
PARSENAME(REPLACE(OwnerAddress, ',', '.'),2),
PARSENAME(REPLACE(OwnerAddress, ',', '.'),3)
FROM PorfolioProject.dbo.NashvillleHousing

ALTER TABLE NashvillleHousing
Add OwnerSplitAddress Nvarchar(255);

Update NashvillleHousing
SET OwnerSplitAddress = PARSENAME(REPLACE(OwnerAddress, ',', '.'),3)

ALTER TABLE NashvillleHousing
Add OwnerSplitCity Nvarchar(255);

Update NashvillleHousing
SET OwnerSplitCity = PARSENAME(REPLACE(OwnerAddress, ',', '.'),2)

ALTER TABLE NashvillleHousing
Add OwnerSplitState Nvarchar(255);

Update NashvillleHousing
SET OwnerSplitState = PARSENAME(REPLACE(OwnerAddress, ',', '.'),1)

SELECT *
FROM PorfolioProject.dbo.NashvillleHousing


----------------------------------------------------------------------------------

-- Change Y and N to Yes and No in "Sold as Vacant" field

SELECT DISTINCT(SoldAsVacant), Count(SoldAsVacant)
FROM PorfolioProject.dbo.NashvillleHousing
GROUP BY SoldAsVacant
Order By 2

SELECT SoldAsVacant,
CASE WHEN SoldAsVacant = 'Y' Then 'Yes'
	 WHEN SoldAsVacant = 'N' Then 'No'
	 ELSE SoldAsVacant 
	 END
FROM PorfolioProject.dbo.NashvillleHousing

Update NashvillleHousing
SET 
SoldAsVacant = CASE WHEN SoldAsVacant = 'Y' Then 'Yes'
	 WHEN SoldAsVacant = 'N' Then 'No'
	 ELSE SoldAsVacant 
	 END



----------------------------------------------------------------------------------

-- Remove Duplicates 

WITH RowNumCTE AS (
SELECT *,
	ROW_NUMBER() Over (
	PARTITION BY ParcelID, LandUse, PropertyAddress, SaleDate, SalePrice, LegalReference
	ORDER BY UniqueID) row_num
FROM PorfolioProject.dbo.NashvillleHousing)
--DELETE
SELECT *
FROM RowNumCTE
WHERE row_num > 1

-- Order By PropertyAddress


SELECT *
FROM PorfolioProject.dbo.NashvillleHousing




----------------------------------------------------------------------------------

-- Delete Unused Columns

SELECT *
FROM PorfolioProject.dbo.NashvillleHousing

ALTER TABLE PorfolioProject.dbo.NashvillleHousing
DROP COLUMN PropertyAddress, OwnerAddress, TaxDistrict

ALTER TABLE PorfolioProject.dbo.NashvillleHousing
DROP COLUMN SaleDate


