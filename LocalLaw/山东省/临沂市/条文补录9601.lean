import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第三条（节选）　文明乡村工作应当坚持中国共产党的领导，坚持自治、法治、德治相结合，遵循以人为本、村民主体、民主管理、社会协同、公众参与、因地制宜的原则。
核对同一事项的多项行动记录
-/
def check_5697bfb4a235_3 : Rule :=
  ⟨"文明乡村工作应当", ["坚持中国共产党的领导", "坚持自治、法治、德治相结合", "遵循以人为本、村民主体、民主管理、社会协同、公众参与、因地制宜的原则"]⟩
theorem rule_5697bfb4a235_3 (e : Evidence) :
    (review check_5697bfb4a235_3 e = .supported ↔
      check_5697bfb4a235_3.actions ≠ [] ∧ e.scope check_5697bfb4a235_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5697bfb4a235_3.actions, e.action s = .yes) ∧
    (review check_5697bfb4a235_3 e = .gap ↔
      check_5697bfb4a235_3.actions ≠ [] ∧ e.scope check_5697bfb4a235_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5697bfb4a235_3.actions, e.action s = .no) :=
  outcomes check_5697bfb4a235_3 e
example : tests check_5697bfb4a235_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第五十一条（节选）　各级人民政府以及有关部门在文明乡村建设中，应当注重培树和褒扬精神文明建设典型，发挥其示范引领作用。
核对同一事项的多项行动记录
-/
def check_5697bfb4a235_51 : Rule :=
  ⟨"各级人民政府以及有关部门在文明乡村建设中，应当", ["注重培树和褒扬精神文明建设典型", "发挥其示范引领作用"]⟩
theorem rule_5697bfb4a235_51 (e : Evidence) :
    (review check_5697bfb4a235_51 e = .supported ↔
      check_5697bfb4a235_51.actions ≠ [] ∧ e.scope check_5697bfb4a235_51.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5697bfb4a235_51.actions, e.action s = .yes) ∧
    (review check_5697bfb4a235_51 e = .gap ↔
      check_5697bfb4a235_51.actions ≠ [] ∧ e.scope check_5697bfb4a235_51.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5697bfb4a235_51.actions, e.action s = .no) :=
  outcomes check_5697bfb4a235_51 e
example : tests check_5697bfb4a235_51 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第三条（节选）　法治乡村建设应当坚持中国共产党的领导，坚持以人民为中心，坚持法治与自治、德治相结合，遵循政府负责、村民主体、社会参与、因地制宜的原则。
核对同一事项的多项行动记录
-/
def check_a625f311ba97_3 : Rule :=
  ⟨"法治乡村建设应当", ["坚持中国共产党的领导", "坚持以人民为中心", "坚持法治与自治、德治相结合", "遵循政府负责、村民主体、社会参与、因地制宜的原则"]⟩
theorem rule_a625f311ba97_3 (e : Evidence) :
    (review check_a625f311ba97_3 e = .supported ↔
      check_a625f311ba97_3.actions ≠ [] ∧ e.scope check_a625f311ba97_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a625f311ba97_3.actions, e.action s = .yes) ∧
    (review check_a625f311ba97_3 e = .gap ↔
      check_a625f311ba97_3.actions ≠ [] ∧ e.scope check_a625f311ba97_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a625f311ba97_3.actions, e.action s = .no) :=
  outcomes check_a625f311ba97_3 e
example : tests check_a625f311ba97_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
