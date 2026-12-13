import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第十四条（节选）　禁止军事禁区管理单位以外的人员、车辆、船舶进入军事禁区。
分项核对（一般禁令）
-/
-- 仅译所列外部主体进入禁区且不适用第二句例外的情形。确需进入并取得相应批准的例外由外部给定。
def appliesTo_99c123dc9228_14 (outsideParty enters hasApplicableException : Bool) : Bool :=
  outsideParty && (enters && !hasApplicableException)
theorem rule_99c123dc9228_14 (outsideParty enters hasApplicableException : Bool) :
    appliesTo_99c123dc9228_14 outsideParty enters hasApplicableException = true ↔ outsideParty = true ∧ (enters = true ∧ hasApplicableException = false) := by
  simp [appliesTo_99c123dc9228_14]
example : appliesTo_99c123dc9228_14 true true false = true := by decide
example : appliesTo_99c123dc9228_14 true true true = false := by decide
example : appliesTo_99c123dc9228_14 true false true = false := by decide
example : appliesTo_99c123dc9228_14 true false false = false := by decide
example : appliesTo_99c123dc9228_14 false true true = false := by decide
example : appliesTo_99c123dc9228_14 false true false = false := by decide

end LocalLaw.Supplement
