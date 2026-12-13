import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第五条（节选）　市和县（市、区）人民政府领导本行政区域内生活垃圾的管理工作，将生活垃圾治理纳入国民经济和社会发展规划，统筹安排建设生活垃圾分类、收集、运输、处理设施，制定并组织实施生活垃圾管理政策。
指定主体实际经办的核对
-/
def check_b9067eec8956_5 : Rule :=
  ⟨"市和县（市、区）人民政府", "市和县（市、区）人民政府", "领导本行政区域内生活垃圾的管理工作，将生活垃圾治理纳入国民经济和社会发展规划，统筹安排建设生活垃圾分类、收集、运输、处理设施，制定并组织实施生活垃圾管理政策", .routine⟩
theorem rule_b9067eec8956_5 (e : Evidence) :
    completed check_b9067eec8956_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_b9067eec8956_5.scope = .yes ∧
    e.identity check_b9067eec8956_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b9067eec8956_5.office check_b9067eec8956_5.task = .yes ∧
    e.recorded check_b9067eec8956_5.office check_b9067eec8956_5.task = .yes ∧ routeCheck check_b9067eec8956_5.route e = .yes :=
  completed_iff check_b9067eec8956_5 e
example : tests check_b9067eec8956_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
