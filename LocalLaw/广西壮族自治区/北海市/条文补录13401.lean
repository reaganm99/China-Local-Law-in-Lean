import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第七条（节选）　市、县（区）人民政府设立或者指定的海丝史迹管理机构负责海丝史迹的日常管理工作。
机构身份与职责记录
-/
def check_cdb6d0aa831b_7 : Rule :=
  ⟨"市、县（区）人民政府设立或者指定的海丝史迹管理机构", "海丝史迹的日常管理工作", .responsible⟩
theorem rule_cdb6d0aa831b_7 (e : Evidence) :
    review check_cdb6d0aa831b_7 e = finding check_cdb6d0aa831b_7.role true ↔ e.sameCase = true ∧
    e.identity check_cdb6d0aa831b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cdb6d0aa831b_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cdb6d0aa831b_7.office check_cdb6d0aa831b_7.remit = .yes :=
  seen_iff check_cdb6d0aa831b_7 e
example : tests check_cdb6d0aa831b_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
