import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第四条（节选）　发展改革、规划、住房城乡建设、交通运输、城管综合执法、安全监管、教育、农业、工商、国土资源、园林绿化、工业和信息化、质监、环境保护等政府职能部门依据各自职责，负责有关道路交通安全管理工作。
按分工核对各方职责与具体任务
-/
def check_fbea430a187b_4 : Rule :=
  ⟨"发展改革、规划、住房城乡建设、交通运输、城管综合执法、安全监管、教育、农业、工商、国土资源、园林绿化、工业和信息化、质监、环境保护等政府职能部门", "依据各自职责，", "负责有关道路交通安全管理工作", .separate⟩
theorem rule_fbea430a187b_4 (e : Record) :
    confirmed check_fbea430a187b_4 e = true ↔ e.sameCase = true ∧
      e.scope check_fbea430a187b_4.bodies check_fbea430a187b_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_fbea430a187b_4 e a = true :=
  confirmed_iff check_fbea430a187b_4 e
example : tests check_fbea430a187b_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
