import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文节选
第一条（节选）　为了规范养犬行为，加强养犬管理，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序，根据有关法律和行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_0785eb40962d_1 : Rule :=
  ⟨"规范养犬行为，加强养犬管理，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序", [], some "有关法律和行政法规", "结合本市实际"⟩
theorem rule_0785eb40962d_1 (e : Point → Fact) :
    review check_0785eb40962d_1 e = .consistent ↔
    e (.aim check_0785eb40962d_1.purpose) = .yes ∧ e (.localFacts check_0785eb40962d_1.locality) = .yes ∧
    (∀ s ∈ check_0785eb40962d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0785eb40962d_1.general, e (.general s) = .yes) :=
  consistent_iff check_0785eb40962d_1 e
example : tests check_0785eb40962d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第一条（节选）　为了倡导社会主义核心价值观，引导和促进文明行为，提高公民文明素质和社会文明程度，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ee2f43aacf4d_1 : Rule :=
  ⟨"倡导社会主义核心价值观，引导和促进文明行为，提高公民文明素质和社会文明程度", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_ee2f43aacf4d_1 (e : Point → Fact) :
    review check_ee2f43aacf4d_1 e = .consistent ↔
    e (.aim check_ee2f43aacf4d_1.purpose) = .yes ∧ e (.localFacts check_ee2f43aacf4d_1.locality) = .yes ∧
    (∀ s ∈ check_ee2f43aacf4d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ee2f43aacf4d_1.general, e (.general s) = .yes) :=
  consistent_iff check_ee2f43aacf4d_1 e
example : tests check_ee2f43aacf4d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第一条（节选）　为了促进民宿持续、规范、健康发展，助力乡村振兴，维护消费者和经营者的合法权益，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ceaa559ef4f6_1 : Rule :=
  ⟨"促进民宿持续、规范、健康发展，助力乡村振兴，维护消费者和经营者的合法权益", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_ceaa559ef4f6_1 (e : Point → Fact) :
    review check_ceaa559ef4f6_1 e = .consistent ↔
    e (.aim check_ceaa559ef4f6_1.purpose) = .yes ∧ e (.localFacts check_ceaa559ef4f6_1.locality) = .yes ∧
    (∀ s ∈ check_ceaa559ef4f6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ceaa559ef4f6_1.general, e (.general s) = .yes) :=
  consistent_iff check_ceaa559ef4f6_1 e
example : tests check_ceaa559ef4f6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
