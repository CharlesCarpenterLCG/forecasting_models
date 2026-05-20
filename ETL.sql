
--

-- hub_crm_LeadInteraction_key
select top (20) * from [MarsODS2-Daily].[dbo].[sat_crm_LeadInteractions] 
where LeadID = '55f3bf23-1450-4497-9b71-690eb362b9e9'

SELECT * FROM [MarsODS2].[dbo].[vw_MKTG_LeadsMeetings]
where LeadID = 'ccc22c61-2d8c-4094-b229-b2866d1151a6'
ORDER BY Date

SELECT * FROM [MarsODS2].[dbo].[vw_MKTG_LeadsMeetings]
WHERE Date >= '2022-01-01'
ORDER BY Date



SELECT * FROM [MarsODS2-Daily].[dbo].[dim_crm_child] 
WHERE date_entered >= '2022-01-01'
ORDER BY date_entered




SELECT LeadLastStatus,
	   COUNT(*) N,
	   ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM [MarsODS2].[dbo].[vw_MKTG_LeadsMeetings]), 2) AS Pcnt
	   from [MarsODS2].[dbo].[vw_MKTG_LeadsMeetings]
group by LeadLastStatus
order by N desc


SELECT 
    department,
    COUNT(*) AS count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM employees), 2) AS percentage
FROM employees
GROUP BY department;

Select * from (
select * 

)












-------------------
-- Both seem like good sources, fact_BillableEnrollment might be better? 
-- Already aggregated to school and child at week level?
-------------------

-- EnrolledActive, NewEnroll, dim_Time_key, dim_Program_key, dim_School_key, dim_School_SCD_key
select top (20) * from MarsODS.dbo.agg_Enrollment

-- SchoolID, ChildID, AgeID, ProgramID EnrollmentDate, WeekEndingDate, Retained, TrueNewEnrollment, many keys for other dim tables
select top (20) * from [MarsODS].dbo.fact_BillableEnrollment

------------
-- geographics and brand of school
------------

-- geographics and brand of school
select top (20) * from [MarsODS].dbo.dim_School

select top (20) * from [MarsODS].dbo.ds_Open_Requisitions

----------



-- Tour and lead volume
select top (20) * from [MarsODS2].[dbo].[vw_MKTG_LeadsMeetings]

-- school information
select top (20) * from [MarsODS].dbo.dim_School

-- EnrolledActive, NewEnroll,
select top (20) * from MarsODS.dbo.agg_Enrollment

-- SchoolID, ChildID, AgeID, ProgramID EnrollmentDate, WeekEndingDate, Retained, TrueNewEnrollment, many keys for other dim tables
select top (20) * from [MarsODS].dbo.fact_BillableEnrollment

-- LeadID and lead information
select top (20) * from [MarsODS2-Daily].dbo.dim_crm_lead 

-- Child Information
select top (20) * from [MarsODS2-Daily].[dbo].dim_crm_child
