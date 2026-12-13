import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第十二条（节选）　街道办事处、郊区工作办公室、镇人民政府负责犬只登记工作，协助相关部门做好养犬管理工作，引导、督促养犬人依法文明养犬。
机构身份与职责记录
-/
def check_16ad97ea7912_12 : Rule :=
  ⟨"街道办事处、郊区工作办公室、镇人民政府", "犬只登记工作，协助相关部门做好养犬管理工作，引导、督促养犬人依法文明养犬", .responsible⟩
theorem rule_16ad97ea7912_12 (e : Evidence) :
    review check_16ad97ea7912_12 e = finding check_16ad97ea7912_12.role true ↔ e.sameCase = true ∧
    e.identity check_16ad97ea7912_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16ad97ea7912_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16ad97ea7912_12.office check_16ad97ea7912_12.remit = .yes :=
  seen_iff check_16ad97ea7912_12 e
example : tests check_16ad97ea7912_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
