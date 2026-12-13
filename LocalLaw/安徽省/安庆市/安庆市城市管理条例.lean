import Std

/- 《安庆市城市管理条例》
安庆市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
-/

namespace LocalLaw.«安徽省».«安庆市».«安庆市城市管理条例»

/- 原文
第六条　市、县级人民政府城市管理主管部门依法履行城市管理综合执法职责，集中行使城市管理行政处罚权。
依法已由城市管理主管部门相对集中行使行政处罚权的，有关城市管理部门应当继续行使监督管理权，协助和配合城市管理主管部门行使相对集中行政处罚权。
-/

/- 第二款。行政处罚权依法相对集中后，有关城市管理部门应继续监管并协助配合执法 -/
def departmentDutiesMet (lawfullyConcentrated continuesSupervision aidsEnforcement : Bool) : Bool :=
  !lawfullyConcentrated || (continuesSupervision && aidsEnforcement)

theorem concentratedPenaltyPreservesDepartmentDuties
    (continuesSupervision aidsEnforcement : Bool)
    (compliant : departmentDutiesMet true continuesSupervision aidsEnforcement = true) :
    continuesSupervision = true ∧ aidsEnforcement = true := by
  simpa [departmentDutiesMet] using compliant

example : departmentDutiesMet true true true = true := by decide
example : departmentDutiesMet true false true = false := by decide

end LocalLaw.«安徽省».«安庆市».«安庆市城市管理条例»
