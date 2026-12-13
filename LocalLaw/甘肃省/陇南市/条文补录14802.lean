import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第十四条（节选）　村（居）民委员会、村（居）小组、业主委员会等城乡社区自治组织和物业服务等单位应当开展宣传教育，制定文明养犬公约，引导督促养犬人规范养犬行为。
机构身份与应办事项记录
-/
def check_e400bf82e349_14 : Rule :=
  ⟨"村（居）民委员会、村（居）小组、业主委员会等城乡社区自治组织和物业服务等单位", "开展宣传教育，制定文明养犬公约，引导督促养犬人规范养犬行为", .duty⟩
theorem rule_e400bf82e349_14 (e : Evidence) :
    review check_e400bf82e349_14 e = finding check_e400bf82e349_14.role true ↔ e.sameCase = true ∧
    e.identity check_e400bf82e349_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e400bf82e349_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e400bf82e349_14.office check_e400bf82e349_14.remit = .yes :=
  seen_iff check_e400bf82e349_14 e
example : tests check_e400bf82e349_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
