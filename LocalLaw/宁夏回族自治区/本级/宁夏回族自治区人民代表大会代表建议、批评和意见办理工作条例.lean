import Std

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例»

/- 原文
第十一条　代表建议、批评和意见，可以由代表一人提出，可以由代表联名提出，也可以由代表团提出。联名提出的，领衔代表应当采取适当方式组织联名的代表充分酝酿讨论，使联名的代表了解建议、批评和意见的内容，真实表达代表的意愿。代表团提出的，应当经代表团全体代表的过半数同意，由代表团负责人签署。
-/

/- 代表团提出建议、批评和意见。全体代表过半数同意，且负责人签署。 -/
def delegationSubmission (total approvals : Nat) (leaderSigned : Bool) : Prop :=
  total < 2 * approvals ∧ leaderSigned = true

theorem delegation_exact_half_insufficient (approvals : Nat) :
    ¬ delegationSubmission (2 * approvals) approvals true := by
  intro h
  exact Nat.lt_irrefl _ h.1

example : delegationSubmission 9 5 true := by
  unfold delegationSubmission
  decide
example : ¬ delegationSubmission 9 5 false := by
  unfold delegationSubmission
  decide

/- 原文
第二十四条　代表建议、批评和意见的办理情况应当自交办之日起三个月内答复代表。涉及面广、处理难度大的建议、批评和意见，经交办机构同意，应当自交办之日起六个月内答复代表。
-/

/- 从交办之日起的答复期限。通常三个月；涉及面广且处理难度大，并经交办机构同意时，期限为六个月。 -/
def replyDeadlineMonths (wide difficult approved : Bool) : Nat :=
  if wide && difficult && approved then 6 else 3

theorem reply_deadline_without_approval (wide difficult : Bool) :
    replyDeadlineMonths wide difficult false = 3 := by
  cases wide <;> cases difficult <;> rfl

example : 6 ≤ replyDeadlineMonths true true true := by decide
example : ¬ 6 ≤ replyDeadlineMonths true false true := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例»
