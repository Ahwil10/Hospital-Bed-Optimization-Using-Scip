import pandas as pd

# 1. LOAD DATA
df_patients = pd.read_csv('patients.csv')
df_services = pd.read_csv('services_weekly.csv')
df_schedule = pd.read_csv('staff_schedule.csv')

# 2. PROCESS PATIENTS (Convert Dates to Integer Weeks)
# We assume the "Week" corresponds to the ISO week number of the year 2025
def get_week(date_str):
    try:
        dt = pd.to_datetime(date_str)
        return dt.isocalendar()[1]
    except:
        return 0

df_patients['week_num'] = df_patients['arrival_date'].apply(get_week)

# Select columns: ID, Service, Week, Satisfaction
# We drop rows where week is 0 or invalid
clean_patients = df_patients[df_patients['week_num'] > 0][['patient_id', 'service', 'week_num', 'satisfaction']]

# Save to patients.txt (Space separated, no header)
clean_patients.to_csv('patients.txt', sep=' ', index=False, header=False)
print(f"Generated patients.txt with {len(clean_patients)} rows.")

# 3. PROCESS CAPACITY (Format: Service, Week, Beds)
# Original CSV: week, month, service, available_beds...
clean_capacity = df_services[['service', 'week', 'available_beds']]

# Save to capacity.txt
clean_capacity.to_csv('capacity.txt', sep=' ', index=False, header=False)
print(f"Generated capacity.txt with {len(clean_capacity)} rows.")

# 4. PROCESS STAFF (Aggregate Individual Shifts into Counts)
# We need: Service, Week, DoctorCount, NurseCount, AssistantCount

# Filter for staff who are 'present' (1)
present_staff = df_schedule[df_schedule['present'] == 1]

# Group by Service, Week, and Role
staff_counts = present_staff.groupby(['service', 'week', 'role']).size().reset_index(name='count')

# Pivot the table to get roles as columns
# Index: service, week. Columns: doctor, nurse, nursing_assistant
staff_pivot = staff_counts.pivot_table(
    index=['service', 'week'],
    columns='role',
    values='count',
    fill_value=0
).reset_index()

# Ensure all columns exist even if data is missing
for role in ['doctor', 'nurse', 'nursing_assistant']:
    if role not in staff_pivot.columns:
        staff_pivot[role] = 0

# Select and Order columns for ZIMPL reading
clean_staff = staff_pivot[['service', 'week', 'doctor', 'nurse', 'nursing_assistant']]

# Save to staff.txt
clean_staff.to_csv('staff.txt', sep=' ', index=False, header=False)
print(f"Generated staff.txt with {len(clean_staff)} rows.")
