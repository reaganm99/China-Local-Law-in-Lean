import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第十三条（节选）　应当依法取得《民用爆炸物品生产许可证》《民用爆炸物品安全生产许可证》后，
分项核对（证件核对）
-/
-- 仅核对前半句所涉单位是否缺少两项法定证件之一，未判断其余许可或行为。
def appliesTo_b385f943b587_13 (specifiedCase productionLicence safetyLicence : Bool) : Bool :=
  specifiedCase && (!productionLicence || !safetyLicence)
theorem rule_b385f943b587_13 (specifiedCase productionLicence safetyLicence : Bool) :
    appliesTo_b385f943b587_13 specifiedCase productionLicence safetyLicence = true ↔ specifiedCase = true ∧ (productionLicence = false ∨ safetyLicence = false) := by
  simp [appliesTo_b385f943b587_13]
example : appliesTo_b385f943b587_13 true true false = true := by decide
example : appliesTo_b385f943b587_13 true false true = true := by decide
example : appliesTo_b385f943b587_13 true false false = true := by decide
example : appliesTo_b385f943b587_13 true true true = false := by decide
example : appliesTo_b385f943b587_13 false true true = false := by decide
example : appliesTo_b385f943b587_13 false true false = false := by decide
example : appliesTo_b385f943b587_13 false false true = false := by decide
example : appliesTo_b385f943b587_13 false false false = false := by decide

end LocalLaw.Supplement
