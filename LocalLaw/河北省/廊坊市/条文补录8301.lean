import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第一条（节选）　为了加快国土绿化，改善和保护生态环境，美化人居环境，建设美丽廊坊，根据《中华人民共和国森林法》《城市绿化条例》《河北省绿化条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ed712c418b8c_1 : Rule :=
  ⟨"加快国土绿化，改善和保护生态环境，美化人居环境，建设美丽廊坊", ["中华人民共和国森林法", "城市绿化条例", "河北省绿化条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_ed712c418b8c_1 (e : Point → Fact) :
    review check_ed712c418b8c_1 e = .consistent ↔
    e (.aim check_ed712c418b8c_1.purpose) = .yes ∧ e (.localFacts check_ed712c418b8c_1.locality) = .yes ∧
    (∀ s ∈ check_ed712c418b8c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ed712c418b8c_1.general, e (.general s) = .yes) :=
  consistent_iff check_ed712c418b8c_1 e
example : tests check_ed712c418b8c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
