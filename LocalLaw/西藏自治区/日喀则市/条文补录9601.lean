import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第三条（节选）　城市管理应当坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，坚持以人民为中心，遵循依法治理、源头治理、权责一致、协调创新、公众参与的原则。
核对同一事项的多项行动记录
-/
def check_1dd3474418d0_3 : Rule :=
  ⟨"城市管理应当", ["坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线", "坚持以人民为中心", "遵循依法治理、源头治理、权责一致、协调创新、公众参与的原则"]⟩
theorem rule_1dd3474418d0_3 (e : Evidence) :
    (review check_1dd3474418d0_3 e = .supported ↔
      check_1dd3474418d0_3.actions ≠ [] ∧ e.scope check_1dd3474418d0_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1dd3474418d0_3.actions, e.action s = .yes) ∧
    (review check_1dd3474418d0_3 e = .gap ↔
      check_1dd3474418d0_3.actions ≠ [] ∧ e.scope check_1dd3474418d0_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1dd3474418d0_3.actions, e.action s = .no) :=
  outcomes check_1dd3474418d0_3 e
example : tests check_1dd3474418d0_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第三十九条（节选）　认养的犬只，应当办理认养手续，并办理养犬登记。
核对同一事项的多项行动记录
-/
def check_9595ac088bfd_39 : Rule :=
  ⟨"认养的犬只，应当", ["办理认养手续", "并办理养犬登记"]⟩
theorem rule_9595ac088bfd_39 (e : Evidence) :
    (review check_9595ac088bfd_39 e = .supported ↔
      check_9595ac088bfd_39.actions ≠ [] ∧ e.scope check_9595ac088bfd_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9595ac088bfd_39.actions, e.action s = .yes) ∧
    (review check_9595ac088bfd_39 e = .gap ↔
      check_9595ac088bfd_39.actions ≠ [] ∧ e.scope check_9595ac088bfd_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9595ac088bfd_39.actions, e.action s = .no) :=
  outcomes check_9595ac088bfd_39 e
example : tests check_9595ac088bfd_39 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
