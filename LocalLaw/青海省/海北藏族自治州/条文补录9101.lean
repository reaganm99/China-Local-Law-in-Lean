import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第十二条（节选）　州、县人民政府应当以生态环境质量持续改善为目标，严格依法依规守住生态保护红线、环境质量底线、资源利用上线，实施生态环境分区管控和生态环境准入清单管理。
义务履行逐份记录核对
-/
def check_5f7d6001e15f_12 : Rule :=
  ⟨"州、县人民政府", .duty, "以生态环境质量持续改善为目标，严格依法依规守住生态保护红线、环境质量底线、资源利用上线，实施生态环境分区管控和生态环境准入清单管理"⟩
theorem rule_5f7d6001e15f_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_5f7d6001e15f_12 s allSeen xs = positive check_5f7d6001e15f_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5f7d6001e15f_12 x) ∧
    (review check_5f7d6001e15f_12 s allSeen xs = negative check_5f7d6001e15f_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5f7d6001e15f_12 xs = .no) :=
  ⟨positive_iff check_5f7d6001e15f_12 s allSeen xs, negative_iff check_5f7d6001e15f_12 s allSeen xs⟩
example : tests check_5f7d6001e15f_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第二十二条（节选）　州、县人民政府应当探索建立以行政区为单元的生态产品价值核算制度体系，适时对生态产品价值进行统计核算并发布核算结果。
义务履行逐份记录核对
-/
def check_5f7d6001e15f_22 : Rule :=
  ⟨"州、县人民政府", .duty, "探索建立以行政区为单元的生态产品价值核算制度体系，适时对生态产品价值进行统计核算并发布核算结果"⟩
theorem rule_5f7d6001e15f_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_5f7d6001e15f_22 s allSeen xs = positive check_5f7d6001e15f_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5f7d6001e15f_22 x) ∧
    (review check_5f7d6001e15f_22 s allSeen xs = negative check_5f7d6001e15f_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5f7d6001e15f_22 xs = .no) :=
  ⟨positive_iff check_5f7d6001e15f_22 s allSeen xs, negative_iff check_5f7d6001e15f_22 s allSeen xs⟩
example : tests check_5f7d6001e15f_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
