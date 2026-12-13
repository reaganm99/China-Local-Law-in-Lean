import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第五十条（节选）　市人民政府可以根据本条例，制定相关配套实施规定。
可选行为逐份记录核对
-/
def check_751fefcb07a5_50 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例，制定相关配套实施规定"⟩
theorem rule_751fefcb07a5_50 (s allSeen : Fact) (xs : List Entry) :
    (review check_751fefcb07a5_50 s allSeen xs = positive check_751fefcb07a5_50.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_751fefcb07a5_50 x) ∧
    (review check_751fefcb07a5_50 s allSeen xs = negative check_751fefcb07a5_50.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_751fefcb07a5_50 xs = .no) :=
  ⟨positive_iff check_751fefcb07a5_50 s allSeen xs, negative_iff check_751fefcb07a5_50 s allSeen xs⟩
example : tests check_751fefcb07a5_50 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第十六条（节选）　居民、村民应当关爱空巢老人、留守儿童和外来务工人员的未成年子女，主动参与社区、乡村的美化、清洁等公益性活动。
义务履行逐份记录核对
-/
def check_f5baf8e9b95c_16 : Rule :=
  ⟨"居民、村民", .duty, "关爱空巢老人、留守儿童和外来务工人员的未成年子女，主动参与社区、乡村的美化、清洁等公益性活动"⟩
theorem rule_f5baf8e9b95c_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_f5baf8e9b95c_16 s allSeen xs = positive check_f5baf8e9b95c_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f5baf8e9b95c_16 x) ∧
    (review check_f5baf8e9b95c_16 s allSeen xs = negative check_f5baf8e9b95c_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f5baf8e9b95c_16 xs = .no) :=
  ⟨positive_iff check_f5baf8e9b95c_16 s allSeen xs, negative_iff check_f5baf8e9b95c_16 s allSeen xs⟩
example : tests check_f5baf8e9b95c_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第二十二条（节选）　许昌市、禹州市人民政府应当通过网络、广播、电视、报刊等开展钧瓷文化宣传。
义务履行逐份记录核对
-/
def check_947351cf4aa2_22 : Rule :=
  ⟨"许昌市、禹州市人民政府", .duty, "通过网络、广播、电视、报刊等开展钧瓷文化宣传"⟩
theorem rule_947351cf4aa2_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_947351cf4aa2_22 s allSeen xs = positive check_947351cf4aa2_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_947351cf4aa2_22 x) ∧
    (review check_947351cf4aa2_22 s allSeen xs = negative check_947351cf4aa2_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_947351cf4aa2_22 xs = .no) :=
  ⟨positive_iff check_947351cf4aa2_22 s allSeen xs, negative_iff check_947351cf4aa2_22 s allSeen xs⟩
example : tests check_947351cf4aa2_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
