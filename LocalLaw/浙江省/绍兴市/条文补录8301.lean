import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第一条（节选）　为了弘扬和践行社会主义核心价值观，促进文明行为，提升公民文明素质与社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_77715e9478cf_1 : Rule :=
  ⟨"弘扬和践行社会主义核心价值观，促进文明行为，提升公民文明素质与社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_77715e9478cf_1 (e : Point → Fact) :
    review check_77715e9478cf_1 e = .consistent ↔
    e (.aim check_77715e9478cf_1.purpose) = .yes ∧ e (.localFacts check_77715e9478cf_1.locality) = .yes ∧
    (∀ s ∈ check_77715e9478cf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_77715e9478cf_1.general, e (.general s) = .yes) :=
  consistent_iff check_77715e9478cf_1 e
example : tests check_77715e9478cf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第一条（节选）　为了加强浙东唐诗之路文化资源的保护和利用，传承和弘扬中华优秀传统文化，推进建设诗路文化带，助力打造新时代文化高地，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_4f57cfc90048_1 : Rule :=
  ⟨"加强浙东唐诗之路文化资源的保护和利用，传承和弘扬中华优秀传统文化，推进建设诗路文化带，助力打造新时代文化高地", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_4f57cfc90048_1 (e : Point → Fact) :
    review check_4f57cfc90048_1 e = .consistent ↔
    e (.aim check_4f57cfc90048_1.purpose) = .yes ∧ e (.localFacts check_4f57cfc90048_1.locality) = .yes ∧
    (∀ s ∈ check_4f57cfc90048_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4f57cfc90048_1.general, e (.general s) = .yes) :=
  consistent_iff check_4f57cfc90048_1 e
example : tests check_4f57cfc90048_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
