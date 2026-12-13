import Std

/- 《荆门市农业面源污染防治条例》
荆门市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
-/

namespace LocalLaw.«湖北省».«荆门市».«荆门市农业面源污染防治条例»

/- 原文
第二十一条　农药销售者应当向农药购买者开具农药销售处方单，指导农药购买者科学选购与正确使用农药，并将农药销售处方单纳入农药销售台账管理。
-/

/- 农药销售者的单据和台账义务。销售者须开具农药销售处方单，指导购买者科学选购和正确使用，并将单据纳入销售台账。 -/
def salesDutiesMet (issued selectionGuidance useGuidance inLedger : Bool) : Prop :=
  issued = true ∧ selectionGuidance = true ∧ useGuidance = true ∧ inLedger = true

theorem salesDutiesRequireLedger (i s u l : Bool)
    (h : salesDutiesMet i s u l) : l = true := h.2.2.2

example : salesDutiesMet true true true true := by unfold salesDutiesMet; decide
example : ¬ salesDutiesMet true true true false := by unfold salesDutiesMet; decide

end LocalLaw.«湖北省».«荆门市».«荆门市农业面源污染防治条例»
