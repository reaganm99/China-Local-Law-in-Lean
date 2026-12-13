import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第三条（节选）　城乡社区治理工作应当坚持党委领导、党政统筹、民主协商、社会协同、公众参与、法治保障、科技支撑，强化系统治理、依法治理、综合治理、源头治理，构建共建共治共享的城乡社区治理格局。
核对同一事项的多项行动记录
-/
def check_0adaa575d7d1_3 : Rule :=
  ⟨"城乡社区治理工作应当", ["坚持党委领导、党政统筹、民主协商、社会协同、公众参与、法治保障、科技支撑", "强化系统治理、依法治理、综合治理、源头治理", "构建共建共治共享的城乡社区治理格局"]⟩
theorem rule_0adaa575d7d1_3 (e : Evidence) :
    (review check_0adaa575d7d1_3 e = .supported ↔
      check_0adaa575d7d1_3.actions ≠ [] ∧ e.scope check_0adaa575d7d1_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0adaa575d7d1_3.actions, e.action s = .yes) ∧
    (review check_0adaa575d7d1_3 e = .gap ↔
      check_0adaa575d7d1_3.actions ≠ [] ∧ e.scope check_0adaa575d7d1_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0adaa575d7d1_3.actions, e.action s = .no) :=
  outcomes check_0adaa575d7d1_3 e
example : tests check_0adaa575d7d1_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第五条（节选）　城市绿化应当坚持以人为本、生态优先、科学规划、建管并重、全民参与、共建共享的原则，注重绿地功能、生态效应和景观要求。
核对同一事项的多项行动记录
-/
def check_49d37d16ddd2_5 : Rule :=
  ⟨"城市绿化应当", ["坚持以人为本、生态优先、科学规划、建管并重、全民参与、共建共享的原则", "注重绿地功能、生态效应和景观要求"]⟩
theorem rule_49d37d16ddd2_5 (e : Evidence) :
    (review check_49d37d16ddd2_5 e = .supported ↔
      check_49d37d16ddd2_5.actions ≠ [] ∧ e.scope check_49d37d16ddd2_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_49d37d16ddd2_5.actions, e.action s = .yes) ∧
    (review check_49d37d16ddd2_5 e = .gap ↔
      check_49d37d16ddd2_5.actions ≠ [] ∧ e.scope check_49d37d16ddd2_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_49d37d16ddd2_5.actions, e.action s = .no) :=
  outcomes check_49d37d16ddd2_5 e
example : tests check_49d37d16ddd2_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第六条（节选）　城市绿化应当注重提高科技与艺术水平，推广应用新材料、新技术、新成果，鼓励和推进海绵型城市绿地建设，鼓励和推行立体绿化。
核对同一事项的多项行动记录
-/
def check_49d37d16ddd2_6 : Rule :=
  ⟨"城市绿化应当", ["注重提高科技与艺术水平", "推广应用新材料、新技术、新成果", "鼓励和推进海绵型城市绿地建设", "鼓励和推行立体绿化"]⟩
theorem rule_49d37d16ddd2_6 (e : Evidence) :
    (review check_49d37d16ddd2_6 e = .supported ↔
      check_49d37d16ddd2_6.actions ≠ [] ∧ e.scope check_49d37d16ddd2_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_49d37d16ddd2_6.actions, e.action s = .yes) ∧
    (review check_49d37d16ddd2_6 e = .gap ↔
      check_49d37d16ddd2_6.actions ≠ [] ∧ e.scope check_49d37d16ddd2_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_49d37d16ddd2_6.actions, e.action s = .no) :=
  outcomes check_49d37d16ddd2_6 e
example : tests check_49d37d16ddd2_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第四条（节选）　太极拳保护和发展应当坚持中国共产党的领导，遵循政府主导、社会参与、保护为主、合理利用、开放包容、守正创新的原则。
核对同一事项的多项行动记录
-/
def check_39c6edf11b33_4 : Rule :=
  ⟨"太极拳保护和发展应当", ["坚持中国共产党的领导", "遵循政府主导、社会参与、保护为主、合理利用、开放包容、守正创新的原则"]⟩
theorem rule_39c6edf11b33_4 (e : Evidence) :
    (review check_39c6edf11b33_4 e = .supported ↔
      check_39c6edf11b33_4.actions ≠ [] ∧ e.scope check_39c6edf11b33_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_39c6edf11b33_4.actions, e.action s = .yes) ∧
    (review check_39c6edf11b33_4 e = .gap ↔
      check_39c6edf11b33_4.actions ≠ [] ∧ e.scope check_39c6edf11b33_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_39c6edf11b33_4.actions, e.action s = .no) :=
  outcomes check_39c6edf11b33_4 e
example : tests check_39c6edf11b33_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
