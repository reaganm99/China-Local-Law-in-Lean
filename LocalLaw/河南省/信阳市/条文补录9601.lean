import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第四条（节选）　红色资源保护工作应当坚持保护为主、科学管理、及时修复、合理利用的原则，保持红色资源的历史真实性、风貌完整性和文化延续性。
核对同一事项的多项行动记录
-/
def check_9d14e8868137_4 : Rule :=
  ⟨"红色资源保护工作应当", ["坚持保护为主、科学管理、及时修复、合理利用的原则", "保持红色资源的历史真实性、风貌完整性和文化延续性"]⟩
theorem rule_9d14e8868137_4 (e : Evidence) :
    (review check_9d14e8868137_4 e = .supported ↔
      check_9d14e8868137_4.actions ≠ [] ∧ e.scope check_9d14e8868137_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9d14e8868137_4.actions, e.action s = .yes) ∧
    (review check_9d14e8868137_4 e = .gap ↔
      check_9d14e8868137_4.actions ≠ [] ∧ e.scope check_9d14e8868137_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9d14e8868137_4.actions, e.action s = .no) :=
  outcomes check_9d14e8868137_4 e
example : tests check_9d14e8868137_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
