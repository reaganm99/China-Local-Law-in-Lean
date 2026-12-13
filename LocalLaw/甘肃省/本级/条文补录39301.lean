import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第四十三条（节选）　因终止、解除劳动关系或者其他原因离开单位的人员，在离开单位前，应当将已经完成或者正在进行的与职务发明创造有关的实验材料、试验记录、样品样机以及其他不宜对外公开的技术资料，交还单位并履行保密义务。
离开单位时的职务发明资料范围
-/
-- 仅译离开单位前相关事项的范围，不涉及具体技术。
def appliesTo_a8fc664d59d5_43 (leavingUnit completed ongoing employmentInvention : Bool) : Bool :=
  leavingUnit && (completed || ongoing) && employmentInvention
theorem rule_a8fc664d59d5_43 : appliesTo_a8fc664d59d5_43 true false true true = true ∧ appliesTo_a8fc664d59d5_43 false false true true = false := by decide
example : appliesTo_a8fc664d59d5_43 true false true true = true := by decide
example : appliesTo_a8fc664d59d5_43 true true false true = true := by decide
example : appliesTo_a8fc664d59d5_43 false false true true = false := by decide
example : appliesTo_a8fc664d59d5_43 true false false true = false := by decide
example : appliesTo_a8fc664d59d5_43 true false true false = false := by decide

end LocalLaw.Supplement
