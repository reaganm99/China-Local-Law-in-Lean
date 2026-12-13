import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第六十一条（节选）　有关专门委员会、常务委员会有关工作机构可以单独或者联合召开审查会议，听取制定机关有关情况说明；
可选行为逐份记录核对
-/
def check_a97c2fdcdf8b_61 : Rule :=
  ⟨"有关专门委员会、常务委员会有关工作机构", .permission, "单独或者联合召开审查会议，听取制定机关有关情况说明"⟩
theorem rule_a97c2fdcdf8b_61 (s allSeen : Fact) (xs : List Entry) :
    (review check_a97c2fdcdf8b_61 s allSeen xs = positive check_a97c2fdcdf8b_61.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a97c2fdcdf8b_61 x) ∧
    (review check_a97c2fdcdf8b_61 s allSeen xs = negative check_a97c2fdcdf8b_61.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a97c2fdcdf8b_61 xs = .no) :=
  ⟨positive_iff check_a97c2fdcdf8b_61 s allSeen xs, negative_iff check_a97c2fdcdf8b_61 s allSeen xs⟩
example : tests check_a97c2fdcdf8b_61 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第七十一条（节选）　市人民代表大会及其常务委员会可以根据区域协调发展的需要，与有关市级人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
可选行为逐份记录核对
-/
def check_a97c2fdcdf8b_71 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .permission, "根据区域协调发展的需要，与有关市级人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施"⟩
theorem rule_a97c2fdcdf8b_71 (s allSeen : Fact) (xs : List Entry) :
    (review check_a97c2fdcdf8b_71 s allSeen xs = positive check_a97c2fdcdf8b_71.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a97c2fdcdf8b_71 x) ∧
    (review check_a97c2fdcdf8b_71 s allSeen xs = negative check_a97c2fdcdf8b_71.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a97c2fdcdf8b_71 xs = .no) :=
  ⟨positive_iff check_a97c2fdcdf8b_71 s allSeen xs, negative_iff check_a97c2fdcdf8b_71 s allSeen xs⟩
example : tests check_a97c2fdcdf8b_71 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
