import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第二十六条（节选）　学校和其他教育机构应组织45周岁以上或教龄20年以上的教师至少每3年进行一次身体健康检查。
义务履行逐份记录核对
-/
def check_1f943f699e04_26 : Rule :=
  ⟨"学校和其他教育机构", .duty, "组织45周岁以上或教龄20年以上的教师至少每3年进行一次身体健康检查"⟩
theorem rule_1f943f699e04_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_1f943f699e04_26 s allSeen xs = positive check_1f943f699e04_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1f943f699e04_26 x) ∧
    (review check_1f943f699e04_26 s allSeen xs = negative check_1f943f699e04_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1f943f699e04_26 xs = .no) :=
  ⟨positive_iff check_1f943f699e04_26 s allSeen xs, negative_iff check_1f943f699e04_26 s allSeen xs⟩
example : tests check_1f943f699e04_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
