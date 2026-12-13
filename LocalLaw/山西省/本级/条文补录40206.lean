import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第十条（节选）　预防职务犯罪工作的重点对象是担任领导职务的国家工作人员和重要领域、关键环节以及易发、多发职务犯罪岗位的国家工作人员。
预防职务犯罪的重点对象
-/
-- 每一类均以国家工作人员身份为前提。
def appliesTo_cbf45a24c78a_10 (stateStaff leadership importantArea keyLink pronePost frequentPost : Bool) : Bool :=
  stateStaff && (leadership || importantArea || keyLink || pronePost || frequentPost)
theorem rule_cbf45a24c78a_10 : appliesTo_cbf45a24c78a_10 true false false false false true = true ∧ appliesTo_cbf45a24c78a_10 false false false false false true = false := by decide
example : appliesTo_cbf45a24c78a_10 true false false false false true = true := by decide
example : appliesTo_cbf45a24c78a_10 true false false false true false = true := by decide
example : appliesTo_cbf45a24c78a_10 true false false true false false = true := by decide
example : appliesTo_cbf45a24c78a_10 true false true false false false = true := by decide
example : appliesTo_cbf45a24c78a_10 true true false false false false = true := by decide
example : appliesTo_cbf45a24c78a_10 false false false false false true = false := by decide
example : appliesTo_cbf45a24c78a_10 true false false false false false = false := by decide

end LocalLaw.Supplement
