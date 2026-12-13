import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第一条（节选）　为了加强农村住房建设管理，规范农村住房建设行为，合理利用土地，严格保护耕地，促进乡村振兴，根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_a48e59a5e5f7_1 : Rule :=
  ⟨"加强农村住房建设管理，规范农村住房建设行为，合理利用土地，严格保护耕地，促进乡村振兴", ["中华人民共和国土地管理法", "中华人民共和国城乡规划法"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_a48e59a5e5f7_1 (e : Point → Fact) :
    review check_a48e59a5e5f7_1 e = .consistent ↔
    e (.aim check_a48e59a5e5f7_1.purpose) = .yes ∧ e (.localFacts check_a48e59a5e5f7_1.locality) = .yes ∧
    (∀ s ∈ check_a48e59a5e5f7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a48e59a5e5f7_1.general, e (.general s) = .yes) :=
  consistent_iff check_a48e59a5e5f7_1 e
example : tests check_a48e59a5e5f7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第一条（节选）　为了弘扬中华传统美德，践行社会主义核心价值观，促进文明行为，提升文明素养，提高文明程度，推进社会主义精神文明建设，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b0d5e4261d63_1 : Rule :=
  ⟨"弘扬中华传统美德，践行社会主义核心价值观，促进文明行为，提升文明素养，提高文明程度，推进社会主义精神文明建设", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_b0d5e4261d63_1 (e : Point → Fact) :
    review check_b0d5e4261d63_1 e = .consistent ↔
    e (.aim check_b0d5e4261d63_1.purpose) = .yes ∧ e (.localFacts check_b0d5e4261d63_1.locality) = .yes ∧
    (∀ s ∈ check_b0d5e4261d63_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b0d5e4261d63_1.general, e (.general s) = .yes) :=
  consistent_iff check_b0d5e4261d63_1 e
example : tests check_b0d5e4261d63_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
