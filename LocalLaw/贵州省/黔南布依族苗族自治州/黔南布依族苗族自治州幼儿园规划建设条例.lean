import Std

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
黔南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2021-10-29，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
-/

namespace LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州幼儿园规划建设条例»

/- 原文
第九条　县（市）人民政府应当按照国家、省、自治州有关规定，结合实际合理规划布局农村幼儿园，完善农村学前教育公共服务体系。
每个乡（镇）应当至少设置一所公办中心幼儿园，常住人口3万人以上的乡（镇）原则上建设2所以上公办幼儿园。
常住人口2000人以上且有实际需求的村，应当优先利用村级小学富余校舍等资源建设村级公办幼儿园；居住集中的可以独立建园，人口较少或者居住分散的可以建设分园或者联合建园。
-/

/- 乡镇公办中心幼儿园及公办园数量。每个乡镇至少一所公办中心园，常住人口达到三万的乡镇原则上至少两所公办园。 -/
def townKindergartenDefault (residents publicCenters publicOthers : Nat) : Bool :=
  decide (1 ≤ publicCenters) &&
    (decide (residents < 30000) || decide (2 ≤ publicCenters + publicOthers))

theorem townAtThresholdWithOnePublicKindergartenFailsDefault :
    townKindergartenDefault 30000 1 0 = false := by decide

example : townKindergartenDefault 30000 1 1 = true := by decide
example : townKindergartenDefault 29999 0 2 = false := by decide
example : townKindergartenDefault 29999 1 0 = true := by decide

/- 原文
第十条　教育行政部门组织编制幼儿园布局专项规划，应当综合考虑本行政区域规划居住的人口规模、分布以及交通、环境和城镇化进程等因素，按照国家和省有关规定，科学确定幼儿园的服务半径、建设数量及规模。
编制幼儿园布局专项规划，应当向社会公开征求意见和建议，征求意见和建议的公示时间不得少于30日。
-/

/- 幼儿园布局专项规划征求意见。编制专项规划须向社会公开征求意见和建议，公示不少于三十日。 -/
def planConsultation (publicConsultation : Bool) (noticeDays : Nat) : Bool :=
  publicConsultation && decide (30 ≤ noticeDays)

theorem consultationBelowThirtyDaysFails (days : Nat) (short : days < 30) :
    planConsultation true days = false := by
  simp [planConsultation, Nat.not_le_of_lt short]

example : planConsultation true 30 = true := by decide
example : planConsultation false 40 = false := by decide

end LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州幼儿园规划建设条例»
