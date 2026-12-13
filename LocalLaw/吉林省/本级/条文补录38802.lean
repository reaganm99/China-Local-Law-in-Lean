import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第十六条（节选）　汉字的规范书写行款为：横写由左至右，先上后下；竖写由上至下，先右后左。
汉字横写竖写的行款组合
-/
-- 横写核对行内方向和先上后下，竖写核对列内方向和先右后左。
def appliesTo_df63dd0f45c9_16 (horizontal leftToRight topFirst topToBottom rightFirst : Bool) : Bool :=
  (horizontal && leftToRight && topFirst) || (!horizontal && topToBottom && rightFirst)
theorem rule_df63dd0f45c9_16 : appliesTo_df63dd0f45c9_16 false false false true true = true ∧ appliesTo_df63dd0f45c9_16 true false false true true = false := by decide
example : appliesTo_df63dd0f45c9_16 false false false true true = true := by decide
example : appliesTo_df63dd0f45c9_16 true true true false false = true := by decide
example : appliesTo_df63dd0f45c9_16 true false false true true = false := by decide
example : appliesTo_df63dd0f45c9_16 true false true false false = false := by decide
example : appliesTo_df63dd0f45c9_16 true true false false false = false := by decide
example : appliesTo_df63dd0f45c9_16 false false false false true = false := by decide
example : appliesTo_df63dd0f45c9_16 false false false true false = false := by decide

end LocalLaw.Supplement
