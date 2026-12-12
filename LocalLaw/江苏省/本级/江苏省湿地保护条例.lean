import Std

/- 《江苏省湿地保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
-/

namespace LocalLaw.«江苏省».«本级».«江苏省湿地保护条例»

/- 原文
第四条　县级以上地方人民政府对本行政区域内的湿地保护负责，将湿地保护纳入国民经济和社会发展规划，加大湿地保护投入，加强湿地保护协调工作，研究解决湿地保护工作中的重大问题，并将开展湿地保护工作所需经费按照事权划分原则列入本级财政预算。
乡镇人民政府（街道办事处）组织群众做好湿地保护相关工作，村（居）民委员会依法予以协助。
-/

/- 湿地保护经费。县级以上地方政府按事权划分将湿地保护工作所需经费列入本级财政预算。 -/
def wetlandBudgetRequired (countyOrAbove wetlandWorkCost assignedToThisLevel : Bool) : Bool :=
  countyOrAbove && wetlandWorkCost && assignedToThisLevel

theorem budgetRequiredForAssignedWetlandCosts :
    wetlandBudgetRequired true true true = true := rfl

example : wetlandBudgetRequired true true false = false := rfl
example : wetlandBudgetRequired false true true = false := rfl

/- 原文
第十七条　省林业、标准化主管部门会同省自然资源、水行政、住房城乡建设、生态环境、农业农村主管部门，可以依法组织对湿地保护相关国家标准未作规定的事项制定地方标准并备案。
-/

/- 湿地地方标准制定备案。国家标准未作规定的事项，由省林业、标准化主管部门会同列举主管部门依法组织制定地方标准并备案。 -/
def wetlandLocalStandardPermitted
    (nationalStandardCovers jointProvincialAction lawfulProcedure : Bool) : Bool :=
  !nationalStandardCovers && jointProvincialAction && lawfulProcedure

theorem localStandardForUncoveredMatter :
    wetlandLocalStandardPermitted false true true = true := rfl

example : wetlandLocalStandardPermitted true true true = false := rfl
example : wetlandLocalStandardPermitted false false true = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省湿地保护条例»
