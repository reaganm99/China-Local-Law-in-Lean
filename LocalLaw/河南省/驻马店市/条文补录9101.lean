import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第六条（节选）　各级国家机关应当大力弘扬优秀企业家精神，增强尊重、信任、包容企业家的社会认同；
义务履行逐份记录核对
-/
def check_d031c4f9c2b2_6 : Rule :=
  ⟨"各级国家机关", .duty, "大力弘扬优秀企业家精神，增强尊重、信任、包容企业家的社会认同"⟩
theorem rule_d031c4f9c2b2_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_d031c4f9c2b2_6 s allSeen xs = positive check_d031c4f9c2b2_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d031c4f9c2b2_6 x) ∧
    (review check_d031c4f9c2b2_6 s allSeen xs = negative check_d031c4f9c2b2_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d031c4f9c2b2_6 xs = .no) :=
  ⟨positive_iff check_d031c4f9c2b2_6 s allSeen xs, negative_iff check_d031c4f9c2b2_6 s allSeen xs⟩
example : tests check_d031c4f9c2b2_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
