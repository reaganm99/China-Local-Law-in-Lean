import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第一条（节选）　为促进奶业持续、健康发展，规范奶业生产经营行为，保证乳品安全，维护奶牛养殖户（奶户，下同）、奶牛养殖场（场，下同）、奶站和乳品加工企业（企业，下同）的合法权益，根据有关法律、法规规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_0256bb63654b_1 : Rule :=
  ⟨"促进奶业持续、健康发展，规范奶业生产经营行为，保证乳品安全，维护奶牛养殖户（奶户，下同）、奶牛养殖场（场，下同）、奶站和乳品加工企业（企业，下同）的合法权益", [], some "有关法律、法规规定", "结合本省实际"⟩
theorem rule_0256bb63654b_1 (e : Point → Fact) :
    review check_0256bb63654b_1 e = .consistent ↔
    e (.aim check_0256bb63654b_1.purpose) = .yes ∧ e (.localFacts check_0256bb63654b_1.locality) = .yes ∧
    (∀ s ∈ check_0256bb63654b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0256bb63654b_1.general, e (.general s) = .yes) :=
  consistent_iff check_0256bb63654b_1 e
example : tests check_0256bb63654b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第一条（节选）　为加强气象灾害和气象衍生灾害的防御工作，保障人民生命财产安全，促进经济和社会发展，根据《中华人民共和国气象法》及有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_4d08e0b01843_1 : Rule :=
  ⟨"加强气象灾害和气象衍生灾害的防御工作，保障人民生命财产安全，促进经济和社会发展", ["中华人民共和国气象法"], some "及有关法律、法规", "结合本省实际"⟩
theorem rule_4d08e0b01843_1 (e : Point → Fact) :
    review check_4d08e0b01843_1 e = .consistent ↔
    e (.aim check_4d08e0b01843_1.purpose) = .yes ∧ e (.localFacts check_4d08e0b01843_1.locality) = .yes ∧
    (∀ s ∈ check_4d08e0b01843_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4d08e0b01843_1.general, e (.general s) = .yes) :=
  consistent_iff check_4d08e0b01843_1 e
example : tests check_4d08e0b01843_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
