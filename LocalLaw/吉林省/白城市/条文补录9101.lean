import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第二十三条（节选）　公民、法人或者其他组织应当遵守法律法规，维护城市管理秩序，积极参与城市管理相关活动。
义务履行逐份记录核对
-/
def check_3bc1c66bd82d_23 : Rule :=
  ⟨"公民、法人或者其他组织", .duty, "遵守法律法规，维护城市管理秩序，积极参与城市管理相关活动"⟩
theorem rule_3bc1c66bd82d_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_3bc1c66bd82d_23 s allSeen xs = positive check_3bc1c66bd82d_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3bc1c66bd82d_23 x) ∧
    (review check_3bc1c66bd82d_23 s allSeen xs = negative check_3bc1c66bd82d_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3bc1c66bd82d_23 xs = .no) :=
  ⟨positive_iff check_3bc1c66bd82d_23 s allSeen xs, negative_iff check_3bc1c66bd82d_23 s allSeen xs⟩
example : tests check_3bc1c66bd82d_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
