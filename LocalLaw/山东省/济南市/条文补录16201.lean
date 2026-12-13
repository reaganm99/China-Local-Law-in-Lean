import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第六条（节选）　综合行政执法部门负责查处因养犬破坏市容环境卫生等违法行为。
分句明示机构与承办事项
-/
def check_d8558067ceb3_6 : Rule :=
  ⟨"综合行政执法部门", "负责查处因养犬破坏市容环境卫生等违法行为", .responsible⟩
theorem rule_d8558067ceb3_6 (e : Evidence) :
    review check_d8558067ceb3_6 e = finding check_d8558067ceb3_6.role true ↔ e.sameCase = true ∧
    e.identity check_d8558067ceb3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d8558067ceb3_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d8558067ceb3_6.office check_d8558067ceb3_6.remit = .yes :=
  seen_iff check_d8558067ceb3_6 e
example : tests check_d8558067ceb3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
