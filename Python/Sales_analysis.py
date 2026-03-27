# =========================================
# Sales Data Analysis Project
# Author: Aditya Raj
# Description: Python Analysis on Sales Data
# =========================================


import csv 

# Datasheet File Path = "Python/Sales_data.csv"

# View datasheet
with open("Python/Sales_data.csv", "r") as file:
    content = file.read()
    print(content)

# Read datasheet 
Sales_data = []
Profit_data = []
Customers = {}
Products = {}
with open("Python/Sales_data.csv", "r") as file:
    Table = csv.DictReader(file)
    for data in Table:
        Sales_data.append(int(data['Sales']))
        Profit_data.append(int(data['Profit']))
        key1 = data['Customer_Name']
        key2 = data['Product']
        value = int(data['Sales'])
        Customers[key1] = value
        Products[key2] = value

# Total Calculation
def Total(sales_list):
    total = 0
    for data in sales_list:
        total += data
    return total

# Highest Calculation
def Highest(sales_list):
    for data in sales_list:
        return max(sales_list)
    
# Average Calculation
def Average(sales_list):
    average = sum(sales_list) / len(sales_list)
    return average

# Top Calculation
def Top(dict):
    maximum = max(dict.values())
    for key , value in dict.items():
        if(value == maximum):
            return key
        




# Output
print(f"Total Sales - Rs.{Total(Sales_data)}")
print(f"Total Profit - Rs.{Total(Profit_data)}")
print(f"Highest Sale - Rs.{Highest(Sales_data)}")
print(f"Highest Profit - Rs.{Highest(Profit_data)}")
print(f"Average Sales - Rs.{Average(Sales_data)}")
print(f"Average Profit - Rs.{Average(Profit_data)}")
print(f"Top Customer - {Top(Customers)}")
print(f"Most Sold Product - {Top(Products)}")