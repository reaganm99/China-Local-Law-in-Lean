import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文节选
第四条（节选）　乡镇人民政府、街道办事处按照属地管理原则，做好本辖区的城市市容和环境卫生管理相关工作。
指定主体实际经办的核对
-/
def check_b26aa68bdaf5_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "按照属地管理原则，做好本辖区的城市市容和环境卫生管理相关工作", .routine⟩
theorem rule_b26aa68bdaf5_4 (e : Evidence) :
    completed check_b26aa68bdaf5_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_b26aa68bdaf5_4.scope = .yes ∧
    e.identity check_b26aa68bdaf5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b26aa68bdaf5_4.office check_b26aa68bdaf5_4.task = .yes ∧
    e.recorded check_b26aa68bdaf5_4.office check_b26aa68bdaf5_4.task = .yes ∧ routeCheck check_b26aa68bdaf5_4.route e = .yes :=
  completed_iff check_b26aa68bdaf5_4 e
example : tests check_b26aa68bdaf5_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
