import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护社会公共秩序和市容环境卫生，根据有关法律、法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9dc1ad2a1490_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护社会公共秩序和市容环境卫生", [], some "有关法律、法规规定", "结合本市实际"⟩
theorem rule_9dc1ad2a1490_1 (e : Point → Fact) :
    review check_9dc1ad2a1490_1 e = .consistent ↔
    e (.aim check_9dc1ad2a1490_1.purpose) = .yes ∧ e (.localFacts check_9dc1ad2a1490_1.locality) = .yes ∧
    (∀ s ∈ check_9dc1ad2a1490_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9dc1ad2a1490_1.general, e (.general s) = .yes) :=
  consistent_iff check_9dc1ad2a1490_1 e
example : tests check_9dc1ad2a1490_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第一条（节选）　为了积极应对人口老龄化，满足老年人养老服务需求，规范养老服务行为，完善养老服务体系，促进养老服务事业健康发展，根据《中华人民共和国老年人权益保障法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_2a31c16b0e0b_1 : Rule :=
  ⟨"积极应对人口老龄化，满足老年人养老服务需求，规范养老服务行为，完善养老服务体系，促进养老服务事业健康发展", ["中华人民共和国老年人权益保障法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_2a31c16b0e0b_1 (e : Point → Fact) :
    review check_2a31c16b0e0b_1 e = .consistent ↔
    e (.aim check_2a31c16b0e0b_1.purpose) = .yes ∧ e (.localFacts check_2a31c16b0e0b_1.locality) = .yes ∧
    (∀ s ∈ check_2a31c16b0e0b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2a31c16b0e0b_1.general, e (.general s) = .yes) :=
  consistent_iff check_2a31c16b0e0b_1 e
example : tests check_2a31c16b0e0b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，弘扬中华民族传统美德，提升社会文明程度，引导和促进文明行为，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_44829883b391_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，弘扬中华民族传统美德，提升社会文明程度，引导和促进文明行为", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_44829883b391_1 (e : Point → Fact) :
    review check_44829883b391_1 e = .consistent ↔
    e (.aim check_44829883b391_1.purpose) = .yes ∧ e (.localFacts check_44829883b391_1.locality) = .yes ∧
    (∀ s ∈ check_44829883b391_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_44829883b391_1.general, e (.general s) = .yes) :=
  consistent_iff check_44829883b391_1 e
example : tests check_44829883b391_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第一条（节选）　为了推进海绵城市建设，规范海绵城市管理，改善城市生态环境，涵养水资源，增强城市防洪排涝能力，促进人与自然和谐发展，根据有关法律、行政法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f0ec535b201b_1 : Rule :=
  ⟨"推进海绵城市建设，规范海绵城市管理，改善城市生态环境，涵养水资源，增强城市防洪排涝能力，促进人与自然和谐发展", [], some "有关法律、行政法规规定", "结合本市实际"⟩
theorem rule_f0ec535b201b_1 (e : Point → Fact) :
    review check_f0ec535b201b_1 e = .consistent ↔
    e (.aim check_f0ec535b201b_1.purpose) = .yes ∧ e (.localFacts check_f0ec535b201b_1.locality) = .yes ∧
    (∀ s ∈ check_f0ec535b201b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f0ec535b201b_1.general, e (.general s) = .yes) :=
  consistent_iff check_f0ec535b201b_1 e
example : tests check_f0ec535b201b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
