import Std

/- 《辽宁省安全生产条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-05-29
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省安全生产条例»

/- 原文
第三十八条　省、市、县人民政府应当根据本行政区域内的安全生产状况和部门职责，坚持管安全生产必须管职业健康的原则，明确各部门监管范围，并建立安全生产工作协调机制，形成综合监管和行业监管合力；制定有关部门安全生产权力和责任清单，尽职照单免责、失职照单问责。
-/

/- 省、市、县政府部门分工及协调。政府依据本地状况和部门职责，兼顾职业健康，明确部门监管范围、建立协调机制并制定权责清单。 -/
def governmentOversightArranged (localConditionsConsidered departmentFunctionsConsidered
    occupationalHealthIncluded departmentScopeClear coordinationEstablished
    responsibilityListMade : Prop) : Prop :=
  localConditionsConsidered ∧ departmentFunctionsConsidered ∧ occupationalHealthIncluded ∧
    departmentScopeClear ∧ coordinationEstablished ∧ responsibilityListMade

theorem coordinationAndResponsibilityListRequired {a b c d e f : Prop}
    (h : governmentOversightArranged a b c d e f) : e ∧ f := h.2.2.2.2

example : governmentOversightArranged True True True True True True := by
  unfold governmentOversightArranged
  decide

example : ¬ governmentOversightArranged True True True True True False := by
  unfold governmentOversightArranged
  decide

/- 原文
第四十五条　县以上应急管理部门应当组建安全生产专家组，下级应急管理部门可以聘用上级应急管理部门安全生产专家组成员，为安全生产监督管理工作提供咨询、技术、管理等服务。
-/

/- 县以上应急管理部门专家组与下级聘请。县以上应急管理部门应组建专家组，下级应急管理部门可以聘用上级部门专家组成员提供监督管理服务。 -/
def expertGroupRequired (emergencyDepartment countyLevelOrAbove : Prop) : Prop :=
  emergencyDepartment ∧ countyLevelOrAbove

def upperExpertHiringAuthorized
    (lowerDepartment upperGroupMember oversightService : Prop) : Prop :=
  lowerDepartment ∧ upperGroupMember ∧ oversightService

theorem expertHiringRequiresUpperGroupMembership {lower member service : Prop}
    (h : upperExpertHiringAuthorized lower member service) : member := h.2.1

example : expertGroupRequired True True := by
  unfold expertGroupRequired
  decide

example : upperExpertHiringAuthorized True True True := by
  unfold upperExpertHiringAuthorized
  decide

example : ¬ upperExpertHiringAuthorized True False True := by
  unfold upperExpertHiringAuthorized
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省安全生产条例»
