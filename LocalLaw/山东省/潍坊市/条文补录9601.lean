import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第二十一条（节选）　本市各级政务服务中心应当设置综合窗口，健全一次性告知、首问责任、限时办结、容缺受理、告知承诺等制度。
核对同一事项的多项行动记录
-/
def check_a219ed69cdee_21 : Rule :=
  ⟨"本市各级政务服务中心应当", ["设置综合窗口", "健全一次性告知、首问责任、限时办结、容缺受理、告知承诺等制度"]⟩
theorem rule_a219ed69cdee_21 (e : Evidence) :
    (review check_a219ed69cdee_21 e = .supported ↔
      check_a219ed69cdee_21.actions ≠ [] ∧ e.scope check_a219ed69cdee_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a219ed69cdee_21.actions, e.action s = .yes) ∧
    (review check_a219ed69cdee_21 e = .gap ↔
      check_a219ed69cdee_21.actions ≠ [] ∧ e.scope check_a219ed69cdee_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a219ed69cdee_21.actions, e.action s = .no) :=
  outcomes check_a219ed69cdee_21 e
example : tests check_a219ed69cdee_21 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第三十三条（节选）　历史文化名城的传承与利用，应当坚持以用促保，推进活化利用，传承历史文化。
核对同一事项的多项行动记录
-/
def check_25ca18dd5896_33 : Rule :=
  ⟨"历史文化名城的传承与利用，应当", ["坚持以用促保", "推进活化利用", "传承历史文化"]⟩
theorem rule_25ca18dd5896_33 (e : Evidence) :
    (review check_25ca18dd5896_33 e = .supported ↔
      check_25ca18dd5896_33.actions ≠ [] ∧ e.scope check_25ca18dd5896_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_25ca18dd5896_33.actions, e.action s = .yes) ∧
    (review check_25ca18dd5896_33 e = .gap ↔
      check_25ca18dd5896_33.actions ≠ [] ∧ e.scope check_25ca18dd5896_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_25ca18dd5896_33.actions, e.action s = .no) :=
  outcomes check_25ca18dd5896_33 e
example : tests check_25ca18dd5896_33 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
