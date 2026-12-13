import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《柳州市天然水域垂钓管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
原文节选
第一条（节选）　为了规范公众合理利用天然水域开展垂钓活动，展现本市绿色生态、环境优美、休闲宜居、健康和谐的城市形象，根据《中华人民共和国渔业法》《中华人民共和国水污染防治法》《中华人民共和国渔业法实施细则》等法律法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_c07b507d3d43_1 : Rule :=
  ⟨"规范公众合理利用天然水域开展垂钓活动，展现本市绿色生态、环境优美、休闲宜居、健康和谐的城市形象", ["中华人民共和国渔业法", "中华人民共和国水污染防治法", "中华人民共和国渔业法实施细则"], some "等法律法规", "结合本市实际"⟩
theorem rule_c07b507d3d43_1 (e : Point → Fact) :
    review check_c07b507d3d43_1 e = .consistent ↔
    e (.aim check_c07b507d3d43_1.purpose) = .yes ∧ e (.localFacts check_c07b507d3d43_1.locality) = .yes ∧
    (∀ s ∈ check_c07b507d3d43_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c07b507d3d43_1.general, e (.general s) = .yes) :=
  consistent_iff check_c07b507d3d43_1 e
example : tests check_c07b507d3d43_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
