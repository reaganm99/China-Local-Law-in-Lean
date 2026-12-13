import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第一条（节选）　为了加强红色文化资源保护利用，传承红色基因、赓续红色血脉、继承红色传统、弘扬革命精神，培育和践行社会主义核心价值观，铸牢中华民族共同体意识，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《西藏自治区文物保护条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_baf2b0814e43_1 : Rule :=
  ⟨"加强红色文化资源保护利用，传承红色基因、赓续红色血脉、继承红色传统、弘扬革命精神，培育和践行社会主义核心价值观，铸牢中华民族共同体意识", ["中华人民共和国文物保护法", "中华人民共和国英雄烈士保护法", "西藏自治区文物保护条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_baf2b0814e43_1 (e : Point → Fact) :
    review check_baf2b0814e43_1 e = .consistent ↔
    e (.aim check_baf2b0814e43_1.purpose) = .yes ∧ e (.localFacts check_baf2b0814e43_1.locality) = .yes ∧
    (∀ s ∈ check_baf2b0814e43_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_baf2b0814e43_1.general, e (.general s) = .yes) :=
  consistent_iff check_baf2b0814e43_1 e
example : tests check_baf2b0814e43_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
