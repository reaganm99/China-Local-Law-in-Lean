import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《娄底市促进先进材料产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0aa321ed3749
原文节选
第一条（节选）　先进材料产业目录由市人民政府制定并向社会公布。
指定主体实际经办的核对
-/
def check_ef897582b37c_1 : Rule :=
  ⟨"先进材料产业目录由", "市人民政府", "制定并向社会公布", .routine⟩
theorem rule_ef897582b37c_1 (e : Evidence) :
    completed check_ef897582b37c_1 e = true ↔ e.sameMatter = true ∧ e.conditions check_ef897582b37c_1.scope = .yes ∧
    e.identity check_ef897582b37c_1.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ef897582b37c_1.office check_ef897582b37c_1.task = .yes ∧
    e.recorded check_ef897582b37c_1.office check_ef897582b37c_1.task = .yes ∧ routeCheck check_ef897582b37c_1.route e = .yes :=
  completed_iff check_ef897582b37c_1 e
example : tests check_ef897582b37c_1 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
