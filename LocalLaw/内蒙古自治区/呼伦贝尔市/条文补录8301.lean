import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第一条（节选）　为了规范养犬行为，保障公民人身安全和健康，维护市容环境卫生和社会秩序，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_3802efd37c2e_1 : Rule :=
  ⟨"规范养犬行为，保障公民人身安全和健康，维护市容环境卫生和社会秩序", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_3802efd37c2e_1 (e : Point → Fact) :
    review check_3802efd37c2e_1 e = .consistent ↔
    e (.aim check_3802efd37c2e_1.purpose) = .yes ∧ e (.localFacts check_3802efd37c2e_1.locality) = .yes ∧
    (∀ s ∈ check_3802efd37c2e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3802efd37c2e_1.general, e (.general s) = .yes) :=
  consistent_iff check_3802efd37c2e_1 e
example : tests check_3802efd37c2e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文节选
第一条（节选）　为了树立文明祭祀新风，打造绿色、安全、美丽宜居环境，促进社会主义精神文明和生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d0747b4b4e1d_1 : Rule :=
  ⟨"树立文明祭祀新风，打造绿色、安全、美丽宜居环境，促进社会主义精神文明和生态文明建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_d0747b4b4e1d_1 (e : Point → Fact) :
    review check_d0747b4b4e1d_1 e = .consistent ↔
    e (.aim check_d0747b4b4e1d_1.purpose) = .yes ∧ e (.localFacts check_d0747b4b4e1d_1.locality) = .yes ∧
    (∀ s ∈ check_d0747b4b4e1d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d0747b4b4e1d_1.general, e (.general s) = .yes) :=
  consistent_iff check_d0747b4b4e1d_1 e
example : tests check_d0747b4b4e1d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，提升社会文明程度和公民文明素养，推进城乡文明建设，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f609c299a580_1 : Rule :=
  ⟨"引导和促进文明行为，培育和践行社会主义核心价值观，提升社会文明程度和公民文明素养，推进城乡文明建设", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_f609c299a580_1 (e : Point → Fact) :
    review check_f609c299a580_1 e = .consistent ↔
    e (.aim check_f609c299a580_1.purpose) = .yes ∧ e (.localFacts check_f609c299a580_1.locality) = .yes ∧
    (∀ s ∈ check_f609c299a580_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f609c299a580_1.general, e (.general s) = .yes) :=
  consistent_iff check_f609c299a580_1 e
example : tests check_f609c299a580_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
