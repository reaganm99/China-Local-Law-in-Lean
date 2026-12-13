import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第二十一条（节选）　与实验动物有关的科研立项，科技成果的验收、鉴定、评奖，进行检定检验和以实验动物为原料或者载体生产产品的，应当把使用合格实验动物和具备相应等级的动物实验环境设施作为基本条件。
分项核对（科研立项基本条件）
-/
-- 只译与实验动物相关的科研立项或科技成果验收、鉴定、评奖须满足的两项基本条件，合格和等级均由外部确认，不推断审批结论。
def appliesTo_401aef5601ea_21 (projectOrEvaluation qualifiedAnimals adequateFacilities : Bool) : Bool :=
  projectOrEvaluation && (qualifiedAnimals && adequateFacilities)
theorem rule_401aef5601ea_21 (projectOrEvaluation qualifiedAnimals adequateFacilities : Bool) :
    appliesTo_401aef5601ea_21 projectOrEvaluation qualifiedAnimals adequateFacilities = true ↔ projectOrEvaluation = true ∧ (qualifiedAnimals = true ∧ adequateFacilities = true) := by
  simp [appliesTo_401aef5601ea_21]
example : appliesTo_401aef5601ea_21 true true true = true := by decide
example : appliesTo_401aef5601ea_21 true true false = false := by decide
example : appliesTo_401aef5601ea_21 true false true = false := by decide
example : appliesTo_401aef5601ea_21 true false false = false := by decide
example : appliesTo_401aef5601ea_21 false true true = false := by decide
example : appliesTo_401aef5601ea_21 false true false = false := by decide

end LocalLaw.Supplement
