import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第十五条（节选）　市、区人民政府及其有关部门应当通过规划引领、政策支持、经营主体培育等方式，按照“一主多元”现代化产业发展目标，推进数字经济和实体经济深度融合，构建数字经济发展新格局，促进实体经济高质量发展。
机构身份与应办事项记录
-/
def check_5c48229f8231_15 : Rule :=
  ⟨"市、区人民政府及其有关部门", "通过规划引领、政策支持、经营主体培育等方式，按照“一主多元”现代化产业发展目标，推进数字经济和实体经济深度融合，构建数字经济发展新格局，促进实体经济高质量发展", .duty⟩
theorem rule_5c48229f8231_15 (e : Evidence) :
    review check_5c48229f8231_15 e = finding check_5c48229f8231_15.role true ↔ e.sameCase = true ∧
    e.identity check_5c48229f8231_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c48229f8231_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c48229f8231_15.office check_5c48229f8231_15.remit = .yes :=
  seen_iff check_5c48229f8231_15 e
example : tests check_5c48229f8231_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
