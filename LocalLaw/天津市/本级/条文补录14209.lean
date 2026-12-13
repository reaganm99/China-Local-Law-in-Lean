import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第五条（节选）　生态环境主管部门对本行政区域大气污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_9a0d228dba15_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域大气污染防治工作实施统一监督管理", .routine⟩
theorem rule_9a0d228dba15_5 (e : Evidence) :
    completed check_9a0d228dba15_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_9a0d228dba15_5.scope = .yes ∧
    e.identity check_9a0d228dba15_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9a0d228dba15_5.office check_9a0d228dba15_5.task = .yes ∧
    e.recorded check_9a0d228dba15_5.office check_9a0d228dba15_5.task = .yes ∧ routeCheck check_9a0d228dba15_5.route e = .yes :=
  completed_iff check_9a0d228dba15_5 e
example : tests check_9a0d228dba15_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第五条（节选）　市和区人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好妇女权益的保障工作，宣传贯彻男女平等基本国策和有关法律、法规，推动有关部门为维护妇女权益和发展妇女事业提供必要的保障。
指定主体实际经办的核对
-/
def check_a245b9d067f2_5 : Rule :=
  ⟨"市和区人民政府", "市和区人民政府", "负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好妇女权益的保障工作，宣传贯彻男女平等基本国策和有关法律、法规，推动有关部门为维护妇女权益和发展妇女事业提供必要的保障", .routine⟩
theorem rule_a245b9d067f2_5 (e : Evidence) :
    completed check_a245b9d067f2_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a245b9d067f2_5.scope = .yes ∧
    e.identity check_a245b9d067f2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a245b9d067f2_5.office check_a245b9d067f2_5.task = .yes ∧
    e.recorded check_a245b9d067f2_5.office check_a245b9d067f2_5.task = .yes ∧ routeCheck check_a245b9d067f2_5.route e = .yes :=
  completed_iff check_a245b9d067f2_5 e
example : tests check_a245b9d067f2_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
