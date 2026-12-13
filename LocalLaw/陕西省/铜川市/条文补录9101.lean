import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第八十一条（节选）　市人民代表大会常务委员会应当在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构及省人民代表大会常务委员会。
义务履行逐份记录核对
-/
def check_75f8636c416e_81 : Rule :=
  ⟨"市人民代表大会常务委员会", .duty, "在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构及省人民代表大会常务委员会"⟩
theorem rule_75f8636c416e_81 (s allSeen : Fact) (xs : List Entry) :
    (review check_75f8636c416e_81 s allSeen xs = positive check_75f8636c416e_81.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_75f8636c416e_81 x) ∧
    (review check_75f8636c416e_81 s allSeen xs = negative check_75f8636c416e_81.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_75f8636c416e_81 xs = .no) :=
  ⟨positive_iff check_75f8636c416e_81 s allSeen xs, negative_iff check_75f8636c416e_81 s allSeen xs⟩
example : tests check_75f8636c416e_81 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第八条（节选）　市、宜君县人民政府及其文物主管部门，应当加强与毗邻的市、县在魏长城保护、利用等事项的协作、协商和交流，促进魏长城整体性、系统性保护。
义务履行逐份记录核对
-/
def check_81a53972a5c9_8 : Rule :=
  ⟨"市、宜君县人民政府及其文物主管部门", .duty, "加强与毗邻的市、县在魏长城保护、利用等事项的协作、协商和交流，促进魏长城整体性、系统性保护"⟩
theorem rule_81a53972a5c9_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_81a53972a5c9_8 s allSeen xs = positive check_81a53972a5c9_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_81a53972a5c9_8 x) ∧
    (review check_81a53972a5c9_8 s allSeen xs = negative check_81a53972a5c9_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_81a53972a5c9_8 xs = .no) :=
  ⟨positive_iff check_81a53972a5c9_8 s allSeen xs, negative_iff check_81a53972a5c9_8 s allSeen xs⟩
example : tests check_81a53972a5c9_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第二十条（节选）　市、宜君县人民政府应当结合长城国家文化公园建设，在不破坏长城本体、符合长城保护总体规划的前提下，建设魏长城遗址公园。
义务履行逐份记录核对
-/
def check_81a53972a5c9_20 : Rule :=
  ⟨"市、宜君县人民政府", .duty, "结合长城国家文化公园建设，在不破坏长城本体、符合长城保护总体规划的前提下，建设魏长城遗址公园"⟩
theorem rule_81a53972a5c9_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_81a53972a5c9_20 s allSeen xs = positive check_81a53972a5c9_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_81a53972a5c9_20 x) ∧
    (review check_81a53972a5c9_20 s allSeen xs = negative check_81a53972a5c9_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_81a53972a5c9_20 xs = .no) :=
  ⟨positive_iff check_81a53972a5c9_20 s allSeen xs, negative_iff check_81a53972a5c9_20 s allSeen xs⟩
example : tests check_81a53972a5c9_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
