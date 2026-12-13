import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第四十二条（节选）　市人民政府可以根据实际情况制定本条例的实施意见。
机构身份与可选事项记录
-/
def check_c33ddbb2cd12_42 : Rule :=
  ⟨"市人民政府", "根据实际情况制定本条例的实施意见", .permission⟩
theorem rule_c33ddbb2cd12_42 (e : Evidence) :
    review check_c33ddbb2cd12_42 e = finding check_c33ddbb2cd12_42.role true ↔ e.sameCase = true ∧
    e.identity check_c33ddbb2cd12_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c33ddbb2cd12_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c33ddbb2cd12_42.office check_c33ddbb2cd12_42.remit = .yes :=
  seen_iff check_c33ddbb2cd12_42 e
example : tests check_c33ddbb2cd12_42 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
