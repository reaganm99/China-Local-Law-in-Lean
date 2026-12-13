import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第一条（节选）　为了促进乡村旅游发展，助力乡村振兴，根据《中华人民共和国乡村振兴促进法》《中华人民共和国旅游法》和有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6aea984817b4_1 : Rule :=
  ⟨"促进乡村旅游发展，助力乡村振兴", ["中华人民共和国乡村振兴促进法", "中华人民共和国旅游法"], some "和有关法律、行政法规", "结合本市实际"⟩
theorem rule_6aea984817b4_1 (e : Point → Fact) :
    review check_6aea984817b4_1 e = .consistent ↔
    e (.aim check_6aea984817b4_1.purpose) = .yes ∧ e (.localFacts check_6aea984817b4_1.locality) = .yes ∧
    (∀ s ∈ check_6aea984817b4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6aea984817b4_1.general, e (.general s) = .yes) :=
  consistent_iff check_6aea984817b4_1 e
example : tests check_6aea984817b4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第一条（节选）　为了促进光伏产业高质量发展，巩固光伏产业主导地位，推动打造全省先进光伏和新型储能产业第一城，推进碳达峰碳中和，推动绿色发展，根据《中华人民共和国可再生能源法》和有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b70f48f99b83_1 : Rule :=
  ⟨"促进光伏产业高质量发展，巩固光伏产业主导地位，推动打造全省先进光伏和新型储能产业第一城，推进碳达峰碳中和，推动绿色发展", ["中华人民共和国可再生能源法"], some "和有关法律、行政法规", "结合本市实际"⟩
theorem rule_b70f48f99b83_1 (e : Point → Fact) :
    review check_b70f48f99b83_1 e = .consistent ↔
    e (.aim check_b70f48f99b83_1.purpose) = .yes ∧ e (.localFacts check_b70f48f99b83_1.locality) = .yes ∧
    (∀ s ∈ check_b70f48f99b83_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b70f48f99b83_1.general, e (.general s) = .yes) :=
  consistent_iff check_b70f48f99b83_1 e
example : tests check_b70f48f99b83_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第一条（节选）　为了践行社会主义核心价值观，弘扬中华民族敬老、爱老、养老、助老传统美德，完善养老服务体系，规范养老服务工作，满足养老服务需求，促进养老服务健康发展，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0b0baaf00115_1 : Rule :=
  ⟨"践行社会主义核心价值观，弘扬中华民族敬老、爱老、养老、助老传统美德，完善养老服务体系，规范养老服务工作，满足养老服务需求，促进养老服务健康发展", ["中华人民共和国老年人权益保障法"], some "和有关法律、行政法规", "结合本市实际"⟩
theorem rule_0b0baaf00115_1 (e : Point → Fact) :
    review check_0b0baaf00115_1 e = .consistent ↔
    e (.aim check_0b0baaf00115_1.purpose) = .yes ∧ e (.localFacts check_0b0baaf00115_1.locality) = .yes ∧
    (∀ s ∈ check_0b0baaf00115_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0b0baaf00115_1.general, e (.general s) = .yes) :=
  consistent_iff check_0b0baaf00115_1 e
example : tests check_0b0baaf00115_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提高公民文明素质，提升社会文明程度，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1b32cbeff3d9_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提高公民文明素质，提升社会文明程度", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_1b32cbeff3d9_1 (e : Point → Fact) :
    review check_1b32cbeff3d9_1 e = .consistent ↔
    e (.aim check_1b32cbeff3d9_1.purpose) = .yes ∧ e (.localFacts check_1b32cbeff3d9_1.locality) = .yes ∧
    (∀ s ∈ check_1b32cbeff3d9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1b32cbeff3d9_1.general, e (.general s) = .yes) :=
  consistent_iff check_1b32cbeff3d9_1 e
example : tests check_1b32cbeff3d9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
