import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第十三条（节选）　建设单位编制项目建议书、可行性研究报告、修建性详细规划，设计单位开展初步设计、项目施工图设计时，应当设置海绵城市专章，明确海绵城市建设要求。
核对同一事项的多项行动记录
-/
def check_68bf4bd9a833_13 : Rule :=
  ⟨"建设单位编制项目建议书、可行性研究报告、修建性详细规划，设计单位开展初步设计、项目施工图设计时，应当", ["设置海绵城市专章", "明确海绵城市建设要求"]⟩
theorem rule_68bf4bd9a833_13 (e : Evidence) :
    (review check_68bf4bd9a833_13 e = .supported ↔
      check_68bf4bd9a833_13.actions ≠ [] ∧ e.scope check_68bf4bd9a833_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_68bf4bd9a833_13.actions, e.action s = .yes) ∧
    (review check_68bf4bd9a833_13 e = .gap ↔
      check_68bf4bd9a833_13.actions ≠ [] ∧ e.scope check_68bf4bd9a833_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_68bf4bd9a833_13.actions, e.action s = .no) :=
  outcomes check_68bf4bd9a833_13 e
example : tests check_68bf4bd9a833_13 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
