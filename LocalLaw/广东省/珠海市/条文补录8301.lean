import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升市民文明素养和城市文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a7368e6db50d_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升市民文明素养和城市文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a7368e6db50d_1 (e : Point → Fact) :
    review check_a7368e6db50d_1 e = .consistent ↔
    e (.aim check_a7368e6db50d_1.purpose) = .yes ∧ e (.localFacts check_a7368e6db50d_1.locality) = .yes ∧
    (∀ s ∈ check_a7368e6db50d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a7368e6db50d_1.general, e (.general s) = .yes) :=
  consistent_iff check_a7368e6db50d_1 e
example : tests check_a7368e6db50d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第一条（节选）　为加强档案管理工作，有效地保护和利用档案，促进经济建设、文化建设和社会文明进步，根据《中华人民共和国档案法》、《广东省档案条例》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_fe9a5c343e04_1 : Rule :=
  ⟨"加强档案管理工作，有效地保护和利用档案，促进经济建设、文化建设和社会文明进步", ["中华人民共和国档案法", "广东省档案条例"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_fe9a5c343e04_1 (e : Point → Fact) :
    review check_fe9a5c343e04_1 e = .consistent ↔
    e (.aim check_fe9a5c343e04_1.purpose) = .yes ∧ e (.localFacts check_fe9a5c343e04_1.locality) = .yes ∧
    (∀ s ∈ check_fe9a5c343e04_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fe9a5c343e04_1.general, e (.general s) = .yes) :=
  consistent_iff check_fe9a5c343e04_1 e
example : tests check_fe9a5c343e04_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
