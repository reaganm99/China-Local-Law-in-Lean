import Std

/- 《哈尔滨市中央大街步行街区条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2022-12-26，施行日 2023-02-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市中央大街步行街区条例»

/- 原文
第三条　步行街区发展坚持政府主导、统筹规划、社会参与、保护为主、合理利用的原则，建设繁荣之街、诚信之街、创意之街、文化之街，打造文旅商融合发展的示范步行街区。
-/

/- 步行街区发展原则。发展坚持政府主导、统筹规划、社会参与、保护为主、合理利用 -/
def pedestrianDevelopmentPrinciples (government planning participation protection use : Bool) :
    Bool :=
  government && planning && participation && protection && use

theorem pedestrianDevelopment_requiresProtectionPriority
    (government planning participation use : Bool) :
    pedestrianDevelopmentPrinciples government planning participation false use = false := by
  simp [pedestrianDevelopmentPrinciples]

example : pedestrianDevelopmentPrinciples true true true true true = true := by decide
example : pedestrianDevelopmentPrinciples true false true true true = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市中央大街步行街区条例»
