import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第四条（节选）　城区滨江风貌管理应当践行人民城市理念，尊重城市发展规律，优化城市形态，保护自然环境，传承历史文化，遵循保护优先、突出特色、规划引领、统筹协调、公众参与的原则。
核对同一事项的多项行动记录
-/
def check_6fdaed2cfb66_4 : Rule :=
  ⟨"城区滨江风貌管理应当", ["践行人民城市理念", "尊重城市发展规律", "优化城市形态", "保护自然环境", "传承历史文化", "遵循保护优先、突出特色、规划引领、统筹协调、公众参与的原则"]⟩
theorem rule_6fdaed2cfb66_4 (e : Evidence) :
    (review check_6fdaed2cfb66_4 e = .supported ↔
      check_6fdaed2cfb66_4.actions ≠ [] ∧ e.scope check_6fdaed2cfb66_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6fdaed2cfb66_4.actions, e.action s = .yes) ∧
    (review check_6fdaed2cfb66_4 e = .gap ↔
      check_6fdaed2cfb66_4.actions ≠ [] ∧ e.scope check_6fdaed2cfb66_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6fdaed2cfb66_4.actions, e.action s = .no) :=
  outcomes check_6fdaed2cfb66_4 e
example : tests check_6fdaed2cfb66_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
