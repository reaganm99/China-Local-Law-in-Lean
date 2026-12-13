import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第五条（节选）　市人民政府城乡规划主管部门负责揭阳古城保护相关规划的编制、历史文化街区的申报、历史风貌区的认定、历史建筑的确定以及加强对历史文化街区、历史建筑和历史风貌区的监督管理等工作，并会同同级文物主管部门组织实施本条例。
指定主体实际经办的核对
-/
def check_be9b879c95b4_5 : Rule :=
  ⟨"市人民政府城乡规划主管部门", "市人民政府城乡规划主管部门", "负责揭阳古城保护相关规划的编制、历史文化街区的申报、历史风貌区的认定、历史建筑的确定以及加强对历史文化街区、历史建筑和历史风貌区的监督管理等工作，并会同同级文物主管部门组织实施本条例", .routine⟩
theorem rule_be9b879c95b4_5 (e : Evidence) :
    completed check_be9b879c95b4_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_be9b879c95b4_5.scope = .yes ∧
    e.identity check_be9b879c95b4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_be9b879c95b4_5.office check_be9b879c95b4_5.task = .yes ∧
    e.recorded check_be9b879c95b4_5.office check_be9b879c95b4_5.task = .yes ∧ routeCheck check_be9b879c95b4_5.route e = .yes :=
  completed_iff check_be9b879c95b4_5 e
example : tests check_be9b879c95b4_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第五条（节选）　市、县（市、区）人民政府自然资源主管部门负责编制停车场专项规划，确定建设项目停车位配建标准，加强停车场用地的供应和保障。
指定主体实际经办的核对
-/
def check_218ae6f58736_5 : Rule :=
  ⟨"市、县（市、区）人民政府自然资源主管部门", "市、县（市、区）人民政府自然资源主管部门", "负责编制停车场专项规划，确定建设项目停车位配建标准，加强停车场用地的供应和保障", .routine⟩
theorem rule_218ae6f58736_5 (e : Evidence) :
    completed check_218ae6f58736_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_218ae6f58736_5.scope = .yes ∧
    e.identity check_218ae6f58736_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_218ae6f58736_5.office check_218ae6f58736_5.task = .yes ∧
    e.recorded check_218ae6f58736_5.office check_218ae6f58736_5.task = .yes ∧ routeCheck check_218ae6f58736_5.route e = .yes :=
  completed_iff check_218ae6f58736_5 e
example : tests check_218ae6f58736_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
