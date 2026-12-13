import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第六十六条（节选）　市、区县人民政府可以在未划分物业服务区域的老旧住宅小区探索实施区域整合，在业主自愿前提下，选择专业物业服务企业进驻，根据实际情况采取相应物业管理模式，开展分项委托服务，并给予政策扶持和资金补助。
机构身份与可选事项记录
-/
def check_f8d46ccd85fa_66 : Rule :=
  ⟨"市、区县人民政府", "在未划分物业服务区域的老旧住宅小区探索实施区域整合，在业主自愿前提下，选择专业物业服务企业进驻，根据实际情况采取相应物业管理模式，开展分项委托服务，并给予政策扶持和资金补助", .permission⟩
theorem rule_f8d46ccd85fa_66 (e : Evidence) :
    review check_f8d46ccd85fa_66 e = finding check_f8d46ccd85fa_66.role true ↔ e.sameCase = true ∧
    e.identity check_f8d46ccd85fa_66.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f8d46ccd85fa_66.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f8d46ccd85fa_66.office check_f8d46ccd85fa_66.remit = .yes :=
  seen_iff check_f8d46ccd85fa_66 e
example : tests check_f8d46ccd85fa_66 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
