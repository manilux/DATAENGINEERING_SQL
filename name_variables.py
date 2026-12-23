
first_name = input("Enter the first name: ").strip()
middle_name_text = input("Enter the middle name (optional): ").strip()
last_name = input("Enter the last name: ").strip()
employees_experience = input("Enter the employee's experience in whole years: ").strip()
salary = input("Enter the monthly salary: ").strip()

try:
    experience_years = int(employees_experience)
    monthly_salary = float(salary)

    if not first_name or not last_name:
        print("First name and last name are required.")

    elif experience_years < 0 or monthly_salary < 0:
        print("Negative inputs cannot be accepted.")

    else:
        middle_name = middle_name_text or None

        full_name = " ".join(
            name
            for name in [first_name, middle_name, last_name]
            if name
        )

        print("\n--- Employee Profile ---")
        print("Full name:", full_name)
        print("Experience:", experience_years, "years")
        print("Monthly salary:", monthly_salary)
        print("You have entered the correct values.")

except ValueError:
    print("Invalid input! Enter whole years of experience and a valid salary.")



