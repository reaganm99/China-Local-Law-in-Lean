import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序，建设文明和谐城市，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_eca105f5abf1_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序，建设文明和谐城市", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_eca105f5abf1_1 (e : Point → Fact) :
    review check_eca105f5abf1_1 e = .consistent ↔
    e (.aim check_eca105f5abf1_1.purpose) = .yes ∧ e (.localFacts check_eca105f5abf1_1.locality) = .yes ∧
    (∀ s ∈ check_eca105f5abf1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_eca105f5abf1_1.general, e (.general s) = .yes) :=
  consistent_iff check_eca105f5abf1_1 e
example : tests check_eca105f5abf1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，治理不文明行为，提升公民文明素质和社会文明程度，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_31e7b31fb763_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，治理不文明行为，提升公民文明素质和社会文明程度", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_31e7b31fb763_1 (e : Point → Fact) :
    review check_31e7b31fb763_1 e = .consistent ↔
    e (.aim check_31e7b31fb763_1.purpose) = .yes ∧ e (.localFacts check_31e7b31fb763_1.locality) = .yes ∧
    (∀ s ∈ check_31e7b31fb763_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_31e7b31fb763_1.general, e (.general s) = .yes) :=
  consistent_iff check_31e7b31fb763_1 e
example : tests check_31e7b31fb763_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第一条（节选）　为了规范海绵城市建设管理，涵养水资源，增强城市防涝能力，保护和改善城市生态环境，促进人与自然和谐共生，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f5a665315370_1 : Rule :=
  ⟨"规范海绵城市建设管理，涵养水资源，增强城市防涝能力，保护和改善城市生态环境，促进人与自然和谐共生", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_f5a665315370_1 (e : Point → Fact) :
    review check_f5a665315370_1 e = .consistent ↔
    e (.aim check_f5a665315370_1.purpose) = .yes ∧ e (.localFacts check_f5a665315370_1.locality) = .yes ∧
    (∀ s ∈ check_f5a665315370_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f5a665315370_1.general, e (.general s) = .yes) :=
  consistent_iff check_f5a665315370_1 e
example : tests check_f5a665315370_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文节选
第一条（节选）　为了及时有效预防化解矛盾纠纷，保障当事人合法权益，维护社会和谐稳定，提高社会治理能力，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9f4c4a6d8c16_1 : Rule :=
  ⟨"及时有效预防化解矛盾纠纷，保障当事人合法权益，维护社会和谐稳定，提高社会治理能力", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_9f4c4a6d8c16_1 (e : Point → Fact) :
    review check_9f4c4a6d8c16_1 e = .consistent ↔
    e (.aim check_9f4c4a6d8c16_1.purpose) = .yes ∧ e (.localFacts check_9f4c4a6d8c16_1.locality) = .yes ∧
    (∀ s ∈ check_9f4c4a6d8c16_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9f4c4a6d8c16_1.general, e (.general s) = .yes) :=
  consistent_iff check_9f4c4a6d8c16_1 e
example : tests check_9f4c4a6d8c16_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
