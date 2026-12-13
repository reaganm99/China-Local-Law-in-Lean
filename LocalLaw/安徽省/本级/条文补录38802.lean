import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第四十条（节选）　发包方依法收回发包土地的，不影响该土地的流转合同的效力。
收回发包土地与流转合同
-/
-- 仅核对依法收回本身不影响该地流转合同效力的分支。
def appliesTo_f13257741bc5_40 (recoveredByIssuer lawfulRecovery sameLand : Bool) : Bool :=
  recoveredByIssuer && lawfulRecovery && sameLand
theorem rule_f13257741bc5_40 : appliesTo_f13257741bc5_40 true true true = true ∧ appliesTo_f13257741bc5_40 false true true = false := by decide
example : appliesTo_f13257741bc5_40 true true true = true := by decide
example : appliesTo_f13257741bc5_40 false true true = false := by decide
example : appliesTo_f13257741bc5_40 true false true = false := by decide
example : appliesTo_f13257741bc5_40 true true false = false := by decide

end LocalLaw.Supplement
