import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第三条（节选）　工商行政管理、对外经济贸易合作、税务、专利等有关部门按照各自的职责做好技术市场的管理工作。
按分工核对各方职责与具体任务
-/
def check_7edd109c8392_3 : Rule :=
  ⟨"工商行政管理、对外经济贸易合作、税务、专利等有关部门", "按照各自的职责", "做好技术市场的管理工作", .separate⟩
theorem rule_7edd109c8392_3 (e : Record) :
    confirmed check_7edd109c8392_3 e = true ↔ e.sameCase = true ∧
      e.scope check_7edd109c8392_3.bodies check_7edd109c8392_3.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_7edd109c8392_3 e a = true :=
  confirmed_iff check_7edd109c8392_3 e
example : tests check_7edd109c8392_3 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第四条（节选）　人力资源社会保障部门及其他有关部门在各自的职责范围内，分别负责有关的民办教育工作。
按分工核对各方职责与具体任务
-/
def check_91b213a26f54_4 : Rule :=
  ⟨"人力资源社会保障部门及其他有关部门", "在各自的职责范围内，", "分别负责有关的民办教育工作", .separate⟩
theorem rule_91b213a26f54_4 (e : Record) :
    confirmed check_91b213a26f54_4 e = true ↔ e.sameCase = true ∧
      e.scope check_91b213a26f54_4.bodies check_91b213a26f54_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_91b213a26f54_4 e a = true :=
  confirmed_iff check_91b213a26f54_4 e
example : tests check_91b213a26f54_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第四条（节选）　发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、林业和草原等部门，根据各自职责做好河道管理相关工作。
按分工核对各方职责与具体任务
-/
def check_5f86fcfe0080_4 : Rule :=
  ⟨"发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、林业和草原等部门", "，根据各自职责", "做好河道管理相关工作", .separate⟩
theorem rule_5f86fcfe0080_4 (e : Record) :
    confirmed check_5f86fcfe0080_4 e = true ↔ e.sameCase = true ∧
      e.scope check_5f86fcfe0080_4.bodies check_5f86fcfe0080_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_5f86fcfe0080_4 e a = true :=
  confirmed_iff check_5f86fcfe0080_4 e
example : tests check_5f86fcfe0080_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
