import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第十八条（节选）　市、县（市）人民政府自然资源主管部门负责核查本区域内历史遗留和政策性关闭的停产、闭坑及废弃矿山情况，并依据核查结果，以县（市）区为单元制定废弃矿山地质环境治理恢复实施方案，“一矿一策”建立台账，明确责任主体、治理任务、资金来源和治理时限。
机构身份与职责记录
-/
def check_cab53316512f_18 : Rule :=
  ⟨"市、县（市）人民政府自然资源主管部门", "核查本区域内历史遗留和政策性关闭的停产、闭坑及废弃矿山情况，并依据核查结果，以县（市）区为单元制定废弃矿山地质环境治理恢复实施方案，“一矿一策”建立台账，明确责任主体、治理任务、资金来源和治理时限", .responsible⟩
theorem rule_cab53316512f_18 (e : Evidence) :
    review check_cab53316512f_18 e = finding check_cab53316512f_18.role true ↔ e.sameCase = true ∧
    e.identity check_cab53316512f_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cab53316512f_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cab53316512f_18.office check_cab53316512f_18.remit = .yes :=
  seen_iff check_cab53316512f_18 e
example : tests check_cab53316512f_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
