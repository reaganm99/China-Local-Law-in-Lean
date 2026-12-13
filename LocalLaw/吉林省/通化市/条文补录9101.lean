import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第十五条（节选）　市、县两级农业农村、林业主管部门应当依托科研机构、高等院校、通化人参产业专家委员会科学推进人参重茬地改良技术研究，推进人参重茬地改良，保障人参种植用地；
义务履行逐份记录核对
-/
def check_85df2b7f3237_15 : Rule :=
  ⟨"市、县两级农业农村、林业主管部门", .duty, "依托科研机构、高等院校、通化人参产业专家委员会科学推进人参重茬地改良技术研究，推进人参重茬地改良，保障人参种植用地"⟩
theorem rule_85df2b7f3237_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_85df2b7f3237_15 s allSeen xs = positive check_85df2b7f3237_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_85df2b7f3237_15 x) ∧
    (review check_85df2b7f3237_15 s allSeen xs = negative check_85df2b7f3237_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_85df2b7f3237_15 xs = .no) :=
  ⟨positive_iff check_85df2b7f3237_15 s allSeen xs, negative_iff check_85df2b7f3237_15 s allSeen xs⟩
example : tests check_85df2b7f3237_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第二十四条（节选）　业主大会应当在业主大会议事规则中约定车位、摊位等特定空间是否计入用于确定业主投票权数的专有部分面积。
义务履行逐份记录核对
-/
def check_60b93c32470a_24 : Rule :=
  ⟨"业主大会", .duty, "在业主大会议事规则中约定车位、摊位等特定空间是否计入用于确定业主投票权数的专有部分面积"⟩
theorem rule_60b93c32470a_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_60b93c32470a_24 s allSeen xs = positive check_60b93c32470a_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_60b93c32470a_24 x) ∧
    (review check_60b93c32470a_24 s allSeen xs = negative check_60b93c32470a_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_60b93c32470a_24 xs = .no) :=
  ⟨positive_iff check_60b93c32470a_24 s allSeen xs, negative_iff check_60b93c32470a_24 s allSeen xs⟩
example : tests check_60b93c32470a_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
