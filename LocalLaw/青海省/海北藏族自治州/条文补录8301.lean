import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第一条（节选）　为了加强生态环境保护与修复，提升生态系统多样性、稳定性、持续性，打造生态文明高地，筑牢国家生态安全屏障，实现人与自然和谐共生，根据《中华人民共和国环境保护法》《中华人民共和国青藏高原生态保护法》《青海省生态环境保护条例》等有关法律法规的规定，结合本州实际，制定本条例。
制定目的与混合依据核对
-/
def check_5f7d6001e15f_1 : Rule :=
  ⟨"加强生态环境保护与修复，提升生态系统多样性、稳定性、持续性，打造生态文明高地，筑牢国家生态安全屏障，实现人与自然和谐共生", ["中华人民共和国环境保护法", "中华人民共和国青藏高原生态保护法", "青海省生态环境保护条例"], some "等有关法律法规的规定", "结合本州实际"⟩
theorem rule_5f7d6001e15f_1 (e : Point → Fact) :
    review check_5f7d6001e15f_1 e = .consistent ↔
    e (.aim check_5f7d6001e15f_1.purpose) = .yes ∧ e (.localFacts check_5f7d6001e15f_1.locality) = .yes ∧
    (∀ s ∈ check_5f7d6001e15f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5f7d6001e15f_1.general, e (.general s) = .yes) :=
  consistent_iff check_5f7d6001e15f_1 e
example : tests check_5f7d6001e15f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
