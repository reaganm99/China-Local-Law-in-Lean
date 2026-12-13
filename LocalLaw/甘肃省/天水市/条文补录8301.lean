import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民健康和人身安全，保护环境卫生，维护公共秩序，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_00d8551127d1_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民健康和人身安全，保护环境卫生，维护公共秩序", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_00d8551127d1_1 (e : Point → Fact) :
    review check_00d8551127d1_1 e = .consistent ↔
    e (.aim check_00d8551127d1_1.purpose) = .yes ∧ e (.localFacts check_00d8551127d1_1.locality) = .yes ∧
    (∀ s ∈ check_00d8551127d1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_00d8551127d1_1.general, e (.general s) = .yes) :=
  consistent_iff check_00d8551127d1_1 e
example : tests check_00d8551127d1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《天水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，倡导和促进文明行为，提升公民文明素质和全社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_0b7f46101442_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，倡导和促进文明行为，提升公民文明素质和全社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_0b7f46101442_1 (e : Point → Fact) :
    review check_0b7f46101442_1 e = .consistent ↔
    e (.aim check_0b7f46101442_1.purpose) = .yes ∧ e (.localFacts check_0b7f46101442_1.locality) = .yes ∧
    (∀ s ∈ check_0b7f46101442_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0b7f46101442_1.general, e (.general s) = .yes) :=
  consistent_iff check_0b7f46101442_1 e
example : tests check_0b7f46101442_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第一条（节选）　为了促进花牛苹果产业高质量发展，助力乡村振兴，根据《中华人民共和国农业法》《中华人民共和国农产品质量安全法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_355c0388731a_1 : Rule :=
  ⟨"促进花牛苹果产业高质量发展，助力乡村振兴", ["中华人民共和国农业法", "中华人民共和国农产品质量安全法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_355c0388731a_1 (e : Point → Fact) :
    review check_355c0388731a_1 e = .consistent ↔
    e (.aim check_355c0388731a_1.purpose) = .yes ∧ e (.localFacts check_355c0388731a_1.locality) = .yes ∧
    (∀ s ∈ check_355c0388731a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_355c0388731a_1.general, e (.general s) = .yes) :=
  consistent_iff check_355c0388731a_1 e
example : tests check_355c0388731a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
