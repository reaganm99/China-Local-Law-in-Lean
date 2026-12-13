import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，提升公民文明素质，推进社会文明进步，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6584c37034c1_1 : Rule :=
  ⟨"引导和促进文明行为，培育和践行社会主义核心价值观，提升公民文明素质，推进社会文明进步", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_6584c37034c1_1 (e : Point → Fact) :
    review check_6584c37034c1_1 e = .consistent ↔
    e (.aim check_6584c37034c1_1.purpose) = .yes ∧ e (.localFacts check_6584c37034c1_1.locality) = .yes ∧
    (∀ s ∈ check_6584c37034c1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6584c37034c1_1.general, e (.general s) = .yes) :=
  consistent_iff check_6584c37034c1_1 e
example : tests check_6584c37034c1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第一条（节选）　为了加强长城及古堡保护，规范长城及古堡利用行为，根据《中华人民共和国文物保护法》《长城保护条例》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_daef48505913_1 : Rule :=
  ⟨"加强长城及古堡保护，规范长城及古堡利用行为", ["中华人民共和国文物保护法", "长城保护条例"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_daef48505913_1 (e : Point → Fact) :
    review check_daef48505913_1 e = .consistent ↔
    e (.aim check_daef48505913_1.purpose) = .yes ∧ e (.localFacts check_daef48505913_1.locality) = .yes ∧
    (∀ s ∈ check_daef48505913_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_daef48505913_1.general, e (.general s) = .yes) :=
  consistent_iff check_daef48505913_1 e
example : tests check_daef48505913_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
