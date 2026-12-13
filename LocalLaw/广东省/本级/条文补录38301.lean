import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第十一条（节选）　承担由财政资助的科研项目所完成的发明创造，除涉及国家安全、国家利益和重大社会公共利益或者另有约定的外，专利申请权和专利权属于科研项目的承担单位。
财政资助项目专利权益默认归属
-/
-- 申请权和专利权默认为承担单位所有。国家安全、国家利益和重大社会公共利益例外作为整体外部认定。
def appliesTo_507b1c70ffe5_11 (fundedProject projectInvention excludedInterest otherAgreement : Bool) : Bool :=
  fundedProject && projectInvention && !excludedInterest && !otherAgreement
theorem rule_507b1c70ffe5_11 : appliesTo_507b1c70ffe5_11 true true false false = true ∧ appliesTo_507b1c70ffe5_11 false true false false = false := by decide
example : appliesTo_507b1c70ffe5_11 true true false false = true := by decide
example : appliesTo_507b1c70ffe5_11 false true false false = false := by decide
example : appliesTo_507b1c70ffe5_11 true false false false = false := by decide
example : appliesTo_507b1c70ffe5_11 true true true false = false := by decide
example : appliesTo_507b1c70ffe5_11 true true false true = false := by decide

end LocalLaw.Supplement
