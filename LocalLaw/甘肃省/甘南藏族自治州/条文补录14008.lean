import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第一条（节选）　为了贯彻实施黄河流域生态保护和高质量发展战略，加强黄河文化保护传承弘扬，推动黄河文化创造性转化和创新性发展，促进区域协同保护，以文化赋能经济社会高质量发展，根据《中华人民共和国黄河保护法》等法律、法规，结合本州实际，制定本条例。
制定目的与混合依据核对
-/
def check_730c99375a64_1 : Rule :=
  ⟨"贯彻实施黄河流域生态保护和高质量发展战略，加强黄河文化保护传承弘扬，推动黄河文化创造性转化和创新性发展，促进区域协同保护，以文化赋能经济社会高质量发展", ["中华人民共和国黄河保护法"], some "等法律、法规", "结合本州实际"⟩
theorem rule_730c99375a64_1 (e : Point → Fact) :
    review check_730c99375a64_1 e = .consistent ↔
    e (.aim check_730c99375a64_1.purpose) = .yes ∧ e (.localFacts check_730c99375a64_1.locality) = .yes ∧
    (∀ s ∈ check_730c99375a64_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_730c99375a64_1.general, e (.general s) = .yes) :=
  consistent_iff check_730c99375a64_1 e
example : tests check_730c99375a64_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
