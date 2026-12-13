import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第三条（节选）　家庭教育促进工作应当坚持中国共产党的领导，实行政府主导、家庭尽责、学校指导、社会协同的工作机制。
核对同一事项的多项行动记录
-/
def check_b447e5185fd3_3 : Rule :=
  ⟨"家庭教育促进工作应当", ["坚持中国共产党的领导", "实行政府主导、家庭尽责、学校指导、社会协同的工作机制"]⟩
theorem rule_b447e5185fd3_3 (e : Evidence) :
    (review check_b447e5185fd3_3 e = .supported ↔
      check_b447e5185fd3_3.actions ≠ [] ∧ e.scope check_b447e5185fd3_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b447e5185fd3_3.actions, e.action s = .yes) ∧
    (review check_b447e5185fd3_3 e = .gap ↔
      check_b447e5185fd3_3.actions ≠ [] ∧ e.scope check_b447e5185fd3_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b447e5185fd3_3.actions, e.action s = .no) :=
  outcomes check_b447e5185fd3_3 e
example : tests check_b447e5185fd3_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第三条（节选）　极端天气应对工作应当坚持人民至上、生命至上，坚持预防为主、科学应对、防抗救相结合的原则，建立健全党委领导、政府负责、部门联动、社会协同、公众参与、科技支撑的工作机制。
核对同一事项的多项行动记录
-/
def check_9eb365395497_3 : Rule :=
  ⟨"极端天气应对工作应当", ["坚持人民至上、生命至上", "坚持预防为主、科学应对、防抗救相结合的原则", "建立健全党委领导、政府负责、部门联动、社会协同、公众参与、科技支撑的工作机制"]⟩
theorem rule_9eb365395497_3 (e : Evidence) :
    (review check_9eb365395497_3 e = .supported ↔
      check_9eb365395497_3.actions ≠ [] ∧ e.scope check_9eb365395497_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9eb365395497_3.actions, e.action s = .yes) ∧
    (review check_9eb365395497_3 e = .gap ↔
      check_9eb365395497_3.actions ≠ [] ∧ e.scope check_9eb365395497_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9eb365395497_3.actions, e.action s = .no) :=
  outcomes check_9eb365395497_3 e
example : tests check_9eb365395497_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第三十四条（节选）　农田灌溉应当使用管道输水、防渗渠道输水和采取喷灌、滴灌、渗灌等节水灌溉措施，提高用水效率。
核对同一事项的多项行动记录
-/
def check_93431f97273a_34 : Rule :=
  ⟨"农田灌溉应当", ["使用管道输水、防渗渠道输水和采取喷灌、滴灌、渗灌等节水灌溉措施", "提高用水效率"]⟩
theorem rule_93431f97273a_34 (e : Evidence) :
    (review check_93431f97273a_34 e = .supported ↔
      check_93431f97273a_34.actions ≠ [] ∧ e.scope check_93431f97273a_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_93431f97273a_34.actions, e.action s = .yes) ∧
    (review check_93431f97273a_34 e = .gap ↔
      check_93431f97273a_34.actions ≠ [] ∧ e.scope check_93431f97273a_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_93431f97273a_34.actions, e.action s = .no) :=
  outcomes check_93431f97273a_34 e
example : tests check_93431f97273a_34 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
