import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第六条（节选）　发展改革、自然资源、水利、城市管理行政执法、公安、财政、生态环境、交通运输、市场监管、林草等部门按照各自职责和本条例要求，负责海绵城市建设管理相关工作。
分句明示机构与承办事项
-/
def check_cf90b48eede3_6 : Rule :=
  ⟨"发展改革、自然资源、水利、城市管理行政执法、公安、财政、生态环境、交通运输、市场监管、林草等部门", "按照各自职责和本条例要求，负责海绵城市建设管理相关工作", .responsible⟩
theorem rule_cf90b48eede3_6 (e : Evidence) :
    review check_cf90b48eede3_6 e = finding check_cf90b48eede3_6.role true ↔ e.sameCase = true ∧
    e.identity check_cf90b48eede3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cf90b48eede3_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cf90b48eede3_6.office check_cf90b48eede3_6.remit = .yes :=
  seen_iff check_cf90b48eede3_6 e
example : tests check_cf90b48eede3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
