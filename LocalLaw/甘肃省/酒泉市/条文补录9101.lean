import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第四条（节选）　瓜州县人民政府应当在划定的锁阳城遗址保护范围和建设控制地带边界按照文物保护相关标准和技术规范设立明确的地理界标和明显的警示标志。
义务履行逐份记录核对
-/
def check_a9636c9b0856_4 : Rule :=
  ⟨"瓜州县人民政府", .duty, "在划定的锁阳城遗址保护范围和建设控制地带边界按照文物保护相关标准和技术规范设立明确的地理界标和明显的警示标志"⟩
theorem rule_a9636c9b0856_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_a9636c9b0856_4 s allSeen xs = positive check_a9636c9b0856_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a9636c9b0856_4 x) ∧
    (review check_a9636c9b0856_4 s allSeen xs = negative check_a9636c9b0856_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a9636c9b0856_4 xs = .no) :=
  ⟨positive_iff check_a9636c9b0856_4 s allSeen xs, negative_iff check_a9636c9b0856_4 s allSeen xs⟩
example : tests check_a9636c9b0856_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
