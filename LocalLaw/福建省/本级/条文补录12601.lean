import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第二十条（节选）　工商行政管理、技术监督、行政监察、公安、审计、财政和税务等部门，应当在各自职责范围内配合价格主管部门查处价格违法行为。
按分工核对职责与配合记录
-/
def check_888be99381b8_20 : Rule :=
  ⟨"工商行政管理、技术监督、行政监察、公安、审计、财政和税务等部门", "，应当在各自职责范围内", "配合价格主管部门查处价格违法行为", .support⟩
theorem rule_888be99381b8_20 (e : Record) :
    confirmed check_888be99381b8_20 e = true ↔ e.sameCase = true ∧
      e.scope check_888be99381b8_20.bodies check_888be99381b8_20.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_888be99381b8_20 e a = true :=
  confirmed_iff check_888be99381b8_20 e
example : tests check_888be99381b8_20 =
    [true, false, false, false, false, false, false, false, true, false, true] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第五条（节选）　县级以上地方人民政府发展改革、工业和信息化、教育、科学技术、自然资源、住房和城乡建设、交通运输、农业农村、商务、文化和旅游、卫生健康、应急管理、市场监督管理、林业等主管部门和海关、邮政管理等部门在各自职责范围内负责固体废物污染环境防治的监督管理工作。
按分工核对各方职责与具体任务
-/
def check_6ab292aad60d_5 : Rule :=
  ⟨"县级以上地方人民政府发展改革、工业和信息化、教育、科学技术、自然资源、住房和城乡建设、交通运输、农业农村、商务、文化和旅游、卫生健康、应急管理、市场监督管理、林业等主管部门和海关、邮政管理等部门", "在各自职责范围内", "负责固体废物污染环境防治的监督管理工作", .separate⟩
theorem rule_6ab292aad60d_5 (e : Record) :
    confirmed check_6ab292aad60d_5 e = true ↔ e.sameCase = true ∧
      e.scope check_6ab292aad60d_5.bodies check_6ab292aad60d_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_6ab292aad60d_5 e a = true :=
  confirmed_iff check_6ab292aad60d_5 e
example : tests check_6ab292aad60d_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
