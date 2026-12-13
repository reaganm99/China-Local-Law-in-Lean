import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第十八条（节选）　设立中医养生保健机构应当符合国家有关规定。
机构身份与应办事项记录
-/
def check_76a53ed93c63_18 : Rule :=
  ⟨"设立中医养生保健机构", "符合国家有关规定", .duty⟩
theorem rule_76a53ed93c63_18 (e : Evidence) :
    review check_76a53ed93c63_18 e = finding check_76a53ed93c63_18.role true ↔ e.sameCase = true ∧
    e.identity check_76a53ed93c63_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_76a53ed93c63_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_76a53ed93c63_18.office check_76a53ed93c63_18.remit = .yes :=
  seen_iff check_76a53ed93c63_18 e
example : tests check_76a53ed93c63_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第三十一条（节选）　接到报告的人民政府应当及时核实情况，组织或者责令有关部门、单位采取措施，限期整改。
机构身份与应办事项记录
-/
def check_c603a37ff111_31 : Rule :=
  ⟨"接到报告的人民政府", "及时核实情况，组织或者责令有关部门、单位采取措施，限期整改", .duty⟩
theorem rule_c603a37ff111_31 (e : Evidence) :
    review check_c603a37ff111_31 e = finding check_c603a37ff111_31.role true ↔ e.sameCase = true ∧
    e.identity check_c603a37ff111_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c603a37ff111_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c603a37ff111_31.office check_c603a37ff111_31.remit = .yes :=
  seen_iff check_c603a37ff111_31 e
example : tests check_c603a37ff111_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
