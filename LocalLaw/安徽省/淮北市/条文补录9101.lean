import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第四十六条（节选）　市、县人民政府及其城乡规划主管部门应当将城乡规划编制和修改以及容积率、用地性质等规划条件变更，纳入重大事项集体决策范围，实行决策事项终身负责制。
义务履行逐份记录核对
-/
def check_8f1c9dab5d9a_46 : Rule :=
  ⟨"市、县人民政府及其城乡规划主管部门", .duty, "将城乡规划编制和修改以及容积率、用地性质等规划条件变更，纳入重大事项集体决策范围，实行决策事项终身负责制"⟩
theorem rule_8f1c9dab5d9a_46 (s allSeen : Fact) (xs : List Entry) :
    (review check_8f1c9dab5d9a_46 s allSeen xs = positive check_8f1c9dab5d9a_46.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8f1c9dab5d9a_46 x) ∧
    (review check_8f1c9dab5d9a_46 s allSeen xs = negative check_8f1c9dab5d9a_46.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8f1c9dab5d9a_46 xs = .no) :=
  ⟨positive_iff check_8f1c9dab5d9a_46 s allSeen xs, negative_iff check_8f1c9dab5d9a_46 s allSeen xs⟩
example : tests check_8f1c9dab5d9a_46 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第二十条（节选）　镇人民政府、街道办事处、村（居）民委员会应当将文明行为促进工作与文明村镇、文明社区创建相结合，积极组织开展辖区单位文明共建、邻里互助等活动，促进村、社区和谐建设。
义务履行逐份记录核对
-/
def check_b46706248e9c_20 : Rule :=
  ⟨"镇人民政府、街道办事处、村（居）民委员会", .duty, "将文明行为促进工作与文明村镇、文明社区创建相结合，积极组织开展辖区单位文明共建、邻里互助等活动，促进村、社区和谐建设"⟩
theorem rule_b46706248e9c_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_b46706248e9c_20 s allSeen xs = positive check_b46706248e9c_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b46706248e9c_20 x) ∧
    (review check_b46706248e9c_20 s allSeen xs = negative check_b46706248e9c_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b46706248e9c_20 xs = .no) :=
  ⟨positive_iff check_b46706248e9c_20 s allSeen xs, negative_iff check_b46706248e9c_20 s allSeen xs⟩
example : tests check_b46706248e9c_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第二十二条（节选）　有关部门和单位应当为志愿者和志愿服务组织开展志愿服务活动提供必要的便利和保障。
义务履行逐份记录核对
-/
def check_b46706248e9c_22 : Rule :=
  ⟨"有关部门和单位", .duty, "为志愿者和志愿服务组织开展志愿服务活动提供必要的便利和保障"⟩
theorem rule_b46706248e9c_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_b46706248e9c_22 s allSeen xs = positive check_b46706248e9c_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b46706248e9c_22 x) ∧
    (review check_b46706248e9c_22 s allSeen xs = negative check_b46706248e9c_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b46706248e9c_22 xs = .no) :=
  ⟨positive_iff check_b46706248e9c_22 s allSeen xs, negative_iff check_b46706248e9c_22 s allSeen xs⟩
example : tests check_b46706248e9c_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
