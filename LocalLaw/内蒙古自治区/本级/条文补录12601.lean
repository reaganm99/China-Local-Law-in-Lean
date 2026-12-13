import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第八条（节选）　旗县级以上人民政府发展改革、教育、工业和信息化、公安、自然资源、住房城乡建设、交通运输、文化和旅游、市场监督管理、体育、铁路监督管理、民用航空等部门，按照各自职责做好噪声污染防治监督管理相关工作。
按分工核对各方职责与具体任务
-/
def check_66d365ca3cf3_8 : Rule :=
  ⟨"旗县级以上人民政府发展改革、教育、工业和信息化、公安、自然资源、住房城乡建设、交通运输、文化和旅游、市场监督管理、体育、铁路监督管理、民用航空等部门", "，按照各自职责", "做好噪声污染防治监督管理相关工作", .separate⟩
theorem rule_66d365ca3cf3_8 (e : Record) :
    confirmed check_66d365ca3cf3_8 e = true ↔ e.sameCase = true ∧
      e.scope check_66d365ca3cf3_8.bodies check_66d365ca3cf3_8.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_66d365ca3cf3_8 e a = true :=
  confirmed_iff check_66d365ca3cf3_8 e
example : tests check_66d365ca3cf3_8 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第五条（节选）　旗县级以上人民政府发展改革、工业和信息化、公安、财政、生态环境、水行政、文化和旅游、应急管理、市场监督管理、能源、林业草原、矿山安全监管等有关部门按照各自职责做好矿产资源监督管理相关工作。
按分工核对各方职责与具体任务
-/
def check_4b2c6d067d90_5 : Rule :=
  ⟨"旗县级以上人民政府发展改革、工业和信息化、公安、财政、生态环境、水行政、文化和旅游、应急管理、市场监督管理、能源、林业草原、矿山安全监管等有关部门", "按照各自职责", "做好矿产资源监督管理相关工作", .separate⟩
theorem rule_4b2c6d067d90_5 (e : Record) :
    confirmed check_4b2c6d067d90_5 e = true ↔ e.sameCase = true ∧
      e.scope check_4b2c6d067d90_5.bodies check_4b2c6d067d90_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_4b2c6d067d90_5 e a = true :=
  confirmed_iff check_4b2c6d067d90_5 e
example : tests check_4b2c6d067d90_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第六条（节选）　旗县级以上人民政府发展改革、财政、住房城乡建设、卫生健康、自然资源、农牧、林业草原、交通运输、公安等有关部门，应当按照各自职责做好饮用水水源保护相关工作。
按分工核对各方职责与具体任务
-/
def check_c8d78feeb680_6 : Rule :=
  ⟨"旗县级以上人民政府发展改革、财政、住房城乡建设、卫生健康、自然资源、农牧、林业草原、交通运输、公安等有关部门", "，应当按照各自职责", "做好饮用水水源保护相关工作", .separate⟩
theorem rule_c8d78feeb680_6 (e : Record) :
    confirmed check_c8d78feeb680_6 e = true ↔ e.sameCase = true ∧
      e.scope check_c8d78feeb680_6.bodies check_c8d78feeb680_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_c8d78feeb680_6 e a = true :=
  confirmed_iff check_c8d78feeb680_6 e
example : tests check_c8d78feeb680_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
