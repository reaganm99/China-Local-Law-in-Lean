import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第十三条（节选）　养犬主管部门应当在收到养犬登记申办材料后当场作出决定。
义务履行逐份记录核对
-/
def check_4b009fa80391_13 : Rule :=
  ⟨"养犬主管部门", .duty, "在收到养犬登记申办材料后当场作出决定"⟩
theorem rule_4b009fa80391_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_4b009fa80391_13 s allSeen xs = positive check_4b009fa80391_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4b009fa80391_13 x) ∧
    (review check_4b009fa80391_13 s allSeen xs = negative check_4b009fa80391_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4b009fa80391_13 xs = .no) :=
  ⟨positive_iff check_4b009fa80391_13 s allSeen xs, negative_iff check_4b009fa80391_13 s allSeen xs⟩
example : tests check_4b009fa80391_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第九条（节选）　市、县（市、区）人民政府及其文化旅游等部门应当在婺剧宣传周期间，组织开展婺剧传播推广、展示展演、参观体验等活动，提高婺剧文化影响力。
义务履行逐份记录核对
-/
def check_cf9ac6fcf076_9 : Rule :=
  ⟨"市、县（市、区）人民政府及其文化旅游等部门", .duty, "在婺剧宣传周期间，组织开展婺剧传播推广、展示展演、参观体验等活动，提高婺剧文化影响力"⟩
theorem rule_cf9ac6fcf076_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_cf9ac6fcf076_9 s allSeen xs = positive check_cf9ac6fcf076_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cf9ac6fcf076_9 x) ∧
    (review check_cf9ac6fcf076_9 s allSeen xs = negative check_cf9ac6fcf076_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cf9ac6fcf076_9 xs = .no) :=
  ⟨positive_iff check_cf9ac6fcf076_9 s allSeen xs, negative_iff check_cf9ac6fcf076_9 s allSeen xs⟩
example : tests check_cf9ac6fcf076_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
