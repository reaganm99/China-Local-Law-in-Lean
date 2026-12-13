import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公众健康和人身安全，维护社会公共秩序，构建文明和谐社会环境，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_88a671645e71_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公众健康和人身安全，维护社会公共秩序，构建文明和谐社会环境", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_88a671645e71_1 (e : Point → Fact) :
    review check_88a671645e71_1 e = .consistent ↔
    e (.aim check_88a671645e71_1.purpose) = .yes ∧ e (.localFacts check_88a671645e71_1.locality) = .yes ∧
    (∀ s ∈ check_88a671645e71_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_88a671645e71_1.general, e (.general s) = .yes) :=
  consistent_iff check_88a671645e71_1 e
example : tests check_88a671645e71_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，提高公民思想觉悟、道德水准和文明素养，引导和促进文明行为，推动社会文明进步，提升惠州文明建设水平，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_43dc1652ebf3_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华传统美德，提高公民思想觉悟、道德水准和文明素养，引导和促进文明行为，推动社会文明进步，提升惠州文明建设水平", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_43dc1652ebf3_1 (e : Point → Fact) :
    review check_43dc1652ebf3_1 e = .consistent ↔
    e (.aim check_43dc1652ebf3_1.purpose) = .yes ∧ e (.localFacts check_43dc1652ebf3_1.locality) = .yes ∧
    (∀ s ∈ check_43dc1652ebf3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_43dc1652ebf3_1.general, e (.general s) = .yes) :=
  consistent_iff check_43dc1652ebf3_1 e
example : tests check_43dc1652ebf3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《惠州市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365
原文节选
第一条（节选）　为了规范和管理野外用火行为，预防火灾，保障人民群众生命财产安全，保护生态环境，根据《中华人民共和国森林法》《中华人民共和国大气污染防治法》《森林防火条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_7d65edd5e64d_1 : Rule :=
  ⟨"规范和管理野外用火行为，预防火灾，保障人民群众生命财产安全，保护生态环境", ["中华人民共和国森林法", "中华人民共和国大气污染防治法", "森林防火条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_7d65edd5e64d_1 (e : Point → Fact) :
    review check_7d65edd5e64d_1 e = .consistent ↔
    e (.aim check_7d65edd5e64d_1.purpose) = .yes ∧ e (.localFacts check_7d65edd5e64d_1.locality) = .yes ∧
    (∀ s ∈ check_7d65edd5e64d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7d65edd5e64d_1.general, e (.general s) = .yes) :=
  consistent_iff check_7d65edd5e64d_1 e
example : tests check_7d65edd5e64d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
