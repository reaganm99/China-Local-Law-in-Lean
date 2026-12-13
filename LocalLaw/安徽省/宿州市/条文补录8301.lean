import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第一条（节选）　为了制止餐饮浪费行为，推进厉行节约、反对食品浪费，建设节约健康文明的饮食文化，弘扬中华民族勤俭节约的传统美德，保障粮食安全，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a359bb679691_1 : Rule :=
  ⟨"制止餐饮浪费行为，推进厉行节约、反对食品浪费，建设节约健康文明的饮食文化，弘扬中华民族勤俭节约的传统美德，保障粮食安全", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_a359bb679691_1 (e : Point → Fact) :
    review check_a359bb679691_1 e = .consistent ↔
    e (.aim check_a359bb679691_1.purpose) = .yes ∧ e (.localFacts check_a359bb679691_1.locality) = .yes ∧
    (∀ s ∈ check_a359bb679691_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a359bb679691_1.general, e (.general s) = .yes) :=
  consistent_iff check_a359bb679691_1 e
example : tests check_a359bb679691_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第一条（节选）　为了建设整洁、优美、文明的城市环境，根据《城市市容和环境卫生管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_14f988fc7124_1 : Rule :=
  ⟨"建设整洁、优美、文明的城市环境", ["城市市容和环境卫生管理条例"], some "和有关法律、行政法规", "结合本市实际"⟩
theorem rule_14f988fc7124_1 (e : Point → Fact) :
    review check_14f988fc7124_1 e = .consistent ↔
    e (.aim check_14f988fc7124_1.purpose) = .yes ∧ e (.localFacts check_14f988fc7124_1.locality) = .yes ∧
    (∀ s ∈ check_14f988fc7124_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_14f988fc7124_1.general, e (.general s) = .yes) :=
  consistent_iff check_14f988fc7124_1 e
example : tests check_14f988fc7124_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，提升公民文明素养和社会文明程度，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_144c768c5c3d_1 : Rule :=
  ⟨"引导和促进文明行为，培育和践行社会主义核心价值观，提升公民文明素养和社会文明程度", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_144c768c5c3d_1 (e : Point → Fact) :
    review check_144c768c5c3d_1 e = .consistent ↔
    e (.aim check_144c768c5c3d_1.purpose) = .yes ∧ e (.localFacts check_144c768c5c3d_1.locality) = .yes ∧
    (∀ s ∈ check_144c768c5c3d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_144c768c5c3d_1.general, e (.general s) = .yes) :=
  consistent_iff check_144c768c5c3d_1 e
example : tests check_144c768c5c3d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文节选
第一条（节选）　为了推动砀山酥梨产业高质量发展，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e0b3d5aa808d_1 : Rule :=
  ⟨"推动砀山酥梨产业高质量发展", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_e0b3d5aa808d_1 (e : Point → Fact) :
    review check_e0b3d5aa808d_1 e = .consistent ↔
    e (.aim check_e0b3d5aa808d_1.purpose) = .yes ∧ e (.localFacts check_e0b3d5aa808d_1.locality) = .yes ∧
    (∀ s ∈ check_e0b3d5aa808d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e0b3d5aa808d_1.general, e (.general s) = .yes) :=
  consistent_iff check_e0b3d5aa808d_1 e
example : tests check_e0b3d5aa808d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
