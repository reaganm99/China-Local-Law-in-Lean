import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，传承弘扬中华优秀传统美德，倡导文明行为，提升公民文明素质和社会文明程度，推动基层社会治理能力和法治体系现代化，根据有关法律法规规定，结合自治州实际，制定本条例。
制定目的与概括依据核对
-/
def check_2c428dda46f2_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承弘扬中华优秀传统美德，倡导文明行为，提升公民文明素质和社会文明程度，推动基层社会治理能力和法治体系现代化", [], some "有关法律法规规定", "结合自治州实际"⟩
theorem rule_2c428dda46f2_1 (e : Point → Fact) :
    review check_2c428dda46f2_1 e = .consistent ↔
    e (.aim check_2c428dda46f2_1.purpose) = .yes ∧ e (.localFacts check_2c428dda46f2_1.locality) = .yes ∧
    (∀ s ∈ check_2c428dda46f2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2c428dda46f2_1.general, e (.general s) = .yes) :=
  consistent_iff check_2c428dda46f2_1 e
example : tests check_2c428dda46f2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
