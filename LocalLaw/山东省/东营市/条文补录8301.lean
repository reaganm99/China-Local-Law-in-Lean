import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，维护环境卫生和社会秩序，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9ef7b94ca5c5_1 : Rule :=
  ⟨"规范养犬行为，保障公民健康和人身安全，维护环境卫生和社会秩序", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_9ef7b94ca5c5_1 (e : Point → Fact) :
    review check_9ef7b94ca5c5_1 e = .consistent ↔
    e (.aim check_9ef7b94ca5c5_1.purpose) = .yes ∧ e (.localFacts check_9ef7b94ca5c5_1.locality) = .yes ∧
    (∀ s ∈ check_9ef7b94ca5c5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9ef7b94ca5c5_1.general, e (.general s) = .yes) :=
  consistent_iff check_9ef7b94ca5c5_1 e
example : tests check_9ef7b94ca5c5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第一条（节选）　为了规范和引导公民行为，提高公民道德水准和文明素养，提高全社会文明程度，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e77ecc27275b_1 : Rule :=
  ⟨"规范和引导公民行为，提高公民道德水准和文明素养，提高全社会文明程度，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_e77ecc27275b_1 (e : Point → Fact) :
    review check_e77ecc27275b_1 e = .consistent ↔
    e (.aim check_e77ecc27275b_1.purpose) = .yes ∧ e (.localFacts check_e77ecc27275b_1.locality) = .yes ∧
    (∀ s ∈ check_e77ecc27275b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e77ecc27275b_1.general, e (.general s) = .yes) :=
  consistent_iff check_e77ecc27275b_1 e
example : tests check_e77ecc27275b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
