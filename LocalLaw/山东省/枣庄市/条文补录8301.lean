import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第一条（节选）　为了促进文明行为，提升公民文明素质和社会文明水平，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_47f0f1481999_1 : Rule :=
  ⟨"促进文明行为，提升公民文明素质和社会文明水平，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_47f0f1481999_1 (e : Point → Fact) :
    review check_47f0f1481999_1 e = .consistent ↔
    e (.aim check_47f0f1481999_1.purpose) = .yes ∧ e (.localFacts check_47f0f1481999_1.locality) = .yes ∧
    (∀ s ∈ check_47f0f1481999_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_47f0f1481999_1.general, e (.general s) = .yes) :=
  consistent_iff check_47f0f1481999_1 e
example : tests check_47f0f1481999_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第一条（节选）　为了促进锂电产业高质量发展，培育壮大锂电创新型产业集群，打造北方锂电之都，推动绿色低碳转型发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b0b9e1d36b95_1 : Rule :=
  ⟨"促进锂电产业高质量发展，培育壮大锂电创新型产业集群，打造北方锂电之都，推动绿色低碳转型发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_b0b9e1d36b95_1 (e : Point → Fact) :
    review check_b0b9e1d36b95_1 e = .consistent ↔
    e (.aim check_b0b9e1d36b95_1.purpose) = .yes ∧ e (.localFacts check_b0b9e1d36b95_1.locality) = .yes ∧
    (∀ s ∈ check_b0b9e1d36b95_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b0b9e1d36b95_1.general, e (.general s) = .yes) :=
  consistent_iff check_b0b9e1d36b95_1 e
example : tests check_b0b9e1d36b95_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
