import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第十三条（节选）　代表团可以分设若干代表小组，代表团团长或者副团长组织代表小组会议推选小组召集人。
可选行为逐份记录核对
-/
def check_b6a7b4277352_13 : Rule :=
  ⟨"代表团", .permission, "分设若干代表小组，代表团团长或者副团长组织代表小组会议推选小组召集人"⟩
theorem rule_b6a7b4277352_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_b6a7b4277352_13 s allSeen xs = positive check_b6a7b4277352_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b6a7b4277352_13 x) ∧
    (review check_b6a7b4277352_13 s allSeen xs = negative check_b6a7b4277352_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b6a7b4277352_13 xs = .no) :=
  ⟨positive_iff check_b6a7b4277352_13 s allSeen xs, negative_iff check_b6a7b4277352_13 s allSeen xs⟩
example : tests check_b6a7b4277352_13 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第十四条（节选）　市人民代表大会及其常务委员会可以根据区域协调发展的需要，与其他设区的市协同制定地方性法规，在本行政区域或者有关区域内实施。
可选行为逐份记录核对
-/
def check_832ca0ef4d41_14 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .permission, "根据区域协调发展的需要，与其他设区的市协同制定地方性法规，在本行政区域或者有关区域内实施"⟩
theorem rule_832ca0ef4d41_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_832ca0ef4d41_14 s allSeen xs = positive check_832ca0ef4d41_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_832ca0ef4d41_14 x) ∧
    (review check_832ca0ef4d41_14 s allSeen xs = negative check_832ca0ef4d41_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_832ca0ef4d41_14 xs = .no) :=
  ⟨positive_iff check_832ca0ef4d41_14 s allSeen xs, negative_iff check_832ca0ef4d41_14 s allSeen xs⟩
example : tests check_832ca0ef4d41_14 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
