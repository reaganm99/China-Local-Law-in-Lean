import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第十四条（节选）　城市设计应当注重建筑风格、色彩格调、地区风情等要素的整体性，突出城市特色。
核对同一事项的多项行动记录
-/
def check_afed4ad3c930_14 : Rule :=
  ⟨"城市设计应当", ["注重建筑风格、色彩格调、地区风情等要素的整体性", "突出城市特色"]⟩
theorem rule_afed4ad3c930_14 (e : Evidence) :
    (review check_afed4ad3c930_14 e = .supported ↔
      check_afed4ad3c930_14.actions ≠ [] ∧ e.scope check_afed4ad3c930_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_afed4ad3c930_14.actions, e.action s = .yes) ∧
    (review check_afed4ad3c930_14 e = .gap ↔
      check_afed4ad3c930_14.actions ≠ [] ∧ e.scope check_afed4ad3c930_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_afed4ad3c930_14.actions, e.action s = .no) :=
  outcomes check_afed4ad3c930_14 e
example : tests check_afed4ad3c930_14 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第三十九条（节选）　城乡规划应当注重岸线、滩涂、湿地、海岛等滨海生态风貌的保护，保持滨海生态自然风貌特色。
核对同一事项的多项行动记录
-/
def check_afed4ad3c930_39 : Rule :=
  ⟨"城乡规划应当", ["注重岸线、滩涂、湿地、海岛等滨海生态风貌的保护", "保持滨海生态自然风貌特色"]⟩
theorem rule_afed4ad3c930_39 (e : Evidence) :
    (review check_afed4ad3c930_39 e = .supported ↔
      check_afed4ad3c930_39.actions ≠ [] ∧ e.scope check_afed4ad3c930_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_afed4ad3c930_39.actions, e.action s = .yes) ∧
    (review check_afed4ad3c930_39 e = .gap ↔
      check_afed4ad3c930_39.actions ≠ [] ∧ e.scope check_afed4ad3c930_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_afed4ad3c930_39.actions, e.action s = .no) :=
  outcomes check_afed4ad3c930_39 e
example : tests check_afed4ad3c930_39 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
