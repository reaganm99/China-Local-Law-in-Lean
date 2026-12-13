import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第三十一条（节选）　县（市、区）人民政府有关部门、乡（镇）人民政府应当对村庄内私搭乱建、乱堆乱放的行为进行清理。
义务履行逐份记录核对
-/
def check_9ba7285563b9_31 : Rule :=
  ⟨"县（市、区）人民政府有关部门、乡（镇）人民政府", .duty, "对村庄内私搭乱建、乱堆乱放的行为进行清理"⟩
theorem rule_9ba7285563b9_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_9ba7285563b9_31 s allSeen xs = positive check_9ba7285563b9_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9ba7285563b9_31 x) ∧
    (review check_9ba7285563b9_31 s allSeen xs = negative check_9ba7285563b9_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9ba7285563b9_31 xs = .no) :=
  ⟨positive_iff check_9ba7285563b9_31 s allSeen xs, negative_iff check_9ba7285563b9_31 s allSeen xs⟩
example : tests check_9ba7285563b9_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
