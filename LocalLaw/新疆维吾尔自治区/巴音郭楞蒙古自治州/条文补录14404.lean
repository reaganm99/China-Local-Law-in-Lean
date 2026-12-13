import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f671597057b8
原文节选
第五条（节选）　县（市）人民政府应当加大居民住宅区电动车充电场所的建设投入，支持社会力量参与建设。
机构身份与应办事项记录
-/
def check_e8c41892c174_5 : Rule :=
  ⟨"县（市）人民政府", "加大居民住宅区电动车充电场所的建设投入，支持社会力量参与建设", .duty⟩
theorem rule_e8c41892c174_5 (e : Evidence) :
    review check_e8c41892c174_5 e = finding check_e8c41892c174_5.role true ↔ e.sameCase = true ∧
    e.identity check_e8c41892c174_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8c41892c174_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8c41892c174_5.office check_e8c41892c174_5.remit = .yes :=
  seen_iff check_e8c41892c174_5 e
example : tests check_e8c41892c174_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
