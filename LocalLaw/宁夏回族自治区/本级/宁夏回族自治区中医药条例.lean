import Std

/- 《宁夏回族自治区中医药条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2020-11-25，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区中医药条例»

/- 原文
第四条　县级以上人民政府应当将中医药事业纳入国民经济和社会发展规划，将中医药事业发展经费纳入本级财政预算，建立健全中医药管理、服务和保障体系，统筹推进中医药事业发展。
-/

/- 县级以上人民政府的规划、预算及保障责任。将中医药事业列入发展规划，将发展经费列入本级财政预算，并建立健全管理、服务和保障体系。 -/
def developmentDutiesMet (inPlan inLocalBudget management services safeguards : Bool) : Bool :=
  inPlan && inLocalBudget && management && services && safeguards

theorem developmentDutiesRequireBudget (p m s g : Bool) :
    developmentDutiesMet p false m s g = false := by
  cases p <;> rfl

example : developmentDutiesMet true true true true true = true := rfl
example : developmentDutiesMet true false true true true = false := rfl

/- 原文
第十二条　政府举办的中医医疗机构不得擅自合并、撤销或者改变中医医疗性质。确需合并、撤销或者改变中医医疗性质的，应当征求上一级人民政府中医药主管部门的意见。设区的市人民政府中医药主管部门对县级人民政府设立的中医医疗机构合并、撤销或者改变中医医疗性质的意见，应当报自治区人民政府中医药主管部门备案。
-/

/- 政府举办的中医医疗机构变更程序。确需合并、撤销或者改变中医医疗性质的，应当征求上一级人民政府中医药主管部门的意见。设区的市主管部门对县级政府设立机构作出的意见还须报自治区主管部门备案。 -/
def institutionalChangeProcedureMet
    (necessary soughtSuperiorOpinion cityOpinionOnCountyInstitution filedWithRegion : Bool) : Bool :=
  necessary && soughtSuperiorOpinion && (!cityOpinionOnCountyInstitution || filedWithRegion)

theorem cityOpinionRequiresFiling (necessary sought : Bool) :
    institutionalChangeProcedureMet necessary sought true false = false := by
  cases necessary <;> cases sought <;> rfl

example : institutionalChangeProcedureMet true true true true = true := rfl
example : institutionalChangeProcedureMet true true true false = false := rfl
example : institutionalChangeProcedureMet true true false false = true := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区中医药条例»
