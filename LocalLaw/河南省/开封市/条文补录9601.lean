import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第二十条（节选）　历史文化街区和历史风貌区应当实行整体保护，保持其传统格局、历史风貌和空间尺度，保护居民生活的延续性及与其相互依存的自然景观和环境。
核对同一事项的多项行动记录
-/
def check_fdace2a45291_20 : Rule :=
  ⟨"历史文化街区和历史风貌区应当", ["实行整体保护", "保持其传统格局、历史风貌和空间尺度", "保护居民生活的延续性及与其相互依存的自然景观和环境"]⟩
theorem rule_fdace2a45291_20 (e : Evidence) :
    (review check_fdace2a45291_20 e = .supported ↔
      check_fdace2a45291_20.actions ≠ [] ∧ e.scope check_fdace2a45291_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fdace2a45291_20.actions, e.action s = .yes) ∧
    (review check_fdace2a45291_20 e = .gap ↔
      check_fdace2a45291_20.actions ≠ [] ∧ e.scope check_fdace2a45291_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fdace2a45291_20.actions, e.action s = .no) :=
  outcomes check_fdace2a45291_20 e
example : tests check_fdace2a45291_20 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第三条（节选）　文明行为促进工作应当坚持党的全面领导，遵循规范与倡导相结合、政府主导与社会共治相结合、重点治理与统筹推进相结合、教育与惩戒相结合的原则。
核对同一事项的多项行动记录
-/
def check_5f2e532f03ce_3 : Rule :=
  ⟨"文明行为促进工作应当", ["坚持党的全面领导", "遵循规范与倡导相结合、政府主导与社会共治相结合、重点治理与统筹推进相结合、教育与惩戒相结合的原则"]⟩
theorem rule_5f2e532f03ce_3 (e : Evidence) :
    (review check_5f2e532f03ce_3 e = .supported ↔
      check_5f2e532f03ce_3.actions ≠ [] ∧ e.scope check_5f2e532f03ce_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5f2e532f03ce_3.actions, e.action s = .yes) ∧
    (review check_5f2e532f03ce_3 e = .gap ↔
      check_5f2e532f03ce_3.actions ≠ [] ∧ e.scope check_5f2e532f03ce_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5f2e532f03ce_3.actions, e.action s = .no) :=
  outcomes check_5f2e532f03ce_3 e
example : tests check_5f2e532f03ce_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
