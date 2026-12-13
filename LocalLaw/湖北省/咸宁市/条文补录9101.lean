import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第六十四条（节选）　常务委员会工作机构可以对市人民代表大会及其常务委员会制定的法规具体应用的询问予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_e2c60e2ae236_64 : Rule :=
  ⟨"常务委员会工作机构", .permission, "对市人民代表大会及其常务委员会制定的法规具体应用的询问予以答复，并报常务委员会备案"⟩
theorem rule_e2c60e2ae236_64 (s allSeen : Fact) (xs : List Entry) :
    (review check_e2c60e2ae236_64 s allSeen xs = positive check_e2c60e2ae236_64.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e2c60e2ae236_64 x) ∧
    (review check_e2c60e2ae236_64 s allSeen xs = negative check_e2c60e2ae236_64.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e2c60e2ae236_64 xs = .no) :=
  ⟨positive_iff check_e2c60e2ae236_64 s allSeen xs, negative_iff check_e2c60e2ae236_64 s allSeen xs⟩
example : tests check_e2c60e2ae236_64 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第八条（节选）　公民应当热爱祖国，维护国家安全、荣誉和利益，维护国家统一和民族团结；
义务履行逐份记录核对
-/
def check_fadb820f5d6d_8 : Rule :=
  ⟨"公民", .duty, "热爱祖国，维护国家安全、荣誉和利益，维护国家统一和民族团结"⟩
theorem rule_fadb820f5d6d_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_fadb820f5d6d_8 s allSeen xs = positive check_fadb820f5d6d_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fadb820f5d6d_8 x) ∧
    (review check_fadb820f5d6d_8 s allSeen xs = negative check_fadb820f5d6d_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fadb820f5d6d_8 xs = .no) :=
  ⟨positive_iff check_fadb820f5d6d_8 s allSeen xs, negative_iff check_fadb820f5d6d_8 s allSeen xs⟩
example : tests check_fadb820f5d6d_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
