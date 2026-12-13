import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第四十六条（节选）　市人民政府可以依照本条例制定具体实施办法。
可选行为逐份记录核对
-/
def check_075d1a84ec31_46 : Rule :=
  ⟨"市人民政府", .permission, "依照本条例制定具体实施办法"⟩
theorem rule_075d1a84ec31_46 (s allSeen : Fact) (xs : List Entry) :
    (review check_075d1a84ec31_46 s allSeen xs = positive check_075d1a84ec31_46.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_075d1a84ec31_46 x) ∧
    (review check_075d1a84ec31_46 s allSeen xs = negative check_075d1a84ec31_46.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_075d1a84ec31_46 xs = .no) :=
  ⟨positive_iff check_075d1a84ec31_46 s allSeen xs, negative_iff check_075d1a84ec31_46 s allSeen xs⟩
example : tests check_075d1a84ec31_46 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第四十二条（节选）　市人民政府可以依照本条例制定具体实施办法。
可选行为逐份记录核对
-/
def check_8fc54c951ed8_42 : Rule :=
  ⟨"市人民政府", .permission, "依照本条例制定具体实施办法"⟩
theorem rule_8fc54c951ed8_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_8fc54c951ed8_42 s allSeen xs = positive check_8fc54c951ed8_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8fc54c951ed8_42 x) ∧
    (review check_8fc54c951ed8_42 s allSeen xs = negative check_8fc54c951ed8_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8fc54c951ed8_42 xs = .no) :=
  ⟨positive_iff check_8fc54c951ed8_42 s allSeen xs, negative_iff check_8fc54c951ed8_42 s allSeen xs⟩
example : tests check_8fc54c951ed8_42 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第九条（节选）　红旗渠保护管理相关部门及其工作人员，应当依法行政，文明服务，提高保护管理水平。
义务履行逐份记录核对
-/
def check_b7491f1d1ecf_9 : Rule :=
  ⟨"红旗渠保护管理相关部门及其工作人员", .duty, "依法行政，文明服务，提高保护管理水平"⟩
theorem rule_b7491f1d1ecf_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_b7491f1d1ecf_9 s allSeen xs = positive check_b7491f1d1ecf_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b7491f1d1ecf_9 x) ∧
    (review check_b7491f1d1ecf_9 s allSeen xs = negative check_b7491f1d1ecf_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b7491f1d1ecf_9 xs = .no) :=
  ⟨positive_iff check_b7491f1d1ecf_9 s allSeen xs, negative_iff check_b7491f1d1ecf_9 s allSeen xs⟩
example : tests check_b7491f1d1ecf_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
