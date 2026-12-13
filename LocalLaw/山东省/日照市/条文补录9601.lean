import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第八条（节选）　广播、电视、报刊、网络等新闻媒体应当采取多种形式，开展热线工作以及相关法律法规的宣传普及。
核对同一事项的多项行动记录
-/
def check_7cec47f9997d_8 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体应当", ["采取多种形式", "开展热线工作以及相关法律法规的宣传普及"]⟩
theorem rule_7cec47f9997d_8 (e : Evidence) :
    (review check_7cec47f9997d_8 e = .supported ↔
      check_7cec47f9997d_8.actions ≠ [] ∧ e.scope check_7cec47f9997d_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7cec47f9997d_8.actions, e.action s = .yes) ∧
    (review check_7cec47f9997d_8 e = .gap ↔
      check_7cec47f9997d_8.actions ≠ [] ∧ e.scope check_7cec47f9997d_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7cec47f9997d_8.actions, e.action s = .no) :=
  outcomes check_7cec47f9997d_8 e
example : tests check_7cec47f9997d_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
