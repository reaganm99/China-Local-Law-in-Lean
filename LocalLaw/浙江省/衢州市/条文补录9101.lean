import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第四条（节选）　市、县（市、区）人民政府、监察委员会、人民法院、人民检察院和乡（镇）人民政府、街道办事处以及人民团体，应当参与、支持、配合人大代表联络站建设和工作，通过人大代表联络站密切同人大代表、人民群众的联系。
义务履行逐份记录核对
-/
def check_599152f2ac93_4 : Rule :=
  ⟨"市、县（市、区）人民政府、监察委员会、人民法院、人民检察院和乡（镇）人民政府、街道办事处以及人民团体", .duty, "参与、支持、配合人大代表联络站建设和工作，通过人大代表联络站密切同人大代表、人民群众的联系"⟩
theorem rule_599152f2ac93_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_599152f2ac93_4 s allSeen xs = positive check_599152f2ac93_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_599152f2ac93_4 x) ∧
    (review check_599152f2ac93_4 s allSeen xs = negative check_599152f2ac93_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_599152f2ac93_4 xs = .no) :=
  ⟨positive_iff check_599152f2ac93_4 s allSeen xs, negative_iff check_599152f2ac93_4 s allSeen xs⟩
example : tests check_599152f2ac93_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第二十八条（节选）　供电、供水等单位不得为未取得宅基地用地审批和乡村建设规划许可的建设农村住房施工活动提供供电、供水服务。
禁止行为逐份记录核对
-/
def check_b7005fb61a04_28 : Rule :=
  ⟨"供电、供水等单位", .ban, "为未取得宅基地用地审批和乡村建设规划许可的建设农村住房施工活动提供供电、供水服务"⟩
theorem rule_b7005fb61a04_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_b7005fb61a04_28 s allSeen xs = positive check_b7005fb61a04_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b7005fb61a04_28 x) ∧
    (review check_b7005fb61a04_28 s allSeen xs = negative check_b7005fb61a04_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b7005fb61a04_28 xs = .no) :=
  ⟨positive_iff check_b7005fb61a04_28 s allSeen xs, negative_iff check_b7005fb61a04_28 s allSeen xs⟩
example : tests check_b7005fb61a04_28 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第三十六条（节选）　市、县（市、区）住房和城乡建设部门应当利用数字信息技术等手段，提高历史文化街区保护利用管理的智能化水平。
义务履行逐份记录核对
-/
def check_4b0f51f78fb4_36 : Rule :=
  ⟨"市、县（市、区）住房和城乡建设部门", .duty, "利用数字信息技术等手段，提高历史文化街区保护利用管理的智能化水平"⟩
theorem rule_4b0f51f78fb4_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_4b0f51f78fb4_36 s allSeen xs = positive check_4b0f51f78fb4_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4b0f51f78fb4_36 x) ∧
    (review check_4b0f51f78fb4_36 s allSeen xs = negative check_4b0f51f78fb4_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4b0f51f78fb4_36 xs = .no) :=
  ⟨positive_iff check_4b0f51f78fb4_36 s allSeen xs, negative_iff check_4b0f51f78fb4_36 s allSeen xs⟩
example : tests check_4b0f51f78fb4_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
