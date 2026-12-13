import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第六条（节选）　村民委员会应当在乡(镇)人民政府、街道办事处指导下，协助村民办理农村自建房建设有关手续；
义务履行逐份记录核对
-/
def check_f22978287496_6 : Rule :=
  ⟨"村民委员会", .duty, "在乡(镇)人民政府、街道办事处指导下，协助村民办理农村自建房建设有关手续"⟩
theorem rule_f22978287496_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_f22978287496_6 s allSeen xs = positive check_f22978287496_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f22978287496_6 x) ∧
    (review check_f22978287496_6 s allSeen xs = negative check_f22978287496_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f22978287496_6 xs = .no) :=
  ⟨positive_iff check_f22978287496_6 s allSeen xs, negative_iff check_f22978287496_6 s allSeen xs⟩
example : tests check_f22978287496_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
