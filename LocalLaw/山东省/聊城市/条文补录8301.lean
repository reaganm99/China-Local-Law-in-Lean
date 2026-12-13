import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第一条（节选）　为了加强供热用热管理，规范供热用热行为，提高供热服务质量，维护供热用热双方的合法权益，促进供热事业发展，根据《山东省供热条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_4e48627bf47d_1 : Rule :=
  ⟨"加强供热用热管理，规范供热用热行为，提高供热服务质量，维护供热用热双方的合法权益，促进供热事业发展", ["山东省供热条例"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_4e48627bf47d_1 (e : Point → Fact) :
    review check_4e48627bf47d_1 e = .consistent ↔
    e (.aim check_4e48627bf47d_1.purpose) = .yes ∧ e (.localFacts check_4e48627bf47d_1.locality) = .yes ∧
    (∀ s ∈ check_4e48627bf47d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4e48627bf47d_1.general, e (.general s) = .yes) :=
  consistent_iff check_4e48627bf47d_1 e
example : tests check_4e48627bf47d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范、引导和推动文明行为，提高公民素质和城市文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_fe26c23acc48_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，规范、引导和推动文明行为，提高公民素质和城市文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_fe26c23acc48_1 (e : Point → Fact) :
    review check_fe26c23acc48_1 e = .consistent ↔
    e (.aim check_fe26c23acc48_1.purpose) = .yes ∧ e (.localFacts check_fe26c23acc48_1.locality) = .yes ∧
    (∀ s ∈ check_fe26c23acc48_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fe26c23acc48_1.general, e (.general s) = .yes) :=
  consistent_iff check_fe26c23acc48_1 e
example : tests check_fe26c23acc48_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
