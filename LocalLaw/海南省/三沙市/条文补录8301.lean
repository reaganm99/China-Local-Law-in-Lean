import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第一条（节选）　为保护和改善海洋环境，防治海洋污染损害，维护海洋生态平衡，强化海洋资源可持续利用，促进可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国海洋环境保护法》等有关法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_461eca087b79_1 : Rule :=
  ⟨"保护和改善海洋环境，防治海洋污染损害，维护海洋生态平衡，强化海洋资源可持续利用，促进可持续发展", ["中华人民共和国环境保护法", "中华人民共和国海洋环境保护法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_461eca087b79_1 (e : Point → Fact) :
    review check_461eca087b79_1 e = .consistent ↔
    e (.aim check_461eca087b79_1.purpose) = .yes ∧ e (.localFacts check_461eca087b79_1.locality) = .yes ∧
    (∀ s ∈ check_461eca087b79_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_461eca087b79_1.general, e (.general s) = .yes) :=
  consistent_iff check_461eca087b79_1 e
example : tests check_461eca087b79_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
