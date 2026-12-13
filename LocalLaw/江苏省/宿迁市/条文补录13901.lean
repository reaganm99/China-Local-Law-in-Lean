import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第十一条（节选）　市、县（区）人民政府根据生活垃圾分类管理专项规划，结合城乡基础设施建设和生活垃圾管理需要，组织建设生活垃圾收集、储存、分拣、转运、处置等设施。
指定主体实际经办的核对
-/
def check_3d363891cc18_11 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "根据生活垃圾分类管理专项规划，结合城乡基础设施建设和生活垃圾管理需要，组织建设生活垃圾收集、储存、分拣、转运、处置等设施", .routine⟩
theorem rule_3d363891cc18_11 (e : Evidence) :
    completed check_3d363891cc18_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_3d363891cc18_11.scope = .yes ∧
    e.identity check_3d363891cc18_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3d363891cc18_11.office check_3d363891cc18_11.task = .yes ∧
    e.recorded check_3d363891cc18_11.office check_3d363891cc18_11.task = .yes ∧ routeCheck check_3d363891cc18_11.route e = .yes :=
  completed_iff check_3d363891cc18_11 e
example : tests check_3d363891cc18_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
