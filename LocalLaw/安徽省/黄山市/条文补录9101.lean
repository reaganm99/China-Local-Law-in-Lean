import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第十七条（节选）　市、县（区）人民政府及其有关部门、精神文明建设工作机构应当深化群众性精神文明创建活动，将社会公德、职业道德、家庭美德、个人品德建设贯穿文明城市、文明村镇、文明单位、文明校园、文明家庭等创建活动全过程。
义务履行逐份记录核对
-/
def check_96bf4bd3dc1d_17 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门、精神文明建设工作机构", .duty, "深化群众性精神文明创建活动，将社会公德、职业道德、家庭美德、个人品德建设贯穿文明城市、文明村镇、文明单位、文明校园、文明家庭等创建活动全过程"⟩
theorem rule_96bf4bd3dc1d_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_96bf4bd3dc1d_17 s allSeen xs = positive check_96bf4bd3dc1d_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_96bf4bd3dc1d_17 x) ∧
    (review check_96bf4bd3dc1d_17 s allSeen xs = negative check_96bf4bd3dc1d_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_96bf4bd3dc1d_17 xs = .no) :=
  ⟨positive_iff check_96bf4bd3dc1d_17 s allSeen xs, negative_iff check_96bf4bd3dc1d_17 s allSeen xs⟩
example : tests check_96bf4bd3dc1d_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
