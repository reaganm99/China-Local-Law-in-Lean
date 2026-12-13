import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第三十条（节选）　国家机关、企业事业单位应当把诚信文化教育纳入本系统、本单位日常培训、管理服务等活动，加强信用建设政策法规、信用知识和典型案例宣传教育，增强诚信意识。
义务履行逐份记录核对
-/
def check_409d5a319aa2_30 : Rule :=
  ⟨"国家机关、企业事业单位", .duty, "把诚信文化教育纳入本系统、本单位日常培训、管理服务等活动，加强信用建设政策法规、信用知识和典型案例宣传教育，增强诚信意识"⟩
theorem rule_409d5a319aa2_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_409d5a319aa2_30 s allSeen xs = positive check_409d5a319aa2_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_409d5a319aa2_30 x) ∧
    (review check_409d5a319aa2_30 s allSeen xs = negative check_409d5a319aa2_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_409d5a319aa2_30 xs = .no) :=
  ⟨positive_iff check_409d5a319aa2_30 s allSeen xs, negative_iff check_409d5a319aa2_30 s allSeen xs⟩
example : tests check_409d5a319aa2_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
