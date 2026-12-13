import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第四条（节选）　潮剧保护传承应当弘扬社会主义核心价值观，坚持政府主导、社会参与，保护、传承、传播与发展并重的原则。
核对同一事项的多项行动记录
-/
def check_9eb90714e863_4 : Rule :=
  ⟨"潮剧保护传承应当", ["弘扬社会主义核心价值观", "坚持政府主导、社会参与", "保护、传承、传播与发展并重的原则"]⟩
theorem rule_9eb90714e863_4 (e : Evidence) :
    (review check_9eb90714e863_4 e = .supported ↔
      check_9eb90714e863_4.actions ≠ [] ∧ e.scope check_9eb90714e863_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9eb90714e863_4.actions, e.action s = .yes) ∧
    (review check_9eb90714e863_4 e = .gap ↔
      check_9eb90714e863_4.actions ≠ [] ∧ e.scope check_9eb90714e863_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9eb90714e863_4.actions, e.action s = .no) :=
  outcomes check_9eb90714e863_4 e
example : tests check_9eb90714e863_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
