import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第四十条（节选）　支持医疗卫生机构依法设立养老机构、建设养老服务设施，为老年人提供集中居住、生活照料、康复护理、医疗保健等医养结合服务，并按照规定享受养老机构相关优惠政策。
分句明示机构与承办事项
-/
def check_76b65bc62918_40 : Rule :=
  ⟨"支持医疗卫生机构", "依法设立养老机构、建设养老服务设施，为老年人提供集中居住、生活照料、康复护理、医疗保健等医养结合服务，并按照规定享受养老机构相关优惠政策", .responsible⟩
theorem rule_76b65bc62918_40 (e : Evidence) :
    review check_76b65bc62918_40 e = finding check_76b65bc62918_40.role true ↔ e.sameCase = true ∧
    e.identity check_76b65bc62918_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_76b65bc62918_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_76b65bc62918_40.office check_76b65bc62918_40.remit = .yes :=
  seen_iff check_76b65bc62918_40 e
example : tests check_76b65bc62918_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
