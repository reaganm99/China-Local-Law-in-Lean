import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《甘肃省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cab20177b14
原文节选
第十条（节选）　对因特殊原因未能参加宪法宣誓的人员，另行组织宣誓。
宪法宣誓另行组织
-/
-- 未能参加且缘于特殊原因时适用，外部核实因果关系。
def appliesTo_0ef96a9ef18e_10 (missedOath causedBySpecialReason : Bool) : Bool :=
  missedOath && causedBySpecialReason
theorem rule_0ef96a9ef18e_10 : appliesTo_0ef96a9ef18e_10 true true = true ∧ appliesTo_0ef96a9ef18e_10 false true = false := by decide
example : appliesTo_0ef96a9ef18e_10 true true = true := by decide
example : appliesTo_0ef96a9ef18e_10 false true = false := by decide
example : appliesTo_0ef96a9ef18e_10 true false = false := by decide

end LocalLaw.Supplement
