import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文节选
第三条（节选）　三江岸线保护应当践行绿水青山就是金山银山的理念，贯彻共抓大保护、不搞大开发的方针，遵循生态优先、绿色发展，科学规划、分类管控，严格保护、合理利用的原则。
核对同一事项的多项行动记录
-/
def check_c5a493458b75_3 : Rule :=
  ⟨"三江岸线保护应当", ["践行绿水青山就是金山银山的理念", "贯彻共抓大保护、不搞大开发的方针", "遵循生态优先、绿色发展", "科学规划、分类管控", "严格保护、合理利用的原则"]⟩
theorem rule_c5a493458b75_3 (e : Evidence) :
    (review check_c5a493458b75_3 e = .supported ↔
      check_c5a493458b75_3.actions ≠ [] ∧ e.scope check_c5a493458b75_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c5a493458b75_3.actions, e.action s = .yes) ∧
    (review check_c5a493458b75_3 e = .gap ↔
      check_c5a493458b75_3.actions ≠ [] ∧ e.scope check_c5a493458b75_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c5a493458b75_3.actions, e.action s = .no) :=
  outcomes check_c5a493458b75_3 e
example : tests check_c5a493458b75_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《乐山市东风堰世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79
原文节选
第三条（节选）　东风堰遗产保护应当坚持科学规划、严格保护、政府主导、社会参与、永续利用、世代传承的原则，维护东风堰遗产的真实性、完整性，持续发挥各项功能。
核对同一事项的多项行动记录
-/
def check_62cc8d957b21_3 : Rule :=
  ⟨"东风堰遗产保护应当", ["坚持科学规划、严格保护、政府主导、社会参与、永续利用、世代传承的原则", "维护东风堰遗产的真实性、完整性", "持续发挥各项功能"]⟩
theorem rule_62cc8d957b21_3 (e : Evidence) :
    (review check_62cc8d957b21_3 e = .supported ↔
      check_62cc8d957b21_3.actions ≠ [] ∧ e.scope check_62cc8d957b21_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_62cc8d957b21_3.actions, e.action s = .yes) ∧
    (review check_62cc8d957b21_3 e = .gap ↔
      check_62cc8d957b21_3.actions ≠ [] ∧ e.scope check_62cc8d957b21_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_62cc8d957b21_3.actions, e.action s = .no) :=
  outcomes check_62cc8d957b21_3 e
example : tests check_62cc8d957b21_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
