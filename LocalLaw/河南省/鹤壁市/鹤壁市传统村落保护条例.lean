import Std

/- 《鹤壁市传统村落保护条例》
鹤壁市人民代表大会常务委员会 · 索引公布日 2021-12-27，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
-/

namespace LocalLaw.«河南省».«鹤壁市».«鹤壁市传统村落保护条例»

/- 原文
第六条　市、县（区）人民政府建设主管部门对传统村落保护工作实施统一的指导、监督和管理。
市、县（区）人民政府发展改革、财政、自然资源和规划、农业农村、文化和旅游、乡村振兴等部门，按照各自职责，做好传统村落保护相关工作。
-/

/- 建设主管部门职责。对村落保护工作进行统一指导、监督和管理。 -/
def article6 (guides supervises manages : Bool) : Bool :=
  guides && supervises && manages

theorem article6Rule : article6 true true true = true := by decide

example : article6 true true true = true := by decide
example : article6 true true false = false := by decide

/- 原文
第七条　传统村落所在地乡（镇）人民政府、街道办事处履行下列职责：
（一）依照规定组织编制和实施传统村落保护发展规划；
（二）完善传统村落基础设施、公共服务设施，改善人居环境；
（三）依照规定管理传统村落保护发展资金；
（四）指导、督促村民委员会做好传统村落保护工作。
-/

/- 基层政府规划职责。所在地乡镇政府或街道办依规组织编制并实施传统村落保护发展规划。 -/
def article7 (organizesPreparation organizesImplementation followsRules : Bool) : Bool :=
  organizesPreparation && organizesImplementation && followsRules

theorem article7Rule : article7 true true true = true := by decide

example : article7 true true true = true := by decide
example : article7 true true false = false := by decide

/- 原文
第十六条　为了传统村落保护发展的需要，除文物保护单位外，传统村落内的房屋所有权可以依法转让。
-/

/- 房屋所有权转让。因保护发展需要，村内非文物保护单位的房屋可依法转让所有权。 -/
def article16 (inVillage servesProtection protectedRelic lawful : Bool) : Bool :=
  inVillage && servesProtection && !protectedRelic && lawful

theorem article16Rule : article16 true true false true = true := by decide

example : article16 true true false true = true := by decide
example : article16 true true true true = false := by decide

/- 原文
第二十条　因保护不力失去保护价值的或者因重大基础设施建设、自然因素等不可抗力需要整村搬迁的传统村落，依照规定退出名录。
-/

/- 退出名录事由。保护不力而丧失保护价值，或因符合条文的事由需要整村搬迁的，依规退出名录。 -/
def article20 (valueLostFromPoorProtection qualifyingRelocationCause wholeVillageMove : Bool) : Bool :=
  valueLostFromPoorProtection || (qualifyingRelocationCause && wholeVillageMove)

theorem article20Rule : article20 false true true = true := by decide

example : article20 false true true = true := by decide
example : article20 false true false = false := by decide

end LocalLaw.«河南省».«鹤壁市».«鹤壁市传统村落保护条例»
