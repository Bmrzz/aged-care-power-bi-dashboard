-- Aged Care Services in the Northern Territory
-- Dataset: AIHW GEN Aged Care Service List, 30 June 2025
-- Tool: DB Browser for SQLite
--
-- Import note:
-- The raw CSV starts with a title row, a blank row, then the real headings.
-- Import it with "Column names in first line" unticked, as raw_sl2025.
-- Columns are then named field1, field2, field3, etc.

-- 1. Create a clean table with only the columns needed for the dashboard.
-- The WHERE clause removes the title row, blank row, and heading row.
CREATE TABLE sl2025 AS
SELECT
    field1  AS service_name,
    field3  AS physical_suburb,
    field4  AS physical_state,
    field7  AS care_type,
    field8  AS residential_places,
    field9  AS home_care_places,
    field10 AS restorative_care_places,
    field11 AS provider_name,
    field12 AS organisation_type,
    field13 AS abs_remoteness,
    field19 AS lga_name_2023
FROM raw_sl2025
WHERE field1 NOT IN ('Service List 2025 - Australia', '', 'Service Name');

-- 2. Check the clean table.
SELECT service_name, physical_state, care_type
FROM sl2025
LIMIT 5;

-- 3. How many aged care services are in the NT?
-- Result: 71
SELECT COUNT(*) AS nt_services
FROM sl2025
WHERE physical_state = 'NT';

-- 4. How many residential places are in the NT?
-- Result: 728
SELECT SUM(residential_places) AS nt_residential_places
FROM sl2025
WHERE physical_state = 'NT';

-- 5. How many home care places are in the NT?
-- Result: 642
SELECT SUM(home_care_places) AS nt_home_care_places
FROM sl2025
WHERE physical_state = 'NT';

-- 6. How many restorative care places are in the NT?
-- Result: 94
-- Total NT places: 728 + 642 + 94 = 1,464
SELECT SUM(restorative_care_places) AS nt_restorative_places
FROM sl2025
WHERE physical_state = 'NT';

-- 7. Which care types have the most NT services?
-- Result: Home Care is biggest, with 35 services.
SELECT care_type, COUNT(*) AS services
FROM sl2025
WHERE physical_state = 'NT'
GROUP BY care_type
ORDER BY services DESC;

-- 8. Which providers run the most NT services?
SELECT provider_name, COUNT(*) AS services
FROM sl2025
WHERE physical_state = 'NT'
GROUP BY provider_name
ORDER BY services DESC
LIMIT 5;

-- 9. Which suburbs/towns have the most NT services?
-- Result: Alice Springs is first, with 10 services.
-- Note: Darwin services are split across suburb names.
SELECT physical_suburb, COUNT(*) AS services
FROM sl2025
WHERE physical_state = 'NT'
GROUP BY physical_suburb
ORDER BY services DESC
LIMIT 5;

-- 10. How many aged care services are in Australia?
-- Result: 5,378
-- NT share: 71 / 5,378 = about 1.32%
SELECT COUNT(*) AS australia_services
FROM sl2025;
