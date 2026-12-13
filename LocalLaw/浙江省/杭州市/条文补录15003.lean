import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第十六条（节选）　各机关应当加强公务用车运行成本管理。
机构身份与应办事项记录
-/
def check_12d462e179fe_16 : Rule :=
  ⟨"各机关", "加强公务用车运行成本管理", .duty⟩
theorem rule_12d462e179fe_16 (e : Evidence) :
    review check_12d462e179fe_16 e = finding check_12d462e179fe_16.role true ↔ e.sameCase = true ∧
    e.identity check_12d462e179fe_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_12d462e179fe_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_12d462e179fe_16.office check_12d462e179fe_16.remit = .yes :=
  seen_iff check_12d462e179fe_16 e
example : tests check_12d462e179fe_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第二十六条（节选）　市市容环卫主管部门应当会同有关部门根据有利于减量化、资源化、无害化和便于识别、便于分类投放的原则，以及本市生活垃圾的特性、处理方式，制定生活垃圾分类指南，定期修订并公布。
机构身份与应办事项记录
-/
def check_29d522835563_26 : Rule :=
  ⟨"市市容环卫主管部门", "会同有关部门根据有利于减量化、资源化、无害化和便于识别、便于分类投放的原则，以及本市生活垃圾的特性、处理方式，制定生活垃圾分类指南，定期修订并公布", .duty⟩
theorem rule_29d522835563_26 (e : Evidence) :
    review check_29d522835563_26 e = finding check_29d522835563_26.role true ↔ e.sameCase = true ∧
    e.identity check_29d522835563_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_29d522835563_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_29d522835563_26.office check_29d522835563_26.remit = .yes :=
  seen_iff check_29d522835563_26 e
example : tests check_29d522835563_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
