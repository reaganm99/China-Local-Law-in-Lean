import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第四十八条（节选）　股份合作企业可以依照《中华人民共和国公司法》的规定，改制为公司。
机构身份与可选事项记录
-/
def check_6cddcc966663_48 : Rule :=
  ⟨"股份合作企业", "依照《中华人民共和国公司法》的规定，改制为公司", .permission⟩
theorem rule_6cddcc966663_48 (e : Evidence) :
    review check_6cddcc966663_48 e = finding check_6cddcc966663_48.role true ↔ e.sameCase = true ∧
    e.identity check_6cddcc966663_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6cddcc966663_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6cddcc966663_48.office check_6cddcc966663_48.remit = .yes :=
  seen_iff check_6cddcc966663_48 e
example : tests check_6cddcc966663_48 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
