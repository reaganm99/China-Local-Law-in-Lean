import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第二十八条（节选）　市、县、乡级人民政府应当结合当地实际采取措施，对留守未成年人和困境未成年人家庭建档立卡，提供生活帮扶、创业就业支持等关爱服务，为留守未成年人和困境未成年人的父母或者其他监护人实施家庭教育创造条件。
机构身份与应办事项记录
-/
def check_bae0cf870a55_28 : Rule :=
  ⟨"市、县、乡级人民政府", "结合当地实际采取措施，对留守未成年人和困境未成年人家庭建档立卡，提供生活帮扶、创业就业支持等关爱服务，为留守未成年人和困境未成年人的父母或者其他监护人实施家庭教育创造条件", .duty⟩
theorem rule_bae0cf870a55_28 (e : Evidence) :
    review check_bae0cf870a55_28 e = finding check_bae0cf870a55_28.role true ↔ e.sameCase = true ∧
    e.identity check_bae0cf870a55_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bae0cf870a55_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bae0cf870a55_28.office check_bae0cf870a55_28.remit = .yes :=
  seen_iff check_bae0cf870a55_28 e
example : tests check_bae0cf870a55_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
