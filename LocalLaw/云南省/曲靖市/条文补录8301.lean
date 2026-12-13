import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文节选
第一条（节选）　为了加强万峰湖生态环境保护，筑牢珠江上游生态屏障，合理开发利用资源，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》、《中华人民共和国渔业法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_4495c8815c41_1 : Rule :=
  ⟨"加强万峰湖生态环境保护，筑牢珠江上游生态屏障，合理开发利用资源，推进生态文明建设，促进经济社会高质量发展", ["中华人民共和国环境保护法", "中华人民共和国水污染防治法", "中华人民共和国渔业法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_4495c8815c41_1 (e : Point → Fact) :
    review check_4495c8815c41_1 e = .consistent ↔
    e (.aim check_4495c8815c41_1.purpose) = .yes ∧ e (.localFacts check_4495c8815c41_1.locality) = .yes ∧
    (∀ s ∈ check_4495c8815c41_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4495c8815c41_1.general, e (.general s) = .yes) :=
  consistent_iff check_4495c8815c41_1 e
example : tests check_4495c8815c41_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，治理不文明行为，提升公民文明素质和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d9f392250866_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，治理不文明行为，提升公民文明素质和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_d9f392250866_1 (e : Point → Fact) :
    review check_d9f392250866_1 e = .consistent ↔
    e (.aim check_d9f392250866_1.purpose) = .yes ∧ e (.localFacts check_d9f392250866_1.locality) = .yes ∧
    (∀ s ∈ check_d9f392250866_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d9f392250866_1.general, e (.general s) = .yes) :=
  consistent_iff check_d9f392250866_1 e
example : tests check_d9f392250866_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第一条（节选）　为了加强红色资源的保护利用，弘扬红色文化，传承红色基因，赓续红色血脉，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》、《中华人民共和国英雄烈士保护法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_aa0101900a5b_1 : Rule :=
  ⟨"加强红色资源的保护利用，弘扬红色文化，传承红色基因，赓续红色血脉，培育和践行社会主义核心价值观", ["中华人民共和国文物保护法", "中华人民共和国英雄烈士保护法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_aa0101900a5b_1 (e : Point → Fact) :
    review check_aa0101900a5b_1 e = .consistent ↔
    e (.aim check_aa0101900a5b_1.purpose) = .yes ∧ e (.localFacts check_aa0101900a5b_1.locality) = .yes ∧
    (∀ s ∈ check_aa0101900a5b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_aa0101900a5b_1.general, e (.general s) = .yes) :=
  consistent_iff check_aa0101900a5b_1 e
example : tests check_aa0101900a5b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
