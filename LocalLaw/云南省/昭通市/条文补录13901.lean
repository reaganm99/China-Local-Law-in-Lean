import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文节选
第十四条（节选）　县（市、区）人民政府在确保行洪安全的前提下，合理建设城市水体公园、人工湿地等综合利用项目，改善城市人居环境，提升城市品位。
指定主体实际经办的核对
-/
def check_92702e30a3cb_14 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "在确保行洪安全的前提下，合理建设城市水体公园、人工湿地等综合利用项目，改善城市人居环境，提升城市品位", .routine⟩
theorem rule_92702e30a3cb_14 (e : Evidence) :
    completed check_92702e30a3cb_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_92702e30a3cb_14.scope = .yes ∧
    e.identity check_92702e30a3cb_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_92702e30a3cb_14.office check_92702e30a3cb_14.task = .yes ∧
    e.recorded check_92702e30a3cb_14.office check_92702e30a3cb_14.task = .yes ∧ routeCheck check_92702e30a3cb_14.route e = .yes :=
  completed_iff check_92702e30a3cb_14 e
example : tests check_92702e30a3cb_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
