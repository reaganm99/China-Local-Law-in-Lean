import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第二十九条（节选）　市、县（市）区人民政府应当采取措施，在财政预算内，保障农业技术推广机构的事业经费、推广经费和技术人员培训经费，并且随财政收入的增长逐年相应增加，其增长幅度不低于本级财政经常性收入的增长幅度。
机构身份与应办事项记录
-/
def check_d819d76c342a_29 : Rule :=
  ⟨"市、县（市）区人民政府", "采取措施，在财政预算内，保障农业技术推广机构的事业经费、推广经费和技术人员培训经费，并且随财政收入的增长逐年相应增加，其增长幅度不低于本级财政经常性收入的增长幅度", .duty⟩
theorem rule_d819d76c342a_29 (e : Evidence) :
    review check_d819d76c342a_29 e = finding check_d819d76c342a_29.role true ↔ e.sameCase = true ∧
    e.identity check_d819d76c342a_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d819d76c342a_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d819d76c342a_29.office check_d819d76c342a_29.remit = .yes :=
  seen_iff check_d819d76c342a_29 e
example : tests check_d819d76c342a_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
