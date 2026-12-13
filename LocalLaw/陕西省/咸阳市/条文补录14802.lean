import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第二十八条（节选）　县（市、区）、镇人民政府、街道办事处应当规定遛犬的区域和时间，并设立标识，向社会公布。
机构身份与应办事项记录
-/
def check_8c3326efec32_28 : Rule :=
  ⟨"县（市、区）、镇人民政府、街道办事处", "规定遛犬的区域和时间，并设立标识，向社会公布", .duty⟩
theorem rule_8c3326efec32_28 (e : Evidence) :
    review check_8c3326efec32_28 e = finding check_8c3326efec32_28.role true ↔ e.sameCase = true ∧
    e.identity check_8c3326efec32_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c3326efec32_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c3326efec32_28.office check_8c3326efec32_28.remit = .yes :=
  seen_iff check_8c3326efec32_28 e
example : tests check_8c3326efec32_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
