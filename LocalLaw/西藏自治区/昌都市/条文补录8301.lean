import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第一条（节选）　为了引导和促进文明行为，提升公民文明素质和社会文明程度，培育和践行社会主义核心价值观，传承和弘扬中华传统美德，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e4ea37d0610d_1 : Rule :=
  ⟨"引导和促进文明行为，提升公民文明素质和社会文明程度，培育和践行社会主义核心价值观，传承和弘扬中华传统美德", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_e4ea37d0610d_1 (e : Point → Fact) :
    review check_e4ea37d0610d_1 e = .consistent ↔
    e (.aim check_e4ea37d0610d_1.purpose) = .yes ∧ e (.localFacts check_e4ea37d0610d_1.locality) = .yes ∧
    (∀ s ∈ check_e4ea37d0610d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e4ea37d0610d_1.general, e (.general s) = .yes) :=
  consistent_iff check_e4ea37d0610d_1 e
example : tests check_e4ea37d0610d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第一条（节选）　为了加强河道采砂管理，规范采砂行为，维护河势稳定，保障防洪、通航、涉河工程和水生态安全，根据《中华人民共和国水法》《中华人民共和国长江保护法》《中华人民共和国河道管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0bb8b763f17f_1 : Rule :=
  ⟨"加强河道采砂管理，规范采砂行为，维护河势稳定，保障防洪、通航、涉河工程和水生态安全", ["中华人民共和国水法", "中华人民共和国长江保护法", "中华人民共和国河道管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_0bb8b763f17f_1 (e : Point → Fact) :
    review check_0bb8b763f17f_1 e = .consistent ↔
    e (.aim check_0bb8b763f17f_1.purpose) = .yes ∧ e (.localFacts check_0bb8b763f17f_1.locality) = .yes ∧
    (∀ s ∈ check_0bb8b763f17f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0bb8b763f17f_1.general, e (.general s) = .yes) :=
  consistent_iff check_0bb8b763f17f_1 e
example : tests check_0bb8b763f17f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
