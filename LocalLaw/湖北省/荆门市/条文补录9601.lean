import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第十条（节选）　各级人民政府及其有关部门和新闻媒体应当广泛宣传有关农业面源污染防治的法律、法规和科学知识，增强公众农业面源污染防治意识，引导公众依法参与农业面源污染防治工作。
核对同一事项的多项行动记录
-/
def check_ac4e1145cbad_10 : Rule :=
  ⟨"各级人民政府及其有关部门和新闻媒体应当", ["广泛宣传有关农业面源污染防治的法律、法规和科学知识", "增强公众农业面源污染防治意识", "引导公众依法参与农业面源污染防治工作"]⟩
theorem rule_ac4e1145cbad_10 (e : Evidence) :
    (review check_ac4e1145cbad_10 e = .supported ↔
      check_ac4e1145cbad_10.actions ≠ [] ∧ e.scope check_ac4e1145cbad_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ac4e1145cbad_10.actions, e.action s = .yes) ∧
    (review check_ac4e1145cbad_10 e = .gap ↔
      check_ac4e1145cbad_10.actions ≠ [] ∧ e.scope check_ac4e1145cbad_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ac4e1145cbad_10.actions, e.action s = .no) :=
  outcomes check_ac4e1145cbad_10 e
example : tests check_ac4e1145cbad_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
