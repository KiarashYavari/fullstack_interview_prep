# Requirements
# 1. Only consider orders with status == "paid".
# 2. Calculate each customer's total spending.
# 3. Count the number of paid orders per customer.
# 4. Sort customers by total spending in descending order.
# 5. If two customers have the same total spending, sort by customer_id alphabetically.
# 6. Return only the top limit customers.

# Example Input:
orders = [
    {"order_id": 1, "customer_id": "A", "amount": 40, "status": "paid"},
    {"order_id": 2, "customer_id": "B", "amount": 90, "status": "paid"},
    {"order_id": 3, "customer_id": "A", "amount": 35, "status": "paid"},
    {"order_id": 4, "customer_id": "C", "amount": 120, "status": "pending"},
    {"order_id": 5, "customer_id": "C", "amount": 75, "status": "paid"},
    {"order_id": 6, "customer_id": "A", "amount": 25, "status": "refunded"},
]

# Expected output:
[
    {"customer_id": "B", "total_spent": 90, "order_count": 1},
    {"customer_id": "A", "total_spent": 75, "order_count": 2},
    {"customer_id": "C", "total_spent": 75, "order_count": 1}
]

import heapq

def top_customers(orders: list[dict], limit: int = 3) -> list[dict]:
    if orders == []:
        print("no orders provided!")
        return []
    customer_total_spending = {}
    # only consider orders with paod status
    for order in orders:
        if order["status"] == "paid":
            customer_id = order['customer_id']
            # calculate each customers total spending
            if customer_id in customer_total_spending:
                customer_total_spending[order['customer_id']]['total_spent'] += order['amount']
                customer_total_spending[order['customer_id']]['order_count'] += 1
            else:
                customer_total_spending[order['customer_id']] = {'total_spent': order['amount'], 'order_count':1}
    
    # Sort customers by total spending in descending order
    heap = []
    sorted_orders = []
    for c_id, info in customer_total_spending.items():
        spent = info["total_spent"]
        count = info["order_count"]
        # print(f"spent is {spent} and count is {count}")
        heapq.heappush(heap, [-spent, c_id, count])
        
          
    while heap and len(sorted_orders) < limit:
        spent, c_id, count = heapq.heappop(heap)
        sorted_orders.append({"customer_id":c_id,"total_spent": -spent,"order_count": count})
        
        
    return sorted_orders
            
print(top_customers(orders, 3))