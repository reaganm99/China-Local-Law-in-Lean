import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第三十八条（节选）　湿地利用应当坚持与湿地生态系统的承载能力和环境容量相适应的原则，采取措施减轻对湿地生态功能的不利影响。
核对同一事项的多项行动记录
-/
def check_39f63e2f1184_38 : Rule :=
  ⟨"湿地利用应当", ["坚持与湿地生态系统的承载能力和环境容量相适应的原则", "采取措施减轻对湿地生态功能的不利影响"]⟩
theorem rule_39f63e2f1184_38 (e : Evidence) :
    (review check_39f63e2f1184_38 e = .supported ↔
      check_39f63e2f1184_38.actions ≠ [] ∧ e.scope check_39f63e2f1184_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_39f63e2f1184_38.actions, e.action s = .yes) ∧
    (review check_39f63e2f1184_38 e = .gap ↔
      check_39f63e2f1184_38.actions ≠ [] ∧ e.scope check_39f63e2f1184_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_39f63e2f1184_38.actions, e.action s = .no) :=
  outcomes check_39f63e2f1184_38 e
example : tests check_39f63e2f1184_38 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
