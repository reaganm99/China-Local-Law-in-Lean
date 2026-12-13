import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第十三条（节选）　市、县（市、区）城市园林绿化行政主管部门负责城市绿地建设质量安全监督和竣工后的综合评价，建立城市绿地工程质量和诚信行为动态监督体系。
机构身份与职责记录
-/
def check_381d4f5ef043_13 : Rule :=
  ⟨"市、县（市、区）城市园林绿化行政主管部门", "城市绿地建设质量安全监督和竣工后的综合评价，建立城市绿地工程质量和诚信行为动态监督体系", .responsible⟩
theorem rule_381d4f5ef043_13 (e : Evidence) :
    review check_381d4f5ef043_13 e = finding check_381d4f5ef043_13.role true ↔ e.sameCase = true ∧
    e.identity check_381d4f5ef043_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_381d4f5ef043_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_381d4f5ef043_13.office check_381d4f5ef043_13.remit = .yes :=
  seen_iff check_381d4f5ef043_13 e
example : tests check_381d4f5ef043_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
