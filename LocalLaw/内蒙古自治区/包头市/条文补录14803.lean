import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第二十五条（节选）　旗县区人民政府应当在工业园区设立政务服务工作站，为工业园区企业提供法律政策咨询、要素保障、金融业务办理、企业诉求解决、帮办代办等“一站式”服务。
机构身份与应办事项记录
-/
def check_bdab6769688f_25 : Rule :=
  ⟨"旗县区人民政府", "在工业园区设立政务服务工作站，为工业园区企业提供法律政策咨询、要素保障、金融业务办理、企业诉求解决、帮办代办等“一站式”服务", .duty⟩
theorem rule_bdab6769688f_25 (e : Evidence) :
    review check_bdab6769688f_25 e = finding check_bdab6769688f_25.role true ↔ e.sameCase = true ∧
    e.identity check_bdab6769688f_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bdab6769688f_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bdab6769688f_25.office check_bdab6769688f_25.remit = .yes :=
  seen_iff check_bdab6769688f_25 e
example : tests check_bdab6769688f_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
