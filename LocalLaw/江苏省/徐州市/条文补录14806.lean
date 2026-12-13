import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第七条（节选）　市、县（市）、区人民政府应当将拖拉机、联合收割机、粮食烘干机等农业机械相关保险纳入农业政策性保险范围。
机构身份与应办事项记录
-/
def check_98023ace6ed6_7 : Rule :=
  ⟨"市、县（市）、区人民政府", "将拖拉机、联合收割机、粮食烘干机等农业机械相关保险纳入农业政策性保险范围", .duty⟩
theorem rule_98023ace6ed6_7 (e : Evidence) :
    review check_98023ace6ed6_7 e = finding check_98023ace6ed6_7.role true ↔ e.sameCase = true ∧
    e.identity check_98023ace6ed6_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_98023ace6ed6_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_98023ace6ed6_7.office check_98023ace6ed6_7.remit = .yes :=
  seen_iff check_98023ace6ed6_7 e
example : tests check_98023ace6ed6_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
