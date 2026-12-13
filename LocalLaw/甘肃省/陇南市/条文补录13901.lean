import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第十九条（节选）　乡村寄宿制学校在保障基本教育教学条件基础上，完善寝室、食堂、饮用水、厕所、浴室等基本生活设施。
指定主体实际经办的核对
-/
def check_a64400ca802b_19 : Rule :=
  ⟨"乡村寄宿制学校", "乡村寄宿制学校", "在保障基本教育教学条件基础上，完善寝室、食堂、饮用水、厕所、浴室等基本生活设施", .routine⟩
theorem rule_a64400ca802b_19 (e : Evidence) :
    completed check_a64400ca802b_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_a64400ca802b_19.scope = .yes ∧
    e.identity check_a64400ca802b_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a64400ca802b_19.office check_a64400ca802b_19.task = .yes ∧
    e.recorded check_a64400ca802b_19.office check_a64400ca802b_19.task = .yes ∧ routeCheck check_a64400ca802b_19.route e = .yes :=
  completed_iff check_a64400ca802b_19 e
example : tests check_a64400ca802b_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第三条（节选）　城乡环境卫生综合治理坚持政府领导、部门负责、属地管理、公众参与、社会监督的原则。
指定主体实际经办的核对
-/
def check_f6fb202c9c35_3 : Rule :=
  ⟨"城乡环境卫生综合治理坚持政府", "城乡环境卫生综合治理坚持政府", "领导、部门负责、属地管理、公众参与、社会监督的原则", .routine⟩
theorem rule_f6fb202c9c35_3 (e : Evidence) :
    completed check_f6fb202c9c35_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_f6fb202c9c35_3.scope = .yes ∧
    e.identity check_f6fb202c9c35_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f6fb202c9c35_3.office check_f6fb202c9c35_3.task = .yes ∧
    e.recorded check_f6fb202c9c35_3.office check_f6fb202c9c35_3.task = .yes ∧ routeCheck check_f6fb202c9c35_3.route e = .yes :=
  completed_iff check_f6fb202c9c35_3 e
example : tests check_f6fb202c9c35_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
