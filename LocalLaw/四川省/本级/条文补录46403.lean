import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第四十一条（节选）　已经建成的建筑设施之间不符合防火、防爆安全距离要求的，由后建单位负责迁建。
分项核对（后建单位迁建责任）
-/
-- 仅译既有设施之间防火防爆安全距离经依法认定不合要求时由后建单位负责迁建，技术认定由外部给定。
def appliesTo_57de30009e03_41 (existingFacilities separationFails builtLater : Bool) : Bool :=
  existingFacilities && (separationFails && builtLater)
theorem rule_57de30009e03_41 (existingFacilities separationFails builtLater : Bool) :
    appliesTo_57de30009e03_41 existingFacilities separationFails builtLater = true ↔ existingFacilities = true ∧ (separationFails = true ∧ builtLater = true) := by
  simp [appliesTo_57de30009e03_41]
example : appliesTo_57de30009e03_41 true true true = true := by decide
example : appliesTo_57de30009e03_41 true true false = false := by decide
example : appliesTo_57de30009e03_41 true false true = false := by decide
example : appliesTo_57de30009e03_41 true false false = false := by decide
example : appliesTo_57de30009e03_41 false true true = false := by decide
example : appliesTo_57de30009e03_41 false true false = false := by decide

end LocalLaw.Supplement
