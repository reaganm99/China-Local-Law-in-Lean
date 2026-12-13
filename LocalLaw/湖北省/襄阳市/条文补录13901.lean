import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第七条（节选）　文化和旅游主管部门负责对本行政区域内古山寨保护实施监督管理，并对相关部门和单位的古山寨保护工作予以指导。
指定主体实际经办的核对
-/
def check_16098b8f2cf0_7 : Rule :=
  ⟨"文化和旅游主管部门", "文化和旅游主管部门", "负责对本行政区域内古山寨保护实施监督管理，并对相关部门和单位的古山寨保护工作予以指导", .routine⟩
theorem rule_16098b8f2cf0_7 (e : Evidence) :
    completed check_16098b8f2cf0_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_16098b8f2cf0_7.scope = .yes ∧
    e.identity check_16098b8f2cf0_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_16098b8f2cf0_7.office check_16098b8f2cf0_7.task = .yes ∧
    e.recorded check_16098b8f2cf0_7.office check_16098b8f2cf0_7.task = .yes ∧ routeCheck check_16098b8f2cf0_7.route e = .yes :=
  completed_iff check_16098b8f2cf0_7 e
example : tests check_16098b8f2cf0_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
