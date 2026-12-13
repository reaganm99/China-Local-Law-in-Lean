import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第三十九条（节选）　与北京、粤港澳大湾区、西安等其他国际科技创新中心、综合性国家科学中心开展跨区域创新合作，促进各类创新要素合理流动和高效集聚。
分句明示机构与承办事项
-/
def check_84f95c50e780_39 : Rule :=
  ⟨"与北京、粤港澳大湾区、西安等其他国际科技创新中心、综合性国家科学中心", "开展跨区域创新合作，促进各类创新要素合理流动和高效集聚", .responsible⟩
theorem rule_84f95c50e780_39 (e : Evidence) :
    review check_84f95c50e780_39 e = finding check_84f95c50e780_39.role true ↔ e.sameCase = true ∧
    e.identity check_84f95c50e780_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84f95c50e780_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84f95c50e780_39.office check_84f95c50e780_39.remit = .yes :=
  seen_iff check_84f95c50e780_39 e
example : tests check_84f95c50e780_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
