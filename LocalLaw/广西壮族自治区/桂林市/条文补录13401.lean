import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文节选
第八条（节选）　市、县级人民政府及其有关部门、乡级人民政府、街道办事处负责开展依法养犬、文明养犬、狂犬病防治等宣传教育。
机构身份与职责记录
-/
def check_01e2342ef382_8 : Rule :=
  ⟨"市、县级人民政府及其有关部门、乡级人民政府、街道办事处", "开展依法养犬、文明养犬、狂犬病防治等宣传教育", .responsible⟩
theorem rule_01e2342ef382_8 (e : Evidence) :
    review check_01e2342ef382_8 e = finding check_01e2342ef382_8.role true ↔ e.sameCase = true ∧
    e.identity check_01e2342ef382_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01e2342ef382_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01e2342ef382_8.office check_01e2342ef382_8.remit = .yes :=
  seen_iff check_01e2342ef382_8 e
example : tests check_01e2342ef382_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
