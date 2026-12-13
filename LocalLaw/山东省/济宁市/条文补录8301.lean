import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第一条（节选）　为了规范养犬行为，保障公民人身安全，维护环境卫生和社会公共秩序，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1d38b14489e8_1 : Rule :=
  ⟨"规范养犬行为，保障公民人身安全，维护环境卫生和社会公共秩序", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_1d38b14489e8_1 (e : Point → Fact) :
    review check_1d38b14489e8_1 e = .consistent ↔
    e (.aim check_1d38b14489e8_1.purpose) = .yes ∧ e (.localFacts check_1d38b14489e8_1.locality) = .yes ∧
    (∀ s ∈ check_1d38b14489e8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1d38b14489e8_1.general, e (.general s) = .yes) :=
  consistent_iff check_1d38b14489e8_1 e
example : tests check_1d38b14489e8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第一条（节选）　为促进城市绿化事业发展，保护和改善城市生态环境，推进生态文明建设，美化生活和工作环境，增进居民身心健康，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ff61b9dc1ac9_1 : Rule :=
  ⟨"促进城市绿化事业发展，保护和改善城市生态环境，推进生态文明建设，美化生活和工作环境，增进居民身心健康", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_ff61b9dc1ac9_1 (e : Point → Fact) :
    review check_ff61b9dc1ac9_1 e = .consistent ↔
    e (.aim check_ff61b9dc1ac9_1.purpose) = .yes ∧ e (.localFacts check_ff61b9dc1ac9_1.locality) = .yes ∧
    (∀ s ∈ check_ff61b9dc1ac9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ff61b9dc1ac9_1.general, e (.general s) = .yes) :=
  consistent_iff check_ff61b9dc1ac9_1 e
example : tests check_ff61b9dc1ac9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《济宁市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153dd66c40480
原文节选
第一条（节选）　为了规范客运出租汽车经营服务行为，维护客运出租汽车市场秩序，促进客运出租汽车行业健康发展，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_f02bc510ed2c_1 : Rule :=
  ⟨"规范客运出租汽车经营服务行为，维护客运出租汽车市场秩序，促进客运出租汽车行业健康发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f02bc510ed2c_1 (e : Point → Fact) :
    review check_f02bc510ed2c_1 e = .consistent ↔
    e (.aim check_f02bc510ed2c_1.purpose) = .yes ∧ e (.localFacts check_f02bc510ed2c_1.locality) = .yes ∧
    (∀ s ∈ check_f02bc510ed2c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f02bc510ed2c_1.general, e (.general s) = .yes) :=
  consistent_iff check_f02bc510ed2c_1 e
example : tests check_f02bc510ed2c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_cc49fe915bac_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_cc49fe915bac_1 (e : Point → Fact) :
    review check_cc49fe915bac_1 e = .consistent ↔
    e (.aim check_cc49fe915bac_1.purpose) = .yes ∧ e (.localFacts check_cc49fe915bac_1.locality) = .yes ∧
    (∀ s ∈ check_cc49fe915bac_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cc49fe915bac_1.general, e (.general s) = .yes) :=
  consistent_iff check_cc49fe915bac_1 e
example : tests check_cc49fe915bac_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第一条（节选）　为了促进智慧城市建设和管理，改善民生服务，创新社会管理，发展信息产业，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9749cb09df81_1 : Rule :=
  ⟨"促进智慧城市建设和管理，改善民生服务，创新社会管理，发展信息产业", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_9749cb09df81_1 (e : Point → Fact) :
    review check_9749cb09df81_1 e = .consistent ↔
    e (.aim check_9749cb09df81_1.purpose) = .yes ∧ e (.localFacts check_9749cb09df81_1.locality) = .yes ∧
    (∀ s ∈ check_9749cb09df81_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9749cb09df81_1.general, e (.general s) = .yes) :=
  consistent_iff check_9749cb09df81_1 e
example : tests check_9749cb09df81_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
