import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第二十九条（节选）　确需移植、砍伐、重修剪的，应当进行专项论证，征求公众意见。
核对同一事项的多项行动记录
-/
def check_28538618fb8a_29 : Rule :=
  ⟨"确需移植、砍伐、重修剪的，应当", ["进行专项论证", "征求公众意见"]⟩
theorem rule_28538618fb8a_29 (e : Evidence) :
    (review check_28538618fb8a_29 e = .supported ↔
      check_28538618fb8a_29.actions ≠ [] ∧ e.scope check_28538618fb8a_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_28538618fb8a_29.actions, e.action s = .yes) ∧
    (review check_28538618fb8a_29 e = .gap ↔
      check_28538618fb8a_29.actions ≠ [] ∧ e.scope check_28538618fb8a_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_28538618fb8a_29.actions, e.action s = .no) :=
  outcomes check_28538618fb8a_29 e
example : tests check_28538618fb8a_29 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第三条（节选）　居家养老服务工作应当坚持党的领导，坚持以人民为中心的发展思想，坚持政府主导、部门负责、社会参与、家庭尽责，坚持统筹发展、保障基本、市场运作、普惠多样。
核对同一事项的多项行动记录
-/
def check_6bc60f43a4a2_3 : Rule :=
  ⟨"居家养老服务工作应当", ["坚持党的领导", "坚持以人民为中心的发展思想", "坚持政府主导、部门负责、社会参与、家庭尽责", "坚持统筹发展、保障基本、市场运作、普惠多样"]⟩
theorem rule_6bc60f43a4a2_3 (e : Evidence) :
    (review check_6bc60f43a4a2_3 e = .supported ↔
      check_6bc60f43a4a2_3.actions ≠ [] ∧ e.scope check_6bc60f43a4a2_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6bc60f43a4a2_3.actions, e.action s = .yes) ∧
    (review check_6bc60f43a4a2_3 e = .gap ↔
      check_6bc60f43a4a2_3.actions ≠ [] ∧ e.scope check_6bc60f43a4a2_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6bc60f43a4a2_3.actions, e.action s = .no) :=
  outcomes check_6bc60f43a4a2_3 e
example : tests check_6bc60f43a4a2_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
