import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第五条（节选）　信阳市人民政府发展改革、公安、财政、自然资源和规划、林业、住房城乡建设、水行政、农业农村、文化广电旅游、卫生健康、市场监管等有关部门按照各自的职责，共同做好饮用水水源的保护工作。
按分工核对职责与协同记录
-/
def check_396681e8ad0c_5 : Rule :=
  ⟨"信阳市人民政府发展改革、公安、财政、自然资源和规划、林业、住房城乡建设、水行政、农业农村、文化广电旅游、卫生健康、市场监管等有关部门", "按照各自的职责，", "共同做好饮用水水源的保护工作", .coordinated⟩
theorem rule_396681e8ad0c_5 (e : Record) :
    confirmed check_396681e8ad0c_5 e = true ↔ e.sameCase = true ∧
      e.scope check_396681e8ad0c_5.bodies check_396681e8ad0c_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_396681e8ad0c_5 e a = true :=
  confirmed_iff check_396681e8ad0c_5 e
example : tests check_396681e8ad0c_5 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第六条（节选）　县级以上人民政府发展改革、工业和信息化、公安、民政、自然资源、住房城乡建设、交通运输、农业农村、应急管理、城市管理、乡村振兴、林业等有关部门按照各自职责，共同做好南水北调饮用水水源的保护工作。
按分工核对职责与协同记录
-/
def check_8c4887704ab6_6 : Rule :=
  ⟨"县级以上人民政府发展改革、工业和信息化、公安、民政、自然资源、住房城乡建设、交通运输、农业农村、应急管理、城市管理、乡村振兴、林业等有关部门", "按照各自职责，", "共同做好南水北调饮用水水源的保护工作", .coordinated⟩
theorem rule_8c4887704ab6_6 (e : Record) :
    confirmed check_8c4887704ab6_6 e = true ↔ e.sameCase = true ∧
      e.scope check_8c4887704ab6_6.bodies check_8c4887704ab6_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_8c4887704ab6_6 e a = true :=
  confirmed_iff check_8c4887704ab6_6 e
example : tests check_8c4887704ab6_6 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第六条（节选）　县级以上人民政府发展改革、工业和信息化、公安、住房城乡建设、农业农村、卫生健康、应急管理、科技、教育、自然资源、交通运输、水利、商务、市场监管、行政审批政务信息管理、林业等部门在各自职责范围内负责固体废物污染环境防治的相关工作。
按分工核对各方职责与具体任务
-/
def check_044d9136fc0b_6 : Rule :=
  ⟨"县级以上人民政府发展改革、工业和信息化、公安、住房城乡建设、农业农村、卫生健康、应急管理、科技、教育、自然资源、交通运输、水利、商务、市场监管、行政审批政务信息管理、林业等部门", "在各自职责范围内", "负责固体废物污染环境防治的相关工作", .separate⟩
theorem rule_044d9136fc0b_6 (e : Record) :
    confirmed check_044d9136fc0b_6 e = true ↔ e.sameCase = true ∧
      e.scope check_044d9136fc0b_6.bodies check_044d9136fc0b_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_044d9136fc0b_6 e a = true :=
  confirmed_iff check_044d9136fc0b_6 e
example : tests check_044d9136fc0b_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第五条（节选）　县级以上人民政府农业农村、自然资源、住房城乡建设、发展改革、工业和信息化、财政、水行政、卫生健康、科技、交通运输、应急管理、市场监管、粮食和物资储备、林业等主管部门在各自职责范围内开展土壤污染防治相关工作。
按分工核对各方职责与具体任务
-/
def check_e299141fd178_5 : Rule :=
  ⟨"县级以上人民政府农业农村、自然资源、住房城乡建设、发展改革、工业和信息化、财政、水行政、卫生健康、科技、交通运输、应急管理、市场监管、粮食和物资储备、林业等主管部门", "在各自职责范围内", "开展土壤污染防治相关工作", .separate⟩
theorem rule_e299141fd178_5 (e : Record) :
    confirmed check_e299141fd178_5 e = true ↔ e.sameCase = true ∧
      e.scope check_e299141fd178_5.bodies check_e299141fd178_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_e299141fd178_5 e a = true :=
  confirmed_iff check_e299141fd178_5 e
example : tests check_e299141fd178_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第五条（节选）　黄河流域县级以上人民政府发展改革、科技、工业和信息化、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、文化和旅游、应急管理、市场监管、林业等有关部门，在各自职责范围内，负责黄河流域生态保护和高质量发展相关工作。
按分工核对各方职责与具体任务
-/
def check_4cc19201a494_5 : Rule :=
  ⟨"黄河流域县级以上人民政府发展改革、科技、工业和信息化、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、文化和旅游、应急管理、市场监管、林业等有关部门", "，在各自职责范围内，", "负责黄河流域生态保护和高质量发展相关工作", .separate⟩
theorem rule_4cc19201a494_5 (e : Record) :
    confirmed check_4cc19201a494_5 e = true ↔ e.sameCase = true ∧
      e.scope check_4cc19201a494_5.bodies check_4cc19201a494_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_4cc19201a494_5 e a = true :=
  confirmed_iff check_4cc19201a494_5 e
example : tests check_4cc19201a494_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第六条（节选）　县级以上人民政府科技、工业和信息化、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、商务、应急、市场监管、统计、行政审批政务信息管理等有关部门，按照各自职责做好开发区的相关工作。
按分工核对各方职责与具体任务
-/
def check_1674a4dea68b_6 : Rule :=
  ⟨"县级以上人民政府科技、工业和信息化、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、商务、应急、市场监管、统计、行政审批政务信息管理等有关部门", "，按照各自职责", "做好开发区的相关工作", .separate⟩
theorem rule_1674a4dea68b_6 (e : Record) :
    confirmed check_1674a4dea68b_6 e = true ↔ e.sameCase = true ∧
      e.scope check_1674a4dea68b_6.bodies check_1674a4dea68b_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_1674a4dea68b_6 e a = true :=
  confirmed_iff check_1674a4dea68b_6 e
example : tests check_1674a4dea68b_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第五条（节选）　县级以上人民政府教育、科技、公安、民政、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、商务、文化和旅游、卫生健康、应急、市场监管、统计、大数据、能源以及网信、通信管理等有关部门应当按照职责分工，做好促进数字经济发展相关工作。
按分工核对各方职责与具体任务
-/
def check_377cd21f679c_5 : Rule :=
  ⟨"县级以上人民政府教育、科技、公安、民政、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、商务、文化和旅游、卫生健康、应急、市场监管、统计、大数据、能源以及网信、通信管理等有关部门", "应当按照职责分工，", "做好促进数字经济发展相关工作", .separate⟩
theorem rule_377cd21f679c_5 (e : Record) :
    confirmed check_377cd21f679c_5 e = true ↔ e.sameCase = true ∧
      e.scope check_377cd21f679c_5.bodies check_377cd21f679c_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_377cd21f679c_5 e a = true :=
  confirmed_iff check_377cd21f679c_5 e
example : tests check_377cd21f679c_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
