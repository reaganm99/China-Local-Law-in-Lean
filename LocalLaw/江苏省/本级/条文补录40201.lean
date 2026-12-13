import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第十八条（节选）　禁止改装、拆卸农业机械安全防护装置，禁止使用失效的农业机械安全防护装置。
农机防护装置的禁止行为
-/
-- 只判断改装、拆卸或使用失效装置。
def appliesTo_911b9463b56c_18 (modified removed used failed : Bool) : Bool :=
  modified || removed || (used && failed)
theorem rule_911b9463b56c_18 : appliesTo_911b9463b56c_18 false false true true = true ∧ appliesTo_911b9463b56c_18 false false false false = false := by decide
example : appliesTo_911b9463b56c_18 false false true true = true := by decide
example : appliesTo_911b9463b56c_18 false true false false = true := by decide
example : appliesTo_911b9463b56c_18 true false false false = true := by decide
example : appliesTo_911b9463b56c_18 false false false false = false := by decide
example : appliesTo_911b9463b56c_18 false false false true = false := by decide
example : appliesTo_911b9463b56c_18 false false true false = false := by decide

end LocalLaw.Supplement
