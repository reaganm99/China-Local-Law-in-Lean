import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第四十六条（节选）　市、县（区）人民政府及其有关部门根据大气污染物排放单位的能耗水平、污染物排放水平和清洁生产水平等，对影响大气环境质量程度较大的大气污染物排放单位进行区别管控，组织指导制定并落实错峰生产措施，降低对大气环境质量的影响。
明示公共机构与工作事项核对
-/
def check_dec71b6852e1_46 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "根据大气污染物排放单位的能耗水平、污染物排放水平和清洁生产水平等，对影响大气环境质量程度较大的大气污染物排放单位进行区别管控，组织指导制定并落实错峰生产措施，降低对大气环境质量的影响", .responsible⟩
theorem rule_dec71b6852e1_46 (e : Evidence) :
    review check_dec71b6852e1_46 e = finding check_dec71b6852e1_46.role true ↔ e.sameCase = true ∧
    e.identity check_dec71b6852e1_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dec71b6852e1_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dec71b6852e1_46.office check_dec71b6852e1_46.remit = .yes :=
  seen_iff check_dec71b6852e1_46 e
example : tests check_dec71b6852e1_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
