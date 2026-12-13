import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第十一条（节选）　代表大会会议举行的三十日前，常务委员会应当公布开会的日期和建议议程，并通知代表。
核对同一事项的多项行动记录
-/
def check_7984eee300de_11 : Rule :=
  ⟨"代表大会会议举行的三十日前，常务委员会应当", ["公布开会的日期和建议议程", "并通知代表"]⟩
theorem rule_7984eee300de_11 (e : Evidence) :
    (review check_7984eee300de_11 e = .supported ↔
      check_7984eee300de_11.actions ≠ [] ∧ e.scope check_7984eee300de_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7984eee300de_11.actions, e.action s = .yes) ∧
    (review check_7984eee300de_11 e = .gap ↔
      check_7984eee300de_11.actions ≠ [] ∧ e.scope check_7984eee300de_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7984eee300de_11.actions, e.action s = .no) :=
  outcomes check_7984eee300de_11 e
example : tests check_7984eee300de_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
