import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文节选
第十条（节选）　自然资源和规划部门供应城市建设用地时，应当明确海绵城市建设内容和指标要求，并纳入建设项目选址意见书、建设用地规划许可证、建设工程规划许可证。
核对同一事项的多项行动记录
-/
def check_20a3838f59d5_10 : Rule :=
  ⟨"自然资源和规划部门供应城市建设用地时，应当", ["明确海绵城市建设内容和指标要求", "并纳入建设项目选址意见书、建设用地规划许可证、建设工程规划许可证"]⟩
theorem rule_20a3838f59d5_10 (e : Evidence) :
    (review check_20a3838f59d5_10 e = .supported ↔
      check_20a3838f59d5_10.actions ≠ [] ∧ e.scope check_20a3838f59d5_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_20a3838f59d5_10.actions, e.action s = .yes) ∧
    (review check_20a3838f59d5_10 e = .gap ↔
      check_20a3838f59d5_10.actions ≠ [] ∧ e.scope check_20a3838f59d5_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_20a3838f59d5_10.actions, e.action s = .no) :=
  outcomes check_20a3838f59d5_10 e
example : tests check_20a3838f59d5_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
