import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第一条（节选）　为了加强红色文化资源的保护利用，弘扬红色文化、传承红色基因，培育和践行社会主义核心价值观，铸牢中华民族共同体意识，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》和《西藏自治区文物保护条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5b6f965d9a34_1 : Rule :=
  ⟨"加强红色文化资源的保护利用，弘扬红色文化、传承红色基因，培育和践行社会主义核心价值观，铸牢中华民族共同体意识", ["中华人民共和国文物保护法", "中华人民共和国英雄烈士保护法", "西藏自治区文物保护条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_5b6f965d9a34_1 (e : Point → Fact) :
    review check_5b6f965d9a34_1 e = .consistent ↔
    e (.aim check_5b6f965d9a34_1.purpose) = .yes ∧ e (.localFacts check_5b6f965d9a34_1.locality) = .yes ∧
    (∀ s ∈ check_5b6f965d9a34_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5b6f965d9a34_1.general, e (.general s) = .yes) :=
  consistent_iff check_5b6f965d9a34_1 e
example : tests check_5b6f965d9a34_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第一条（节选）　为了加强羊卓雍错的保护，保持水域面积、保障供水功能、防治污染，改善水生态和水环境，维护湖泊健康，促进经济社会全面、协调、可持续发展，根据《中华人民共和国水法》《中华人民共和国水污染防治法》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0a781e34c219_1 : Rule :=
  ⟨"加强羊卓雍错的保护，保持水域面积、保障供水功能、防治污染，改善水生态和水环境，维护湖泊健康，促进经济社会全面、协调、可持续发展", ["中华人民共和国水法", "中华人民共和国水污染防治法"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_0a781e34c219_1 (e : Point → Fact) :
    review check_0a781e34c219_1 e = .consistent ↔
    e (.aim check_0a781e34c219_1.purpose) = .yes ∧ e (.localFacts check_0a781e34c219_1.locality) = .yes ∧
    (∀ s ∈ check_0a781e34c219_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0a781e34c219_1.general, e (.general s) = .yes) :=
  consistent_iff check_0a781e34c219_1 e
example : tests check_0a781e34c219_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
