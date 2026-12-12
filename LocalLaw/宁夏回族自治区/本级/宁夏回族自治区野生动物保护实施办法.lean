import Std

/- 《宁夏回族自治区野生动物保护实施办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2012-03-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区野生动物保护实施办法»

/- 原文
第二十五条　破坏野生动物生存环境和主要栖息繁衍场所的，由市、县（区）林业行政主管部门或国家级自然保护区管理机构制止破坏，责令限期恢复原状，并可处以所造成直接经济损失五倍以下的罚款。
-/

/- 恢复原状与可处罚款。对本条规定的破坏行为应责令限期恢复原状，可处罚款的上限为直接经济损失的五倍。 -/
def restorationDispositionMet (restorationOrdered : Bool) (directLoss : Nat)
    (fine : Option Nat) : Bool :=
  restorationOrdered && (match fine with
    | none => true
    | some amount => decide (amount ≤ 5 * directLoss))

theorem restorationOrderFineBound (ordered : Bool) (loss amount : Nat)
    (h : restorationDispositionMet ordered loss (some amount) = true) :
    ordered = true ∧ amount ≤ 5 * loss := by
  simpa [restorationDispositionMet] using h

example : restorationDispositionMet true 10 (some 50) = true := by decide
example : restorationDispositionMet true 10 (some 51) = false := by decide
example : restorationDispositionMet false 10 none = false := by decide

/- 原文
第三十三条　当事人对行政处罚决定不服的，可以在接到处罚通知之日起十五日内，向作出处罚决定机关的上一级机关申请复议；对上一级机关的复议决定不服的，可以在接到复议决定通知之日起十五日内，向人民法院起诉。当事人也可以在接到处罚通知之日起十五日内，直接向人民法院起诉。当事人逾期不申请复议或者不向人民法院起诉又不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。

-/

/- 处罚争议的两段救济期限。收到处罚通知后，申请复议和直接起诉均适用十五日。对复议决定不服而起诉，期限从收到复议决定通知起另行计算。 -/
inductive PenaltyChallengeRoute where
  | reconsideration
  | directSuit
  | suitAfterReconsideration

def penaltyChallengeTimely (route : PenaltyChallengeRoute)
    (daysAfterPenaltyNotice daysAfterReconsiderationNotice : Nat) : Bool :=
  match route with
  | .reconsideration | .directSuit => decide (daysAfterPenaltyNotice ≤ 15)
  | .suitAfterReconsideration => decide (daysAfterReconsiderationNotice ≤ 15)

theorem penaltyChallengeFifteenDayBoundary (otherDays : Nat) :
    penaltyChallengeTimely .reconsideration 15 otherDays = true ∧
    penaltyChallengeTimely .directSuit 16 otherDays = false ∧
    penaltyChallengeTimely .suitAfterReconsideration otherDays 15 = true ∧
    penaltyChallengeTimely .suitAfterReconsideration otherDays 16 = false := by
  simp [penaltyChallengeTimely]

example : penaltyChallengeTimely .directSuit 15 0 = true := by decide
example : penaltyChallengeTimely .suitAfterReconsideration 42 16 = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区野生动物保护实施办法»
