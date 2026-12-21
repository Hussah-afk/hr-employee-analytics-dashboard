Attrition Count = CALCULATE(COUNTROWS('hr_raw csv'), 'hr_raw csv'[Attrition] = "Yes")

Attrition Rate % = DIVIDE([Attrition Count], [Total Headcount], 0)

Avg Monthly Income = AVERAGE('hr_raw csv'[MonthlyIncome])

Total Headcount = COUNTROWS('hr_raw csv')