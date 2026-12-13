import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第三十三条（节选）　街道办事处、乡镇人民政府应当指导物业服务人开展应对工作，并给予物资和资金支持。
义务履行逐份记录核对
-/
def check_594403bd1123_33 : Rule :=
  ⟨"街道办事处、乡镇人民政府", .duty, "指导物业服务人开展应对工作，并给予物资和资金支持"⟩
theorem rule_594403bd1123_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_594403bd1123_33 s allSeen xs = positive check_594403bd1123_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_594403bd1123_33 x) ∧
    (review check_594403bd1123_33 s allSeen xs = negative check_594403bd1123_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_594403bd1123_33 xs = .no) :=
  ⟨positive_iff check_594403bd1123_33 s allSeen xs, negative_iff check_594403bd1123_33 s allSeen xs⟩
example : tests check_594403bd1123_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
