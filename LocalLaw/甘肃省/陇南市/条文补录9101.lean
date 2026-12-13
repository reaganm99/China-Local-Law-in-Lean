import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第十条（节选）　市人民代表大会有关专门委员会、常务委员会法制工作机构或者其他工作机构应当提前参与有关方面的法规草案起草工作；
义务履行逐份记录核对
-/
def check_344d81a25f43_10 : Rule :=
  ⟨"市人民代表大会有关专门委员会、常务委员会法制工作机构或者其他工作机构", .duty, "提前参与有关方面的法规草案起草工作"⟩
theorem rule_344d81a25f43_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_344d81a25f43_10 s allSeen xs = positive check_344d81a25f43_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_344d81a25f43_10 x) ∧
    (review check_344d81a25f43_10 s allSeen xs = negative check_344d81a25f43_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_344d81a25f43_10 xs = .no) :=
  ⟨positive_iff check_344d81a25f43_10 s allSeen xs, negative_iff check_344d81a25f43_10 s allSeen xs⟩
example : tests check_344d81a25f43_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第六十三条（节选）　市人民代表大会常务委员会法制工作机构应当在规定的期限内将主任会议决定报省人民代表大会法制委员会、有关专门委员会。
义务履行逐份记录核对
-/
def check_344d81a25f43_63 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", .duty, "在规定的期限内将主任会议决定报省人民代表大会法制委员会、有关专门委员会"⟩
theorem rule_344d81a25f43_63 (s allSeen : Fact) (xs : List Entry) :
    (review check_344d81a25f43_63 s allSeen xs = positive check_344d81a25f43_63.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_344d81a25f43_63 x) ∧
    (review check_344d81a25f43_63 s allSeen xs = negative check_344d81a25f43_63.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_344d81a25f43_63 xs = .no) :=
  ⟨positive_iff check_344d81a25f43_63 s allSeen xs, negative_iff check_344d81a25f43_63 s allSeen xs⟩
example : tests check_344d81a25f43_63 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
