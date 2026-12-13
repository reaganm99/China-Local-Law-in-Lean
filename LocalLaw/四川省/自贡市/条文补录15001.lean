import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第七条（节选）　市、县级住房城乡建设主管部门依法对企业施工现场质量安全、环境保护等管理情况进行评价，评价结果记入建筑市场信用评价体系，并纳入公共信用信息平台统一管理运用。
指定主体实际经办的核对
-/
def check_873902405857_7 : Rule :=
  ⟨"市、县级住房城乡建设主管部门", "市、县级住房城乡建设主管部门", "依法对企业施工现场质量安全、环境保护等管理情况进行评价，评价结果记入建筑市场信用评价体系，并纳入公共信用信息平台统一管理运用", .routine⟩
theorem rule_873902405857_7 (e : Evidence) :
    completed check_873902405857_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_873902405857_7.scope = .yes ∧
    e.identity check_873902405857_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_873902405857_7.office check_873902405857_7.task = .yes ∧
    e.recorded check_873902405857_7.office check_873902405857_7.task = .yes ∧ routeCheck check_873902405857_7.route e = .yes :=
  completed_iff check_873902405857_7 e
example : tests check_873902405857_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
