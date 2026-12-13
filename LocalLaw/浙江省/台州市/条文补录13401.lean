import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第十条（节选）　市、县（市）住房和城乡建设、自然资源和规划主管部门应当根据城市体检指标体系，开展城市体检工作，查找城市建设存在的问题和短板，研究制定对策建议，作为城市更新的重要依据。
机构身份与应办事项记录
-/
def check_4464008d9449_10 : Rule :=
  ⟨"市、县（市）住房和城乡建设、自然资源和规划主管部门", "根据城市体检指标体系，开展城市体检工作，查找城市建设存在的问题和短板，研究制定对策建议，作为城市更新的重要依据", .duty⟩
theorem rule_4464008d9449_10 (e : Evidence) :
    review check_4464008d9449_10 e = finding check_4464008d9449_10.role true ↔ e.sameCase = true ∧
    e.identity check_4464008d9449_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4464008d9449_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4464008d9449_10.office check_4464008d9449_10.remit = .yes :=
  seen_iff check_4464008d9449_10 e
example : tests check_4464008d9449_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
