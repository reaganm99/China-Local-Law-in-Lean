import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第一条（节选）　为了规范供热用热行为，提高集中供热服务质量，维护热用户和热生产企业、热经营企业合法权益，节约能源，保护环境，保障和改善民生，促进集中供热事业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c1de39ad20a4_1 : Rule :=
  ⟨"规范供热用热行为，提高集中供热服务质量，维护热用户和热生产企业、热经营企业合法权益，节约能源，保护环境，保障和改善民生，促进集中供热事业高质量发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_c1de39ad20a4_1 (e : Point → Fact) :
    review check_c1de39ad20a4_1 e = .consistent ↔
    e (.aim check_c1de39ad20a4_1.purpose) = .yes ∧ e (.localFacts check_c1de39ad20a4_1.locality) = .yes ∧
    (∀ s ∈ check_c1de39ad20a4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c1de39ad20a4_1.general, e (.general s) = .yes) :=
  consistent_iff check_c1de39ad20a4_1 e
example : tests check_c1de39ad20a4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
