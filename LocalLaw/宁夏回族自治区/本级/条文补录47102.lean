import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第三条（节选）　本条例所称的烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的
分项核对（定义中的用途条件）
-/
-- 仅译烟花爆竹制品或条文所指物品用于生产烟花爆竹的两类情形，物品归类由外部给定，不涉及制作方式。
def appliesTo_26f009961dfc_3 (isFinishedProduct isListedMaterial designatedUse : Bool) : Bool :=
  isFinishedProduct || (isListedMaterial && designatedUse)
theorem rule_26f009961dfc_3 (isFinishedProduct isListedMaterial designatedUse : Bool) :
    appliesTo_26f009961dfc_3 isFinishedProduct isListedMaterial designatedUse = true ↔ isFinishedProduct = true ∨ (isListedMaterial = true ∧ designatedUse = true) := by
  simp [appliesTo_26f009961dfc_3]
example : appliesTo_26f009961dfc_3 true true true = true := by decide
example : appliesTo_26f009961dfc_3 true true false = true := by decide
example : appliesTo_26f009961dfc_3 true false true = true := by decide
example : appliesTo_26f009961dfc_3 true false false = true := by decide
example : appliesTo_26f009961dfc_3 false true true = true := by decide
example : appliesTo_26f009961dfc_3 false true false = false := by decide
example : appliesTo_26f009961dfc_3 false false true = false := by decide
example : appliesTo_26f009961dfc_3 false false false = false := by decide

end LocalLaw.Supplement
