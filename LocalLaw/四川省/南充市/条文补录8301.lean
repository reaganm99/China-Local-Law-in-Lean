import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第一条（节选）　为了加强城市景观风貌保护，巩固城市规划建设成果，彰显南充地域特色、历史文化、人文精神，根据有关法律、法规的规定，结合南充市实际，制定本条例。
制定目的与概括依据核对
-/
def check_cff42ec3936d_1 : Rule :=
  ⟨"加强城市景观风貌保护，巩固城市规划建设成果，彰显南充地域特色、历史文化、人文精神", [], some "有关法律、法规的规定", "结合南充市实际"⟩
theorem rule_cff42ec3936d_1 (e : Point → Fact) :
    review check_cff42ec3936d_1 e = .consistent ↔
    e (.aim check_cff42ec3936d_1.purpose) = .yes ∧ e (.localFacts check_cff42ec3936d_1.locality) = .yes ∧
    (∀ s ∈ check_cff42ec3936d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cff42ec3936d_1.general, e (.general s) = .yes) :=
  consistent_iff check_cff42ec3936d_1 e
example : tests check_cff42ec3936d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第一条（节选）　为了引导和促进文明行为，提升公民文明素养，提高社会文明程度，培育和践行社会主义核心价值观，根据有关法律、法规，结合南充市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8d200477b451_1 : Rule :=
  ⟨"引导和促进文明行为，提升公民文明素养，提高社会文明程度，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合南充市实际"⟩
theorem rule_8d200477b451_1 (e : Point → Fact) :
    review check_8d200477b451_1 e = .consistent ↔
    e (.aim check_8d200477b451_1.purpose) = .yes ∧ e (.localFacts check_8d200477b451_1.locality) = .yes ∧
    (∀ s ∈ check_8d200477b451_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8d200477b451_1.general, e (.general s) = .yes) :=
  consistent_iff check_8d200477b451_1 e
example : tests check_8d200477b451_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第一条（节选）　为了加强红色资源的保护利用，传承红色基因，弘扬红色文化，赓续红色血脉，培育和践行社会主义核心价值观，根据《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法》《四川省红色资源保护传承条例》等法律法规，结合南充市实际，制定本条例。
制定目的与混合依据核对
-/
def check_fc50e20508c1_1 : Rule :=
  ⟨"加强红色资源的保护利用，传承红色基因，弘扬红色文化，赓续红色血脉，培育和践行社会主义核心价值观", ["中华人民共和国英雄烈士保护法", "中华人民共和国文物保护法", "四川省红色资源保护传承条例"], some "等法律法规", "结合南充市实际"⟩
theorem rule_fc50e20508c1_1 (e : Point → Fact) :
    review check_fc50e20508c1_1 e = .consistent ↔
    e (.aim check_fc50e20508c1_1.purpose) = .yes ∧ e (.localFacts check_fc50e20508c1_1.locality) = .yes ∧
    (∀ s ∈ check_fc50e20508c1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fc50e20508c1_1.general, e (.general s) = .yes) :=
  consistent_iff check_fc50e20508c1_1 e
example : tests check_fc50e20508c1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
