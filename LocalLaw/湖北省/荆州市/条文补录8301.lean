import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第一条（节选）　为了加强荆州古城的保护、管理和利用，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》等有关法律法规，结合荆州古城实际，制定本条例。
制定目的与混合依据核对
-/
def check_be6abbd573cf_1 : Rule :=
  ⟨"加强荆州古城的保护、管理和利用", ["中华人民共和国城乡规划法", "中华人民共和国文物保护法", "历史文化名城名镇名村保护条例"], some "等有关法律法规", "结合荆州古城实际"⟩
theorem rule_be6abbd573cf_1 (e : Point → Fact) :
    review check_be6abbd573cf_1 e = .consistent ↔
    e (.aim check_be6abbd573cf_1.purpose) = .yes ∧ e (.localFacts check_be6abbd573cf_1.locality) = .yes ∧
    (∀ s ∈ check_be6abbd573cf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_be6abbd573cf_1.general, e (.general s) = .yes) :=
  consistent_iff check_be6abbd573cf_1 e
example : tests check_be6abbd573cf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护社会公共秩序和市容环境卫生，提升城市文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_7050ce6b1e91_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护社会公共秩序和市容环境卫生，提升城市文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_7050ce6b1e91_1 (e : Point → Fact) :
    review check_7050ce6b1e91_1 e = .consistent ↔
    e (.aim check_7050ce6b1e91_1.purpose) = .yes ∧ e (.localFacts check_7050ce6b1e91_1.locality) = .yes ∧
    (∀ s ∈ check_7050ce6b1e91_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7050ce6b1e91_1.general, e (.general s) = .yes) :=
  consistent_iff check_7050ce6b1e91_1 e
example : tests check_7050ce6b1e91_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第一条（节选）　为了规范和引导文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明水平，依据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_de46115e1705_1 : Rule :=
  ⟨"规范和引导文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明水平", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_de46115e1705_1 (e : Point → Fact) :
    review check_de46115e1705_1 e = .consistent ↔
    e (.aim check_de46115e1705_1.purpose) = .yes ∧ e (.localFacts check_de46115e1705_1.locality) = .yes ∧
    (∀ s ∈ check_de46115e1705_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_de46115e1705_1.general, e (.general s) = .yes) :=
  consistent_iff check_de46115e1705_1 e
example : tests check_de46115e1705_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
