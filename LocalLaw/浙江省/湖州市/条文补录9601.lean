import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第三条（节选）　居家养老服务应当坚持政府主导、家庭尽责、社会参与、市场运作，保障基本、适度普惠、就近便利、数字赋能的原则。
核对同一事项的多项行动记录
-/
def check_0f1d40b64078_3 : Rule :=
  ⟨"居家养老服务应当", ["坚持政府主导、家庭尽责、社会参与、市场运作", "保障基本、适度普惠、就近便利、数字赋能的原则"]⟩
theorem rule_0f1d40b64078_3 (e : Evidence) :
    (review check_0f1d40b64078_3 e = .supported ↔
      check_0f1d40b64078_3.actions ≠ [] ∧ e.scope check_0f1d40b64078_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0f1d40b64078_3.actions, e.action s = .yes) ∧
    (review check_0f1d40b64078_3 e = .gap ↔
      check_0f1d40b64078_3.actions ≠ [] ∧ e.scope check_0f1d40b64078_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0f1d40b64078_3.actions, e.action s = .no) :=
  outcomes check_0f1d40b64078_3 e
example : tests check_0f1d40b64078_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第三条（节选）　青年入乡发展促进工作应当坚持中国共产党的领导，贯彻新发展理念，遵循政府引导、社会参与、改革创新、开放包容、环境友好的原则。
核对同一事项的多项行动记录
-/
def check_ffaaabdffade_3 : Rule :=
  ⟨"青年入乡发展促进工作应当", ["坚持中国共产党的领导", "贯彻新发展理念", "遵循政府引导、社会参与、改革创新、开放包容、环境友好的原则"]⟩
theorem rule_ffaaabdffade_3 (e : Evidence) :
    (review check_ffaaabdffade_3 e = .supported ↔
      check_ffaaabdffade_3.actions ≠ [] ∧ e.scope check_ffaaabdffade_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ffaaabdffade_3.actions, e.action s = .yes) ∧
    (review check_ffaaabdffade_3 e = .gap ↔
      check_ffaaabdffade_3.actions ≠ [] ∧ e.scope check_ffaaabdffade_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ffaaabdffade_3.actions, e.action s = .no) :=
  outcomes check_ffaaabdffade_3 e
example : tests check_ffaaabdffade_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
