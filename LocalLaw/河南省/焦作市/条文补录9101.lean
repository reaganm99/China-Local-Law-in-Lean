import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第五十条（节选）　市、县（市、区）、乡（镇）人民政府应当根据需要在交通枢纽站、公路服务区、文旅小镇、旅游集散地等设置旅游信息咨询中心，无偿为旅游者提供服务。
义务履行逐份记录核对
-/
def check_0c77b42616b3_50 : Rule :=
  ⟨"市、县（市、区）、乡（镇）人民政府", .duty, "根据需要在交通枢纽站、公路服务区、文旅小镇、旅游集散地等设置旅游信息咨询中心，无偿为旅游者提供服务"⟩
theorem rule_0c77b42616b3_50 (s allSeen : Fact) (xs : List Entry) :
    (review check_0c77b42616b3_50 s allSeen xs = positive check_0c77b42616b3_50.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0c77b42616b3_50 x) ∧
    (review check_0c77b42616b3_50 s allSeen xs = negative check_0c77b42616b3_50.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0c77b42616b3_50 xs = .no) :=
  ⟨positive_iff check_0c77b42616b3_50 s allSeen xs, negative_iff check_0c77b42616b3_50 s allSeen xs⟩
example : tests check_0c77b42616b3_50 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第三十七条（节选）　市、县（市）、乡镇人民政府应当向本级人民代表大会常务委员会或者乡镇人民代表大会报告国土空间规划的实施情况，并接受监督。
义务履行逐份记录核对
-/
def check_ad3f4c51018f_37 : Rule :=
  ⟨"市、县（市）、乡镇人民政府", .duty, "向本级人民代表大会常务委员会或者乡镇人民代表大会报告国土空间规划的实施情况，并接受监督"⟩
theorem rule_ad3f4c51018f_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_ad3f4c51018f_37 s allSeen xs = positive check_ad3f4c51018f_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ad3f4c51018f_37 x) ∧
    (review check_ad3f4c51018f_37 s allSeen xs = negative check_ad3f4c51018f_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ad3f4c51018f_37 xs = .no) :=
  ⟨positive_iff check_ad3f4c51018f_37 s allSeen xs, negative_iff check_ad3f4c51018f_37 s allSeen xs⟩
example : tests check_ad3f4c51018f_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
