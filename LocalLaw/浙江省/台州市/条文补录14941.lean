import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第四条（节选）　台州市人民政府和临海市人民政府负责城墙保护工作，加强城墙安全管理，建立健全城墙安全管理工作的协调机制和应急联动机制，将城墙保护纳入国民经济和社会发展规划、国土空间总体规划、历史文化名城保护规划、防洪规划，城墙保护经费列入财政预算。
明示公共机构与工作事项核对
-/
def check_898bf84f1a66_4 : Rule :=
  ⟨"台州市人民政府和临海市人民政府", "负责城墙保护工作，加强城墙安全管理，建立健全城墙安全管理工作的协调机制和应急联动机制，将城墙保护纳入国民经济和社会发展规划、国土空间总体规划、历史文化名城保护规划、防洪规划，城墙保护经费列入财政预算", .responsible⟩
theorem rule_898bf84f1a66_4 (e : Evidence) :
    review check_898bf84f1a66_4 e = finding check_898bf84f1a66_4.role true ↔ e.sameCase = true ∧
    e.identity check_898bf84f1a66_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898bf84f1a66_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898bf84f1a66_4.office check_898bf84f1a66_4.remit = .yes :=
  seen_iff check_898bf84f1a66_4 e
example : tests check_898bf84f1a66_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
