import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第十七条（节选）　市环境卫生主管部门应当会同市生态环境、再生资源回收利用等主管部门根据生活垃圾分类工作需要，制定生活垃圾分类投放指南，定期修订并公布。
机构身份与应办事项记录
-/
def check_06c0477e609c_17 : Rule :=
  ⟨"市环境卫生主管部门", "会同市生态环境、再生资源回收利用等主管部门根据生活垃圾分类工作需要，制定生活垃圾分类投放指南，定期修订并公布", .duty⟩
theorem rule_06c0477e609c_17 (e : Evidence) :
    review check_06c0477e609c_17 e = finding check_06c0477e609c_17.role true ↔ e.sameCase = true ∧
    e.identity check_06c0477e609c_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06c0477e609c_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06c0477e609c_17.office check_06c0477e609c_17.remit = .yes :=
  seen_iff check_06c0477e609c_17 e
example : tests check_06c0477e609c_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
