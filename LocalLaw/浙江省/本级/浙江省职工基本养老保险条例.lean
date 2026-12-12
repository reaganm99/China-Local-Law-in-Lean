import Std

/- 《浙江省职工基本养老保险条例》
浙江省人民代表大会常务委员会 · 索引公布日 2008-05-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
-/

namespace LocalLaw.«浙江省».«本级».«浙江省职工基本养老保险条例»

/- 原文
第十五条　基本养老保险费应当以货币形式全额征缴，不得减免，不得以实物或者其他形式抵缴。
-/

/- 货币全额征缴。在缴费额已确定的情况下，核对货币实缴额以及有无减免或其他形式抵缴。 -/
def fullMonetaryCollection (due paidInMoney : Nat)
    (reduced otherOffset : Bool) : Prop :=
  paidInMoney = due ∧ reduced = false ∧ otherOffset = false

theorem shortPaymentFails {due paidInMoney : Nat} {reduced otherOffset : Bool}
    (shortfall : paidInMoney < due) :
    ¬ fullMonetaryCollection due paidInMoney reduced otherOffset := by
  intro compliance
  exact (Nat.ne_of_lt shortfall) compliance.1

example : fullMonetaryCollection 100 100 false false := by
  unfold fullMonetaryCollection
  decide

example : ¬ fullMonetaryCollection 100 100 false true := by
  unfold fullMonetaryCollection
  decide

/- 原文
第二十六条　职工所在用人单位、城镇个体劳动者未按规定足额缴纳基本养老保险费期间，不计算个人缴费年限，欠缴部分不记个人账户，按规定补缴基本养老保险费及滞纳金后，应当补记个人账户，并计算个人缴费年限。
-/

/- 欠缴期间补记与年限计算。在原欠缴期间，按规定补齐养老保险费和滞纳金后，补记个人账户并计算个人缴费年限。 -/
def creditForPeriod (originallyPaid contributionRecovered lateFeeRecovered : Bool) :
    Bool :=
  originallyPaid || (contributionRecovered && lateFeeRecovered)

theorem arrearsWithoutLateFeeStayExcluded (contributionRecovered : Bool) :
    creditForPeriod false contributionRecovered false = false := by
  cases contributionRecovered <;> rfl

example : creditForPeriod false true true = true := rfl
example : creditForPeriod false true false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省职工基本养老保险条例»
