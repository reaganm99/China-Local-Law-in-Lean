import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第二十九条（节选）　工会、共青团、妇联、文联、工商联、社科联、科协、残联、红十字会、消费者协会等社会团体和行业协会，应当结合各自特点和优势，开展民族团结进步宣传教育和创建工作。
义务履行逐份记录核对
-/
def check_4959a571f2ad_29 : Rule :=
  ⟨"工会、共青团、妇联、文联、工商联、社科联、科协、残联、红十字会、消费者协会等社会团体和行业协会", .duty, "结合各自特点和优势，开展民族团结进步宣传教育和创建工作"⟩
theorem rule_4959a571f2ad_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_4959a571f2ad_29 s allSeen xs = positive check_4959a571f2ad_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4959a571f2ad_29 x) ∧
    (review check_4959a571f2ad_29 s allSeen xs = negative check_4959a571f2ad_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4959a571f2ad_29 xs = .no) :=
  ⟨positive_iff check_4959a571f2ad_29 s allSeen xs, negative_iff check_4959a571f2ad_29 s allSeen xs⟩
example : tests check_4959a571f2ad_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
