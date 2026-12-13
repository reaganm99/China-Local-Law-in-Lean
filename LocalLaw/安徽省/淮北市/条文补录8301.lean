import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第一条（节选）　为了制定和实施城乡规划，协调城乡空间布局，改善人居环境，促进城乡经济社会和生态环境全面协调可持续发展，根据《中华人民共和国城乡规划法》和有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_8f1c9dab5d9a_1 : Rule :=
  ⟨"制定和实施城乡规划，协调城乡空间布局，改善人居环境，促进城乡经济社会和生态环境全面协调可持续发展", ["中华人民共和国城乡规划法"], some "和有关法律、行政法规", "结合本市实际"⟩
theorem rule_8f1c9dab5d9a_1 (e : Point → Fact) :
    review check_8f1c9dab5d9a_1 e = .consistent ↔
    e (.aim check_8f1c9dab5d9a_1.purpose) = .yes ∧ e (.localFacts check_8f1c9dab5d9a_1.locality) = .yes ∧
    (∀ s ∈ check_8f1c9dab5d9a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8f1c9dab5d9a_1.general, e (.general s) = .yes) :=
  consistent_iff check_8f1c9dab5d9a_1 e
example : tests check_8f1c9dab5d9a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
