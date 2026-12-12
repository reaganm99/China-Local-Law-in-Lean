import Std

/- 《新疆维吾尔自治区地质灾害防治条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2019-11-29，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区地质灾害防治条例»

/- 原文
第十八条　县级以上人民政府自然资源主管部门应当会同同级住房和城乡建设、水利、交通运输、应急管理等部门，按照本级地质灾害防治规划，编制年度地质灾害防治方案，报本级人民政府批准，并向社会公布。
-/

/- 年度防治方案报批。自然资源主管部门会同同级有关部门依据本级规划编制，报本级政府批准并向社会公布。 -/
def AnnualPlanComplete (joint localBasis approved published : Bool) : Prop :=
  joint = true ∧ localBasis = true ∧ approved = true ∧ published = true

theorem annualPlanRequiresPublication (joint localBasis approved published : Bool)
    (h : AnnualPlanComplete joint localBasis approved published) : published = true :=
  h.2.2.2

example : AnnualPlanComplete true true true true := by unfold AnnualPlanComplete; decide
example : ¬ AnnualPlanComplete true true true false := by unfold AnnualPlanComplete; decide

/- 原文
第三十一条　有关部门收到对违反本条例规定的行为进行检举、控告的，应当在职权范围内及时调查处理，并向检举、控告人反馈处理结果；无权处理的，应当在五个工作日内移送有权处理的机关，并告知检举、控告人。
-/

/- 无权处理检举控告时的移送。无权处理的部门应在五个工作日内移送有权机关，并告知检举、控告人。 -/
def TransferComplete (workingDays : Nat) (sentToCompetentBody notified : Bool) : Prop :=
  workingDays ≤ 5 ∧ sentToCompetentBody = true ∧ notified = true

theorem transferWithinFiveWorkingDays (days : Nat) (sent notified : Bool)
    (h : TransferComplete days sent notified) : days ≤ 5 :=
  h.1

example : TransferComplete 5 true true := by unfold TransferComplete; decide
example : ¬ TransferComplete 6 true true := by unfold TransferComplete; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区地质灾害防治条例»
