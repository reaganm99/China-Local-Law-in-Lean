import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第八条（节选）　未列为治安保卫重点单位的其他单位（以下统称治安保卫非重点单位）应当将下列部位、场所确定为治安保卫重要部位：
分项核对（非重点单位的重要部位认定）
-/
-- 仅核对本条例适用单位未列为重点单位且对象已满足本条任一列举时的认定义务，具体地点另行认定。
def appliesTo_dfb792b14ae0_8 (withinCoveredUnits keyUnit listedPart : Bool) : Bool :=
  withinCoveredUnits && (!keyUnit && listedPart)
theorem rule_dfb792b14ae0_8 (withinCoveredUnits keyUnit listedPart : Bool) :
    appliesTo_dfb792b14ae0_8 withinCoveredUnits keyUnit listedPart = true ↔ withinCoveredUnits = true ∧ (keyUnit = false ∧ listedPart = true) := by
  simp [appliesTo_dfb792b14ae0_8]
example : appliesTo_dfb792b14ae0_8 true false true = true := by decide
example : appliesTo_dfb792b14ae0_8 true true true = false := by decide
example : appliesTo_dfb792b14ae0_8 true true false = false := by decide
example : appliesTo_dfb792b14ae0_8 true false false = false := by decide
example : appliesTo_dfb792b14ae0_8 false true true = false := by decide
example : appliesTo_dfb792b14ae0_8 false true false = false := by decide

end LocalLaw.Supplement
