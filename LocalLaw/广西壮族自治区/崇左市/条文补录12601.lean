import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第六条（节选）　教育、公安、司法行政、人力资源社会保障、卫生健康、共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会等有关单位，应当在各自职责范围内做好农村留守儿童关爱保护工作。
按分工核对各方职责与具体任务
-/
def check_7e40c4a6a930_6 : Rule :=
  ⟨"教育、公安、司法行政、人力资源社会保障、卫生健康、共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会等有关单位", "，应当在各自职责范围内", "做好农村留守儿童关爱保护工作", .separate⟩
theorem rule_7e40c4a6a930_6 (e : Record) :
    confirmed check_7e40c4a6a930_6 e = true ↔ e.sameCase = true ∧
      e.scope check_7e40c4a6a930_6.bodies check_7e40c4a6a930_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_7e40c4a6a930_6 e a = true :=
  confirmed_iff check_7e40c4a6a930_6 e
example : tests check_7e40c4a6a930_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第五条（节选）　市、县级的文化、文物、发展改革、公安、财政、国土资源、环境保护、住房和城乡建设、交通运输、水利、农业、林业、旅游发展、规划、工商等部门在各自职责范围内负责左江花山岩画文化景观的保护工作。
按分工核对各方职责与具体任务
-/
def check_99fabc6ed951_5 : Rule :=
  ⟨"市、县级的文化、文物、发展改革、公安、财政、国土资源、环境保护、住房和城乡建设、交通运输、水利、农业、林业、旅游发展、规划、工商等部门", "在各自职责范围内", "负责左江花山岩画文化景观的保护工作", .separate⟩
theorem rule_99fabc6ed951_5 (e : Record) :
    confirmed check_99fabc6ed951_5 e = true ↔ e.sameCase = true ∧
      e.scope check_99fabc6ed951_5.bodies check_99fabc6ed951_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_99fabc6ed951_5 e a = true :=
  confirmed_iff check_99fabc6ed951_5 e
example : tests check_99fabc6ed951_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第五条（节选）　发展改革、公安、人力资源社会保障、自然资源、生态环境、住房城乡建设、水利、农业农村、卫生健康、应急管理、市场监督管理、林业、消防救援等有关部门和单位按照各自职责，共同做好旅游民宿的监督管理和服务工作。
按分工核对职责与协同记录
-/
def check_9d97705d184e_5 : Rule :=
  ⟨"发展改革、公安、人力资源社会保障、自然资源、生态环境、住房城乡建设、水利、农业农村、卫生健康、应急管理、市场监督管理、林业、消防救援等有关部门和单位", "按照各自职责，", "共同做好旅游民宿的监督管理和服务工作", .coordinated⟩
theorem rule_9d97705d184e_5 (e : Record) :
    confirmed check_9d97705d184e_5 e = true ↔ e.sameCase = true ∧
      e.scope check_9d97705d184e_5.bodies check_9d97705d184e_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_9d97705d184e_5 e a = true :=
  confirmed_iff check_9d97705d184e_5 e
example : tests check_9d97705d184e_5 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
