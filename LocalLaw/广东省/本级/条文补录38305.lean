import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第十四条（节选）　当事人提供的权属凭证与发证机关档案存根或者登记台帐不一致的，以档案存根或者登记台帐为准，有证据证明档案存根或者登记台帐确有错误的除外。
权属凭证冲突时档案优先的例外
-/
-- 档案存根或登记台帐存在确切错误证据时不适用一般优先规则。
def appliesTo_49b213a3db02_14 (partyDocument conflictWithStub conflictWithRegister provenError : Bool) : Bool :=
  partyDocument && (conflictWithStub || conflictWithRegister) && !provenError
theorem rule_49b213a3db02_14 : appliesTo_49b213a3db02_14 true false true false = true ∧ appliesTo_49b213a3db02_14 false false true false = false := by decide
example : appliesTo_49b213a3db02_14 true false true false = true := by decide
example : appliesTo_49b213a3db02_14 true true false false = true := by decide
example : appliesTo_49b213a3db02_14 false false true false = false := by decide
example : appliesTo_49b213a3db02_14 true false false false = false := by decide
example : appliesTo_49b213a3db02_14 true false true true = false := by decide

end LocalLaw.Supplement
