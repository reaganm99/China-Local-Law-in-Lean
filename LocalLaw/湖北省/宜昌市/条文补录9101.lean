import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第五十六条（节选）　常务委员会工作机构可以对市人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_661ebb005e7d_56 : Rule :=
  ⟨"常务委员会工作机构", .permission, "对市人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案"⟩
theorem rule_661ebb005e7d_56 (s allSeen : Fact) (xs : List Entry) :
    (review check_661ebb005e7d_56 s allSeen xs = positive check_661ebb005e7d_56.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_661ebb005e7d_56 x) ∧
    (review check_661ebb005e7d_56 s allSeen xs = negative check_661ebb005e7d_56.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_661ebb005e7d_56 xs = .no) :=
  ⟨positive_iff check_661ebb005e7d_56 s allSeen xs, negative_iff check_661ebb005e7d_56 s allSeen xs⟩
example : tests check_661ebb005e7d_56 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第二十四条（节选）　任何单位和个人有权对损坏海绵城市设施的行为进行劝阻、制止，并向城市管理部门或者其他部门举报。
权利行使逐份记录核对
-/
def check_1c53010df2f2_24 : Rule :=
  ⟨"任何单位和个人", .right, "对损坏海绵城市设施的行为进行劝阻、制止，并向城市管理部门或者其他部门举报"⟩
theorem rule_1c53010df2f2_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c53010df2f2_24 s allSeen xs = positive check_1c53010df2f2_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c53010df2f2_24 x) ∧
    (review check_1c53010df2f2_24 s allSeen xs = negative check_1c53010df2f2_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c53010df2f2_24 xs = .no) :=
  ⟨positive_iff check_1c53010df2f2_24 s allSeen xs, negative_iff check_1c53010df2f2_24 s allSeen xs⟩
example : tests check_1c53010df2f2_24 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

end LocalLaw.Supplement
