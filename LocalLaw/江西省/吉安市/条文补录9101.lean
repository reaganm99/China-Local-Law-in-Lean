import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第二十二条（节选）　安葬设施管理者或者经营者应当在骨灰安置完毕后出具骨灰安置证明。
义务履行逐份记录核对
-/
def check_2015f1aeed8e_22 : Rule :=
  ⟨"安葬设施管理者或者经营者", .duty, "在骨灰安置完毕后出具骨灰安置证明"⟩
theorem rule_2015f1aeed8e_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_2015f1aeed8e_22 s allSeen xs = positive check_2015f1aeed8e_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2015f1aeed8e_22 x) ∧
    (review check_2015f1aeed8e_22 s allSeen xs = negative check_2015f1aeed8e_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2015f1aeed8e_22 xs = .no) :=
  ⟨positive_iff check_2015f1aeed8e_22 s allSeen xs, negative_iff check_2015f1aeed8e_22 s allSeen xs⟩
example : tests check_2015f1aeed8e_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第二十四条（节选）　公墓和骨灰堂的经营者或者管理者应当根据火化证明或者其他合法证明提供墓位、骨灰安放格位。
义务履行逐份记录核对
-/
def check_2015f1aeed8e_24 : Rule :=
  ⟨"公墓和骨灰堂的经营者或者管理者", .duty, "根据火化证明或者其他合法证明提供墓位、骨灰安放格位"⟩
theorem rule_2015f1aeed8e_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_2015f1aeed8e_24 s allSeen xs = positive check_2015f1aeed8e_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2015f1aeed8e_24 x) ∧
    (review check_2015f1aeed8e_24 s allSeen xs = negative check_2015f1aeed8e_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2015f1aeed8e_24 xs = .no) :=
  ⟨positive_iff check_2015f1aeed8e_24 s allSeen xs, negative_iff check_2015f1aeed8e_24 s allSeen xs⟩
example : tests check_2015f1aeed8e_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第五十八条（节选）　常务委员会法制工作机构可以对有关具体问题的地方性法规询问，进行研究予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_66c67b599b06_58 : Rule :=
  ⟨"常务委员会法制工作机构", .permission, "对有关具体问题的地方性法规询问，进行研究予以答复，并报常务委员会备案"⟩
theorem rule_66c67b599b06_58 (s allSeen : Fact) (xs : List Entry) :
    (review check_66c67b599b06_58 s allSeen xs = positive check_66c67b599b06_58.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_66c67b599b06_58 x) ∧
    (review check_66c67b599b06_58 s allSeen xs = negative check_66c67b599b06_58.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_66c67b599b06_58 xs = .no) :=
  ⟨positive_iff check_66c67b599b06_58 s allSeen xs, negative_iff check_66c67b599b06_58 s allSeen xs⟩
example : tests check_66c67b599b06_58 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
