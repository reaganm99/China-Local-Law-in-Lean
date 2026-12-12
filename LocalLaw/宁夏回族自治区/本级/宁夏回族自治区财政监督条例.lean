import Std

/- 《宁夏回族自治区财政监督条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-03-26，施行日 2019-03-26
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区财政监督条例»

/- 原文
第十三条　财政部门根据监督工作的需要，可以聘请具备相应资格的机构或者专业人员，协助开展财政监督工作。
财政部门进行监督时，应当出示行政执法证件，财政监督人员不得少于二人。
-/

/- 第二款。财政部门进行监督时，应出示行政执法证件，财政监督人员至少二人。 -/
def supervisionRequirements (credentialsShown : Bool) (supervisors : Nat) : Prop :=
  credentialsShown = true ∧ 2 ≤ supervisors

theorem oneSupervisorInsufficient (credentialsShown : Bool) :
    ¬ supervisionRequirements credentialsShown 1 := by
  intro requirements
  exact (by decide : ¬ 2 ≤ 1) requirements.2

example : supervisionRequirements true 2 := by unfold supervisionRequirements; decide
example : ¬ supervisionRequirements false 3 := by unfold supervisionRequirements; decide

/- 原文
第十六条　财政部门在监督结束前，应当书面征求被监督对象的意见。
被监督对象对财政监督的基本情况、认定的事实、发现的问题和相关证据、材料有异议的，应当自收到征求意见函之日起十日内，将书面意见送交财政部门。被监督对象未在规定期限内提出异议的，视为无异议。
财政部门应当自收到被监督对象的书面意见之日起十日内，对其进行复核，并将复核结果书面告知被监督对象。
-/

/- 书面异议与复核期限。被监督对象应在收到征求意见函之日起十日内送交书面异议，财政部门应在收到书面意见之日起十日内复核并书面告知结果。日数按各自起算事件分别输入。 -/
def objectionTimely (writtenSubmitted : Bool) (daysFromNotice : Nat) : Prop :=
  writtenSubmitted = true ∧ daysFromNotice ≤ 10

def reviewRequirements (reviewed notifiedInWriting : Bool) (daysFromOpinion : Nat) : Prop :=
  reviewed = true ∧ notifiedInWriting = true ∧ daysFromOpinion ≤ 10

theorem reviewDeadlineOnTenthDay : reviewRequirements true true 10 :=
  ⟨rfl, rfl, Nat.le_refl 10⟩

example : objectionTimely true 10 := by unfold objectionTimely; decide
example : ¬ objectionTimely true 11 := by unfold objectionTimely; decide
example : ¬ reviewRequirements true true 11 := by unfold reviewRequirements; decide
example : ¬ reviewRequirements true false 10 := by unfold reviewRequirements; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区财政监督条例»
