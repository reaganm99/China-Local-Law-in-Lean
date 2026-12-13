import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山西省各级人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edff742dc2
原文节选
第十六条（节选）　常务委员会有关机构应当协调安排新闻媒体做好专题询问的宣传报道工作，按照有关规定向社会公开。
机构身份与应办事项记录
-/
def check_a3aa5fcbd6a6_16 : Rule :=
  ⟨"常务委员会有关机构", "协调安排新闻媒体做好专题询问的宣传报道工作，按照有关规定向社会公开", .duty⟩
theorem rule_a3aa5fcbd6a6_16 (e : Evidence) :
    review check_a3aa5fcbd6a6_16 e = finding check_a3aa5fcbd6a6_16.role true ↔ e.sameCase = true ∧
    e.identity check_a3aa5fcbd6a6_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a3aa5fcbd6a6_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a3aa5fcbd6a6_16.office check_a3aa5fcbd6a6_16.remit = .yes :=
  seen_iff check_a3aa5fcbd6a6_16 e
example : tests check_a3aa5fcbd6a6_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
