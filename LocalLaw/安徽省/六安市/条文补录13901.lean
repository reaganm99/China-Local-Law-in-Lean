import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《六安市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e31900254537
原文节选
第十四条（节选）　举报奖励办法由市人民政府制定。
指定主体实际经办的核对
-/
def check_3dffe9e86d10_14 : Rule :=
  ⟨"举报奖励办法由", "市人民政府", "制定", .routine⟩
theorem rule_3dffe9e86d10_14 (e : Evidence) :
    completed check_3dffe9e86d10_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_3dffe9e86d10_14.scope = .yes ∧
    e.identity check_3dffe9e86d10_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3dffe9e86d10_14.office check_3dffe9e86d10_14.task = .yes ∧
    e.recorded check_3dffe9e86d10_14.office check_3dffe9e86d10_14.task = .yes ∧ routeCheck check_3dffe9e86d10_14.route e = .yes :=
  completed_iff check_3dffe9e86d10_14 e
example : tests check_3dffe9e86d10_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第二十一条（节选）　（四）城乡规划行政主管部门负责饮用水水源保护区内建设项目的规划管理。
指定主体实际经办的核对
-/
def check_6db625576631_21 : Rule :=
  ⟨"（四）城乡规划行政主管部门", "（四）城乡规划行政主管部门", "负责饮用水水源保护区内建设项目的规划管理", .routine⟩
theorem rule_6db625576631_21 (e : Evidence) :
    completed check_6db625576631_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_6db625576631_21.scope = .yes ∧
    e.identity check_6db625576631_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6db625576631_21.office check_6db625576631_21.task = .yes ∧
    e.recorded check_6db625576631_21.office check_6db625576631_21.task = .yes ∧ routeCheck check_6db625576631_21.route e = .yes :=
  completed_iff check_6db625576631_21 e
example : tests check_6db625576631_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
