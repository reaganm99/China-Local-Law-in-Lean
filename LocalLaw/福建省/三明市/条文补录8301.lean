import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第一条（节选）　为了引导和促进公共文明行为，培育和践行社会主义核心价值观，推进精神文明建设，提升公民文明素质和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1ad5a704dfeb_1 : Rule :=
  ⟨"引导和促进公共文明行为，培育和践行社会主义核心价值观，推进精神文明建设，提升公民文明素质和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_1ad5a704dfeb_1 (e : Point → Fact) :
    review check_1ad5a704dfeb_1 e = .consistent ↔
    e (.aim check_1ad5a704dfeb_1.purpose) = .yes ∧ e (.localFacts check_1ad5a704dfeb_1.locality) = .yes ∧
    (∀ s ∈ check_1ad5a704dfeb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1ad5a704dfeb_1.general, e (.general s) = .yes) :=
  consistent_iff check_1ad5a704dfeb_1 e
example : tests check_1ad5a704dfeb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第一条（节选）　为了加强城市养犬管理，规范养犬行为，保障公民健康和人身安全，优化人居环境，提升社会文明程度，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_09e3fa417a65_1 : Rule :=
  ⟨"加强城市养犬管理，规范养犬行为，保障公民健康和人身安全，优化人居环境，提升社会文明程度", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_09e3fa417a65_1 (e : Point → Fact) :
    review check_09e3fa417a65_1 e = .consistent ↔
    e (.aim check_09e3fa417a65_1.purpose) = .yes ∧ e (.localFacts check_09e3fa417a65_1.locality) = .yes ∧
    (∀ s ∈ check_09e3fa417a65_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_09e3fa417a65_1.general, e (.general s) = .yes) :=
  consistent_iff check_09e3fa417a65_1 e
example : tests check_09e3fa417a65_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
