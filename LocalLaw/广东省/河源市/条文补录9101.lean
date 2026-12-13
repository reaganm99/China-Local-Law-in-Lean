import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第二十六条（节选）　文化行政主管部门应当会同有关部门为保护管理责任人日常履职提供指导和帮助，定期组织开展专业培训，提高保护管理责任人的保护管理能力。
义务履行逐份记录核对
-/
def check_3639ae57cd04_26 : Rule :=
  ⟨"文化行政主管部门", .duty, "会同有关部门为保护管理责任人日常履职提供指导和帮助，定期组织开展专业培训，提高保护管理责任人的保护管理能力"⟩
theorem rule_3639ae57cd04_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_3639ae57cd04_26 s allSeen xs = positive check_3639ae57cd04_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3639ae57cd04_26 x) ∧
    (review check_3639ae57cd04_26 s allSeen xs = negative check_3639ae57cd04_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3639ae57cd04_26 xs = .no) :=
  ⟨positive_iff check_3639ae57cd04_26 s allSeen xs, negative_iff check_3639ae57cd04_26 s allSeen xs⟩
example : tests check_3639ae57cd04_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第三十条（节选）　各级人民政府可以采取奖励或者补助等方式，支持列入保护名录的革命旧址的日常维护修缮等工作。
可选行为逐份记录核对
-/
def check_3639ae57cd04_30 : Rule :=
  ⟨"各级人民政府", .permission, "采取奖励或者补助等方式，支持列入保护名录的革命旧址的日常维护修缮等工作"⟩
theorem rule_3639ae57cd04_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_3639ae57cd04_30 s allSeen xs = positive check_3639ae57cd04_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3639ae57cd04_30 x) ∧
    (review check_3639ae57cd04_30 s allSeen xs = negative check_3639ae57cd04_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3639ae57cd04_30 xs = .no) :=
  ⟨positive_iff check_3639ae57cd04_30 s allSeen xs, negative_iff check_3639ae57cd04_30 s allSeen xs⟩
example : tests check_3639ae57cd04_30 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
