# ==========================================
# HOSPITAL OPTIMIZATION MODEL (Stage 2)
# ==========================================

# --- 1. DEFINE SETS ---
# Read Service names from col 1 of capacity.txt
set Services := { read "capacity.txt" as "<1s>" };

# Read Weeks from col 2 of capacity.txt
set Weeks := { read "capacity.txt" as "<2n>" };

# Read Patient IDs from col 1 of patients.txt
set Patients := { read "patients.txt" as "<1s>" };

# --- 2. DEFINE PARAMETERS ---
param K := 5;   # Patients per Doctor
param L := 8;   # Patients per Nurse
param M := 10;  # Patients per Assistant

# Patient Data: ID(1), Service(2), Week(3), Satisfaction(4)
param p_service[Patients]    := read "patients.txt" as "<1s> 2s";
param p_week[Patients]       := read "patients.txt" as "<1s> 3n";
param satisfaction[Patients] := read "patients.txt" as "<1s> 4n";

# Bed Capacity: Service(1), Week(2), Beds(3)
param beds_available[Services * Weeks] := read "capacity.txt" as "<1s, 2n> 3n" default 0;

# Staff Counts: Service(1), Week(2), Doc(3), Nurse(4), Assist(5)
param doc_count[Services * Weeks]    := read "staff.txt" as "<1s, 2n> 3n" default 0;
param nurse_count[Services * Weeks]  := read "staff.txt" as "<1s, 2n> 4n" default 0;
param assist_count[Services * Weeks] := read "staff.txt" as "<1s, 2n> 5n" default 0;

# --- 3. VARIABLES ---
var x[Patients] binary;

# --- 4. OBJECTIVE ---
maximize TotalEfficiency: sum <p> in Patients: x[p] * satisfaction[p];

# --- 5. CONSTRAINTS ---
subto BedLimit:
    forall <s> in Services:
    forall <w> in Weeks:
        sum <p> in Patients with p_service[p] == s and p_week[p] == w: x[p] <= beds_available[s, w];

subto DoctorLimit:
    forall <s> in Services:
    forall <w> in Weeks:
        sum <p> in Patients with p_service[p] == s and p_week[p] == w: x[p] <= doc_count[s, w] * K;

subto NurseLimit:
    forall <s> in Services:
    forall <w> in Weeks:
        sum <p> in Patients with p_service[p] == s and p_week[p] == w: x[p] <= nurse_count[s, w] * L;

subto AssistLimit:
    forall <s> in Services:
    forall <w> in Weeks:
        sum <p> in Patients with p_service[p] == s and p_week[p] == w: x[p] <= assist_count[s, w] * M;
