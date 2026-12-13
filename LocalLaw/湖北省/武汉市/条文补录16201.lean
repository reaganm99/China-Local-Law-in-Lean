import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第七条（节选）　市人民政府根据国务院有关部门和省人民政府发布的科技成果目录，结合本市实际；
分句明示机构与承办事项
-/
def check_ce65f8a77d3f_7 : Rule :=
  ⟨"市人民政府", "根据国务院有关部门和省人民政府发布的科技成果目录，结合本市实际", .responsible⟩
theorem rule_ce65f8a77d3f_7 (e : Evidence) :
    review check_ce65f8a77d3f_7 e = finding check_ce65f8a77d3f_7.role true ↔ e.sameCase = true ∧
    e.identity check_ce65f8a77d3f_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce65f8a77d3f_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce65f8a77d3f_7.office check_ce65f8a77d3f_7.remit = .yes :=
  seen_iff check_ce65f8a77d3f_7 e
example : tests check_ce65f8a77d3f_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第六条（节选）　街道办事处、乡（镇）人民政府配合房屋主管部门做好本辖区的房屋安全管理工作。
分句明示机构与承办事项
-/
def check_de65460be91e_6 : Rule :=
  ⟨"街道办事处、乡（镇）人民政府", "配合房屋主管部门做好本辖区的房屋安全管理工作", .responsible⟩
theorem rule_de65460be91e_6 (e : Evidence) :
    review check_de65460be91e_6 e = finding check_de65460be91e_6.role true ↔ e.sameCase = true ∧
    e.identity check_de65460be91e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_de65460be91e_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_de65460be91e_6.office check_de65460be91e_6.remit = .yes :=
  seen_iff check_de65460be91e_6 e
example : tests check_de65460be91e_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第五条（节选）　本市控制和查处违法建设工作遵循政府领导、部门协作、属地管理、社会参与、依法高效的原则。
分句明示机构与承办事项
-/
def check_382b34c31b66_5 : Rule :=
  ⟨"本市控制和查处违法建设工作遵循政府", "领导、部门协作、属地管理、社会参与、依法高效的原则", .responsible⟩
theorem rule_382b34c31b66_5 (e : Evidence) :
    review check_382b34c31b66_5 e = finding check_382b34c31b66_5.role true ↔ e.sameCase = true ∧
    e.identity check_382b34c31b66_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_382b34c31b66_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_382b34c31b66_5.office check_382b34c31b66_5.remit = .yes :=
  seen_iff check_382b34c31b66_5 e
example : tests check_382b34c31b66_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第五条（节选）　财政、自然资源和规划、城市管理、公安、教育、市场监督管理、人力资源和社会保障、园林和林业、文化和旅游、通信管理等相关主管部门按照各自职责，协同做好献血工作。
分句明示机构与承办事项
-/
def check_6e3473c9354e_5 : Rule :=
  ⟨"财政、自然资源和规划、城市管理、公安、教育、市场监督管理、人力资源和社会保障、园林和林业、文化和旅游、通信管理等相关主管部门", "按照各自职责，协同做好献血工作", .responsible⟩
theorem rule_6e3473c9354e_5 (e : Evidence) :
    review check_6e3473c9354e_5 e = finding check_6e3473c9354e_5.role true ↔ e.sameCase = true ∧
    e.identity check_6e3473c9354e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6e3473c9354e_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6e3473c9354e_5.office check_6e3473c9354e_5.remit = .yes :=
  seen_iff check_6e3473c9354e_5 e
example : tests check_6e3473c9354e_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
