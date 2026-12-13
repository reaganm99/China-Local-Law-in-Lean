import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第二十条（节选）　利用古山寨开展参观游览、影视拍摄等活动，组织单位应当制定并落实安全保护措施，接受文化和旅游等相关部门监管，保障公众安全和古山寨安全。
核对同一事项的多项行动记录
-/
def check_16098b8f2cf0_20 : Rule :=
  ⟨"利用古山寨开展参观游览、影视拍摄等活动，组织单位应当", ["制定并落实安全保护措施", "接受文化和旅游等相关部门监管", "保障公众安全和古山寨安全"]⟩
theorem rule_16098b8f2cf0_20 (e : Evidence) :
    (review check_16098b8f2cf0_20 e = .supported ↔
      check_16098b8f2cf0_20.actions ≠ [] ∧ e.scope check_16098b8f2cf0_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_16098b8f2cf0_20.actions, e.action s = .yes) ∧
    (review check_16098b8f2cf0_20 e = .gap ↔
      check_16098b8f2cf0_20.actions ≠ [] ∧ e.scope check_16098b8f2cf0_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_16098b8f2cf0_20.actions, e.action s = .no) :=
  outcomes check_16098b8f2cf0_20 e
example : tests check_16098b8f2cf0_20 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
