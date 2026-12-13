import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文节选
第八条（节选）　县（区）人民政府应当定期对露天市场设置方案实施情况进行评估，根据需要作出调整。
机构身份与应办事项记录
-/
def check_c74c73cc40bd_8 : Rule :=
  ⟨"县（区）人民政府", "定期对露天市场设置方案实施情况进行评估，根据需要作出调整", .duty⟩
theorem rule_c74c73cc40bd_8 (e : Evidence) :
    review check_c74c73cc40bd_8 e = finding check_c74c73cc40bd_8.role true ↔ e.sameCase = true ∧
    e.identity check_c74c73cc40bd_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c74c73cc40bd_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c74c73cc40bd_8.office check_c74c73cc40bd_8.remit = .yes :=
  seen_iff check_c74c73cc40bd_8 e
example : tests check_c74c73cc40bd_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
