import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第十三条（节选）　市容和环境卫生主管部门、镇人民政府、居（村）民委员会应当将责任区的具体范围和责任要求，书面告知责任人。
义务履行逐份记录核对
-/
def check_67478a49b90c_13 : Rule :=
  ⟨"市容和环境卫生主管部门、镇人民政府、居（村）民委员会", .duty, "将责任区的具体范围和责任要求，书面告知责任人"⟩
theorem rule_67478a49b90c_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_67478a49b90c_13 s allSeen xs = positive check_67478a49b90c_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_67478a49b90c_13 x) ∧
    (review check_67478a49b90c_13 s allSeen xs = negative check_67478a49b90c_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_67478a49b90c_13 xs = .no) :=
  ⟨positive_iff check_67478a49b90c_13 s allSeen xs, negative_iff check_67478a49b90c_13 s allSeen xs⟩
example : tests check_67478a49b90c_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第四十三条（节选）　有关专门委员会、常务委员会有关工作机构应当根据评估情况，向主任会议提交立法后评估报告。
义务履行逐份记录核对
-/
def check_212ad163d4c3_43 : Rule :=
  ⟨"有关专门委员会、常务委员会有关工作机构", .duty, "根据评估情况，向主任会议提交立法后评估报告"⟩
theorem rule_212ad163d4c3_43 (s allSeen : Fact) (xs : List Entry) :
    (review check_212ad163d4c3_43 s allSeen xs = positive check_212ad163d4c3_43.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_212ad163d4c3_43 x) ∧
    (review check_212ad163d4c3_43 s allSeen xs = negative check_212ad163d4c3_43.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_212ad163d4c3_43 xs = .no) :=
  ⟨positive_iff check_212ad163d4c3_43 s allSeen xs, negative_iff check_212ad163d4c3_43 s allSeen xs⟩
example : tests check_212ad163d4c3_43 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
