import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第三十五条（节选）　市、旗县区人民政府及其有关部门应当依托相关政务服务平台、12345政务服务便民热线平台建立企业困难诉求“接诉即办”机制，明确牵头部门与办理时限，实行闭环管理。
同一义务下的连续要求记录
-/
def check_bdab6769688f_35 : Rule :=
  ⟨"市、旗县区人民政府及其有关部门", ["依托相关政务服务平台、12345政务服务便民热线平台建立企业困难诉求“接诉即办”机制", "明确牵头部门与办理时限", "实行闭环管理"]⟩
theorem rule_bdab6769688f_35 (e : Evidence) :
    complete check_bdab6769688f_35 e = true ↔ e.sameCase = true ∧ e.context check_bdab6769688f_35.subject = .yes ∧
      (∃ a ∈ check_bdab6769688f_35.actions, documented check_bdab6769688f_35 e a = true) ∧
      ∀ a ∈ check_bdab6769688f_35.actions, e.applicable a = .no ∨ documented check_bdab6769688f_35 e a = true :=
  complete_iff check_bdab6769688f_35 e
set_option maxRecDepth 4096 in
example : tests check_bdab6769688f_35 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
