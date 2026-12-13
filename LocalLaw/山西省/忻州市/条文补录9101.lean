import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第三十八条（节选）　市人民政府可以根据本条例制定实施办法。
可选行为逐份记录核对
-/
def check_0862ef7bf1b2_38 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施办法"⟩
theorem rule_0862ef7bf1b2_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_0862ef7bf1b2_38 s allSeen xs = positive check_0862ef7bf1b2_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0862ef7bf1b2_38 x) ∧
    (review check_0862ef7bf1b2_38 s allSeen xs = negative check_0862ef7bf1b2_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0862ef7bf1b2_38 xs = .no) :=
  ⟨positive_iff check_0862ef7bf1b2_38 s allSeen xs, negative_iff check_0862ef7bf1b2_38 s allSeen xs⟩
example : tests check_0862ef7bf1b2_38 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第三十条（节选）　有关专门委员会和常务委员会工作机构应当汇总整理常务委员会组成人员的审议意见，向主任会议报告。
义务履行逐份记录核对
-/
def check_8c9aadab148a_30 : Rule :=
  ⟨"有关专门委员会和常务委员会工作机构", .duty, "汇总整理常务委员会组成人员的审议意见，向主任会议报告"⟩
theorem rule_8c9aadab148a_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_8c9aadab148a_30 s allSeen xs = positive check_8c9aadab148a_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8c9aadab148a_30 x) ∧
    (review check_8c9aadab148a_30 s allSeen xs = negative check_8c9aadab148a_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8c9aadab148a_30 xs = .no) :=
  ⟨positive_iff check_8c9aadab148a_30 s allSeen xs, negative_iff check_8c9aadab148a_30 s allSeen xs⟩
example : tests check_8c9aadab148a_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
