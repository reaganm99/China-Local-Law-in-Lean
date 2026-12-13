import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第五条（节选）　市、县（区）人民政府水行政主管部门按照河道管理权限负责本行政区域内河道管理保护具体工作。
指定主体实际经办的核对
-/
def check_ffc351d45fd7_5 : Rule :=
  ⟨"市、县（区）人民政府水行政主管部门", "市、县（区）人民政府水行政主管部门", "按照河道管理权限负责本行政区域内河道管理保护具体工作", .routine⟩
theorem rule_ffc351d45fd7_5 (e : Evidence) :
    completed check_ffc351d45fd7_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_ffc351d45fd7_5.scope = .yes ∧
    e.identity check_ffc351d45fd7_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ffc351d45fd7_5.office check_ffc351d45fd7_5.task = .yes ∧
    e.recorded check_ffc351d45fd7_5.office check_ffc351d45fd7_5.task = .yes ∧ routeCheck check_ffc351d45fd7_5.route e = .yes :=
  completed_iff check_ffc351d45fd7_5 e
example : tests check_ffc351d45fd7_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《固原市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a239c2c1150
原文节选
第八条（节选）　各级河长分级分段组织领导本行政区域内河流的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复和执法监管等工作。
指定主体实际经办的核对
-/
def check_d2570a9d85b9_8 : Rule :=
  ⟨"各级河长分级分段组织", "各级河长分级分段组织", "领导本行政区域内河流的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复和执法监管等工作", .routine⟩
theorem rule_d2570a9d85b9_8 (e : Evidence) :
    completed check_d2570a9d85b9_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2570a9d85b9_8.scope = .yes ∧
    e.identity check_d2570a9d85b9_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2570a9d85b9_8.office check_d2570a9d85b9_8.task = .yes ∧
    e.recorded check_d2570a9d85b9_8.office check_d2570a9d85b9_8.task = .yes ∧ routeCheck check_d2570a9d85b9_8.route e = .yes :=
  completed_iff check_d2570a9d85b9_8 e
example : tests check_d2570a9d85b9_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文节选
第五条（节选）　市、县（区）人民政府农业农村、民政部门按照职责负责本行政区域内移风易俗促进工作的指导、协调、监督管理。
指定主体实际经办的核对
-/
def check_52b903b3ab1c_5 : Rule :=
  ⟨"市、县（区）人民政府农业农村、民政部门", "市、县（区）人民政府农业农村、民政部门", "按照职责负责本行政区域内移风易俗促进工作的指导、协调、监督管理", .routine⟩
theorem rule_52b903b3ab1c_5 (e : Evidence) :
    completed check_52b903b3ab1c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_52b903b3ab1c_5.scope = .yes ∧
    e.identity check_52b903b3ab1c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_52b903b3ab1c_5.office check_52b903b3ab1c_5.task = .yes ∧
    e.recorded check_52b903b3ab1c_5.office check_52b903b3ab1c_5.task = .yes ∧ routeCheck check_52b903b3ab1c_5.route e = .yes :=
  completed_iff check_52b903b3ab1c_5 e
example : tests check_52b903b3ab1c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
