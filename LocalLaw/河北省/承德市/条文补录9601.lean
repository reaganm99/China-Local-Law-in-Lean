import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第四条（节选）　实施林长制、河湖长制，应当坚持生态优先、绿色发展、党政同责、分级负责、部门联动、社会参与的原则，构建责任明确、监管有力、运转高效、协调有序的林草资源、河湖管理保护体系。
核对同一事项的多项行动记录
-/
def check_b1d9a93b99b6_4 : Rule :=
  ⟨"实施林长制、河湖长制，应当", ["坚持生态优先、绿色发展、党政同责、分级负责、部门联动、社会参与的原则", "构建责任明确、监管有力、运转高效、协调有序的林草资源、河湖管理保护体系"]⟩
theorem rule_b1d9a93b99b6_4 (e : Evidence) :
    (review check_b1d9a93b99b6_4 e = .supported ↔
      check_b1d9a93b99b6_4.actions ≠ [] ∧ e.scope check_b1d9a93b99b6_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b1d9a93b99b6_4.actions, e.action s = .yes) ∧
    (review check_b1d9a93b99b6_4 e = .gap ↔
      check_b1d9a93b99b6_4.actions ≠ [] ∧ e.scope check_b1d9a93b99b6_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b1d9a93b99b6_4.actions, e.action s = .no) :=
  outcomes check_b1d9a93b99b6_4 e
example : tests check_b1d9a93b99b6_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
