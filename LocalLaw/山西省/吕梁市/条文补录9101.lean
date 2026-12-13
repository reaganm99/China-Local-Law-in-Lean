import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文节选
第八条（节选）　排污单位应当削减和控制依法分解到本单位的重点大气污染物排放总量控制指标。
义务履行逐份记录核对
-/
def check_b0b99f4349c8_8 : Rule :=
  ⟨"排污单位", .duty, "削减和控制依法分解到本单位的重点大气污染物排放总量控制指标"⟩
theorem rule_b0b99f4349c8_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_b0b99f4349c8_8 s allSeen xs = positive check_b0b99f4349c8_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b0b99f4349c8_8 x) ∧
    (review check_b0b99f4349c8_8 s allSeen xs = negative check_b0b99f4349c8_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b0b99f4349c8_8 xs = .no) :=
  ⟨positive_iff check_b0b99f4349c8_8 s allSeen xs, negative_iff check_b0b99f4349c8_8 s allSeen xs⟩
example : tests check_b0b99f4349c8_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吕梁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、科学技术协会、红十字会、残疾人联合会等群团组织，应当在各自职责范围内做好相关的志愿服务工作。
义务履行逐份记录核对
-/
def check_7909668449e0_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、科学技术协会、红十字会、残疾人联合会等群团组织", .duty, "在各自职责范围内做好相关的志愿服务工作"⟩
theorem rule_7909668449e0_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_7909668449e0_6 s allSeen xs = positive check_7909668449e0_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7909668449e0_6 x) ∧
    (review check_7909668449e0_6 s allSeen xs = negative check_7909668449e0_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7909668449e0_6 xs = .no) :=
  ⟨positive_iff check_7909668449e0_6 s allSeen xs, negative_iff check_7909668449e0_6 s allSeen xs⟩
example : tests check_7909668449e0_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
