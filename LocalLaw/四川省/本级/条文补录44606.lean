import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第八条（节选）　本条例所称电离辐射污染是指由于人类活动造成物料、人体、场所、环境介质表面或者内部出现超过国家标准的放射性物质或者射线。
电离辐射污染定义中的成因和超标条件
-/
-- 限条列对象表面或内部，国家标准是否超出及因果关系取自已核实事实。
def appliesTo_a693e8884dc3_8 (causedByHumanActivity coveredLocation aboveNationalStandard radioactiveSubstance rays : Bool) : Bool :=
  causedByHumanActivity && coveredLocation && aboveNationalStandard && (radioactiveSubstance || rays)
theorem rule_a693e8884dc3_8 : appliesTo_a693e8884dc3_8 true true true false true = true ∧ appliesTo_a693e8884dc3_8 false true true false true = false := by decide
example : appliesTo_a693e8884dc3_8 true true true false true = true := by decide
example : appliesTo_a693e8884dc3_8 true true true true false = true := by decide
example : appliesTo_a693e8884dc3_8 false true true false true = false := by decide
example : appliesTo_a693e8884dc3_8 true false true false true = false := by decide
example : appliesTo_a693e8884dc3_8 true true false false true = false := by decide
example : appliesTo_a693e8884dc3_8 true true true false false = false := by decide

end LocalLaw.Supplement
