import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第三条（节选）　村庄规划建设应当坚持政府统筹、规划先行、因地制宜、彰显特色、生态宜居，坚持保护和建设并重，坚持依法管理和村民自治相结合，推进美丽乡村建设。
核对同一事项的多项行动记录
-/
def check_bdb1d17e94fa_3 : Rule :=
  ⟨"村庄规划建设应当", ["坚持政府统筹、规划先行、因地制宜、彰显特色、生态宜居", "坚持保护和建设并重", "坚持依法管理和村民自治相结合", "推进美丽乡村建设"]⟩
theorem rule_bdb1d17e94fa_3 (e : Evidence) :
    (review check_bdb1d17e94fa_3 e = .supported ↔
      check_bdb1d17e94fa_3.actions ≠ [] ∧ e.scope check_bdb1d17e94fa_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bdb1d17e94fa_3.actions, e.action s = .yes) ∧
    (review check_bdb1d17e94fa_3 e = .gap ↔
      check_bdb1d17e94fa_3.actions ≠ [] ∧ e.scope check_bdb1d17e94fa_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bdb1d17e94fa_3.actions, e.action s = .no) :=
  outcomes check_bdb1d17e94fa_3 e
example : tests check_bdb1d17e94fa_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第三条（节选）　越剧保护传承发展应当坚持以社会主义核心价值观为引领，坚持政府主导、社会参与、守正创新、服务人民的原则。
核对同一事项的多项行动记录
-/
def check_da67583dbcee_3 : Rule :=
  ⟨"越剧保护传承发展应当", ["坚持以社会主义核心价值观为引领", "坚持政府主导、社会参与、守正创新、服务人民的原则"]⟩
theorem rule_da67583dbcee_3 (e : Evidence) :
    (review check_da67583dbcee_3 e = .supported ↔
      check_da67583dbcee_3.actions ≠ [] ∧ e.scope check_da67583dbcee_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_da67583dbcee_3.actions, e.action s = .yes) ∧
    (review check_da67583dbcee_3 e = .gap ↔
      check_da67583dbcee_3.actions ≠ [] ∧ e.scope check_da67583dbcee_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_da67583dbcee_3.actions, e.action s = .no) :=
  outcomes check_da67583dbcee_3 e
example : tests check_da67583dbcee_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
