import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第一条（节选）　为了加强苏家垄遗址保护，厚植荆楚文化底蕴，丰富长江文明内涵，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、法规，结合荆门市实际，制定本条例。
制定目的与混合依据核对
-/
def check_4fc121543f21_1 : Rule :=
  ⟨"加强苏家垄遗址保护，厚植荆楚文化底蕴，丰富长江文明内涵", ["中华人民共和国文物保护法", "中华人民共和国文物保护法实施条例"], some "等法律、法规", "结合荆门市实际"⟩
theorem rule_4fc121543f21_1 (e : Point → Fact) :
    review check_4fc121543f21_1 e = .consistent ↔
    e (.aim check_4fc121543f21_1.purpose) = .yes ∧ e (.localFacts check_4fc121543f21_1.locality) = .yes ∧
    (∀ s ∈ check_4fc121543f21_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4fc121543f21_1.general, e (.general s) = .yes) :=
  consistent_iff check_4fc121543f21_1 e
example : tests check_4fc121543f21_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
