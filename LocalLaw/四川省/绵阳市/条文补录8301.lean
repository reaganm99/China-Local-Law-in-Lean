import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，维护市容环境卫生和社会公共秩序，保障公民人身安全和健康，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f16a70cecd1a_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，维护市容环境卫生和社会公共秩序，保障公民人身安全和健康", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f16a70cecd1a_1 (e : Point → Fact) :
    review check_f16a70cecd1a_1 e = .consistent ↔
    e (.aim check_f16a70cecd1a_1.purpose) = .yes ∧ e (.localFacts check_f16a70cecd1a_1.locality) = .yes ∧
    (∀ s ∈ check_f16a70cecd1a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f16a70cecd1a_1.general, e (.general s) = .yes) :=
  consistent_iff check_f16a70cecd1a_1 e
example : tests check_f16a70cecd1a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第一条（节选）　为了加强停车设施的规划、建设和管理，规范停车行为，改善交通环境，根据有关法律、法规，结合绵阳市实际，制定本条例。
制定目的与概括依据核对
-/
def check_cf3157517ad5_1 : Rule :=
  ⟨"加强停车设施的规划、建设和管理，规范停车行为，改善交通环境", [], some "有关法律、法规", "结合绵阳市实际"⟩
theorem rule_cf3157517ad5_1 (e : Point → Fact) :
    review check_cf3157517ad5_1 e = .consistent ↔
    e (.aim check_cf3157517ad5_1.purpose) = .yes ∧ e (.localFacts check_cf3157517ad5_1.locality) = .yes ∧
    (∀ s ∈ check_cf3157517ad5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cf3157517ad5_1.general, e (.general s) = .yes) :=
  consistent_iff check_cf3157517ad5_1 e
example : tests check_cf3157517ad5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和规范公民文明行为，促进社会文明进步，根据有关法律、法规，结合绵阳市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b44bda08991f_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和规范公民文明行为，促进社会文明进步", [], some "有关法律、法规", "结合绵阳市实际"⟩
theorem rule_b44bda08991f_1 (e : Point → Fact) :
    review check_b44bda08991f_1 e = .consistent ↔
    e (.aim check_b44bda08991f_1.purpose) = .yes ∧ e (.localFacts check_b44bda08991f_1.locality) = .yes ∧
    (∀ s ∈ check_b44bda08991f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b44bda08991f_1.general, e (.general s) = .yes) :=
  consistent_iff check_b44bda08991f_1 e
example : tests check_b44bda08991f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
