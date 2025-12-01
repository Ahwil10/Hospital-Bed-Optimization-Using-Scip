# Project: Optimizing Hospital Bed Utilization

**Type:** Individual Project  
**Duration:** 5 weeks  
**Dataset:** [Hospital Beds Management (Kaggle)](https://www.kaggle.com/)

## Objective
The goal of this project is to use the **Hospital Beds Management** dataset to analyze hospital capacity and develop an **optimization-based approach** to improve how hospital beds are allocated among departments.

The specific goals are to:
* Evaluate **current hospital occupancy** and **staff availability**.
* Identify **inefficiencies** in the use of resources.
* Propose **data-driven decisions** to reduce unmet demand or overuse of resources.
* Test different **what-if scenarios** (e.g., demand growth).

## Dataset Overview
**Source:** Hospital Beds Management (Kaggle)

This collection of synthetic hospital datasets simulates real-world operations for a medium-sized hospital. The data allows for exploration of personnel deployment, patient demand, and service-level performance.

The dataset consists of four CSV files:
1.  `hospital_staff.csv` – List of hospital staff
2.  `hospital_patients.csv` – Patient records
3.  `hospital_service_weekly.csv` – Weekly service-level data
4.  `hospital_staff_schedule.csv` – Weekly schedule

## Modeling Framework
Design and implement a **linear or mixed-integer linear programming (LP/MILP)** model to optimize the allocation of hospital beds.

### Decision Variables
* $x_i$: Number of beds allocated to department $i$.

### Parameters
* $cap_i$: Maximum available beds in department $i$.
* $demand_i$: Required beds for department $i$.
* $penalty\_unmet_i$: Penalty cost for unmet demand in department $i$.

### Objective Functions
The model should explore the following optimization goals:

**Option A: Minimize Unmet Demand**
$$\min Z = \sum_{i} penalty\_unmet_i (demand_i - x_i)$$

**Option B: Maximize Efficiency**
$$\max Z = \sum_{i} \frac{x_i}{cap_i}$$

**Option C: Combined Objective**
Combine objectives via a weighted sum (e.g., minimize penalties + small term to prefer higher occupancy).

### Constraints
1.  **Capacity:** $x_i \leq cap_i$
2.  **Non-negativity:** $x_i \geq 0$

## Scenario Analysis
The project requires analyzing and comparing two specific cases:

1.  **Baseline:** Using current year data.
2.  **Demand Surge (+10%):** Simulating an epidemic or seasonal peak.

**Comparison Metrics:**
* Total unmet demand.
* Occupancy efficiency.

## Deliverables and Deadlines

| Stage | Deliverable | Content | Due Date |
| :--- | :--- | :--- | :--- |
| **1. Problem Definition & Data Analysis** | Short report (2–3 pages) | Dataset analysis, key statistics, problem definition | 07/11/2025 |
| **2. Model Formulation & Implementation** | **ZIMPL/SCIP files** + 2-page explanation | Mathematical formulation and solver results (baseline) | 18/11/2025 |
| **3. Results & Scenarios** | Final report (5–6 pages) | Results of all scenarios and discussion | 28/11/2025 |
| **4. Oral Presentation** | 10–12 min presentation + slides | Summary of work and recommendations | 05/12/2025 |
