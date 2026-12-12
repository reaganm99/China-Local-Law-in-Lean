import Std

/- 《宿迁市养犬管理条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2025-02-05，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市养犬管理条例»

/- 原文
第二十六条　违反本条例第十二条第一款规定，养犬人未按照规定办理养犬登记的，由公安机关责令限期改正；逾期不改正的，处二百元以上一千元以下罚款，并督促其在规定的期限内办理登记；逾期仍不办理的，没收犬只。
违反本条例第十六条第一款、第二款规定，养犬人未按照规定办理延续、变更登记的，由公安机关责令限期改正；逾期不改正的，处二百元以上一千元以下罚款，并督促其在规定的期限内办理延续、变更登记；逾期仍不办理的，吊销养犬登记证，没收犬只。
-/

/- 公安机关对未按规定办理养犬登记、延续登记或变更登记的执法。责令限期改正后首次逾期的罚款为二百元至一千元。督促办理后再次逾期的，没收犬只，延续或变更登记案件同时吊销养犬登记证。 -/
inductive RegistrationKind where
  | initial | renewal | change

def registrationFineAllowed (firstOverdue : Bool) (fine : Nat) : Prop :=
  firstOverdue = true ∧ 200 ≤ fine ∧ fine ≤ 1000

def registrationConfiscation (firstOverdue stillOverdue : Bool) : Prop :=
  firstOverdue = true ∧ stillOverdue = true

def registrationRevocation (kind : RegistrationKind) (firstOverdue stillOverdue : Bool) : Prop :=
  registrationConfiscation firstOverdue stillOverdue ∧
    (kind = .renewal ∨ kind = .change)

theorem registrationConfiscationAndRevocation (kind : RegistrationKind)
    (firstOverdue stillOverdue : Bool) :
    registrationRevocation kind firstOverdue stillOverdue ↔
      firstOverdue = true ∧ stillOverdue = true ∧ (kind = .renewal ∨ kind = .change) := by
  exact and_assoc

example : registrationFineAllowed true 1000 := by
  unfold registrationFineAllowed
  decide

example : ¬ registrationFineAllowed true 1001 := by
  unfold registrationFineAllowed
  decide

example : registrationRevocation .change true true :=
  ⟨⟨rfl, rfl⟩, Or.inr rfl⟩

example : ¬ registrationRevocation .renewal true false := by
  intro h
  cases h.1.2

/- 原文
第三十二条　违反本条例规定，养犬人受到三次以上行政处罚或者具有违法饲养大型犬、烈性犬并伤害他人情形的，公安机关对养犬人三年内不予办理养犬登记。
-/

/- 公安机关对违反本条例的养犬人的登记处理。受行政处罚三次以上，或者违法饲养大型犬、烈性犬并伤害他人的，三年内不予办理养犬登记。 -/
def refusalDuringThreeYears (inPeriod unlawfulLargeOrFierceDog injuredOther : Bool)
    (penaltyCount : Nat) : Prop :=
  inPeriod = true ∧
    (3 ≤ penaltyCount ∨ (unlawfulLargeOrFierceDog = true ∧ injuredOther = true))

theorem threePenaltiesTriggerRefusal (unlawfulLargeOrFierceDog injuredOther : Bool)
    (penaltyCount : Nat) (h : 3 ≤ penaltyCount) :
    refusalDuringThreeYears true unlawfulLargeOrFierceDog injuredOther penaltyCount :=
  ⟨rfl, Or.inl h⟩

example : refusalDuringThreeYears true true true 0 := by
  unfold refusalDuringThreeYears
  decide

example : ¬ refusalDuringThreeYears true false true 2 := by
  unfold refusalDuringThreeYears
  decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市养犬管理条例»
