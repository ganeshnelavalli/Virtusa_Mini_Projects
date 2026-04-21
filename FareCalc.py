d={'Economy': 10, 'Premium': 18, 'SUV': 25}
def calculate_fare(km, type, hour):
    if type not in d:
        print("Service not available")
        return None
    if 17<=hour<=20:
        fare=km*d[type]*1.5
    else:
        fare=km*d[type]
    return fare
km=int(input("Enter the distance in KM: "))
type=input("Enter the type of car (Economy, Premium, SUV): ")
hour=int(input("Enter the hour of the day (0-23): "))
fare=calculate_fare(km, type, hour)
print(f"The fare for your ride is: {fare}")