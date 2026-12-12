import Std

/- 《江苏省农产品质量安全条例》
江苏省人民代表大会 · 索引公布日 2026-02-06，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
-/

namespace LocalLaw.«江苏省».«本级».«江苏省农产品质量安全条例»

/- 原文
第五十五条　省农业农村主管部门、市场监管部门依法制定行政处罚裁量基准，规范行使行政处罚裁量权。行政处罚裁量基准应当向社会公布。
-/

/- 省级裁量基准制定与公布。省农业农村主管部门和市场监管部门依法制定行政处罚裁量基准；裁量基准应向社会公布。 -/
def benchmarkRequirementsMet (lawfullyEstablished publiclyDisclosed : Bool) : Bool :=
  lawfullyEstablished && publiclyDisclosed

theorem internalCirculationInsufficient (lawfullyEstablished : Bool) :
    benchmarkRequirementsMet lawfullyEstablished false = false := by
  cases lawfullyEstablished <;> rfl

example : benchmarkRequirementsMet true true = true := rfl
example : benchmarkRequirementsMet false true = false := rfl

/- 原文
第五十七条　上级人民政府应当督促下级人民政府履行农产品质量安全职责，对农产品质量安全责任落实不力、问题突出的地区，可以对其人民政府主要负责人进行责任约谈。
-/

/- 上级政府责任约谈。地区责任落实不力且问题突出时，上级政府可以约谈该地区政府主要负责人。 -/
def mayInterviewPrincipal (weakImplementation prominentProblems : Bool) : Bool :=
  weakImplementation && prominentProblems

theorem interviewRequiresBothConditions (weakImplementation prominentProblems : Bool)
    (eligible : mayInterviewPrincipal weakImplementation prominentProblems = true) :
    weakImplementation = true ∧ prominentProblems = true := by
  cases weakImplementation <;> cases prominentProblems <;> simp_all [mayInterviewPrincipal]

example : mayInterviewPrincipal true true = true := rfl
example : mayInterviewPrincipal true false = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省农产品质量安全条例»
