import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第二十一条（节选）　市人民代表大会有关专门委员会或者常务委员会有关工作机构应当适时提前介入有关方面的法规草案起草工作，加强对立法工作进度和质量的监督检查。
义务履行逐份记录核对
-/
def check_689b32c685c6_21 : Rule :=
  ⟨"市人民代表大会有关专门委员会或者常务委员会有关工作机构", .duty, "适时提前介入有关方面的法规草案起草工作，加强对立法工作进度和质量的监督检查"⟩
theorem rule_689b32c685c6_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_689b32c685c6_21 s allSeen xs = positive check_689b32c685c6_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_689b32c685c6_21 x) ∧
    (review check_689b32c685c6_21 s allSeen xs = negative check_689b32c685c6_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_689b32c685c6_21 xs = .no) :=
  ⟨positive_iff check_689b32c685c6_21 s allSeen xs, negative_iff check_689b32c685c6_21 s allSeen xs⟩
example : tests check_689b32c685c6_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
