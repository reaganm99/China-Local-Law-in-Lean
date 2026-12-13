import Std

/- 《牡丹江市餐厨废弃物管理条例》
牡丹江市人民代表大会常务委员会 · 索引公布日 2026-09-28，施行日 2026-09-28
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
-/

namespace LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市餐厨废弃物管理条例»

/- 原文
第十条　未取得特许经营权的企业，不得从事餐厨废弃物的经营性收运、处置活动。
-/

/- 企业经营性收运或处置的特许经营条件。企业未取得特许经营权时，经营性收运与处置分别受到禁止。 -/
def commercialActivityCompliant (franchised collectsTransports disposes : Bool) : Prop :=
  (collectsTransports = true ∨ disposes = true) → franchised = true

theorem either_commercial_activity_requires_franchise
    (franchised collectsTransports disposes : Bool)
    (h : commercialActivityCompliant franchised collectsTransports disposes) :
    (collectsTransports = true → franchised = true) ∧
      (disposes = true → franchised = true) :=
  ⟨fun hCollects => h (Or.inl hCollects), fun hDisposes => h (Or.inr hDisposes)⟩

example : commercialActivityCompliant true true true := by
  intro _
  rfl

example : ¬ commercialActivityCompliant false false true := by
  intro h
  cases h (Or.inr rfl)

end LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市餐厨废弃物管理条例»
