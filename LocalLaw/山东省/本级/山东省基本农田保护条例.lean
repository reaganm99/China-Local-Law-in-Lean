import Std

/- 《山东省基本农田保护条例》
山东省人民代表大会常务委员会 · 索引公布日 2012-01-13
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
-/

namespace LocalLaw.«山东省».«本级».«山东省基本农田保护条例»

/- 原文
第十七条　经依法批准占用基本农田的单位，应当依法履行耕地开垦义务或者缴纳耕地开垦费。未履行耕地开垦义务，又不缴纳耕地开垦费的，不得动工建设。\
没有条件开垦或者开垦的耕地经验收确认不符合要求的，应当按照被占用耕地前三年平均年产值的十至十二倍缴纳耕地开垦费。\
耕地开垦费纳入财政管理，专项用于开垦新的耕地，不得减免、侵占或者挪用。\
-/

/- 经依法批准占用基本农田且须缴开垦费的费额。无条件开垦或开垦验收不符合要求时，费额应为被占用耕地前三年平均年产值的十至十二倍。平均年产值与费额采用同一计量单位。 -/
def reclamationFeeInRange (averageAnnualOutput fee : Nat) : Prop :=
  10 * averageAnnualOutput ≤ fee ∧ fee ≤ 12 * averageAnnualOutput

theorem reclamationFeeBounds (averageAnnualOutput : Nat) :
    reclamationFeeInRange averageAnnualOutput (10 * averageAnnualOutput) ∧
      reclamationFeeInRange averageAnnualOutput (12 * averageAnnualOutput) := by
  unfold reclamationFeeInRange
  have ordered : 10 * averageAnnualOutput ≤ 12 * averageAnnualOutput :=
    Nat.mul_le_mul_right averageAnnualOutput (by decide)
  exact ⟨⟨Nat.le_refl _, ordered⟩, ⟨ordered, Nat.le_refl _⟩⟩

example : reclamationFeeInRange 100 1100 := by unfold reclamationFeeInRange; decide
example : ¬ reclamationFeeInRange 100 1201 := by unfold reclamationFeeInRange; decide

/- 原文
第十九条　经依法批准的建设项目临时占用基本农田的，占用单位应当按临时使用土地合同的约定支付临时使用土地补偿费，并在临时使用土地期限届满前恢复所占用基本农田的耕作条件。\
-/

/- 依法批准建设项目临时占用基本农田后的两项义务。占用单位应依约支付临时使用土地补偿费，并于临时使用土地期限届满前恢复耕作条件。日期以同一起算点的序数表示。 -/
def temporaryOccupationObligations
    (paidAsAgreed : Prop) (restorationDay expiryDay : Nat) : Prop :=
  paidAsAgreed ∧ restorationDay < expiryDay

theorem restorationAtExpiryFails (paidAsAgreed : Prop) (expiryDay : Nat) :
    ¬ temporaryOccupationObligations paidAsAgreed expiryDay expiryDay :=
  fun fulfilled => Nat.lt_irrefl expiryDay fulfilled.2

example : temporaryOccupationObligations True 9 10 := by
  unfold temporaryOccupationObligations
  decide
example : ¬ temporaryOccupationObligations False 9 10 := by
  unfold temporaryOccupationObligations
  decide

end LocalLaw.«山东省».«本级».«山东省基本农田保护条例»
