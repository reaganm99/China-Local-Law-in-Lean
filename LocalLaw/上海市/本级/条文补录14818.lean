import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第五十四条（节选）　未成年犯管教所、社区矫正机构应当针对未成年犯、未成年社区矫正对象的案情、刑期、心理特点和改造表现，制定个别化矫治方案，对其加强法治教育、心理健康教育、文化教育和相应的职业教育。
机构身份与应办事项记录
-/
def check_861079669184_54 : Rule :=
  ⟨"未成年犯管教所、社区矫正机构", "针对未成年犯、未成年社区矫正对象的案情、刑期、心理特点和改造表现，制定个别化矫治方案，对其加强法治教育、心理健康教育、文化教育和相应的职业教育", .duty⟩
theorem rule_861079669184_54 (e : Evidence) :
    review check_861079669184_54 e = finding check_861079669184_54.role true ↔ e.sameCase = true ∧
    e.identity check_861079669184_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_861079669184_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_861079669184_54.office check_861079669184_54.remit = .yes :=
  seen_iff check_861079669184_54 e
example : tests check_861079669184_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
