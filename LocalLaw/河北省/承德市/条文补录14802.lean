import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第十二条（节选）　业主大会、业主委员会作出的决定违反法律、法规的,物业所在地的街道办事处、乡镇人民政府应当责令限期改正或者撤销其决定,并通告全体业主。
机构身份与应办事项记录
-/
def check_cde8c0d8a177_12 : Rule :=
  ⟨"业主大会、业主委员会作出的决定违反法律、法规的,物业所在地的街道办事处、乡镇人民政府", "责令限期改正或者撤销其决定,并通告全体业主", .duty⟩
theorem rule_cde8c0d8a177_12 (e : Evidence) :
    review check_cde8c0d8a177_12 e = finding check_cde8c0d8a177_12.role true ↔ e.sameCase = true ∧
    e.identity check_cde8c0d8a177_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cde8c0d8a177_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cde8c0d8a177_12.office check_cde8c0d8a177_12.remit = .yes :=
  seen_iff check_cde8c0d8a177_12 e
example : tests check_cde8c0d8a177_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
