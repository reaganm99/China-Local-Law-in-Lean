import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第六条（节选）　片区应当坚持党建引领，健全党建联建工作机制，制定联建章程，明确联建任务，完善议事、决策、管理等制度，加强对片区组团发展工作的组织领导和服务保障。
核对同一事项的多项行动记录
-/
def check_09e0775738ae_6 : Rule :=
  ⟨"片区应当", ["坚持党建引领", "健全党建联建工作机制", "制定联建章程", "明确联建任务", "完善议事、决策、管理等制度", "加强对片区组团发展工作的组织领导和服务保障"]⟩
theorem rule_09e0775738ae_6 (e : Evidence) :
    (review check_09e0775738ae_6 e = .supported ↔
      check_09e0775738ae_6.actions ≠ [] ∧ e.scope check_09e0775738ae_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_09e0775738ae_6.actions, e.action s = .yes) ∧
    (review check_09e0775738ae_6 e = .gap ↔
      check_09e0775738ae_6.actions ≠ [] ∧ e.scope check_09e0775738ae_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_09e0775738ae_6.actions, e.action s = .no) :=
  outcomes check_09e0775738ae_6 e
example : tests check_09e0775738ae_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第四条（节选）　海洋塑料废弃物治理应当坚持政府主导、市场参与、产业协同、多元共治的原则，推动全域海洋塑料废弃物减量化、资源化、无害化。
核对同一事项的多项行动记录
-/
def check_938631de3541_4 : Rule :=
  ⟨"海洋塑料废弃物治理应当", ["坚持政府主导、市场参与、产业协同、多元共治的原则", "推动全域海洋塑料废弃物减量化、资源化、无害化"]⟩
theorem rule_938631de3541_4 (e : Evidence) :
    (review check_938631de3541_4 e = .supported ↔
      check_938631de3541_4.actions ≠ [] ∧ e.scope check_938631de3541_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_938631de3541_4.actions, e.action s = .yes) ∧
    (review check_938631de3541_4 e = .gap ↔
      check_938631de3541_4.actions ≠ [] ∧ e.scope check_938631de3541_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_938631de3541_4.actions, e.action s = .no) :=
  outcomes check_938631de3541_4 e
example : tests check_938631de3541_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
