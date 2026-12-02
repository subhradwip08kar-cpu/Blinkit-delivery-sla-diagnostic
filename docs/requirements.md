# Blinkit Delivery SLA Diagnostic
## Part A - Requirements & KPI Definition

## 1. Stakeholder Grid

The project involves multiple stakeholders who are either responsible for delivery operations, affected by delivery performance, or involved in analysing the data.

| Stakeholder | Interest | Influence | Quadrant | Action |
|---|---|---|---|---|
| Regional Operations Director | Cares a lot | Can change, approve or block the work | Manage Closely | Involve them in operational decisions. |
| Dark-Store Managers | Cares a lot | Can change, approve or block the work | Manage Closely | Discuss operational improvements. |
| Rider-Fleet Lead | Cares a lot | Can change, approve or block the work | Manage Closely | Provide hourly delivery-performance insights. |
| Finance Team | Cares less | Can change, approve or block the work | Keep Satisfied | Share relevant findings when resource allocation or operational costs are involved. |
| Data Team | Cares a lot | Can change, approve or block the work | Manage Closely | Coordinate on data definitions, data quality and KPI calculations. |
| Category Team | Cares a lot | Cannot change, approve or block the work | Keep Informed | Share category-level findings that may help identify delivery patterns. |

**Official-number ownership:**
The Data Team should be consulted regarding the official delivery-time and compliance definitions used in reporting. The Regional Operations Director is the owner of the KPI for this project.

## 2. Questions and Playback

### A. Rewriting the Questions

| Original Question | Improved Question | Why the Original Question Was Poor |
|---|---|---|
| Do you want a bar chart or a line chart? | What kind of comparison do you need to understand delivery performance and make operational decisions? | It focuses on chart selection before understanding the actual business requirement. |
| Should it be real-time? | How frequently do you need delivery-performance information to make effective operational decisions? | It assumes real-time information is necessary. |
| Do you need every late order listed? | What level of detail would help you identify the stores and time periods where delivery performance needs improvement? | It focuses on listing individual orders instead of understanding the operational problem. |

### B. Playback

The Regional Operations Director initially requested a real-time dashboard displaying every late order across all stores. However, after understanding the business requirement, the actual need is to identify which dark-store clusters and operating hours are experiencing poor delivery performance. A weekly analysis is sufficient because daily reporting is not required for operational reviews. Therefore, I will build a weekly delivery-performance diagnostic that analyses SLA compliance across cities, hour bands and product categories. This will help management identify problem areas and make more focused decisions regarding rider allocation, staffing and promotional activities.

## 3. Ask -> Need -> Build

| Ask | Need | Build |
|---|---|---|
| A real-time dashboard of every late order. | Identify problematic clusters and operating hours without relying only on city-wide averages. | A weekly dashboard showing SLA compliance by cluster and hour band. |
| Information about delivery performance across all stores. | Compare delivery performance across different cities and dark-store clusters. | SQL analysis of compliance by city, cluster and hour band. |
| Information to improve delivery performance. | Identify the worst-performing segments and understand where attention is required. | A ranked analysis of cluster-hour combinations and category-level compliance. |

### Need Statement

The Regional Operations Director needs to identify underperforming dark-store clusters and operating hours through a weekly delivery-performance analysis so that resources can be allocated more effectively and delivery SLA compliance can improve.

## 4. KPI Definition

### KPI: Sub-10-Minute Compliance

| Field | Definition |
|---|---|
| **Name** | Sub-10-Minute Compliance |
| **Definition** | The percentage of delivered orders completed within or exactly at the 10-minute delivery promise. |
| **Question Answered** | What percentage of delivered orders are completed within the promised 10-minute delivery time? |
| **Formula** | (Number of delivered orders where `delivery_minutes <= 10` / Total number of delivered orders) × 100 |
| **Counted On** | Delivered orders only. Cancelled orders are excluded because they do not have a delivery time. |
| **Date Used** | `order_date` |
| **Cut By** | City, dark-store cluster, hour band and product category. |
| **Target** | At least 80% compliance in every cluster and every hour band. |
| **Deadline** | End of the next quarter. |
| **Starting Point** | To be completed after Part B, Task 3, using the calculated overall compliance percentage. |
| **Owner** | Regional Operations Director. |
| **Source** | `orders` table in `blinkit_sla.db`. |

### Boundary Note

The definition of on-time delivery must be clearly documented because using `delivery_minutes <= 10` and `delivery_minutes < 10` produces different compliance results.

Under the agreed rule, an order delivered in exactly 10 minutes is considered on time. The project brief's expected overall results demonstrate the impact of this distinction:

- Using `delivery_minutes <= 10`: 79.01% compliance.
- Using `delivery_minutes < 10`: 57.75% compliance.

The difference is significant. Therefore, the `<= 10` rule will be used consistently throughout the project to avoid ambiguity and ensure that the KPI is calculated correctly.

## 5. Decision Log and Scope

### A. Decision Log

| Date | Decision | Roles Involved | Why It Matters |
|---|---|---|---|
| 01-12-2026 | Define an on-time order as one with `delivery_minutes <= 10`. | Project Analyst, Regional Operations Director (requirement specified in the brief). | Establishes a consistent SLA definition and prevents differences in compliance calculations. |
| 01-12-2026 | Use weekly reporting instead of real-time monitoring. | Project Analyst, Regional Operations Director (reporting frequency specified in the brief). | Aligns the analysis with the director's weekly review and avoids building unnecessary real-time functionality. |

*Note: These entries document decisions based on the supplied project requirements; they do not represent independently conducted stakeholder meetings or formal approvals.*

### B. Out of Scope

1. **Real-time dashboard updates:** Real-time monitoring is excluded because the Regional Operations Director has stated that weekly reporting is sufficient for the operational review.

2. **Individual late-order investigation:** The project will focus on identifying underperforming clusters, hour bands and categories rather than creating a detailed list of every late order.


---

**End of Part A 
