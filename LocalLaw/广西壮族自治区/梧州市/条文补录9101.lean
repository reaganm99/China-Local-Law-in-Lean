import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第十条（节选）　市、县（市、区）人民政府自然资源、住房和城乡建设等部门应当在城乡规划建设和城乡风貌提升改造中，结合实际融入岭南文化元素，塑造梧州特色的城乡风貌。
义务履行逐份记录核对
-/
def check_45404e6a94eb_10 : Rule :=
  ⟨"市、县（市、区）人民政府自然资源、住房和城乡建设等部门", .duty, "在城乡规划建设和城乡风貌提升改造中，结合实际融入岭南文化元素，塑造梧州特色的城乡风貌"⟩
theorem rule_45404e6a94eb_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_45404e6a94eb_10 s allSeen xs = positive check_45404e6a94eb_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_45404e6a94eb_10 x) ∧
    (review check_45404e6a94eb_10 s allSeen xs = negative check_45404e6a94eb_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_45404e6a94eb_10 xs = .no) :=
  ⟨positive_iff check_45404e6a94eb_10 s allSeen xs, negative_iff check_45404e6a94eb_10 s allSeen xs⟩
example : tests check_45404e6a94eb_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
