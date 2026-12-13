import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第八条（节选）　市、县（区）人民政府应当发挥基层自治组织、志愿者在城市管理中的作用，鼓励公民、法人和其他组织参与城市管理综合执法工作。
机构身份与应办事项记录
-/
def check_8915c30b0427_8 : Rule :=
  ⟨"市、县（区）人民政府", "发挥基层自治组织、志愿者在城市管理中的作用，鼓励公民、法人和其他组织参与城市管理综合执法工作", .duty⟩
theorem rule_8915c30b0427_8 (e : Evidence) :
    review check_8915c30b0427_8 e = finding check_8915c30b0427_8.role true ↔ e.sameCase = true ∧
    e.identity check_8915c30b0427_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8915c30b0427_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8915c30b0427_8.office check_8915c30b0427_8.remit = .yes :=
  seen_iff check_8915c30b0427_8 e
example : tests check_8915c30b0427_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
