import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第五条（节选）　发展改革、自然资源和城乡建设、公安、财政、住房和城市更新、城市管理、市场监管、应急管理、审计、国有资产管理、金融监管等单位，在各自职责范围内，做好公共交通管理服务工作。
按分工核对各方职责与具体任务
-/
def check_80299e21f8eb_5 : Rule :=
  ⟨"发展改革、自然资源和城乡建设、公安、财政、住房和城市更新、城市管理、市场监管、应急管理、审计、国有资产管理、金融监管等单位", "，在各自职责范围内，", "做好公共交通管理服务工作", .separate⟩
theorem rule_80299e21f8eb_5 (e : Record) :
    confirmed check_80299e21f8eb_5 e = true ↔ e.sameCase = true ∧
      e.scope check_80299e21f8eb_5.bodies check_80299e21f8eb_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_80299e21f8eb_5 e a = true :=
  confirmed_iff check_80299e21f8eb_5 e
example : tests check_80299e21f8eb_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第六条（节选）　发展改革、自然资源、城乡建设、卫生健康、文化和旅游、公安、财政、交通运输、农业农村、林业、城市管理、海事、应急管理、市场监督管理等部门按照各自职责，开展饮用水水源地保护工作。
按分工核对各方职责与具体任务
-/
def check_915e26d67ffc_6 : Rule :=
  ⟨"发展改革、自然资源、城乡建设、卫生健康、文化和旅游、公安、财政、交通运输、农业农村、林业、城市管理、海事、应急管理、市场监督管理等部门", "按照各自职责，", "开展饮用水水源地保护工作", .separate⟩
theorem rule_915e26d67ffc_6 (e : Record) :
    confirmed check_915e26d67ffc_6 e = true ↔ e.sameCase = true ∧
      e.scope check_915e26d67ffc_6.bodies check_915e26d67ffc_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_915e26d67ffc_6 e a = true :=
  confirmed_iff check_915e26d67ffc_6 e
example : tests check_915e26d67ffc_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
