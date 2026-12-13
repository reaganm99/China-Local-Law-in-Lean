import Std

/- 《郑州市劳动用工条例》
郑州市人民代表大会常务委员会 · 索引公布日 2012-08-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市劳动用工条例»

/- 原文
第二十七条　工资分配制度应当包括以下内容：
（一）岗位工资分配办法；
（二）工资调整办法；
（三）奖金、津贴、补贴分配办法；
（四）医疗期、休假等特殊情况下的工资分配办法。
-/

/- 工资分配制度的法定内容。纳入岗位工资、调整、奖金津补贴和医疗期休假等特殊工资办法 -/
def payDistributionPolicyContents (positionWages wageAdjustments bonusesAndAllowances specialCircumstanceWages : Bool) : Bool :=
  positionWages && wageAdjustments && bonusesAndAllowances && specialCircumstanceWages

theorem payDistributionPolicyContentsBoundary :
    payDistributionPolicyContents true true true true = true ∧ payDistributionPolicyContents true true true false = false := by decide

example : payDistributionPolicyContents true true true true = true := by decide
example : payDistributionPolicyContents true true true false = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市劳动用工条例»
