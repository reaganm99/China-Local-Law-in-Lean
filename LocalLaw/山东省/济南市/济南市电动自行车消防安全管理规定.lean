import Std

/- 《济南市电动自行车消防安全管理规定》
济南市人民代表大会常务委员会 · 索引公布日 2025-08-01，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
-/

namespace LocalLaw.«山东省».«济南市».«济南市电动自行车消防安全管理规定»

/- 原文
第三条　电动自行车消防安全管理工作应当坚持注重安全、标本兼治，公众参与、综合治理，服务群众、便民利民的原则。
-/

/- 消防管理行政原则。管理同时体现安全与标本兼治、公众参与与综合治理、服务群众与便民利民 -/
def satisfiesFireManagementPrinciples (safety rootAndSymptoms participation coordination
    service convenience : Bool) : Bool :=
  safety && rootAndSymptoms && participation && coordination && service && convenience

theorem managementPrinciples (s r p c v b : Bool) :
    satisfiesFireManagementPrinciples s r p c v b = true ↔
      s = true ∧ r = true ∧ p = true ∧ c = true ∧ v = true ∧ b = true := by
  simp [satisfiesFireManagementPrinciples, Bool.and_eq_true, and_assoc]

example : satisfiesFireManagementPrinciples true true true true true true = true := by decide
example : satisfiesFireManagementPrinciples true true false true true true = false := by decide

end LocalLaw.«山东省».«济南市».«济南市电动自行车消防安全管理规定»
