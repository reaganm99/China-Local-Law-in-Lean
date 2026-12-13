import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会常务委员会组成人员履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630a9fcc553ed2
原文节选
第四条（节选）　常委会组成人员应根据省人大常委会的工作安排，妥善处理履职工作和本职工作的关系，优先保证出席常委会会议。
义务履行逐份记录核对
-/
def check_9617f1cc44be_4 : Rule :=
  ⟨"常委会组成人员", .duty, "根据省人大常委会的工作安排，妥善处理履职工作和本职工作的关系，优先保证出席常委会会议"⟩
theorem rule_9617f1cc44be_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_9617f1cc44be_4 s allSeen xs = positive check_9617f1cc44be_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9617f1cc44be_4 x) ∧
    (review check_9617f1cc44be_4 s allSeen xs = negative check_9617f1cc44be_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9617f1cc44be_4 xs = .no) :=
  ⟨positive_iff check_9617f1cc44be_4 s allSeen xs, negative_iff check_9617f1cc44be_4 s allSeen xs⟩
example : tests check_9617f1cc44be_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第十二条（节选）　县、乡(镇)人民政府和村民委员会，不得留有机动草原。
禁止行为逐份记录核对
-/
def check_d4ff5d87c899_12 : Rule :=
  ⟨"县、乡(镇)人民政府和村民委员会", .ban, "留有机动草原"⟩
theorem rule_d4ff5d87c899_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_d4ff5d87c899_12 s allSeen xs = positive check_d4ff5d87c899_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d4ff5d87c899_12 x) ∧
    (review check_d4ff5d87c899_12 s allSeen xs = negative check_d4ff5d87c899_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d4ff5d87c899_12 xs = .no) :=
  ⟨positive_iff check_d4ff5d87c899_12 s allSeen xs, negative_iff check_d4ff5d87c899_12 s allSeen xs⟩
example : tests check_d4ff5d87c899_12 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第五十七条（节选）　运管机构应当公开办事制度，建立举报制度，接受社会和公民的监督；
义务履行逐份记录核对
-/
def check_2b44766a6920_57 : Rule :=
  ⟨"运管机构", .duty, "公开办事制度，建立举报制度，接受社会和公民的监督"⟩
theorem rule_2b44766a6920_57 (s allSeen : Fact) (xs : List Entry) :
    (review check_2b44766a6920_57 s allSeen xs = positive check_2b44766a6920_57.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2b44766a6920_57 x) ∧
    (review check_2b44766a6920_57 s allSeen xs = negative check_2b44766a6920_57.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2b44766a6920_57 xs = .no) :=
  ⟨positive_iff check_2b44766a6920_57 s allSeen xs, negative_iff check_2b44766a6920_57 s allSeen xs⟩
example : tests check_2b44766a6920_57 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
