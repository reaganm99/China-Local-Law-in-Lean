import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第七条（节选）　供水单位应当逐步将用水管控平台与水行政主管部门管理平台对接。
义务履行逐份记录核对
-/
def check_08883c70dd4b_7 : Rule :=
  ⟨"供水单位", .duty, "逐步将用水管控平台与水行政主管部门管理平台对接"⟩
theorem rule_08883c70dd4b_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_08883c70dd4b_7 s allSeen xs = positive check_08883c70dd4b_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_08883c70dd4b_7 x) ∧
    (review check_08883c70dd4b_7 s allSeen xs = negative check_08883c70dd4b_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_08883c70dd4b_7 xs = .no) :=
  ⟨positive_iff check_08883c70dd4b_7 s allSeen xs, negative_iff check_08883c70dd4b_7 s allSeen xs⟩
example : tests check_08883c70dd4b_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第二十七条（节选）　任何单位和个人有权对损坏海绵城市设施的行为进行劝阻、制止，并向海绵城市建设管理主管部门或者其他相关主管部门举报。
权利行使逐份记录核对
-/
def check_a9f786702985_27 : Rule :=
  ⟨"任何单位和个人", .right, "对损坏海绵城市设施的行为进行劝阻、制止，并向海绵城市建设管理主管部门或者其他相关主管部门举报"⟩
theorem rule_a9f786702985_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_a9f786702985_27 s allSeen xs = positive check_a9f786702985_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a9f786702985_27 x) ∧
    (review check_a9f786702985_27 s allSeen xs = negative check_a9f786702985_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a9f786702985_27 xs = .no) :=
  ⟨positive_iff check_a9f786702985_27 s allSeen xs, negative_iff check_a9f786702985_27 s allSeen xs⟩
example : tests check_a9f786702985_27 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

end LocalLaw.Supplement
