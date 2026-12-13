import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第四十五条（节选）　经营苗木、木材等林业植物及其产品的交易市场应当配备必要的林业有害生物除治药剂药械，发现林业有害生物及时除治。
交易市场及时处置义务的触发
-/
-- 限经营林业植物及其产品的交易市场，核对发现林业有害生物后触发的及时除治职责。
def appliesTo_e69e766c658f_45 (forestryMarket hazardFound : Bool) : Bool :=
  forestryMarket && hazardFound
theorem rule_e69e766c658f_45 : appliesTo_e69e766c658f_45 true true = true ∧ appliesTo_e69e766c658f_45 false true = false := by decide
example : appliesTo_e69e766c658f_45 true true = true := by decide
example : appliesTo_e69e766c658f_45 false true = false := by decide
example : appliesTo_e69e766c658f_45 true false = false := by decide

end LocalLaw.Supplement
