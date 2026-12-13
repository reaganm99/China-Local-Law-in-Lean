import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第十五条（节选）　企业和其他生产经营者应当采用先进的设计、技术、工艺和设备，减少木材加工过程中能源、原材料和投入品消耗，提高木材利用效率。
机构身份与应办事项记录
-/
def check_9a5819594652_15 : Rule :=
  ⟨"企业和其他生产经营者", "采用先进的设计、技术、工艺和设备，减少木材加工过程中能源、原材料和投入品消耗，提高木材利用效率", .duty⟩
theorem rule_9a5819594652_15 (e : Evidence) :
    review check_9a5819594652_15 e = finding check_9a5819594652_15.role true ↔ e.sameCase = true ∧
    e.identity check_9a5819594652_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a5819594652_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a5819594652_15.office check_9a5819594652_15.remit = .yes :=
  seen_iff check_9a5819594652_15 e
example : tests check_9a5819594652_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
