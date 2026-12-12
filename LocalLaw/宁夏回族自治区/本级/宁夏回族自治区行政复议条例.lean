import Std

/- 《宁夏回族自治区行政复议条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-08-01，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区行政复议条例»

/- 原文
第十八条　行政复议机关收到行政复议申请书后，认为申请材料不齐全或者表述不清的，无法判断行政复议申请是否符合《中华人民共和国行政复议法》第三十条第一款规定的，应当自收到申请之日起五日内一次性书面通知申请人补正，并说明理由。
申请人应当自收到补正通知之日起十日内提交补正材料。有正当理由不能按期补正的，行政复议机关可以延长合理的补正期限。无正当理由逾期不补正的，视为申请人放弃行政复议申请，并记录在案。
-/

/- 收到补正通知后提交补正材料。收到通知后十日内补正，无正当理由逾期未补正视为放弃。 -/
def deemedAbandoned (daysSinceNotice : Nat) (submittedWithinTenDays goodReason : Bool) : Prop :=
  10 < daysSinceNotice ∧ submittedWithinTenDays = false ∧ goodReason = false

theorem goodReasonPreventsDeemedAbandonment (days : Nat) (submitted : Bool) :
    ¬ deemedAbandoned days submitted true := by
  intro h
  cases h.2.2

example : deemedAbandoned 11 false false := by unfold deemedAbandoned; decide
example : ¬ deemedAbandoned 10 false false := by unfold deemedAbandoned; decide

/- 原文
第三十九条　行政复议期间，被申请人不得自行向申请人和其他有关单位或者个人收集证据。
有下列情形之一的，被申请人经行政复议机构同意，可以补充有关证据：
（一）被申请人作出行政行为时已经收集，但是因不可抗力等正当事由不能提供；
（二）申请人或者第三人在行政复议过程中，提出了在被申请人作出行政行为过程中没有提出的理由或者证据。
-/

/- 被申请人补充有关证据的许可条件。行政复议机构同意，并且有原证据因正当事由不能提供或复议中新提出理由、证据的情形。 -/
def maySupplementEvidence (consent previouslyCollected validReason newGroundOrEvidence : Bool) : Prop :=
  consent = true ∧ ((previouslyCollected = true ∧ validReason = true) ∨ newGroundOrEvidence = true)

theorem newMaterialAllowsSupplementWithConsent (previouslyCollected validReason : Bool) :
    maySupplementEvidence true previouslyCollected validReason true :=
  ⟨rfl, Or.inr rfl⟩

example : maySupplementEvidence true true true false := by unfold maySupplementEvidence; decide
example : ¬ maySupplementEvidence false true true true := by unfold maySupplementEvidence; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区行政复议条例»
