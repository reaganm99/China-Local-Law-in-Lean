import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第一条（节选）　为了加强对自贡市井盐历史文化的保护管理和合理利用，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《四川省〈中华人民共和国文物保护法〉实施办法》等法律、法规，结合自贡市实际，制定本条例。
制定目的与混合依据核对
-/
def check_15d61d2c412f_1 : Rule :=
  ⟨"加强对自贡市井盐历史文化的保护管理和合理利用", ["中华人民共和国文物保护法", "中华人民共和国文物保护法实施条例", "四川省〈中华人民共和国文物保护法〉实施办法"], some "等法律、法规", "结合自贡市实际"⟩
theorem rule_15d61d2c412f_1 (e : Point → Fact) :
    review check_15d61d2c412f_1 e = .consistent ↔
    e (.aim check_15d61d2c412f_1.purpose) = .yes ∧ e (.localFacts check_15d61d2c412f_1.locality) = .yes ∧
    (∀ s ∈ check_15d61d2c412f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_15d61d2c412f_1.general, e (.general s) = .yes) :=
  consistent_iff check_15d61d2c412f_1 e
example : tests check_15d61d2c412f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和规范公民文明行为，提升公民文明素质和社会文明程度，推进文明建设，根据有关法律、法规的规定，结合自贡市实际，制定本条例。
制定目的与概括依据核对
-/
def check_268e43b731d9_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和规范公民文明行为，提升公民文明素质和社会文明程度，推进文明建设", [], some "有关法律、法规的规定", "结合自贡市实际"⟩
theorem rule_268e43b731d9_1 (e : Point → Fact) :
    review check_268e43b731d9_1 e = .consistent ↔
    e (.aim check_268e43b731d9_1.purpose) = .yes ∧ e (.localFacts check_268e43b731d9_1.locality) = .yes ∧
    (∀ s ∈ check_268e43b731d9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_268e43b731d9_1.general, e (.general s) = .yes) :=
  consistent_iff check_268e43b731d9_1 e
example : tests check_268e43b731d9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
