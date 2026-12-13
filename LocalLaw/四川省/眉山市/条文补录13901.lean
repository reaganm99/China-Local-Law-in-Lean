import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第十四条（节选）　业主在业主大会上的投票权，实行一人一票，业主人数按建筑物专有部分数量计算，一个专有部分按一人计算。
指定主体实际经办的核对
-/
def check_f8d46ccd85fa_14 : Rule :=
  ⟨"业主", "业主", "在业主大会上的投票权，实行一人一票，业主人数按建筑物专有部分数量计算，一个专有部分按一人计算", .routine⟩
theorem rule_f8d46ccd85fa_14 (e : Evidence) :
    completed check_f8d46ccd85fa_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_f8d46ccd85fa_14.scope = .yes ∧
    e.identity check_f8d46ccd85fa_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f8d46ccd85fa_14.office check_f8d46ccd85fa_14.task = .yes ∧
    e.recorded check_f8d46ccd85fa_14.office check_f8d46ccd85fa_14.task = .yes ∧ routeCheck check_f8d46ccd85fa_14.route e = .yes :=
  completed_iff check_f8d46ccd85fa_14 e
example : tests check_f8d46ccd85fa_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第七十条（节选）　（八）其他行政主管部门按照各自职能分工依法履行其管理、监督、服务、执法职责，共同做好物业管理相关工作。
指定主体实际经办的核对
-/
def check_f8d46ccd85fa_70 : Rule :=
  ⟨"（八）其他行政主管部门", "（八）其他行政主管部门", "按照各自职能分工依法履行其管理、监督、服务、执法职责，共同做好物业管理相关工作", .routine⟩
theorem rule_f8d46ccd85fa_70 (e : Evidence) :
    completed check_f8d46ccd85fa_70 e = true ↔ e.sameMatter = true ∧ e.conditions check_f8d46ccd85fa_70.scope = .yes ∧
    e.identity check_f8d46ccd85fa_70.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f8d46ccd85fa_70.office check_f8d46ccd85fa_70.task = .yes ∧
    e.recorded check_f8d46ccd85fa_70.office check_f8d46ccd85fa_70.task = .yes ∧ routeCheck check_f8d46ccd85fa_70.route e = .yes :=
  completed_iff check_f8d46ccd85fa_70 e
example : tests check_f8d46ccd85fa_70 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
