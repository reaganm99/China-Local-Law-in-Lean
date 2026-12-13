import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第一条（节选）　为了加强山体保护，提高森林覆盖率，净化饮用水水源，修复破损山体，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5feb71f4ca71_1 : Rule :=
  ⟨"加强山体保护，提高森林覆盖率，净化饮用水水源，修复破损山体，推进生态文明建设，促进经济社会可持续发展", ["中华人民共和国生态环境法典", "中华人民共和国矿产资源法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_5feb71f4ca71_1 (e : Point → Fact) :
    review check_5feb71f4ca71_1 e = .consistent ↔
    e (.aim check_5feb71f4ca71_1.purpose) = .yes ∧ e (.localFacts check_5feb71f4ca71_1.locality) = .yes ∧
    (∀ s ∈ check_5feb71f4ca71_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5feb71f4ca71_1.general, e (.general s) = .yes) :=
  consistent_iff check_5feb71f4ca71_1 e
example : tests check_5feb71f4ca71_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范和促进文明行为，提升公民文明素质和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_106b3a7d4343_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，规范和促进文明行为，提升公民文明素质和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_106b3a7d4343_1 (e : Point → Fact) :
    review check_106b3a7d4343_1 e = .consistent ↔
    e (.aim check_106b3a7d4343_1.purpose) = .yes ∧ e (.localFacts check_106b3a7d4343_1.locality) = .yes ∧
    (∀ s ∈ check_106b3a7d4343_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_106b3a7d4343_1.general, e (.general s) = .yes) :=
  consistent_iff check_106b3a7d4343_1 e
example : tests check_106b3a7d4343_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
