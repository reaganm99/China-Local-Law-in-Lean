import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第八条（节选）　市、县（市、区）文化主管部门应当综合运用图片、文字、音像、数字化等形式，建立规范的非物质文化遗产档案及相关数据库。
机构身份与应办事项记录
-/
def check_1a8d9de1585a_8 : Rule :=
  ⟨"市、县（市、区）文化主管部门", "综合运用图片、文字、音像、数字化等形式，建立规范的非物质文化遗产档案及相关数据库", .duty⟩
theorem rule_1a8d9de1585a_8 (e : Evidence) :
    review check_1a8d9de1585a_8 e = finding check_1a8d9de1585a_8.role true ↔ e.sameCase = true ∧
    e.identity check_1a8d9de1585a_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1a8d9de1585a_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1a8d9de1585a_8.office check_1a8d9de1585a_8.remit = .yes :=
  seen_iff check_1a8d9de1585a_8 e
example : tests check_1a8d9de1585a_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
