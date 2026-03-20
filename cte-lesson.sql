/*
A comparison of CTEs vs table subqueries vs temp tables
*/

-- Temp tables
 drop table if exists #patientsByDate;
 SELECT
            ps.AdmittedDate    
            ,COUNT(*) AS NumberOfPatientsEachDay
            ,SUM(ps.Tariff) AS TotalTariffEachDay
INTO #patientsByDate
        FROM PatientStay ps
        GROUP BY ps.AdmittedDate;
 
-- select * from #patientsByDate;

 SELECT
    ppd.AdmittedDate
    ,ppd.NumberOfPatientsEachDay
    ,ppd.TotalTariffEachDay
    ,SUM(ppd.TotalTariffEachDay) OVER (ORDER BY ppd.AdmittedDate) AS RunningTariff
    ,SUM(ppd.NumberOfPatientsEachDay) OVER (ORDER BY ppd.AdmittedDate) AS CumulativePatients
FROM #patientsByDate ppd
ORDER BY ppd.AdmittedDate;
 
-- Table subqueries
 SELECT 
    ppd.AdmittedDate
    ,ppd.NumberOfPatientsEachDay
    ,ppd.TotalTariffEachDay
    ,SUM(ppd.TotalTariffEachDay) OVER (ORDER BY ppd.AdmittedDate) AS RunningTariff
    ,SUM(ppd.NumberOfPatientsEachDay) OVER (ORDER BY ppd.AdmittedDate) AS CumulativePatients
     FROM
(SELECT
            ps.AdmittedDate    
            ,COUNT(*) AS NumberOfPatientsEachDay
            ,SUM(ps.Tariff) AS TotalTariffEachDay
        FROM PatientStay ps
        GROUP BY ps.AdmittedDate) AS ppd


-- CTEs
 
WITH
    cte
    AS
    (
        SELECT
            ps.AdmittedDate    
            ,COUNT(*) AS NumberOfPatientsEachDay
            ,SUM(ps.Tariff) AS TotalTariffEachDay
        FROM PatientStay ps
        GROUP BY ps.AdmittedDate
    )

SELECT
    cte.AdmittedDate
    ,cte.NumberOfPatientsEachDay
    ,cte.TotalTariffEachDay
    ,SUM(cte.TotalTariffEachDay) OVER (ORDER BY cte.AdmittedDate) AS RunningTariff
    ,SUM(cte.NumberOfPatientsEachDay) OVER (ORDER BY cte.AdmittedDate) AS CumulativePatients
FROM cte
ORDER BY cte.AdmittedDate;


-- CTEs with 2 steps
 
WITH
    cte
    AS
    (
        SELECT
            ps.AdmittedDate    
            ,COUNT(*) AS NumberOfPatientsEachDay
            ,SUM(ps.Tariff) AS TotalTariffEachDay
        FROM PatientStay ps
        GROUP BY ps.AdmittedDate
    ),
    cte2 AS
    (select * from cte)

SELECT
    cte2.AdmittedDate
    ,cte2.NumberOfPatientsEachDay
    ,cte2.TotalTariffEachDay
    ,SUM(cte2.TotalTariffEachDay) OVER (ORDER BY cte2.AdmittedDate) AS RunningTariff
    ,SUM(cte2.NumberOfPatientsEachDay) OVER (ORDER BY cte2.AdmittedDate) AS CumulativePatients
FROM cte2
ORDER BY cte2.AdmittedDate;
 

-- CTEs2 
WITH
    cte (AdmittedDate,NumberOfPatientsEachDay,TotalTariffEachDay)
    AS
    (
        SELECT
            ps.AdmittedDate    
            ,COUNT(*) --AS NumberOfPatientsEachDay
            ,SUM(ps.Tariff) --AS TotalTariffEachDay
        FROM PatientStay ps
        GROUP BY ps.AdmittedDate
    )

SELECT
    cte.AdmittedDate
    ,cte.NumberOfPatientsEachDay
    ,cte.TotalTariffEachDay
    ,SUM(cte.TotalTariffEachDay) OVER (ORDER BY cte.AdmittedDate) AS RunningTariff
    ,SUM(cte.NumberOfPatientsEachDay) OVER (ORDER BY cte.AdmittedDate) AS CumulativePatients
FROM cte
ORDER BY cte.AdmittedDate;
 
