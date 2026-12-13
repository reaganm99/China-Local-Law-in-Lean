import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第六条（节选）　市、区主管部门应当开展依法养犬、文明养犬的宣传教育工作，为居民养犬提供相关咨询服务。
机构身份与应办事项记录
-/
def check_34e6d804f432_6 : Rule :=
  ⟨"市、区主管部门", "开展依法养犬、文明养犬的宣传教育工作，为居民养犬提供相关咨询服务", .duty⟩
theorem rule_34e6d804f432_6 (e : Evidence) :
    review check_34e6d804f432_6 e = finding check_34e6d804f432_6.role true ↔ e.sameCase = true ∧
    e.identity check_34e6d804f432_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34e6d804f432_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34e6d804f432_6.office check_34e6d804f432_6.remit = .yes :=
  seen_iff check_34e6d804f432_6 e
example : tests check_34e6d804f432_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
