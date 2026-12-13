import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，促进文明行为，根据《内蒙古自治区文明行为促进条例》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ca1911cce052_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，促进文明行为", ["内蒙古自治区文明行为促进条例"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_ca1911cce052_1 (e : Point → Fact) :
    review check_ca1911cce052_1 e = .consistent ↔
    e (.aim check_ca1911cce052_1.purpose) = .yes ∧ e (.localFacts check_ca1911cce052_1.locality) = .yes ∧
    (∀ s ∈ check_ca1911cce052_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ca1911cce052_1.general, e (.general s) = .yes) :=
  consistent_iff check_ca1911cce052_1 e
example : tests check_ca1911cce052_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
