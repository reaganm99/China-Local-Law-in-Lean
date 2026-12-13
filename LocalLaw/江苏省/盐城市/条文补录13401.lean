import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第四十六条（节选）　市、县（市、区）精神文明建设工作机构可以会同有关部门设立不文明行为曝光平台，依法公开情节严重的不文明行为。
机构身份与可选事项记录
-/
def check_cee220edd7db_46 : Rule :=
  ⟨"市、县（市、区）精神文明建设工作机构", "会同有关部门设立不文明行为曝光平台，依法公开情节严重的不文明行为", .permission⟩
theorem rule_cee220edd7db_46 (e : Evidence) :
    review check_cee220edd7db_46 e = finding check_cee220edd7db_46.role true ↔ e.sameCase = true ∧
    e.identity check_cee220edd7db_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cee220edd7db_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cee220edd7db_46.office check_cee220edd7db_46.remit = .yes :=
  seen_iff check_cee220edd7db_46 e
example : tests check_cee220edd7db_46 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
