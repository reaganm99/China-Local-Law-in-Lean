import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第五条（节选）　专家委员会应当由宣传、党史、军史、文化、文物、旅游、档案、地方志等领域专家组成。
机构身份与应办事项记录
-/
def check_fc50e20508c1_5 : Rule :=
  ⟨"专家委员会", "由宣传、党史、军史、文化、文物、旅游、档案、地方志等领域专家组成", .duty⟩
theorem rule_fc50e20508c1_5 (e : Evidence) :
    review check_fc50e20508c1_5 e = finding check_fc50e20508c1_5.role true ↔ e.sameCase = true ∧
    e.identity check_fc50e20508c1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fc50e20508c1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fc50e20508c1_5.office check_fc50e20508c1_5.remit = .yes :=
  seen_iff check_fc50e20508c1_5 e
example : tests check_fc50e20508c1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
