import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第二十一条（节选）　市和相关区人民政府应当建立健全有利于农民收入稳定增长的机制，支持农民专业合作社、家庭农场和涉农企业、电子商务企业、农业专业化社会化服务组织等以多种方式与农民建立紧密型利益联结机制，促进农民共享全产业链增值收益；
义务履行逐份记录核对
-/
def check_a8975c7c9aa4_21 : Rule :=
  ⟨"市和相关区人民政府", .duty, "建立健全有利于农民收入稳定增长的机制，支持农民专业合作社、家庭农场和涉农企业、电子商务企业、农业专业化社会化服务组织等以多种方式与农民建立紧密型利益联结机制，促进农民共享全产业链增值收益"⟩
theorem rule_a8975c7c9aa4_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_a8975c7c9aa4_21 s allSeen xs = positive check_a8975c7c9aa4_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a8975c7c9aa4_21 x) ∧
    (review check_a8975c7c9aa4_21 s allSeen xs = negative check_a8975c7c9aa4_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a8975c7c9aa4_21 xs = .no) :=
  ⟨positive_iff check_a8975c7c9aa4_21 s allSeen xs, negative_iff check_a8975c7c9aa4_21 s allSeen xs⟩
example : tests check_a8975c7c9aa4_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
