import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第四条（节选）　市、旗县区人民政府公安机关依法协助配合本级水行政主管部门的有关执法工作。
明示公共机构与工作事项核对
-/
def check_793c0398bb33_4 : Rule :=
  ⟨"市、旗县区人民政府公安机关", "依法协助配合本级水行政主管部门的有关执法工作", .responsible⟩
theorem rule_793c0398bb33_4 (e : Evidence) :
    review check_793c0398bb33_4 e = finding check_793c0398bb33_4.role true ↔ e.sameCase = true ∧
    e.identity check_793c0398bb33_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_793c0398bb33_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_793c0398bb33_4.office check_793c0398bb33_4.remit = .yes :=
  seen_iff check_793c0398bb33_4 e
example : tests check_793c0398bb33_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第七条（节选）　市、旗县区人民政府水行政、自然资源、生态环境等主管部门根据地下水状况调查评价成果，统筹考虑经济社会发展需要、地下水资源状况、污染防治等因素，编制本级地下水保护利用和污染防治等规划，依法履行征求意见、论证评估等程序后向社会公布。
明示公共机构与工作事项核对
-/
def check_793c0398bb33_7 : Rule :=
  ⟨"市、旗县区人民政府水行政、自然资源、生态环境等主管部门", "根据地下水状况调查评价成果，统筹考虑经济社会发展需要、地下水资源状况、污染防治等因素，编制本级地下水保护利用和污染防治等规划，依法履行征求意见、论证评估等程序后向社会公布", .responsible⟩
theorem rule_793c0398bb33_7 (e : Evidence) :
    review check_793c0398bb33_7 e = finding check_793c0398bb33_7.role true ↔ e.sameCase = true ∧
    e.identity check_793c0398bb33_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_793c0398bb33_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_793c0398bb33_7.office check_793c0398bb33_7.remit = .yes :=
  seen_iff check_793c0398bb33_7 e
example : tests check_793c0398bb33_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
