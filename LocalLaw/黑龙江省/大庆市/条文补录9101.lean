import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第七十九条（节选）　但执行机关应当向市人民代表大会常务委员会及时报告。
义务履行逐份记录核对
-/
def check_11d725c005da_79 : Rule :=
  ⟨"但执行机关", .duty, "向市人民代表大会常务委员会及时报告"⟩
theorem rule_11d725c005da_79 (s allSeen : Fact) (xs : List Entry) :
    (review check_11d725c005da_79 s allSeen xs = positive check_11d725c005da_79.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_11d725c005da_79 x) ∧
    (review check_11d725c005da_79 s allSeen xs = negative check_11d725c005da_79.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_11d725c005da_79 xs = .no) :=
  ⟨positive_iff check_11d725c005da_79 s allSeen xs, negative_iff check_11d725c005da_79 s allSeen xs⟩
example : tests check_11d725c005da_79 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第六条（节选）　国家机关、企业事业单位、社会团体、其他组织和个人应当支持和积极参与文明行为促进工作。
义务履行逐份记录核对
-/
def check_7db97db6278d_6 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、其他组织和个人", .duty, "支持和积极参与文明行为促进工作"⟩
theorem rule_7db97db6278d_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_7db97db6278d_6 s allSeen xs = positive check_7db97db6278d_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7db97db6278d_6 x) ∧
    (review check_7db97db6278d_6 s allSeen xs = negative check_7db97db6278d_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7db97db6278d_6 xs = .no) :=
  ⟨positive_iff check_7db97db6278d_6 s allSeen xs, negative_iff check_7db97db6278d_6 s allSeen xs⟩
example : tests check_7db97db6278d_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体、其他组织和个人应当积极传承弘扬大庆精神（铁人精神）。
义务履行逐份记录核对
-/
def check_7db97db6278d_7 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、其他组织和个人", .duty, "积极传承弘扬大庆精神（铁人精神）"⟩
theorem rule_7db97db6278d_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_7db97db6278d_7 s allSeen xs = positive check_7db97db6278d_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7db97db6278d_7 x) ∧
    (review check_7db97db6278d_7 s allSeen xs = negative check_7db97db6278d_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7db97db6278d_7 xs = .no) :=
  ⟨positive_iff check_7db97db6278d_7 s allSeen xs, negative_iff check_7db97db6278d_7 s allSeen xs⟩
example : tests check_7db97db6278d_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
