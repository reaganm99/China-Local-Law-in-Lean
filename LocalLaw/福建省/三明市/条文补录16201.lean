import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第五条（节选）　财政、卫生健康、市场监督管理等其他有关部门按照各自职责做好养犬管理相关工作。
分句明示机构与承办事项
-/
def check_09e3fa417a65_5 : Rule :=
  ⟨"财政、卫生健康、市场监督管理等其他有关部门", "按照各自职责做好养犬管理相关工作", .responsible⟩
theorem rule_09e3fa417a65_5 (e : Evidence) :
    review check_09e3fa417a65_5 e = finding check_09e3fa417a65_5.role true ↔ e.sameCase = true ∧
    e.identity check_09e3fa417a65_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_09e3fa417a65_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_09e3fa417a65_5.office check_09e3fa417a65_5.remit = .yes :=
  seen_iff check_09e3fa417a65_5 e
example : tests check_09e3fa417a65_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
