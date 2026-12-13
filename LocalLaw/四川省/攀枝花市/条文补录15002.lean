import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第十三条（节选）　市、县（区）人民政府其他有关部门按照职责分工，负责森林草原防灭火的有关工作。
指定主体实际经办的核对
-/
def check_c23d817f35af_13 : Rule :=
  ⟨"市、县（区）人民政府其他有关部门", "市、县（区）人民政府其他有关部门", "按照职责分工，负责森林草原防灭火的有关工作", .routine⟩
theorem rule_c23d817f35af_13 (e : Evidence) :
    completed check_c23d817f35af_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_c23d817f35af_13.scope = .yes ∧
    e.identity check_c23d817f35af_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c23d817f35af_13.office check_c23d817f35af_13.task = .yes ∧
    e.recorded check_c23d817f35af_13.office check_c23d817f35af_13.task = .yes ∧ routeCheck check_c23d817f35af_13.route e = .yes :=
  completed_iff check_c23d817f35af_13 e
example : tests check_c23d817f35af_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
