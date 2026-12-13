import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第一条（节选）　为了推动芒果产业高质量发展，根据《中华人民共和国农业法》《中华人民共和国农产品质量安全法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ce0ed6dd129c_1 : Rule :=
  ⟨"推动芒果产业高质量发展", ["中华人民共和国农业法", "中华人民共和国农产品质量安全法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_ce0ed6dd129c_1 (e : Point → Fact) :
    review check_ce0ed6dd129c_1 e = .consistent ↔
    e (.aim check_ce0ed6dd129c_1.purpose) = .yes ∧ e (.localFacts check_ce0ed6dd129c_1.locality) = .yes ∧
    (∀ s ∈ check_ce0ed6dd129c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ce0ed6dd129c_1.general, e (.general s) = .yes) :=
  consistent_iff check_ce0ed6dd129c_1 e
example : tests check_ce0ed6dd129c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
