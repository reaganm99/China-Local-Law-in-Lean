import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第一条（节选）　为了倡导和践行社会主义核心价值观，规范、引导和促进文明行为，提升公民文明素质和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f27d0c44ca15_1 : Rule :=
  ⟨"倡导和践行社会主义核心价值观，规范、引导和促进文明行为，提升公民文明素质和社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f27d0c44ca15_1 (e : Point → Fact) :
    review check_f27d0c44ca15_1 e = .consistent ↔
    e (.aim check_f27d0c44ca15_1.purpose) = .yes ∧ e (.localFacts check_f27d0c44ca15_1.locality) = .yes ∧
    (∀ s ∈ check_f27d0c44ca15_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f27d0c44ca15_1.general, e (.general s) = .yes) :=
  consistent_iff check_f27d0c44ca15_1 e
example : tests check_f27d0c44ca15_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第一条（节选）　为了维护残疾人的合法权益，促进残疾人事业发展，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》、《江苏省残疾人保障条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_7040f54ed273_1 : Rule :=
  ⟨"维护残疾人的合法权益，促进残疾人事业发展，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法", "江苏省残疾人保障条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_7040f54ed273_1 (e : Point → Fact) :
    review check_7040f54ed273_1 e = .consistent ↔
    e (.aim check_7040f54ed273_1.purpose) = .yes ∧ e (.localFacts check_7040f54ed273_1.locality) = .yes ∧
    (∀ s ∈ check_7040f54ed273_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7040f54ed273_1.general, e (.general s) = .yes) :=
  consistent_iff check_7040f54ed273_1 e
example : tests check_7040f54ed273_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
