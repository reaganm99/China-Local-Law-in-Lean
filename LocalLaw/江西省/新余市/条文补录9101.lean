import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第二十八条（节选）　市、县(区)人民政府应当加强与毗邻市、县(区)人民政府的沟通协调，制定水污染防治预案，解决跨界水污染问题。
义务履行逐份记录核对
-/
def check_2b5c4e9dd3b9_28 : Rule :=
  ⟨"市、县(区)人民政府", .duty, "加强与毗邻市、县(区)人民政府的沟通协调，制定水污染防治预案，解决跨界水污染问题"⟩
theorem rule_2b5c4e9dd3b9_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_2b5c4e9dd3b9_28 s allSeen xs = positive check_2b5c4e9dd3b9_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2b5c4e9dd3b9_28 x) ∧
    (review check_2b5c4e9dd3b9_28 s allSeen xs = negative check_2b5c4e9dd3b9_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2b5c4e9dd3b9_28 xs = .no) :=
  ⟨positive_iff check_2b5c4e9dd3b9_28 s allSeen xs, negative_iff check_2b5c4e9dd3b9_28 s allSeen xs⟩
example : tests check_2b5c4e9dd3b9_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第六条（节选）　国家机关应当在文明行为促进工作中发挥示范作用。
义务履行逐份记录核对
-/
def check_67b52c40a270_6 : Rule :=
  ⟨"国家机关", .duty, "在文明行为促进工作中发挥示范作用"⟩
theorem rule_67b52c40a270_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_67b52c40a270_6 s allSeen xs = positive check_67b52c40a270_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_67b52c40a270_6 x) ∧
    (review check_67b52c40a270_6 s allSeen xs = negative check_67b52c40a270_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_67b52c40a270_6 xs = .no) :=
  ⟨positive_iff check_67b52c40a270_6 s allSeen xs, negative_iff check_67b52c40a270_6 s allSeen xs⟩
example : tests check_67b52c40a270_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第六十一条（节选）　常务委员会法制工作机构可以对地方性法规有关具体问题的询问，进行研究予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_f74f5f7998ea_61 : Rule :=
  ⟨"常务委员会法制工作机构", .permission, "对地方性法规有关具体问题的询问，进行研究予以答复，并报常务委员会备案"⟩
theorem rule_f74f5f7998ea_61 (s allSeen : Fact) (xs : List Entry) :
    (review check_f74f5f7998ea_61 s allSeen xs = positive check_f74f5f7998ea_61.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f74f5f7998ea_61 x) ∧
    (review check_f74f5f7998ea_61 s allSeen xs = negative check_f74f5f7998ea_61.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f74f5f7998ea_61 xs = .no) :=
  ⟨positive_iff check_f74f5f7998ea_61 s allSeen xs, negative_iff check_f74f5f7998ea_61 s allSeen xs⟩
example : tests check_f74f5f7998ea_61 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
