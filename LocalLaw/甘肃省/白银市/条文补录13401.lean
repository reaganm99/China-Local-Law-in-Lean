import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第十三条（节选）　市场监管部门负责犬只饲养、销售、诊疗、美容等经营主体的注册登记和经营活动的监督管理工作，并对犬只交易场所内的违法交易行为进行查处。
机构身份与职责记录
-/
def check_c6cc90aee13c_13 : Rule :=
  ⟨"市场监管部门", "犬只饲养、销售、诊疗、美容等经营主体的注册登记和经营活动的监督管理工作，并对犬只交易场所内的违法交易行为进行查处", .responsible⟩
theorem rule_c6cc90aee13c_13 (e : Evidence) :
    review check_c6cc90aee13c_13 e = finding check_c6cc90aee13c_13.role true ↔ e.sameCase = true ∧
    e.identity check_c6cc90aee13c_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c6cc90aee13c_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c6cc90aee13c_13.office check_c6cc90aee13c_13.remit = .yes :=
  seen_iff check_c6cc90aee13c_13 e
example : tests check_c6cc90aee13c_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
