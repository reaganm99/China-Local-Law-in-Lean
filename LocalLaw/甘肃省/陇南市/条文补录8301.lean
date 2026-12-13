import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护公共利益和社会秩序，促进文明城市建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e400bf82e349_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护公共利益和社会秩序，促进文明城市建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_e400bf82e349_1 (e : Point → Fact) :
    review check_e400bf82e349_1 e = .consistent ↔
    e (.aim check_e400bf82e349_1.purpose) = .yes ∧ e (.localFacts check_e400bf82e349_1.locality) = .yes ∧
    (∀ s ∈ check_e400bf82e349_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e400bf82e349_1.general, e (.general s) = .yes) :=
  consistent_iff check_e400bf82e349_1 e
example : tests check_e400bf82e349_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
