import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第十九条（节选）　地级以上市人民政府应当根据本地区实际情况以及生活垃圾的特性、处理方式，按照有利于减量化、资源化和便于识别、便于分类投放的原则，组织制定生活垃圾分类指导目录，并向社会公布。
机构身份与应办事项记录
-/
def check_f58a6e422c0b_19 : Rule :=
  ⟨"地级以上市人民政府", "根据本地区实际情况以及生活垃圾的特性、处理方式，按照有利于减量化、资源化和便于识别、便于分类投放的原则，组织制定生活垃圾分类指导目录，并向社会公布", .duty⟩
theorem rule_f58a6e422c0b_19 (e : Evidence) :
    review check_f58a6e422c0b_19 e = finding check_f58a6e422c0b_19.role true ↔ e.sameCase = true ∧
    e.identity check_f58a6e422c0b_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f58a6e422c0b_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f58a6e422c0b_19.office check_f58a6e422c0b_19.remit = .yes :=
  seen_iff check_f58a6e422c0b_19 e
example : tests check_f58a6e422c0b_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
