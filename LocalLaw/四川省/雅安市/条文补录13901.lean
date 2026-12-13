import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第二条（节选）　建成区范围由市人民政府公布。
指定主体实际经办的核对
-/
def check_27469e382ad1_2 : Rule :=
  ⟨"建成区范围由", "市人民政府", "公布", .routine⟩
theorem rule_27469e382ad1_2 (e : Evidence) :
    completed check_27469e382ad1_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_27469e382ad1_2.scope = .yes ∧
    e.identity check_27469e382ad1_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_27469e382ad1_2.office check_27469e382ad1_2.task = .yes ∧
    e.recorded check_27469e382ad1_2.office check_27469e382ad1_2.task = .yes ∧ routeCheck check_27469e382ad1_2.route e = .yes :=
  completed_iff check_27469e382ad1_2 e
example : tests check_27469e382ad1_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第十五条（节选）　乡级河长制办公室统一接收和处理村级河（湖）长报告的事项。
指定主体实际经办的核对
-/
def check_8ed7f38ad01a_15 : Rule :=
  ⟨"乡级河长制办公室", "乡级河长制办公室", "统一接收和处理村级河（湖）长报告的事项", .routine⟩
theorem rule_8ed7f38ad01a_15 (e : Evidence) :
    completed check_8ed7f38ad01a_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_8ed7f38ad01a_15.scope = .yes ∧
    e.identity check_8ed7f38ad01a_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8ed7f38ad01a_15.office check_8ed7f38ad01a_15.task = .yes ∧
    e.recorded check_8ed7f38ad01a_15.office check_8ed7f38ad01a_15.task = .yes ∧ routeCheck check_8ed7f38ad01a_15.route e = .yes :=
  completed_iff check_8ed7f38ad01a_15 e
example : tests check_8ed7f38ad01a_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
