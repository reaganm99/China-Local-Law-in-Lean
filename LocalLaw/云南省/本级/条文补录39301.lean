import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第十五条（节选）　用人单位凭单位介绍信到人才市场中介组织登记，通过双向选择招聘人才。要求流动的人员凭居民身份证以及其他有关证明进入人才市场，通过双向选择落实用人单位。
人才市场双向选择的资料条件
-/
-- 核对用人单位凭介绍信登记和流动人员凭身份证及其他证明进入市场两种分支。
def appliesTo_0f5246af47fb_15 (mutualChoice employer introductionLetter registered jobSeeker idCard otherProof : Bool) : Bool :=
  mutualChoice && ((employer && introductionLetter && registered) || (jobSeeker && idCard && otherProof))
theorem rule_0f5246af47fb_15 : appliesTo_0f5246af47fb_15 true false false false true true true = true ∧ appliesTo_0f5246af47fb_15 false false false false true true true = false := by decide
example : appliesTo_0f5246af47fb_15 true false false false true true true = true := by decide
example : appliesTo_0f5246af47fb_15 true true true true false false false = true := by decide
example : appliesTo_0f5246af47fb_15 false false false false true true true = false := by decide
example : appliesTo_0f5246af47fb_15 true false true true false false false = false := by decide
example : appliesTo_0f5246af47fb_15 true true false true false false false = false := by decide
example : appliesTo_0f5246af47fb_15 true true true false false false false = false := by decide
example : appliesTo_0f5246af47fb_15 true false false false false true true = false := by decide
example : appliesTo_0f5246af47fb_15 true false false false true false true = false := by decide
example : appliesTo_0f5246af47fb_15 true false false false true true false = false := by decide

end LocalLaw.Supplement
