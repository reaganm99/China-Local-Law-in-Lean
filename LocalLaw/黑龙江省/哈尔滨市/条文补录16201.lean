import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第六条（节选）　生态环境、商务、发展和改革、住房和城乡建设、自然资源和规划、农业农村、市场监督管理、财政、教育、公安、交通运输、卫生健康、文化广电和旅游等部门按照各自职责，做好生活垃圾分类管理相关工作。
分句明示机构与承办事项
-/
def check_c24cfc0948b1_6 : Rule :=
  ⟨"生态环境、商务、发展和改革、住房和城乡建设、自然资源和规划、农业农村、市场监督管理、财政、教育、公安、交通运输、卫生健康、文化广电和旅游等部门", "按照各自职责，做好生活垃圾分类管理相关工作", .responsible⟩
theorem rule_c24cfc0948b1_6 (e : Evidence) :
    review check_c24cfc0948b1_6 e = finding check_c24cfc0948b1_6.role true ↔ e.sameCase = true ∧
    e.identity check_c24cfc0948b1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c24cfc0948b1_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c24cfc0948b1_6.office check_c24cfc0948b1_6.remit = .yes :=
  seen_iff check_c24cfc0948b1_6 e
example : tests check_c24cfc0948b1_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
