import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第一条（节选）　为了加强城市环境卫生管理，创建整洁、文明、优美、宜居的城市环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d7c4982696b7_1 : Rule :=
  ⟨"加强城市环境卫生管理，创建整洁、文明、优美、宜居的城市环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_d7c4982696b7_1 (e : Point → Fact) :
    review check_d7c4982696b7_1 e = .consistent ↔
    e (.aim check_d7c4982696b7_1.purpose) = .yes ∧ e (.localFacts check_d7c4982696b7_1.locality) = .yes ∧
    (∀ s ∈ check_d7c4982696b7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d7c4982696b7_1.general, e (.general s) = .yes) :=
  consistent_iff check_d7c4982696b7_1 e
example : tests check_d7c4982696b7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，规范和引导公民文明行为，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_124ce75c09d8_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华传统美德，规范和引导公民文明行为，提升公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_124ce75c09d8_1 (e : Point → Fact) :
    review check_124ce75c09d8_1 e = .consistent ↔
    e (.aim check_124ce75c09d8_1.purpose) = .yes ∧ e (.localFacts check_124ce75c09d8_1.locality) = .yes ∧
    (∀ s ∈ check_124ce75c09d8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_124ce75c09d8_1.general, e (.general s) = .yes) :=
  consistent_iff check_124ce75c09d8_1 e
example : tests check_124ce75c09d8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
