import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第六条（节选）　市、县（市、区）文化和旅游主管部门负责本行政区域内的红色文化遗存保护管理工作的总体协调和列入革命文物的红色文化遗存保护管理工作。
机构身份与职责记录
-/
def check_1ba834c66766_6 : Rule :=
  ⟨"市、县（市、区）文化和旅游主管部门", "本行政区域内的红色文化遗存保护管理工作的总体协调和列入革命文物的红色文化遗存保护管理工作", .responsible⟩
theorem rule_1ba834c66766_6 (e : Evidence) :
    review check_1ba834c66766_6 e = finding check_1ba834c66766_6.role true ↔ e.sameCase = true ∧
    e.identity check_1ba834c66766_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1ba834c66766_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1ba834c66766_6.office check_1ba834c66766_6.remit = .yes :=
  seen_iff check_1ba834c66766_6 e
example : tests check_1ba834c66766_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
