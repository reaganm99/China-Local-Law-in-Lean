import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，加强公民道德建设，引导和促进文明行为，提升公民文明素养，提高社会文明程度，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_16a035487d98_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，加强公民道德建设，引导和促进文明行为，提升公民文明素养，提高社会文明程度", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_16a035487d98_1 (e : Point → Fact) :
    review check_16a035487d98_1 e = .consistent ↔
    e (.aim check_16a035487d98_1.purpose) = .yes ∧ e (.localFacts check_16a035487d98_1.locality) = .yes ∧
    (∀ s ∈ check_16a035487d98_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_16a035487d98_1.general, e (.general s) = .yes) :=
  consistent_iff check_16a035487d98_1 e
example : tests check_16a035487d98_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第一条（节选）　为了加强对潮剧的保护与传承，根据《中华人民共和国非物质文化遗产法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6261a15caed8_1 : Rule :=
  ⟨"加强对潮剧的保护与传承", ["中华人民共和国非物质文化遗产法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_6261a15caed8_1 (e : Point → Fact) :
    review check_6261a15caed8_1 e = .consistent ↔
    e (.aim check_6261a15caed8_1.purpose) = .yes ∧ e (.localFacts check_6261a15caed8_1.locality) = .yes ∧
    (∀ s ∈ check_6261a15caed8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6261a15caed8_1.general, e (.general s) = .yes) :=
  consistent_iff check_6261a15caed8_1 e
example : tests check_6261a15caed8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第一条（节选）　为了加强潮州菜制作技艺的传承，弘扬优秀传统饮食文化，拓宽城乡就业创业渠道，促进潮州菜产业化发展，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1958b54b07d0_1 : Rule :=
  ⟨"加强潮州菜制作技艺的传承，弘扬优秀传统饮食文化，拓宽城乡就业创业渠道，促进潮州菜产业化发展", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_1958b54b07d0_1 (e : Point → Fact) :
    review check_1958b54b07d0_1 e = .consistent ↔
    e (.aim check_1958b54b07d0_1.purpose) = .yes ∧ e (.localFacts check_1958b54b07d0_1.locality) = .yes ∧
    (∀ s ∈ check_1958b54b07d0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1958b54b07d0_1.general, e (.general s) = .yes) :=
  consistent_iff check_1958b54b07d0_1 e
example : tests check_1958b54b07d0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
