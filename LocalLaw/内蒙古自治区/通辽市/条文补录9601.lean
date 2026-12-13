import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文节选
第七条（节选）　广播、电视、报刊、网络等新闻媒体应当采取多种形式，开展热线工作以及相关法律法规的宣传普及，引导公众合理合法反映诉求。
核对同一事项的多项行动记录
-/
def check_fab52d7cb7af_7 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体应当", ["采取多种形式", "开展热线工作以及相关法律法规的宣传普及", "引导公众合理合法反映诉求"]⟩
theorem rule_fab52d7cb7af_7 (e : Evidence) :
    (review check_fab52d7cb7af_7 e = .supported ↔
      check_fab52d7cb7af_7.actions ≠ [] ∧ e.scope check_fab52d7cb7af_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fab52d7cb7af_7.actions, e.action s = .yes) ∧
    (review check_fab52d7cb7af_7 e = .gap ↔
      check_fab52d7cb7af_7.actions ≠ [] ∧ e.scope check_fab52d7cb7af_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fab52d7cb7af_7.actions, e.action s = .no) :=
  outcomes check_fab52d7cb7af_7 e
example : tests check_fab52d7cb7af_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
