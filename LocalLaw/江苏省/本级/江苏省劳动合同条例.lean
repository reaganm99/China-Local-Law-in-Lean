import Std

/- 《江苏省劳动合同条例》
江苏省人民代表大会常务委员会 · 索引公布日 2013-01-15
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
-/

namespace LocalLaw.«江苏省».«本级».«江苏省劳动合同条例»

/- 原文
第十七条　按照用人单位与劳动者的约定，劳动合同期满后自动续延的，视为双方连续订立劳动合同。
用人单位与劳动者协商延长劳动合同期限，累计超过六个月的，视为双方连续订立劳动合同。
-/

/- 劳动合同连续订立的认定。约定期满自动续延，或者协商延长期限累计超过六个月，均视为连续订立。 -/
def DeemedContinuous (automaticRenewal : Prop) (agreedExtensionMonths : Nat) : Prop :=
  automaticRenewal ∨ 6 < agreedExtensionMonths

theorem sixMonthsAloneIsInsufficient {automaticRenewal : Prop}
    (noRenewal : ¬ automaticRenewal) : ¬ DeemedContinuous automaticRenewal 6 := by
  intro qualifies
  rcases qualifies with renewed | extended
  · exact noRenewal renewed
  · exact (by decide : ¬ 6 < 6) extended

example : DeemedContinuous False 7 := Or.inr (by decide)
example : ¬ DeemedContinuous False 6 := sixMonthsAloneIsInsufficient (by decide)

/- 原文
第三十二条　用人单位依法选择额外支付劳动者一个月工资解除劳动合同的，其额外支付的工资应当按照该劳动者上一个月的工资标准确定。上一个月工资不能反映正常工资水平的，按照劳动者在劳动合同解除前十二个月的月平均工资确定；不满十二个月的，按照实际月平均工资确定。月平均工资低于当地最低工资标准的，按照最低工资标准确定。
-/

/- 额外支付一个月工资时的标准。上月工资能反映正常工资水平时取上月工资，否则取相应期间月平均工资与当地最低工资的较高值。实际平均工资作为输入。 -/
def ExtraMonthWage (lastMonthRepresentative : Bool)
    (lastMonth applicableAverage localMinimum : Nat) : Nat :=
  if lastMonthRepresentative then lastMonth else max applicableAverage localMinimum

theorem minimumAppliesBelowFloor (lastMonth applicableAverage localMinimum : Nat)
    (below : applicableAverage < localMinimum) :
    ExtraMonthWage false lastMonth applicableAverage localMinimum = localMinimum := by
  simp [ExtraMonthWage, Nat.max_eq_right (Nat.le_of_lt below)]

example : ExtraMonthWage false 3000 1700 2000 = 2000 := by decide
example : ExtraMonthWage false 3000 2500 2000 ≠ 2000 := by decide

end LocalLaw.«江苏省».«本级».«江苏省劳动合同条例»
