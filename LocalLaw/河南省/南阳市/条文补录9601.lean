import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第三条（节选）　中小学校、幼儿园规划建设，应当坚持党的教育方针，践行社会主义核心价值观，坚持教育优先发展，坚持面向现代化、面向世界、面向未来，坚持政府主导、科学规划、合理布局、城乡统筹、重点保障、社会参与的原则，确保中小学校、幼儿园的规划和建设与经济社会发展及其人口变化趋势相适应。
核对同一事项的多项行动记录
-/
def check_190ef75e96d2_3 : Rule :=
  ⟨"中小学校、幼儿园规划建设，应当", ["坚持党的教育方针", "践行社会主义核心价值观", "坚持教育优先发展", "坚持面向现代化、面向世界、面向未来", "坚持政府主导、科学规划、合理布局、城乡统筹、重点保障、社会参与的原则", "确保中小学校、幼儿园的规划和建设与经济社会发展及其人口变化趋势相适应"]⟩
theorem rule_190ef75e96d2_3 (e : Evidence) :
    (review check_190ef75e96d2_3 e = .supported ↔
      check_190ef75e96d2_3.actions ≠ [] ∧ e.scope check_190ef75e96d2_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_190ef75e96d2_3.actions, e.action s = .yes) ∧
    (review check_190ef75e96d2_3 e = .gap ↔
      check_190ef75e96d2_3.actions ≠ [] ∧ e.scope check_190ef75e96d2_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_190ef75e96d2_3.actions, e.action s = .no) :=
  outcomes check_190ef75e96d2_3 e
example : tests check_190ef75e96d2_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第三条（节选）　生态文明建设应当坚持创新、协调、绿色、开放、共享的发展理念，坚持节约优先、保护优先、自然恢复为主的方针，坚持绿水青山就是金山银山，坚持把生态文明建设融入政治建设、经济建设、文化建设、社会建设各方面和全过程。
核对同一事项的多项行动记录
-/
def check_1626f539fee1_3 : Rule :=
  ⟨"生态文明建设应当", ["坚持创新、协调、绿色、开放、共享的发展理念", "坚持节约优先、保护优先、自然恢复为主的方针", "坚持绿水青山就是金山银山", "坚持把生态文明建设融入政治建设、经济建设、文化建设、社会建设各方面和全过程"]⟩
theorem rule_1626f539fee1_3 (e : Evidence) :
    (review check_1626f539fee1_3 e = .supported ↔
      check_1626f539fee1_3.actions ≠ [] ∧ e.scope check_1626f539fee1_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1626f539fee1_3.actions, e.action s = .yes) ∧
    (review check_1626f539fee1_3 e = .gap ↔
      check_1626f539fee1_3.actions ≠ [] ∧ e.scope check_1626f539fee1_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1626f539fee1_3.actions, e.action s = .no) :=
  outcomes check_1626f539fee1_3 e
example : tests check_1626f539fee1_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
