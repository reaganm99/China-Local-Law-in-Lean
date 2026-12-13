import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第六条（节选）　公安机关、市场监督管理部门、消防救援机构会同相关行政部门根据有关法律、法规，结合自治州校外托管机构规模大小，分级分类制定校外托管机构的人身安全条件指引、食品安全条件指引和消防安全条件指引，对校外托管机构实施稳妥有效监管。
明示公共机构与工作事项核对
-/
def check_058ec2872ee9_6 : Rule :=
  ⟨"公安机关、市场监督管理部门、消防救援机构会同相关行政部门", "根据有关法律、法规，结合自治州校外托管机构规模大小，分级分类制定校外托管机构的人身安全条件指引、食品安全条件指引和消防安全条件指引，对校外托管机构实施稳妥有效监管", .responsible⟩
theorem rule_058ec2872ee9_6 (e : Evidence) :
    review check_058ec2872ee9_6 e = finding check_058ec2872ee9_6.role true ↔ e.sameCase = true ∧
    e.identity check_058ec2872ee9_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_058ec2872ee9_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_058ec2872ee9_6.office check_058ec2872ee9_6.remit = .yes :=
  seen_iff check_058ec2872ee9_6 e
example : tests check_058ec2872ee9_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
