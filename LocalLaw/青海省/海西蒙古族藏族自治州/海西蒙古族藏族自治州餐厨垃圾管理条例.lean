import Std

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
海西蒙古族藏族自治州人民代表大会常务委员会 · 索引公布日 2025-10-16，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
-/

namespace LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州餐厨垃圾管理条例»

/- 原文
第十条　餐厨垃圾产生者和收集、运输、处置单位应当建立餐厨垃圾管理台账，真实、完整记录餐厨垃圾的种类、数量、去向、用途等情况，并按月向当地餐厨垃圾管理主管部门报备。台账资料应当至少保存两年，以备核查。
-/

/- 餐厨垃圾管理台账的记录、报备和保存。适用主体应建立台账并如实完整记录，按月报备，台账资料至少保存两年。 -/
def wasteLedgerComplies (accurateComplete monthlyReport : Bool) (yearsRetained : Nat) : Prop :=
  accurateComplete = true ∧ monthlyReport = true ∧ 2 ≤ yearsRetained

theorem shortRetentionFailsWasteLedger (accurateComplete monthlyReport : Bool)
    (yearsRetained : Nat) (short : yearsRetained < 2) :
    ¬ wasteLedgerComplies accurateComplete monthlyReport yearsRetained := by
  intro compliance
  exact Nat.not_lt_of_ge compliance.2.2 short

example : wasteLedgerComplies true true 2 := by
  unfold wasteLedgerComplies
  decide

example : ¬ wasteLedgerComplies true false 3 := by
  unfold wasteLedgerComplies
  decide

/- 原文
第十八条　餐厨垃圾收集、运输、处置单位不得擅自停业、歇业。确需停业、歇业的，应当提前六个月向当地餐厨垃圾管理主管部门报告，经同意后方可停业或者歇业。
-/

/- 餐厨垃圾收集、运输、处置单位停业或歇业。确需停业或歇业的，应提前六个月向当地主管部门报告并获得同意。 -/
def wasteClosureAllowed (necessary approved : Bool) (noticeMonths : Nat) : Prop :=
  necessary = true ∧ 6 ≤ noticeMonths ∧ approved = true

theorem closureAtSixMonthsRequiresApproval (approved : Bool) :
    wasteClosureAllowed true approved 6 ↔ approved = true := by
  constructor
  · intro permission
    exact permission.2.2
  · intro consent
    exact ⟨rfl, Nat.le_refl 6, consent⟩

example : wasteClosureAllowed true true 6 := by
  unfold wasteClosureAllowed
  decide

example : ¬ wasteClosureAllowed true true 5 := by
  unfold wasteClosureAllowed
  decide

end LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州餐厨垃圾管理条例»
