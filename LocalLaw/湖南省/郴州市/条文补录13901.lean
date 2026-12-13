import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第十条（节选）　责任区、责任人不明确的，由环境卫生主管部门会同乡镇人民政府、街道办事处确定并予以书面告知。
指定主体共同办理的核对
-/
def check_0b8f22303edb_10 : Rule :=
  ⟨"责任区、责任人不明确的，由", "环境卫生主管部门", "会同乡镇人民政府、街道办事处确定并予以书面告知", .coordination⟩
theorem rule_0b8f22303edb_10 (e : Evidence) :
    completed check_0b8f22303edb_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_0b8f22303edb_10.scope = .yes ∧
    e.identity check_0b8f22303edb_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0b8f22303edb_10.office check_0b8f22303edb_10.task = .yes ∧
    e.recorded check_0b8f22303edb_10.office check_0b8f22303edb_10.task = .yes ∧ routeCheck check_0b8f22303edb_10.route e = .yes :=
  completed_iff check_0b8f22303edb_10 e
example : tests check_0b8f22303edb_10 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
