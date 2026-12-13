import Std

/- 《昆明市石林风景名胜区保护条例》
昆明市人民代表大会常务委员会 · 索引公布日 2026-09-30，施行日 2026-09-30
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市石林风景名胜区保护条例»

/- 原文
第十三条　各级保护区和禁止相关活动区域的具体界线，由石林风景名胜区管理机构依据《石林风景名胜区总体规划》划定，并设立界桩（碑）。
-/

/- 全文。各保护区与禁活动区由石林管理机构依据总体规划划定并设界标。 -/
def shilinBoundaryDuty13 (managementAgency protectionZone prohibitedActivityArea followsMasterPlan boundaryMarkers : Bool) : Bool := managementAgency && (protectionZone || prohibitedActivityArea) && followsMasterPlan && boundaryMarkers
theorem shilinBoundaryDuty13Positive : shilinBoundaryDuty13 true false true true true = true := rfl
example : shilinBoundaryDuty13 true false true true true = true := rfl
example : shilinBoundaryDuty13 true false true true false = false := rfl

end LocalLaw.«云南省».«昆明市».«昆明市石林风景名胜区保护条例»
