import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第四条（节选）　县级以上地方人民政府发展改革、财政、规划、建设、国土、公安、工商、环境保护、安监、物价等部门，应当在各自职责范围内做好公路的建设和管理工作。
按分工核对各方职责与具体任务
-/
def check_2767d51d3de0_4 : Rule :=
  ⟨"县级以上地方人民政府发展改革、财政、规划、建设、国土、公安、工商、环境保护、安监、物价等部门", "，应当在各自职责范围内", "做好公路的建设和管理工作", .separate⟩
theorem rule_2767d51d3de0_4 (e : Record) :
    confirmed check_2767d51d3de0_4 e = true ↔ e.sameCase = true ∧
      e.scope check_2767d51d3de0_4.bodies check_2767d51d3de0_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_2767d51d3de0_4 e a = true :=
  confirmed_iff check_2767d51d3de0_4 e
example : tests check_2767d51d3de0_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第五条（节选）　县级以上地方各级人民政府发展改革、经济和信息化、教育、科技、公安、司法行政、财政、人力资源和社会保障、生态环境、住房城乡建设、交通运输、水利、商务、审计、统计、信访、林草、广电等部门按照各自职责，做好土地管理相关工作。
按分工核对各方职责与具体任务
-/
def check_151546df6503_5 : Rule :=
  ⟨"县级以上地方各级人民政府发展改革、经济和信息化、教育、科技、公安、司法行政、财政、人力资源和社会保障、生态环境、住房城乡建设、交通运输、水利、商务、审计、统计、信访、林草、广电等部门", "按照各自职责，", "做好土地管理相关工作", .separate⟩
theorem rule_151546df6503_5 (e : Record) :
    confirmed check_151546df6503_5 e = true ↔ e.sameCase = true ∧
      e.scope check_151546df6503_5.bodies check_151546df6503_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_151546df6503_5 e a = true :=
  confirmed_iff check_151546df6503_5 e
example : tests check_151546df6503_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第三十三条（节选）　工商行政管理、技术监督、行政监察、公安、审计、财政、税务等部门和金融机构，应当在各自职责范围内协助查处价格违法行为。
按分工核对职责与配合记录
-/
def check_b18bf3acba7a_33 : Rule :=
  ⟨"工商行政管理、技术监督、行政监察、公安、审计、财政、税务等部门和金融机构", "，应当在各自职责范围内", "协助查处价格违法行为", .support⟩
theorem rule_b18bf3acba7a_33 (e : Record) :
    confirmed check_b18bf3acba7a_33 e = true ↔ e.sameCase = true ∧
      e.scope check_b18bf3acba7a_33.bodies check_b18bf3acba7a_33.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_b18bf3acba7a_33 e a = true :=
  confirmed_iff check_b18bf3acba7a_33 e
example : tests check_b18bf3acba7a_33 =
    [true, false, false, false, false, false, false, false, true, false, true] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第七条（节选）　县级以上地方人民政府发展改革、财政、自然资源、住房城乡建设、应急、统计等部门根据职责分工，依法履行机关运行保障相关工作职责。
按分工核对各方职责与具体任务
-/
def check_95d83ec817d1_7 : Rule :=
  ⟨"县级以上地方人民政府发展改革、财政、自然资源、住房城乡建设、应急、统计等部门", "根据职责分工，", "依法履行机关运行保障相关工作职责", .separate⟩
theorem rule_95d83ec817d1_7 (e : Record) :
    confirmed check_95d83ec817d1_7 e = true ↔ e.sameCase = true ∧
      e.scope check_95d83ec817d1_7.bodies check_95d83ec817d1_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_95d83ec817d1_7 e a = true :=
  confirmed_iff check_95d83ec817d1_7 e
example : tests check_95d83ec817d1_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第十一条（节选）　省、自治州、县人民政府发展改革、经济和信息化、民族宗教、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、水行政、农业农村、文化和旅游、应急管理、市场监管、林业和草原、气象等有关主管部门在各自职责范围内做好泸沽湖保护管理工作。
按分工核对各方职责与具体任务
-/
def check_1c156a77d699_11 : Rule :=
  ⟨"省、自治州、县人民政府发展改革、经济和信息化、民族宗教、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、水行政、农业农村、文化和旅游、应急管理、市场监管、林业和草原、气象等有关主管部门", "在各自职责范围内", "做好泸沽湖保护管理工作", .separate⟩
theorem rule_1c156a77d699_11 (e : Record) :
    confirmed check_1c156a77d699_11 e = true ↔ e.sameCase = true ∧
      e.scope check_1c156a77d699_11.bodies check_1c156a77d699_11.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_1c156a77d699_11 e a = true :=
  confirmed_iff check_1c156a77d699_11 e
example : tests check_1c156a77d699_11 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第五条（节选）　发展改革、经济和信息化、科技、公安、财政、自然资源、生态环境、住房城乡建设、水行政、农业农村、文化和旅游、应急管理、市场监管、林业草原、气象等部门应当按照各自职责做好航道有关工作。
按分工核对各方职责与具体任务
-/
def check_ffaa3a4b6ce0_5 : Rule :=
  ⟨"发展改革、经济和信息化、科技、公安、财政、自然资源、生态环境、住房城乡建设、水行政、农业农村、文化和旅游、应急管理、市场监管、林业草原、气象等部门", "应当按照各自职责", "做好航道有关工作", .separate⟩
theorem rule_ffaa3a4b6ce0_5 (e : Record) :
    confirmed check_ffaa3a4b6ce0_5 e = true ↔ e.sameCase = true ∧
      e.scope check_ffaa3a4b6ce0_5.bodies check_ffaa3a4b6ce0_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_ffaa3a4b6ce0_5 e a = true :=
  confirmed_iff check_ffaa3a4b6ce0_5 e
example : tests check_ffaa3a4b6ce0_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第六条（节选）　铁路沿线县级以上地方人民政府发展改革、经济和信息化、教育、公安、自然资源、生态环境、住房城乡建设、城市管理、交通运输、水行政、农业农村、应急管理、市场监管、林草等部门按照各自职责负责铁路沿线安全管理工作。
按分工核对各方职责与具体任务
-/
def check_48c372b2187b_6 : Rule :=
  ⟨"铁路沿线县级以上地方人民政府发展改革、经济和信息化、教育、公安、自然资源、生态环境、住房城乡建设、城市管理、交通运输、水行政、农业农村、应急管理、市场监管、林草等部门", "按照各自职责", "负责铁路沿线安全管理工作", .separate⟩
theorem rule_48c372b2187b_6 (e : Record) :
    confirmed check_48c372b2187b_6 e = true ↔ e.sameCase = true ∧
      e.scope check_48c372b2187b_6.bodies check_48c372b2187b_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_48c372b2187b_6 e a = true :=
  confirmed_iff check_48c372b2187b_6 e
example : tests check_48c372b2187b_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
