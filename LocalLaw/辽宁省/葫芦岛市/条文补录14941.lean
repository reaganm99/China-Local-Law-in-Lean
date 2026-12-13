import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第五条（节选）　本市生活垃圾分类坚持政府推动、属地管理、全民参与、城乡统筹、因地制宜、简便易行的原则，逐步提高生活垃圾减量化、资源化、无害化水平。
明示公共机构与工作事项核对
-/
def check_9309fe406a6e_5 : Rule :=
  ⟨"本市生活垃圾分类坚持政府", "推动、属地管理、全民参与、城乡统筹、因地制宜、简便易行的原则，逐步提高生活垃圾减量化、资源化、无害化水平", .responsible⟩
theorem rule_9309fe406a6e_5 (e : Evidence) :
    review check_9309fe406a6e_5 e = finding check_9309fe406a6e_5.role true ↔ e.sameCase = true ∧
    e.identity check_9309fe406a6e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9309fe406a6e_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9309fe406a6e_5.office check_9309fe406a6e_5.remit = .yes :=
  seen_iff check_9309fe406a6e_5 e
example : tests check_9309fe406a6e_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
