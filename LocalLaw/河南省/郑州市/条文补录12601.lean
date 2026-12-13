import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第六条（节选）　发展改革、财政、公安、自然资源和规划、城乡建设、应急管理、消防救援、市场监督管理、城市管理、卫生健康、交通运输、文化广电和旅游、物流口岸等部门和单位按照各自职责，做好会展业相关工作。
按分工核对各方职责与具体任务
-/
def check_a8758115b564_6 : Rule :=
  ⟨"发展改革、财政、公安、自然资源和规划、城乡建设、应急管理、消防救援、市场监督管理、城市管理、卫生健康、交通运输、文化广电和旅游、物流口岸等部门和单位", "按照各自职责，", "做好会展业相关工作", .separate⟩
theorem rule_a8758115b564_6 (e : Record) :
    confirmed check_a8758115b564_6 e = true ↔ e.sameCase = true ∧
      e.scope check_a8758115b564_6.bodies check_a8758115b564_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_a8758115b564_6 e a = true :=
  confirmed_iff check_a8758115b564_6 e
example : tests check_a8758115b564_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第五条（节选）　发展改革、教育、公安、财政、自然资源和规划、生态环境、城乡建设、交通运输、农业农村、水利、林业、文化广电和旅游、市场监管、应急管理、消防救援等部门和单位在各自职责范围内，做好双槐树遗址保护相关工作。
按分工核对各方职责与具体任务
-/
def check_999762774db8_5 : Rule :=
  ⟨"发展改革、教育、公安、财政、自然资源和规划、生态环境、城乡建设、交通运输、农业农村、水利、林业、文化广电和旅游、市场监管、应急管理、消防救援等部门和单位", "在各自职责范围内，", "做好双槐树遗址保护相关工作", .separate⟩
theorem rule_999762774db8_5 (e : Record) :
    confirmed check_999762774db8_5 e = true ↔ e.sameCase = true ∧
      e.scope check_999762774db8_5.bodies check_999762774db8_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_999762774db8_5 e a = true :=
  confirmed_iff check_999762774db8_5 e
example : tests check_999762774db8_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第六条（节选）　教育、发展改革、财政、建设、城市管理行政执法等有关部门应在各自职责范围内，共同做好中小学校、幼儿园的规划建设管理工作。
按分工核对职责与协同记录
-/
def check_8967444abba4_6 : Rule :=
  ⟨"教育、发展改革、财政、建设、城市管理行政执法等有关部门", "应在各自职责范围内，", "共同做好中小学校、幼儿园的规划建设管理工作", .coordinated⟩
theorem rule_8967444abba4_6 (e : Record) :
    confirmed check_8967444abba4_6 e = true ↔ e.sameCase = true ∧
      e.scope check_8967444abba4_6.bodies check_8967444abba4_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_8967444abba4_6 e a = true :=
  confirmed_iff check_8967444abba4_6 e
example : tests check_8967444abba4_6 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第六条（节选）　国土资源、价格、规划、建设、工商行政管理、财政、国有资产、税务、公安等有关部门应在各自职责范围内，配合房地产市场行政主管部门做好房地产市场管理工作。
按分工核对职责与配合记录
-/
def check_1f60d6f30c91_6 : Rule :=
  ⟨"国土资源、价格、规划、建设、工商行政管理、财政、国有资产、税务、公安等有关部门", "应在各自职责范围内，", "配合房地产市场行政主管部门做好房地产市场管理工作", .support⟩
theorem rule_1f60d6f30c91_6 (e : Record) :
    confirmed check_1f60d6f30c91_6 e = true ↔ e.sameCase = true ∧
      e.scope check_1f60d6f30c91_6.bodies check_1f60d6f30c91_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_1f60d6f30c91_6 e a = true :=
  confirmed_iff check_1f60d6f30c91_6 e
example : tests check_1f60d6f30c91_6 =
    [true, false, false, false, false, false, false, false, true, false, true] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第四条（节选）　工商行政、环境保护、质量技术监督、公安、价格、税务、市政、城市管理执法、农业等部门应在各自职责范围内，配合做好机动车维修市场相关的监督管理工作。
按分工核对职责与配合记录
-/
def check_cb80a7714523_4 : Rule :=
  ⟨"工商行政、环境保护、质量技术监督、公安、价格、税务、市政、城市管理执法、农业等部门", "应在各自职责范围内，", "配合做好机动车维修市场相关的监督管理工作", .support⟩
theorem rule_cb80a7714523_4 (e : Record) :
    confirmed check_cb80a7714523_4 e = true ↔ e.sameCase = true ∧
      e.scope check_cb80a7714523_4.bodies check_cb80a7714523_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_cb80a7714523_4 e a = true :=
  confirmed_iff check_cb80a7714523_4 e
example : tests check_cb80a7714523_4 =
    [true, false, false, false, false, false, false, false, true, false, true] := by rfl

end LocalLaw.Supplement
