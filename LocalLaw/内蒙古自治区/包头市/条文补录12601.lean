import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第五条（节选）　发展和改革、经济、商务、农牧、财政、人事、工商、公安、海关、教育、国有资产管理等部门，按照各自的职责，做好相关的专利促进与保护工作。
按分工核对各方职责与具体任务
-/
def check_511dfeb2afa4_5 : Rule :=
  ⟨"发展和改革、经济、商务、农牧、财政、人事、工商、公安、海关、教育、国有资产管理等部门", "，按照各自的职责，", "做好相关的专利促进与保护工作", .separate⟩
theorem rule_511dfeb2afa4_5 (e : Record) :
    confirmed check_511dfeb2afa4_5 e = true ↔ e.sameCase = true ∧
      e.scope check_511dfeb2afa4_5.bodies check_511dfeb2afa4_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_511dfeb2afa4_5 e a = true :=
  confirmed_iff check_511dfeb2afa4_5 e
example : tests check_511dfeb2afa4_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第七条（节选）　教育、科学技术、公安、民政、司法、财政、人力资源和社会保障、自然资源、生态环境、住房和城乡建设、城市管理、交通运输、商务、文化旅游广电、卫生健康、应急管理、市场监督管理、体育、烟草专卖等部门和人民法院、人民检察院及通信运营机构应当在各自职责范围内，做好未成年人保护工作。
按分工核对各方职责与具体任务
-/
def check_99d6c6655cee_7 : Rule :=
  ⟨"教育、科学技术、公安、民政、司法、财政、人力资源和社会保障、自然资源、生态环境、住房和城乡建设、城市管理、交通运输、商务、文化旅游广电、卫生健康、应急管理、市场监督管理、体育、烟草专卖等部门和人民法院、人民检察院及通信运营机构", "应当在各自职责范围内，", "做好未成年人保护工作", .separate⟩
theorem rule_99d6c6655cee_7 (e : Record) :
    confirmed check_99d6c6655cee_7 e = true ↔ e.sameCase = true ∧
      e.scope check_99d6c6655cee_7.bodies check_99d6c6655cee_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_99d6c6655cee_7 e a = true :=
  confirmed_iff check_99d6c6655cee_7 e
example : tests check_99d6c6655cee_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第六条（节选）　市、旗县区人民政府发展改革、公安、财政、自然资源、住房城乡建设、城市管理、交通运输、农牧、文化旅游广电、卫生健康、林业草原等有关部门，应当按照各自职责做好饮用水水源保护相关工作。
按分工核对各方职责与具体任务
-/
def check_bf934df222ff_6 : Rule :=
  ⟨"市、旗县区人民政府发展改革、公安、财政、自然资源、住房城乡建设、城市管理、交通运输、农牧、文化旅游广电、卫生健康、林业草原等有关部门", "，应当按照各自职责", "做好饮用水水源保护相关工作", .separate⟩
theorem rule_bf934df222ff_6 (e : Record) :
    confirmed check_bf934df222ff_6 e = true ↔ e.sameCase = true ∧
      e.scope check_bf934df222ff_6.bodies check_bf934df222ff_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_bf934df222ff_6 e a = true :=
  confirmed_iff check_bf934df222ff_6 e
example : tests check_bf934df222ff_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
