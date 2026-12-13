import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第七条（节选）　市人民政府生态环境主管部门及其派出机构负责对所辖区域内三都澳海域污染和陆源污染防治工作的监督管理，定期统一发布生态水环境质量信息。
分句明示机构与承办事项
-/
def check_a22f20a4fa58_7 : Rule :=
  ⟨"市人民政府生态环境主管部门及其派出机构", "负责对所辖区域内三都澳海域污染和陆源污染防治工作的监督管理，定期统一发布生态水环境质量信息", .responsible⟩
theorem rule_a22f20a4fa58_7 (e : Evidence) :
    review check_a22f20a4fa58_7 e = finding check_a22f20a4fa58_7.role true ↔ e.sameCase = true ∧
    e.identity check_a22f20a4fa58_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a22f20a4fa58_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a22f20a4fa58_7.office check_a22f20a4fa58_7.remit = .yes :=
  seen_iff check_a22f20a4fa58_7 e
example : tests check_a22f20a4fa58_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
