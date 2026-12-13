import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第一条（节选）　为了弘扬中华民族传统美德，践行社会主义核心价值观，积极应对人口老龄化，完善养老服务体系，规范养老服务工作，促进养老服务事业和产业健康发展，根据《中华人民共和国老年人权益保障法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f491f052fffd_1 : Rule :=
  ⟨"弘扬中华民族传统美德，践行社会主义核心价值观，积极应对人口老龄化，完善养老服务体系，规范养老服务工作，促进养老服务事业和产业健康发展", ["中华人民共和国老年人权益保障法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_f491f052fffd_1 (e : Point → Fact) :
    review check_f491f052fffd_1 e = .consistent ↔
    e (.aim check_f491f052fffd_1.purpose) = .yes ∧ e (.localFacts check_f491f052fffd_1.locality) = .yes ∧
    (∀ s ∈ check_f491f052fffd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f491f052fffd_1.general, e (.general s) = .yes) :=
  consistent_iff check_f491f052fffd_1 e
example : tests check_f491f052fffd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第一条（节选）　为了引导和规范公民行为，提高公民文明素质，培育和践行社会主义核心价值观，推动我市物质文明和精神文明协调发展，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_72aa8655c830_1 : Rule :=
  ⟨"引导和规范公民行为，提高公民文明素质，培育和践行社会主义核心价值观，推动我市物质文明和精神文明协调发展", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_72aa8655c830_1 (e : Point → Fact) :
    review check_72aa8655c830_1 e = .consistent ↔
    e (.aim check_72aa8655c830_1.purpose) = .yes ∧ e (.localFacts check_72aa8655c830_1.locality) = .yes ∧
    (∀ s ∈ check_72aa8655c830_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_72aa8655c830_1.general, e (.general s) = .yes) :=
  consistent_iff check_72aa8655c830_1 e
example : tests check_72aa8655c830_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第一条（节选）　为了加强端砚石资源保护，根据《中华人民共和国矿产资源法》《中华人民共和国生态环境法典》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_a743344a668c_1 : Rule :=
  ⟨"加强端砚石资源保护", ["中华人民共和国矿产资源法", "中华人民共和国生态环境法典"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_a743344a668c_1 (e : Point → Fact) :
    review check_a743344a668c_1 e = .consistent ↔
    e (.aim check_a743344a668c_1.purpose) = .yes ∧ e (.localFacts check_a743344a668c_1.locality) = .yes ∧
    (∀ s ∈ check_a743344a668c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a743344a668c_1.general, e (.general s) = .yes) :=
  consistent_iff check_a743344a668c_1 e
example : tests check_a743344a668c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
