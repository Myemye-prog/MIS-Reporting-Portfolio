-- Customer Support MIS | SQL practice
CREATE TABLE support_tickets (
 ticket_id VARCHAR(10) PRIMARY KEY, created_date DATE, customer_id VARCHAR(15),
 category VARCHAR(50), priority VARCHAR(10), status VARCHAR(20),
 agent_id VARCHAR(10), agent_name VARCHAR(50), resolution_hours DECIMAL(8,2), sla_hours INT
);
-- Import Data/Support_Tickets.csv before running queries.
-- Overall KPIs
SELECT COUNT(*) AS total_tickets,
 SUM(CASE WHEN status='Resolved' THEN 1 ELSE 0 END) AS resolved_tickets,
 SUM(CASE WHEN status='Pending' THEN 1 ELSE 0 END) AS pending_tickets,
 SUM(CASE WHEN status='Escalated' THEN 1 ELSE 0 END) AS escalated_tickets
FROM support_tickets;
-- Category-wise volume
SELECT category, COUNT(*) AS ticket_count FROM support_tickets
GROUP BY category ORDER BY ticket_count DESC;
-- Agent performance
SELECT agent_name, COUNT(*) AS assigned_tickets,
 SUM(CASE WHEN status='Resolved' THEN 1 ELSE 0 END) AS resolved_tickets,
 ROUND(100.0*SUM(CASE WHEN status='Resolved' THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0),2) AS resolution_rate_pct
FROM support_tickets GROUP BY agent_name ORDER BY resolution_rate_pct DESC;
-- Average resolution hours by priority
SELECT priority, ROUND(AVG(resolution_hours),2) AS avg_resolution_hours
FROM support_tickets WHERE status='Resolved' GROUP BY priority;
-- Monthly ticket volume
SELECT EXTRACT(YEAR FROM created_date) AS ticket_year,
 EXTRACT(MONTH FROM created_date) AS ticket_month, COUNT(*) AS ticket_count
FROM support_tickets
GROUP BY EXTRACT(YEAR FROM created_date), EXTRACT(MONTH FROM created_date)
ORDER BY ticket_year, ticket_month;
