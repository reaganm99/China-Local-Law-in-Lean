import Std

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
-/

namespace LocalLaw.«江苏省».«本级».«江苏省惩治生产销售假冒伪劣商品行为条例»

/- 原文
第五条　禁止生产、销售假冒伪劣商品；禁止为生产、销售假冒伪劣商品提供条件和便利；禁止利用假冒伪劣商品提供经营性服务。
任何单位和个人有权对违反前款规定的行为进行监督和举报。
-/

/- 第二款。任何单位或个人均可对违反第一款的行为监督和举报。 -/
def reportingRight (isUnit isIndividual firstParagraphViolation : Bool) : Prop :=
  (isUnit = true ∨ isIndividual = true) ∧ firstParagraphViolation = true

theorem reporting_right_iff (isUnit isIndividual firstParagraphViolation : Bool) :
    reportingRight isUnit isIndividual firstParagraphViolation ↔
      (isUnit = true ∧ firstParagraphViolation = true) ∨
      (isIndividual = true ∧ firstParagraphViolation = true) := by
  unfold reportingRight
  constructor
  · rintro ⟨h | h, violation⟩
    · exact Or.inl ⟨h, violation⟩
    · exact Or.inr ⟨h, violation⟩
  · rintro (⟨h, violation⟩ | ⟨h, violation⟩)
    · exact ⟨Or.inl h, violation⟩
    · exact ⟨Or.inr h, violation⟩

example : reportingRight false true true := by unfold reportingRight; decide
example : ¬ reportingRight true false false := by unfold reportingRight; decide

/- 原文
第三十条　违反本条例规定，损害他人权益的，应当依法承担民事责任。承担民事赔偿责任和缴纳罚款、罚金，其财产不足以同时支付时，先承担民事赔偿责任。
-/

/- 第二句。同时承担民事赔偿和缴纳罚款、罚金且财产不足以同时支付时，民事赔偿优先。 -/
def civilPaymentPriority (civilDue sanctionDue : Bool) (assets damages sanctions : Nat) : Prop :=
  civilDue = true ∧ sanctionDue = true ∧ assets < damages + sanctions

theorem civil_payment_priority_iff (assets damages sanctions : Nat) :
    civilPaymentPriority true true assets damages sanctions ↔ assets < damages + sanctions := by
  simp [civilPaymentPriority]

example : civilPaymentPriority true true 99 75 25 := by unfold civilPaymentPriority; decide
example : ¬ civilPaymentPriority true true 100 75 25 := by unfold civilPaymentPriority; decide

end LocalLaw.«江苏省».«本级».«江苏省惩治生产销售假冒伪劣商品行为条例»
