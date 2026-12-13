import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第三条（节选）　城乡绿化遵循以人为本、生态优先、规划引领、城乡统筹、因地制宜、以水定林、生态效益与经济效益相结合的原则，实行适地适树适栽、乔灌花草搭配、植护并重、共建共管共享。
原则的逐项及关联记录
-/
def check_8b92641bdabe_3 : Rule :=
  ⟨"城乡绿化遵循以人为本、生态优先、规划引领、城乡统筹、因地制宜、以水定林、生态效益与经济效益相结合的原则，实行适地适树适栽、乔灌花草搭配、植护并重、共建共管共享。", ["以人为本", "生态优先", "规划引领", "城乡统筹", "因地制宜", "以水定林", "生态效益与经济效益相结合"], .link⟩
theorem rule_8b92641bdabe_3 (e : Evidence) :
    review check_8b92641bdabe_3 e = .recorded ↔ e.scope check_8b92641bdabe_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_8b92641bdabe_3.items ≠ [] ∧ (∀ x ∈ check_8b92641bdabe_3.items, e.item x = .yes) ∧
      relationFact check_8b92641bdabe_3 e = .yes :=
  recorded_iff check_8b92641bdabe_3 e
example : tests check_8b92641bdabe_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
