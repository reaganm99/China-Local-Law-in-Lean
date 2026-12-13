import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第三十四条（节选）　开发区内企业应执行国家关于劳动保险和劳动安全卫生的有关规定，保证职工在文明、安全、卫生的条件下进行生产工作。
义务履行逐份记录核对
-/
def check_9c7d64412b9d_34 : Rule :=
  ⟨"开发区内企业", .duty, "执行国家关于劳动保险和劳动安全卫生的有关规定，保证职工在文明、安全、卫生的条件下进行生产工作"⟩
theorem rule_9c7d64412b9d_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_9c7d64412b9d_34 s allSeen xs = positive check_9c7d64412b9d_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9c7d64412b9d_34 x) ∧
    (review check_9c7d64412b9d_34 s allSeen xs = negative check_9c7d64412b9d_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9c7d64412b9d_34 xs = .no) :=
  ⟨positive_iff check_9c7d64412b9d_34 s allSeen xs, negative_iff check_9c7d64412b9d_34 s allSeen xs⟩
example : tests check_9c7d64412b9d_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
