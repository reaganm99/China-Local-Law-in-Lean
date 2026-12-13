import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第十六条（节选）　县级以上人民政府发展改革、工业和信息化、科技、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草、城市管理等有关部门应当按照各自职责，做好抚仙湖的保护工作。
按分工核对各方职责与具体任务
-/
def check_825220ef7a38_16 : Rule :=
  ⟨"县级以上人民政府发展改革、工业和信息化、科技、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草、城市管理等有关部门", "应当按照各自职责，", "做好抚仙湖的保护工作", .separate⟩
theorem rule_825220ef7a38_16 (e : Record) :
    confirmed check_825220ef7a38_16 e = true ↔ e.sameCase = true ∧
      e.scope check_825220ef7a38_16.bodies check_825220ef7a38_16.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_825220ef7a38_16 e a = true :=
  confirmed_iff check_825220ef7a38_16 e
example : tests check_825220ef7a38_16 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第十六条（节选）　县级以上人民政府发展改革、工业和信息化、公安、司法行政、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草、城市管理等有关部门应当按照各自职责，做好杞麓湖保护管理工作。
按分工核对各方职责与具体任务
-/
def check_3987c82b6028_16 : Rule :=
  ⟨"县级以上人民政府发展改革、工业和信息化、公安、司法行政、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草、城市管理等有关部门", "应当按照各自职责，", "做好杞麓湖保护管理工作", .separate⟩
theorem rule_3987c82b6028_16 (e : Record) :
    confirmed check_3987c82b6028_16 e = true ↔ e.sameCase = true ∧
      e.scope check_3987c82b6028_16.bodies check_3987c82b6028_16.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_3987c82b6028_16 e a = true :=
  confirmed_iff check_3987c82b6028_16 e
example : tests check_3987c82b6028_16 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第五条（节选）　县级以上人民政府发展改革、工业和信息化、公安、财政、自然资源、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、市场监管、林草等有关部门按照各自职责做好生态环境保护监督管理工作。
按分工核对各方职责与具体任务
-/
def check_7c44ac69deaa_5 : Rule :=
  ⟨"县级以上人民政府发展改革、工业和信息化、公安、财政、自然资源、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、市场监管、林草等有关部门", "按照各自职责", "做好生态环境保护监督管理工作", .separate⟩
theorem rule_7c44ac69deaa_5 (e : Record) :
    confirmed check_7c44ac69deaa_5 e = true ↔ e.sameCase = true ∧
      e.scope check_7c44ac69deaa_5.bodies check_7c44ac69deaa_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_7c44ac69deaa_5 e a = true :=
  confirmed_iff check_7c44ac69deaa_5 e
example : tests check_7c44ac69deaa_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第十六条（节选）　县级以上人民政府发展改革、工业和信息化、公安、司法行政、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草、城市管理等有关部门应当按照各自职责，做好阳宗海保护管理工作。
按分工核对各方职责与具体任务
-/
def check_a6c1c93fcfac_16 : Rule :=
  ⟨"县级以上人民政府发展改革、工业和信息化、公安、司法行政、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草、城市管理等有关部门", "应当按照各自职责，", "做好阳宗海保护管理工作", .separate⟩
theorem rule_a6c1c93fcfac_16 (e : Record) :
    confirmed check_a6c1c93fcfac_16 e = true ↔ e.sameCase = true ∧
      e.scope check_a6c1c93fcfac_16.bodies check_a6c1c93fcfac_16.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_a6c1c93fcfac_16 e a = true :=
  confirmed_iff check_a6c1c93fcfac_16 e
example : tests check_a6c1c93fcfac_16 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
