import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第八十三条（节选）　市人民代表大会及其常务委员会可以根据区域协调发展的需要，与其他设区的市建立区域协同立法工作机制，就共同协调解决的问题协同制定地方性法规，在本行政区域或者有关区域内实施。
机构身份与可选事项记录
-/
def check_ff8c0b74d175_83 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "根据区域协调发展的需要，与其他设区的市建立区域协同立法工作机制，就共同协调解决的问题协同制定地方性法规，在本行政区域或者有关区域内实施", .permission⟩
theorem rule_ff8c0b74d175_83 (e : Evidence) :
    review check_ff8c0b74d175_83 e = finding check_ff8c0b74d175_83.role true ↔ e.sameCase = true ∧
    e.identity check_ff8c0b74d175_83.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff8c0b74d175_83.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff8c0b74d175_83.office check_ff8c0b74d175_83.remit = .yes :=
  seen_iff check_ff8c0b74d175_83 e
example : tests check_ff8c0b74d175_83 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
