import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第三十条（节选）　市、区（市）人民政府及工业和信息化等部门应当通过官方网站公开与企业技术改造项目有关的发展规划、优惠政策和准入标准，加强政策宣传解读和动态更新，实现优惠政策精准直达。
义务履行逐份记录核对
-/
def check_0d83127593f6_30 : Rule :=
  ⟨"市、区（市）人民政府及工业和信息化等部门", .duty, "通过官方网站公开与企业技术改造项目有关的发展规划、优惠政策和准入标准，加强政策宣传解读和动态更新，实现优惠政策精准直达"⟩
theorem rule_0d83127593f6_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_0d83127593f6_30 s allSeen xs = positive check_0d83127593f6_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0d83127593f6_30 x) ∧
    (review check_0d83127593f6_30 s allSeen xs = negative check_0d83127593f6_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0d83127593f6_30 xs = .no) :=
  ⟨positive_iff check_0d83127593f6_30 s allSeen xs, negative_iff check_0d83127593f6_30 s allSeen xs⟩
example : tests check_0d83127593f6_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第二十四条（节选）　民政、文化和旅游等部门应当加强与大运河相关的地名文化遗产的保护、研究和传承，将符合条件的地名文化遗产依法列入非物质文化遗产保护范围。
义务履行逐份记录核对
-/
def check_fbddfb168f8a_24 : Rule :=
  ⟨"民政、文化和旅游等部门", .duty, "加强与大运河相关的地名文化遗产的保护、研究和传承，将符合条件的地名文化遗产依法列入非物质文化遗产保护范围"⟩
theorem rule_fbddfb168f8a_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_fbddfb168f8a_24 s allSeen xs = positive check_fbddfb168f8a_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fbddfb168f8a_24 x) ∧
    (review check_fbddfb168f8a_24 s allSeen xs = negative check_fbddfb168f8a_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fbddfb168f8a_24 xs = .no) :=
  ⟨positive_iff check_fbddfb168f8a_24 s allSeen xs, negative_iff check_fbddfb168f8a_24 s allSeen xs⟩
example : tests check_fbddfb168f8a_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
