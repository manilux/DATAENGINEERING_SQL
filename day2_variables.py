
first_name = input("Enter first name: ").strip()
middle_name_text = input("Enter middle name (optional): ").strip()
last_name = input("Enter last name: ").strip()
experience_text = input("Enter experience in whole years: ").strip()
salary_text = input("Enter monthly salary: ").strip()

try:
    experience = int(experience_text)
    salary = float(salary_text)

    if not first_name or not last_name:
        print("First name and last name are required.")

    elif experience < 0 or salary < 0:
        print("Experience and salary cannot be negative.")

    else:
        middle_name = middle_name_text or None

        full_name = " ".join(
            name
            for name in [first_name, middle_name, last_name]
            if name
        )

        print("\n--- Employee Profile ---")
        print("Full name:", full_name)
        print("Experience:", experience, "years")
        print("Monthly salary:", salary)
        print("Profile validation successful.")

except ValueError:
    print("Invalid input! Enter whole years of experience and a valid salary.")
