import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《贵港市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cdbf9e044e7
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，铸牢中华民族共同体意识，传承和弘扬中华优秀传统文化，倡导文明行为，提升公民文明素养，推进社会文明进步，根据《广西壮族自治区文明行为促进条例》以及有关法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_5defb0597a9a_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，铸牢中华民族共同体意识，传承和弘扬中华优秀传统文化，倡导文明行为，提升公民文明素养，推进社会文明进步", ["广西壮族自治区文明行为促进条例"], some "以及有关法律、法规", "结合本市实际"⟩
theorem rule_5defb0597a9a_1 (e : Point → Fact) :
    review check_5defb0597a9a_1 e = .consistent ↔
    e (.aim check_5defb0597a9a_1.purpose) = .yes ∧ e (.localFacts check_5defb0597a9a_1.locality) = .yes ∧
    (∀ s ∈ check_5defb0597a9a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5defb0597a9a_1.general, e (.general s) = .yes) :=
  consistent_iff check_5defb0597a9a_1 e
example : tests check_5defb0597a9a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
