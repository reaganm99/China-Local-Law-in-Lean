import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第一条（节选）　为了加强燃气管理，保障人民群众生命、财产安全和社会公共安全，建设安全可靠的韧性城市，根据《中华人民共和国安全生产法》、《城镇燃气管理条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_bec106dd19b2_1 : Rule :=
  ⟨"加强燃气管理，保障人民群众生命、财产安全和社会公共安全，建设安全可靠的韧性城市", ["中华人民共和国安全生产法", "城镇燃气管理条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_bec106dd19b2_1 (e : Point → Fact) :
    review check_bec106dd19b2_1 e = .consistent ↔
    e (.aim check_bec106dd19b2_1.purpose) = .yes ∧ e (.localFacts check_bec106dd19b2_1.locality) = .yes ∧
    (∀ s ∈ check_bec106dd19b2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bec106dd19b2_1.general, e (.general s) = .yes) :=
  consistent_iff check_bec106dd19b2_1 e
example : tests check_bec106dd19b2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
