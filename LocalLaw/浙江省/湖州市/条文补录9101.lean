import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第十七条（节选）　市、区县人民政府应当在能源、工业、建筑、交通、农业、居民生活等领域,运用碳金融工具促进碳减排,推动实现碳达峰碳中和目标。
义务履行逐份记录核对
-/
def check_27125dec9468_17 : Rule :=
  ⟨"市、区县人民政府", .duty, "在能源、工业、建筑、交通、农业、居民生活等领域,运用碳金融工具促进碳减排,推动实现碳达峰碳中和目标"⟩
theorem rule_27125dec9468_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_27125dec9468_17 s allSeen xs = positive check_27125dec9468_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_27125dec9468_17 x) ∧
    (review check_27125dec9468_17 s allSeen xs = negative check_27125dec9468_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_27125dec9468_17 xs = .no) :=
  ⟨positive_iff check_27125dec9468_17 s allSeen xs, negative_iff check_27125dec9468_17 s allSeen xs⟩
example : tests check_27125dec9468_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
