import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第七十六条（节选）　市人民代表大会常务委员会应当在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构以及省人民代表大会常务委员会。
义务履行逐份记录核对
-/
def check_c2820e8b8453_76 : Rule :=
  ⟨"市人民代表大会常务委员会", .duty, "在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构以及省人民代表大会常务委员会"⟩
theorem rule_c2820e8b8453_76 (s allSeen : Fact) (xs : List Entry) :
    (review check_c2820e8b8453_76 s allSeen xs = positive check_c2820e8b8453_76.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c2820e8b8453_76 x) ∧
    (review check_c2820e8b8453_76 s allSeen xs = negative check_c2820e8b8453_76.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c2820e8b8453_76 xs = .no) :=
  ⟨positive_iff check_c2820e8b8453_76 s allSeen xs, negative_iff check_c2820e8b8453_76 s allSeen xs⟩
example : tests check_c2820e8b8453_76 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第八条（节选）　市、魏长城所在地的县人民政府及其文物主管部门，应当加强与毗邻的市、县在魏长城保护、利用等事项的协作、协商和交流，促进魏长城整体性、系统性保护。
义务履行逐份记录核对
-/
def check_96824477e22c_8 : Rule :=
  ⟨"市、魏长城所在地的县人民政府及其文物主管部门", .duty, "加强与毗邻的市、县在魏长城保护、利用等事项的协作、协商和交流，促进魏长城整体性、系统性保护"⟩
theorem rule_96824477e22c_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_96824477e22c_8 s allSeen xs = positive check_96824477e22c_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_96824477e22c_8 x) ∧
    (review check_96824477e22c_8 s allSeen xs = negative check_96824477e22c_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_96824477e22c_8 xs = .no) :=
  ⟨positive_iff check_96824477e22c_8 s allSeen xs, negative_iff check_96824477e22c_8 s allSeen xs⟩
example : tests check_96824477e22c_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第二十条（节选）　市、魏长城所在地的县（市）人民政府应当结合长城国家文化公园建设，在不破坏魏长城本体、符合长城保护总体规划的前提下，建设魏长城遗址公园。
义务履行逐份记录核对
-/
def check_96824477e22c_20 : Rule :=
  ⟨"市、魏长城所在地的县（市）人民政府", .duty, "结合长城国家文化公园建设，在不破坏魏长城本体、符合长城保护总体规划的前提下，建设魏长城遗址公园"⟩
theorem rule_96824477e22c_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_96824477e22c_20 s allSeen xs = positive check_96824477e22c_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_96824477e22c_20 x) ∧
    (review check_96824477e22c_20 s allSeen xs = negative check_96824477e22c_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_96824477e22c_20 xs = .no) :=
  ⟨positive_iff check_96824477e22c_20 s allSeen xs, negative_iff check_96824477e22c_20 s allSeen xs⟩
example : tests check_96824477e22c_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
