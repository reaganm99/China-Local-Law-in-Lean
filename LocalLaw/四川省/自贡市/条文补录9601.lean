import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展。
核对同一事项的多项行动记录
-/
def check_ae10cae5e257_4 : Rule :=
  ⟨"地方立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动高质量发展"]⟩
theorem rule_ae10cae5e257_4 (e : Evidence) :
    (review check_ae10cae5e257_4 e = .supported ↔
      check_ae10cae5e257_4.actions ≠ [] ∧ e.scope check_ae10cae5e257_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ae10cae5e257_4.actions, e.action s = .yes) ∧
    (review check_ae10cae5e257_4 e = .gap ↔
      check_ae10cae5e257_4.actions ≠ [] ∧ e.scope check_ae10cae5e257_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ae10cae5e257_4.actions, e.action s = .no) :=
  outcomes check_ae10cae5e257_4 e
example : tests check_ae10cae5e257_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第三条（节选）　彩灯文化保护应当弘扬社会主义核心价值观，坚持政府主导、部门负责、社会参与、保护为主、合理利用、创新发展的原则，注重其真实性、整体性和传承性。
核对同一事项的多项行动记录
-/
def check_0c4a4018ba94_3 : Rule :=
  ⟨"彩灯文化保护应当", ["弘扬社会主义核心价值观", "坚持政府主导、部门负责、社会参与、保护为主、合理利用、创新发展的原则", "注重其真实性、整体性和传承性"]⟩
theorem rule_0c4a4018ba94_3 (e : Evidence) :
    (review check_0c4a4018ba94_3 e = .supported ↔
      check_0c4a4018ba94_3.actions ≠ [] ∧ e.scope check_0c4a4018ba94_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0c4a4018ba94_3.actions, e.action s = .yes) ∧
    (review check_0c4a4018ba94_3 e = .gap ↔
      check_0c4a4018ba94_3.actions ≠ [] ∧ e.scope check_0c4a4018ba94_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0c4a4018ba94_3.actions, e.action s = .no) :=
  outcomes check_0c4a4018ba94_3 e
example : tests check_0c4a4018ba94_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
