import Std

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2013-03-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国突发事件应对法》办法»

/- 原文
第十一条　县级以上人民政府应对突发事件的决定、命令，应当报本级人民代表大会常务委员会备案；突发事件应急处置工作结束后，应当向本级人民代表大会常务委员会作出专项工作报告。
-/

/- 县级以上政府的备案和专项工作报告。应对决定和命令须报同级人大常委会备案，处置结束后须向同级人大常委会作专项工作报告。 -/
def oversightCompliant (issuedDecisionOrOrder responseEnded filed reported : Bool) : Prop :=
  (issuedDecisionOrOrder = true → filed = true) ∧
  (responseEnded = true → reported = true)

theorem completedResponseNeedsFilingAndReport (filed reported : Bool) :
    oversightCompliant true true filed reported ↔ filed = true ∧ reported = true := by
  constructor
  · intro compliant
    exact ⟨compliant.1 rfl, compliant.2 rfl⟩
  · intro obligations
    exact ⟨fun _ => obligations.1, fun _ => obligations.2⟩

example : oversightCompliant true false true false := by
  unfold oversightCompliant
  decide

example : ¬ oversightCompliant true true true false := by
  unfold oversightCompliant
  decide

/- 原文
第二十八条　应急预案制定单位应当建立应急演练制度，根据实际情况采取实战演练、桌面推演等方式，组织开展应急演练。
自然灾害或者事故灾难易发、多发地区的应急预案制定单位应当每年至少开展一次有针对性的应急演练。学校、幼儿园应当每年至少开展两次避险和自救互救演练。
-/

/- 应急演练的年度最低次数。易发、多发地区的预案制定单位每年至少开展一次针对性演练，学校和幼儿园每年至少开展两次避险和自救互救演练。两种身份重合时，分别检验相应次数。 -/
def annualDrillsCompliant
    (atRiskPlanMaker schoolOrKindergarten : Bool)
    (targetedDrills avoidanceAndSelfRescueDrills : Nat) : Prop :=
  (atRiskPlanMaker = true → 1 ≤ targetedDrills) ∧
  (schoolOrKindergarten = true → 2 ≤ avoidanceAndSelfRescueDrills)

theorem bothAnnualDrillMinimumsApply (targetedDrills avoidanceAndSelfRescueDrills : Nat) :
    annualDrillsCompliant true true targetedDrills avoidanceAndSelfRescueDrills ↔
    1 ≤ targetedDrills ∧ 2 ≤ avoidanceAndSelfRescueDrills := by
  constructor
  · intro compliant
    exact ⟨compliant.1 rfl, compliant.2 rfl⟩
  · intro minimums
    exact ⟨fun _ => minimums.1, fun _ => minimums.2⟩

example : annualDrillsCompliant true true 1 2 := by
  unfold annualDrillsCompliant
  decide

example : ¬ annualDrillsCompliant true true 1 1 := by
  unfold annualDrillsCompliant
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国突发事件应对法》办法»
