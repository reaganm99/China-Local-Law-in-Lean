import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第二十条（节选）　瓶装燃气配送服务管理办法，由市人民政府另行制定发布。
指定主体实际经办的核对
-/
def check_20b1da958355_20 : Rule :=
  ⟨"瓶装燃气配送服务管理办法，由", "市人民政府", "另行制定发布", .routine⟩
theorem rule_20b1da958355_20 (e : Evidence) :
    completed check_20b1da958355_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_20b1da958355_20.scope = .yes ∧
    e.identity check_20b1da958355_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20b1da958355_20.office check_20b1da958355_20.task = .yes ∧
    e.recorded check_20b1da958355_20.office check_20b1da958355_20.task = .yes ∧ routeCheck check_20b1da958355_20.route e = .yes :=
  completed_iff check_20b1da958355_20 e
example : tests check_20b1da958355_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
