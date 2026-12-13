import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第七条（节选）　未成年人保护工作机构、居民委员会、村民委员会、学校应当做好对父母或者其他监护人因外出务工等原因而留守的未成年人的保护工作，为留守未成年人的学习、生活、心理提供指导和帮助，开展对留守未成年人的学习督促、生活关爱和心理疏导等活动。
机构身份与应办事项记录
-/
def check_af323d6bc0c2_7 : Rule :=
  ⟨"未成年人保护工作机构、居民委员会、村民委员会、学校", "做好对父母或者其他监护人因外出务工等原因而留守的未成年人的保护工作，为留守未成年人的学习、生活、心理提供指导和帮助，开展对留守未成年人的学习督促、生活关爱和心理疏导等活动", .duty⟩
theorem rule_af323d6bc0c2_7 (e : Evidence) :
    review check_af323d6bc0c2_7 e = finding check_af323d6bc0c2_7.role true ↔ e.sameCase = true ∧
    e.identity check_af323d6bc0c2_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_af323d6bc0c2_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_af323d6bc0c2_7.office check_af323d6bc0c2_7.remit = .yes :=
  seen_iff check_af323d6bc0c2_7 e
example : tests check_af323d6bc0c2_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
