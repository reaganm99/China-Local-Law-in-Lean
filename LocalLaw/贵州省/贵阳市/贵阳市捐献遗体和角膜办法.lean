import Std

/- 《贵阳市捐献遗体和角膜办法》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市捐献遗体和角膜办法»

/- 原文
第十条　有下列情况之一，接受单位可以不接受遗体或者角膜：
（一）捐献人死于甲、乙类传染病的；
（二）遗体毁损不能利用的；
（三）捐献角膜失去移植条件的；
（四）其他特殊情况的。
-/

/- 接收单位可拒收的情形。死亡原因类别、遗体毁损、角膜丧失移植条件或其他特殊情况符合之一时单位可拒收。 -/
def receivingUnitMayDecline (deathDueToClassAOrBInfectiousDisease bodyDamagedBeyondUse
    donatedCorneaNoLongerSuitable otherExceptionalCase : Bool) : Bool :=
  deathDueToClassAOrBInfectiousDisease || bodyDamagedBeyondUse ||
    donatedCorneaNoLongerSuitable || otherExceptionalCase
theorem receivingUnitMayDeclineIff (deathDueToClassAOrBInfectiousDisease bodyDamagedBeyondUse
    donatedCorneaNoLongerSuitable otherExceptionalCase : Bool) :
    receivingUnitMayDecline deathDueToClassAOrBInfectiousDisease bodyDamagedBeyondUse
      donatedCorneaNoLongerSuitable otherExceptionalCase = true ↔
    deathDueToClassAOrBInfectiousDisease = true ∨ bodyDamagedBeyondUse = true ∨
    donatedCorneaNoLongerSuitable = true ∨ otherExceptionalCase = true := by
  simp [receivingUnitMayDecline, Bool.or_eq_true, or_assoc]
example : receivingUnitMayDecline false true false false = true := by decide
example : receivingUnitMayDecline false false false false = false := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市捐献遗体和角膜办法»
