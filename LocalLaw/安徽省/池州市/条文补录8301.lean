import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《池州市九华黄精产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
原文节选
第一条（节选）　为了促进九华黄精产业高质量发展，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_0d26eba84595_1 : Rule :=
  ⟨"促进九华黄精产业高质量发展", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_0d26eba84595_1 (e : Point → Fact) :
    review check_0d26eba84595_1 e = .consistent ↔
    e (.aim check_0d26eba84595_1.purpose) = .yes ∧ e (.localFacts check_0d26eba84595_1.locality) = .yes ∧
    (∀ s ∈ check_0d26eba84595_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0d26eba84595_1.general, e (.general s) = .yes) :=
  consistent_iff check_0d26eba84595_1 e
example : tests check_0d26eba84595_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第一条（节选）　为了规范养犬行为，加强养犬管理，维护市容环境和社会公共秩序，保障公民的身体健康和生命安全，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_97f30cab418c_1 : Rule :=
  ⟨"规范养犬行为，加强养犬管理，维护市容环境和社会公共秩序，保障公民的身体健康和生命安全", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_97f30cab418c_1 (e : Point → Fact) :
    review check_97f30cab418c_1 e = .consistent ↔
    e (.aim check_97f30cab418c_1.purpose) = .yes ∧ e (.localFacts check_97f30cab418c_1.locality) = .yes ∧
    (∀ s ∈ check_97f30cab418c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_97f30cab418c_1.general, e (.general s) = .yes) :=
  consistent_iff check_97f30cab418c_1 e
example : tests check_97f30cab418c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提高公民文明素养和社会文明程度，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_13d2d2e04aa2_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提高公民文明素养和社会文明程度", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_13d2d2e04aa2_1 (e : Point → Fact) :
    review check_13d2d2e04aa2_1 e = .consistent ↔
    e (.aim check_13d2d2e04aa2_1.purpose) = .yes ∧ e (.localFacts check_13d2d2e04aa2_1.locality) = .yes ∧
    (∀ s ∈ check_13d2d2e04aa2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_13d2d2e04aa2_1.general, e (.general s) = .yes) :=
  consistent_iff check_13d2d2e04aa2_1 e
example : tests check_13d2d2e04aa2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
