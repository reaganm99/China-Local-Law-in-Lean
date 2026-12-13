import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第八条（节选）　市发展改革、教育、经济和信息化、财政、人力资源和社会保障、人才工作、规划和自然资源、住房和城乡建设、商务、卫生健康、市场监管、民政、国有资产监督管理、地方金融监管、知识产权、统计、农业农村等部门在各自职责范围内，负责国际科技创新中心建设的相关工作。
按分工核对各方职责与具体任务
-/
def check_a06ed38236a5_8 : Rule :=
  ⟨"市发展改革、教育、经济和信息化、财政、人力资源和社会保障、人才工作、规划和自然资源、住房和城乡建设、商务、卫生健康、市场监管、民政、国有资产监督管理、地方金融监管、知识产权、统计、农业农村等部门", "在各自职责范围内，", "负责国际科技创新中心建设的相关工作", .separate⟩
theorem rule_a06ed38236a5_8 (e : Record) :
    confirmed check_a06ed38236a5_8 e = true ↔ e.sameCase = true ∧
      e.scope check_a06ed38236a5_8.bodies check_a06ed38236a5_8.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_a06ed38236a5_8 e a = true :=
  confirmed_iff check_a06ed38236a5_8 e
example : tests check_a06ed38236a5_8 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
