import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第三条（节选）　农村公路的发展应当坚持建好、管好、护好、运营好的总目标，遵循统筹融合、因地制宜、合理布局、确保质量、安全畅通、智慧绿色、建管养运并重的原则。
核对同一事项的多项行动记录
-/
def check_0bdce701464a_3 : Rule :=
  ⟨"农村公路的发展应当", ["坚持建好、管好、护好、运营好的总目标", "遵循统筹融合、因地制宜、合理布局、确保质量、安全畅通、智慧绿色、建管养运并重的原则"]⟩
theorem rule_0bdce701464a_3 (e : Evidence) :
    (review check_0bdce701464a_3 e = .supported ↔
      check_0bdce701464a_3.actions ≠ [] ∧ e.scope check_0bdce701464a_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0bdce701464a_3.actions, e.action s = .yes) ∧
    (review check_0bdce701464a_3 e = .gap ↔
      check_0bdce701464a_3.actions ≠ [] ∧ e.scope check_0bdce701464a_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0bdce701464a_3.actions, e.action s = .no) :=
  outcomes check_0bdce701464a_3 e
example : tests check_0bdce701464a_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第二十三条（节选）　农村公路养护应当推行市场化，优先采取公开招标的方式，确定养护作业单位。
核对同一事项的多项行动记录
-/
def check_0bdce701464a_23 : Rule :=
  ⟨"农村公路养护应当", ["推行市场化", "优先采取公开招标的方式", "确定养护作业单位"]⟩
theorem rule_0bdce701464a_23 (e : Evidence) :
    (review check_0bdce701464a_23 e = .supported ↔
      check_0bdce701464a_23.actions ≠ [] ∧ e.scope check_0bdce701464a_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0bdce701464a_23.actions, e.action s = .yes) ∧
    (review check_0bdce701464a_23 e = .gap ↔
      check_0bdce701464a_23.actions ≠ [] ∧ e.scope check_0bdce701464a_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0bdce701464a_23.actions, e.action s = .no) :=
  outcomes check_0bdce701464a_23 e
example : tests check_0bdce701464a_23 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第三条（节选）　本市旅游业发展应当坚持创新、协调、绿色、开放、共享的发展理念，突出地方特色，遵循政府引导、市场主导、社会参与、行业自律相协同和经济效益、社会效益、生态效益相统一的原则。
核对同一事项的多项行动记录
-/
def check_7bd1d74e24e6_3 : Rule :=
  ⟨"本市旅游业发展应当", ["坚持创新、协调、绿色、开放、共享的发展理念", "突出地方特色", "遵循政府引导、市场主导、社会参与、行业自律相协同和经济效益、社会效益、生态效益相统一的原则"]⟩
theorem rule_7bd1d74e24e6_3 (e : Evidence) :
    (review check_7bd1d74e24e6_3 e = .supported ↔
      check_7bd1d74e24e6_3.actions ≠ [] ∧ e.scope check_7bd1d74e24e6_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7bd1d74e24e6_3.actions, e.action s = .yes) ∧
    (review check_7bd1d74e24e6_3 e = .gap ↔
      check_7bd1d74e24e6_3.actions ≠ [] ∧ e.scope check_7bd1d74e24e6_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7bd1d74e24e6_3.actions, e.action s = .no) :=
  outcomes check_7bd1d74e24e6_3 e
example : tests check_7bd1d74e24e6_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
