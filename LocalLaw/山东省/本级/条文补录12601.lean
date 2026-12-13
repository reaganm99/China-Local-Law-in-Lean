import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第四条（节选）　县级以上人民政府发展改革、工业和信息化、公安、财政、自然资源、住房城乡建设等部门，应当按照职责分工做好公路路政管理的相关工作。
按分工核对各方职责与具体任务
-/
def check_2dc39b38b2df_4 : Rule :=
  ⟨"县级以上人民政府发展改革、工业和信息化、公安、财政、自然资源、住房城乡建设等部门", "，应当按照职责分工", "做好公路路政管理的相关工作", .separate⟩
theorem rule_2dc39b38b2df_4 (e : Record) :
    confirmed check_2dc39b38b2df_4 e = true ↔ e.sameCase = true ∧
      e.scope check_2dc39b38b2df_4.bodies check_2dc39b38b2df_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_2dc39b38b2df_4 e a = true :=
  confirmed_iff check_2dc39b38b2df_4 e
example : tests check_2dc39b38b2df_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第五条（节选）　发展改革、教育、科学技术、工业和信息化、公安、财政、自然资源、生态环境、交通运输、商务、卫生健康等部门，在职责范围内负责农产品质量安全的相关工作。
按分工核对各方职责与具体任务
-/
def check_f1aa2e44d4e4_5 : Rule :=
  ⟨"发展改革、教育、科学技术、工业和信息化、公安、财政、自然资源、生态环境、交通运输、商务、卫生健康等部门", "，在职责范围内", "负责农产品质量安全的相关工作", .separate⟩
theorem rule_f1aa2e44d4e4_5 (e : Record) :
    confirmed check_f1aa2e44d4e4_5 e = true ↔ e.sameCase = true ∧
      e.scope check_f1aa2e44d4e4_5.bodies check_f1aa2e44d4e4_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_f1aa2e44d4e4_5 e a = true :=
  confirmed_iff check_f1aa2e44d4e4_5 e
example : tests check_f1aa2e44d4e4_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第七条（节选）　县级以上人民政府发展改革、公安、财政、人力资源社会保障、自然资源、住房城乡建设、卫生健康、市场监督管理等部门，按照各自职责做好学前教育相关工作。
按分工核对各方职责与具体任务
-/
def check_1aa457435d95_7 : Rule :=
  ⟨"县级以上人民政府发展改革、公安、财政、人力资源社会保障、自然资源、住房城乡建设、卫生健康、市场监督管理等部门", "，按照各自职责", "做好学前教育相关工作", .separate⟩
theorem rule_1aa457435d95_7 (e : Record) :
    confirmed check_1aa457435d95_7 e = true ↔ e.sameCase = true ∧
      e.scope check_1aa457435d95_7.bodies check_1aa457435d95_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_1aa457435d95_7 e a = true :=
  confirmed_iff check_1aa457435d95_7 e
example : tests check_1aa457435d95_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第五条（节选）　发展改革、工业和信息化、公安、交通运输、商务、市场监督管理等部门，按照各自职责做好机动车排气污染防治的有关工作。
按分工核对各方职责与具体任务
-/
def check_8020718a9deb_5 : Rule :=
  ⟨"发展改革、工业和信息化、公安、交通运输、商务、市场监督管理等部门", "，按照各自职责", "做好机动车排气污染防治的有关工作", .separate⟩
theorem rule_8020718a9deb_5 (e : Record) :
    confirmed check_8020718a9deb_5 e = true ↔ e.sameCase = true ∧
      e.scope check_8020718a9deb_5.bodies check_8020718a9deb_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_8020718a9deb_5 e a = true :=
  confirmed_iff check_8020718a9deb_5 e
example : tests check_8020718a9deb_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第五条（节选）　县级以上人民政府发展改革、公安、民政、财政、人力资源社会保障、自然资源、住房城乡建设、卫生健康等部门，在各自职责范围内共同做好特殊教育工作。
按分工核对职责与协同记录
-/
def check_8055cd1bac91_5 : Rule :=
  ⟨"县级以上人民政府发展改革、公安、民政、财政、人力资源社会保障、自然资源、住房城乡建设、卫生健康等部门", "，在各自职责范围内", "共同做好特殊教育工作", .coordinated⟩
theorem rule_8055cd1bac91_5 (e : Record) :
    confirmed check_8055cd1bac91_5 e = true ↔ e.sameCase = true ∧
      e.scope check_8055cd1bac91_5.bodies check_8055cd1bac91_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_8055cd1bac91_5 e a = true :=
  confirmed_iff check_8055cd1bac91_5 e
example : tests check_8055cd1bac91_5 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第五条（节选）　发展改革、教育、科学技术、工业和信息化、公安、人力资源社会保障、商务、海关等有关部门，应当按照各自职责做好知识产权保护和促进的相关工作。
按分工核对各方职责与具体任务
-/
def check_b7e696fad17c_5 : Rule :=
  ⟨"发展改革、教育、科学技术、工业和信息化、公安、人力资源社会保障、商务、海关等有关部门", "，应当按照各自职责", "做好知识产权保护和促进的相关工作", .separate⟩
theorem rule_b7e696fad17c_5 (e : Record) :
    confirmed check_b7e696fad17c_5 e = true ↔ e.sameCase = true ∧
      e.scope check_b7e696fad17c_5.bodies check_b7e696fad17c_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_b7e696fad17c_5 e a = true :=
  confirmed_iff check_b7e696fad17c_5 e
example : tests check_b7e696fad17c_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第五条（节选）　黄河三角洲所在地县级以上人民政府发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、文化和旅游、应急管理、海洋渔业和黄河河务、气象等部门、机构，应当按照各自职责做好黄河三角洲生态保护相关工作。
按分工核对各方职责与具体任务
-/
def check_f5922f2417db_5 : Rule :=
  ⟨"黄河三角洲所在地县级以上人民政府发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、文化和旅游、应急管理、海洋渔业和黄河河务、气象等部门、机构", "，应当按照各自职责", "做好黄河三角洲生态保护相关工作", .separate⟩
theorem rule_f5922f2417db_5 (e : Record) :
    confirmed check_f5922f2417db_5 e = true ↔ e.sameCase = true ∧
      e.scope check_f5922f2417db_5.bodies check_f5922f2417db_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_f5922f2417db_5 e a = true :=
  confirmed_iff check_f5922f2417db_5 e
example : tests check_f5922f2417db_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第五条（节选）　黄河流域县级以上人民政府发展改革、科学技术、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、水行政、农业农村、文化和旅游、应急管理、林业、海洋渔业、大数据和气象等部门、单位，按照各自职责做好黄河流域生态保护和高质量发展相关工作。
按分工核对各方职责与具体任务
-/
def check_74cfe4940d55_5 : Rule :=
  ⟨"黄河流域县级以上人民政府发展改革、科学技术、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、水行政、农业农村、文化和旅游、应急管理、林业、海洋渔业、大数据和气象等部门、单位", "，按照各自职责", "做好黄河流域生态保护和高质量发展相关工作", .separate⟩
theorem rule_74cfe4940d55_5 (e : Record) :
    confirmed check_74cfe4940d55_5 e = true ↔ e.sameCase = true ∧
      e.scope check_74cfe4940d55_5.bodies check_74cfe4940d55_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_74cfe4940d55_5 e a = true :=
  confirmed_iff check_74cfe4940d55_5 e
example : tests check_74cfe4940d55_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
