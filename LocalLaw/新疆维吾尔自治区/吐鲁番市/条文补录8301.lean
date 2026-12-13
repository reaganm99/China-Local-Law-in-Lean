import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市婚丧事宜移风易俗规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940234d57b0edf
原文节选
第一条（节选）　为铸牢中华民族共同体意识、培育和践行社会主义核心价值观，倡导文明新风，推进婚丧事宜移风易俗，依据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_80b63f73ca76_1 : Rule :=
  ⟨"铸牢中华民族共同体意识、培育和践行社会主义核心价值观，倡导文明新风，推进婚丧事宜移风易俗", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_80b63f73ca76_1 (e : Point → Fact) :
    review check_80b63f73ca76_1 e = .consistent ↔
    e (.aim check_80b63f73ca76_1.purpose) = .yes ∧ e (.localFacts check_80b63f73ca76_1.locality) = .yes ∧
    (∀ s ∈ check_80b63f73ca76_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_80b63f73ca76_1.general, e (.general s) = .yes) :=
  consistent_iff check_80b63f73ca76_1 e
example : tests check_80b63f73ca76_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观,弘扬中华民族传统美德,实现社会稳定和长治久安，引导和促进文明行为，提升文明素质，推进文明建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_830dcdfbbb1d_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观,弘扬中华民族传统美德,实现社会稳定和长治久安，引导和促进文明行为，提升文明素质，推进文明建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_830dcdfbbb1d_1 (e : Point → Fact) :
    review check_830dcdfbbb1d_1 e = .consistent ↔
    e (.aim check_830dcdfbbb1d_1.purpose) = .yes ∧ e (.localFacts check_830dcdfbbb1d_1.locality) = .yes ∧
    (∀ s ∈ check_830dcdfbbb1d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_830dcdfbbb1d_1.general, e (.general s) = .yes) :=
  consistent_iff check_830dcdfbbb1d_1 e
example : tests check_830dcdfbbb1d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
