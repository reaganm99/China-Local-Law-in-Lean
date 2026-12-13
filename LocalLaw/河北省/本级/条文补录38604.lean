import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第七十六条（节选）　监督检查城乡规划实施情况和处理结果除涉及国家秘密、商业秘密、个人隐私的以外，公众可以查阅。
城乡规划监督资料查阅
-/
-- 核对公众可以查阅的资料和三类排除，须有核实后的属性。
def appliesTo_0713ee63705a_76 (implementationReview dispositionResult stateSecret tradeSecret privacy : Bool) : Bool :=
  (implementationReview || dispositionResult) && !stateSecret && !tradeSecret && !privacy
theorem rule_0713ee63705a_76 : appliesTo_0713ee63705a_76 false true false false false = true ∧ appliesTo_0713ee63705a_76 false false false false false = false := by decide
example : appliesTo_0713ee63705a_76 false true false false false = true := by decide
example : appliesTo_0713ee63705a_76 true false false false false = true := by decide
example : appliesTo_0713ee63705a_76 false false false false false = false := by decide
example : appliesTo_0713ee63705a_76 false true true false false = false := by decide
example : appliesTo_0713ee63705a_76 false true false true false = false := by decide
example : appliesTo_0713ee63705a_76 false true false false true = false := by decide

end LocalLaw.Supplement
