import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第三条（节选）　居民住宅区消防安全管理坚持政府领导与社会参与、部门监管与居民自治相结合，增强居民住宅区的火灾防控能力。
分句明示机构与承办事项
-/
def check_a8c97fc4fc55_3 : Rule :=
  ⟨"居民住宅区消防安全管理坚持政府", "领导与社会参与、部门监管与居民自治相结合，增强居民住宅区的火灾防控能力", .responsible⟩
theorem rule_a8c97fc4fc55_3 (e : Evidence) :
    review check_a8c97fc4fc55_3 e = finding check_a8c97fc4fc55_3.role true ↔ e.sameCase = true ∧
    e.identity check_a8c97fc4fc55_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a8c97fc4fc55_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a8c97fc4fc55_3.office check_a8c97fc4fc55_3.remit = .yes :=
  seen_iff check_a8c97fc4fc55_3 e
example : tests check_a8c97fc4fc55_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
