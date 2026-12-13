import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第五条（节选）　发展改革、教育、工业和信息化、财政、人力资源社会保障、商务、农业农村、卫生健康、审计、国有资产管理、地方金融管理、市场监管、知识产权等部门在各自职责范围内，做好科技成果转化相关工作。
按分工核对各方职责与具体任务
-/
def check_dffa907e08c8_5 : Rule :=
  ⟨"发展改革、教育、工业和信息化、财政、人力资源社会保障、商务、农业农村、卫生健康、审计、国有资产管理、地方金融管理、市场监管、知识产权等部门", "在各自职责范围内，", "做好科技成果转化相关工作", .separate⟩
theorem rule_dffa907e08c8_5 (e : Record) :
    confirmed check_dffa907e08c8_5 e = true ↔ e.sameCase = true ∧
      e.scope check_dffa907e08c8_5.bodies check_dffa907e08c8_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_dffa907e08c8_5 e a = true :=
  confirmed_iff check_dffa907e08c8_5 e
example : tests check_dffa907e08c8_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第六条（节选）　建设、文化、旅游、公安、园林、民族宗教等行政管理部门，在各自的职责范围内，做好历史文化名城、名镇和历史文化保护区的有关保护工作。
按分工核对各方职责与具体任务
-/
def check_2890a8c09f0c_6 : Rule :=
  ⟨"建设、文化、旅游、公安、园林、民族宗教等行政管理部门", "，在各自的职责范围内，", "做好历史文化名城、名镇和历史文化保护区的有关保护工作", .separate⟩
theorem rule_2890a8c09f0c_6 (e : Record) :
    confirmed check_2890a8c09f0c_6 e = true ↔ e.sameCase = true ∧
      e.scope check_2890a8c09f0c_6.bodies check_2890a8c09f0c_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_2890a8c09f0c_6 e a = true :=
  confirmed_iff check_2890a8c09f0c_6 e
example : tests check_2890a8c09f0c_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第五条（节选）　发展改革（能源）、工业和信息化、公安、自然资源、住房城乡建设、交通运输、水利、农业农村、商务、市场监督管理等有关部门，按照各自职责做好机动车和非道路移动机械排气污染防治相关工作。
按分工核对各方职责与具体任务
-/
def check_8efdf5b0b9d4_5 : Rule :=
  ⟨"发展改革（能源）、工业和信息化、公安、自然资源、住房城乡建设、交通运输、水利、农业农村、商务、市场监督管理等有关部门", "，按照各自职责", "做好机动车和非道路移动机械排气污染防治相关工作", .separate⟩
theorem rule_8efdf5b0b9d4_5 (e : Record) :
    confirmed check_8efdf5b0b9d4_5 e = true ↔ e.sameCase = true ∧
      e.scope check_8efdf5b0b9d4_5.bodies check_8efdf5b0b9d4_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_8efdf5b0b9d4_5 e a = true :=
  confirmed_iff check_8efdf5b0b9d4_5 e
example : tests check_8efdf5b0b9d4_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第五条（节选）　相关县级以上发展改革、工业和信息化、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、文化和旅游、林业等相关部门按照职责分工，做好洪泽湖保护有关工作。
按分工核对各方职责与具体任务
-/
def check_5e510dac9013_5 : Rule :=
  ⟨"相关县级以上发展改革、工业和信息化、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、文化和旅游、林业等相关部门", "按照职责分工，", "做好洪泽湖保护有关工作", .separate⟩
theorem rule_5e510dac9013_5 (e : Record) :
    confirmed check_5e510dac9013_5 e = true ↔ e.sameCase = true ∧
      e.scope check_5e510dac9013_5.bodies check_5e510dac9013_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_5e510dac9013_5 e a = true :=
  confirmed_iff check_5e510dac9013_5 e
example : tests check_5e510dac9013_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
