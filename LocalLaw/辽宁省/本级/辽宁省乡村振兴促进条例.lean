import Std

/- 《辽宁省乡村振兴促进条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-09-26，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省乡村振兴促进条例»

/- 原文
第二十二条　省、市、县人民政府应当持续深化供销合作社综合改革，强化为农服务功能，支持基层供销社建设，鼓励供销合作社与农村集体经济组织、农民专业合作社融合发展，加强与农民利益联结，加快建成服务农民生产生活的综合平台。
-/

/- 供销合作社综合改革。省、市、县人民政府推进改革时同时承担支持基层供销社建设与鼓励组织融合发展的职责。 -/
def supplyCooperativeActions (supportsLocalBranches encouragesIntegration : Bool) : Bool :=
  supportsLocalBranches && encouragesIntegration

theorem supplyCooperativeNeedsBoth (support integration : Bool) :
    supplyCooperativeActions support integration = true ↔
      support = true ∧ integration = true := by
  cases support <;> cases integration <;> simp [supplyCooperativeActions]

example : supplyCooperativeActions true true = true := rfl
example : supplyCooperativeActions true false = false := rfl

/- 原文
第四十二条　省、市、县人民政府应当落实城乡统筹的社会保障制度，健全城乡居民基本养老保险待遇确定和基础养老金标准正常调整机制，支持农民按照规定参加城乡居民基本养老保险、基本医疗保险，鼓励具备条件的灵活就业人员和农业产业化从业人员参加职工基本养老保险、职工基本医疗保险等社会保险，做好农村特困人员供养工作，加强对农村妇女和老年人以及残疾人、困境儿童等群体的关爱服务，支持发展农村普惠型养老服务和互助性养老。
-/

/- 农业与灵活就业从业人员社会保险。从业人员属于灵活就业或农业产业化从业类别且具备条件的，纳入政府鼓励参保对象。 -/
def encourageEmployeeInsurance (flexible agriculturalIndustrial eligible : Bool) : Bool :=
  (flexible || agriculturalIndustrial) && eligible

theorem employeeInsuranceNeedsEligibility (flexible agriculturalIndustrial eligible : Bool) :
    encourageEmployeeInsurance flexible agriculturalIndustrial eligible = true ↔
      (flexible = true ∨ agriculturalIndustrial = true) ∧ eligible = true := by
  cases flexible <;> cases agriculturalIndustrial <;> cases eligible <;>
    simp [encourageEmployeeInsurance]

example : encourageEmployeeInsurance false true true = true := rfl
example : encourageEmployeeInsurance true true false = false := rfl
example : encourageEmployeeInsurance false false true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省乡村振兴促进条例»
