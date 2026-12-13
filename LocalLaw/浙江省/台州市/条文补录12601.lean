import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第五条（节选）　产业集聚区、开发区（园区）的管理机构以及乡（镇）人民政府、街道办事处，在各自职责范围内做好企业信用促进相关工作。
按分工核对各方职责与具体任务
-/
def check_e1917e0f8ae2_5 : Rule :=
  ⟨"产业集聚区、开发区（园区）的管理机构以及乡（镇）人民政府、街道办事处", "，在各自职责范围内", "做好企业信用促进相关工作", .separate⟩
theorem rule_e1917e0f8ae2_5 (e : Record) :
    confirmed check_e1917e0f8ae2_5 e = true ↔ e.sameCase = true ∧
      e.scope check_e1917e0f8ae2_5.bodies check_e1917e0f8ae2_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_e1917e0f8ae2_5 e a = true :=
  confirmed_iff check_e1917e0f8ae2_5 e
example : tests check_e1917e0f8ae2_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第五条（节选）　发展改革、经济和信息化、科技、公安、司法行政、财政、人力资源和社会保障、农业农村、商务、市场监督管理、大数据发展、税务等部门，应当按照各自职责做好小微企业普惠金融服务促进工作。
按分工核对各方职责与具体任务
-/
def check_bc11b548a2a2_5 : Rule :=
  ⟨"发展改革、经济和信息化、科技、公安、司法行政、财政、人力资源和社会保障、农业农村、商务、市场监督管理、大数据发展、税务等部门", "，应当按照各自职责", "做好小微企业普惠金融服务促进工作", .separate⟩
theorem rule_bc11b548a2a2_5 (e : Record) :
    confirmed check_bc11b548a2a2_5 e = true ↔ e.sameCase = true ∧
      e.scope check_bc11b548a2a2_5.bodies check_bc11b548a2a2_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_bc11b548a2a2_5 e a = true :=
  confirmed_iff check_bc11b548a2a2_5 e
example : tests check_bc11b548a2a2_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
