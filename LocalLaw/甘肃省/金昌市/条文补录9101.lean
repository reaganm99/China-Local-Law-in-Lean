import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第十三条（节选）　县（区）市容和环境卫生管理部门应当会同相关部门合理划分责任区域。
义务履行逐份记录核对
-/
def check_70b5883bd33c_13 : Rule :=
  ⟨"县（区）市容和环境卫生管理部门", .duty, "会同相关部门合理划分责任区域"⟩
theorem rule_70b5883bd33c_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_70b5883bd33c_13 s allSeen xs = positive check_70b5883bd33c_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_70b5883bd33c_13 x) ∧
    (review check_70b5883bd33c_13 s allSeen xs = negative check_70b5883bd33c_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_70b5883bd33c_13 xs = .no) :=
  ⟨positive_iff check_70b5883bd33c_13 s allSeen xs, negative_iff check_70b5883bd33c_13 s allSeen xs⟩
example : tests check_70b5883bd33c_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第七条（节选）　工会、共青团、妇联等人民团体，应当在联系和服务的群众中做好文明行为促进工作。
义务履行逐份记录核对
-/
def check_50a9c0b106b1_7 : Rule :=
  ⟨"工会、共青团、妇联等人民团体", .duty, "在联系和服务的群众中做好文明行为促进工作"⟩
theorem rule_50a9c0b106b1_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_50a9c0b106b1_7 s allSeen xs = positive check_50a9c0b106b1_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_50a9c0b106b1_7 x) ∧
    (review check_50a9c0b106b1_7 s allSeen xs = negative check_50a9c0b106b1_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_50a9c0b106b1_7 xs = .no) :=
  ⟨positive_iff check_50a9c0b106b1_7 s allSeen xs, negative_iff check_50a9c0b106b1_7 s allSeen xs⟩
example : tests check_50a9c0b106b1_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
