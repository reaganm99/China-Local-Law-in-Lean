import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第二十六条（节选）　文化团体、教育机构、读书协会、读书俱乐部等单位和组织，可以通过举办阅读指导、图书展览、读书讲座等，参与全民阅读活动。
可选行为逐份记录核对
-/
def check_0c6c2b6f14c4_26 : Rule :=
  ⟨"文化团体、教育机构、读书协会、读书俱乐部等单位和组织", .permission, "通过举办阅读指导、图书展览、读书讲座等，参与全民阅读活动"⟩
theorem rule_0c6c2b6f14c4_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_0c6c2b6f14c4_26 s allSeen xs = positive check_0c6c2b6f14c4_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0c6c2b6f14c4_26 x) ∧
    (review check_0c6c2b6f14c4_26 s allSeen xs = negative check_0c6c2b6f14c4_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0c6c2b6f14c4_26 xs = .no) :=
  ⟨positive_iff check_0c6c2b6f14c4_26 s allSeen xs, negative_iff check_0c6c2b6f14c4_26 s allSeen xs⟩
example : tests check_0c6c2b6f14c4_26 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第二十五条（节选）　供水单位应当为用户安装检定合格的结算水表。
义务履行逐份记录核对
-/
def check_331ac3496683_25 : Rule :=
  ⟨"供水单位", .duty, "为用户安装检定合格的结算水表"⟩
theorem rule_331ac3496683_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_331ac3496683_25 s allSeen xs = positive check_331ac3496683_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_331ac3496683_25 x) ∧
    (review check_331ac3496683_25 s allSeen xs = negative check_331ac3496683_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_331ac3496683_25 xs = .no) :=
  ⟨positive_iff check_331ac3496683_25 s allSeen xs, negative_iff check_331ac3496683_25 s allSeen xs⟩
example : tests check_331ac3496683_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第二十四条（节选）　市、沿海区（市）人民政府应当科学规划和建设城镇污水处理厂或者其他污水集中处理设施，建设和完善城镇排水管网，统筹规划建设农村污水处理设施。
义务履行逐份记录核对
-/
def check_e4c982dcb40d_24 : Rule :=
  ⟨"市、沿海区（市）人民政府", .duty, "科学规划和建设城镇污水处理厂或者其他污水集中处理设施，建设和完善城镇排水管网，统筹规划建设农村污水处理设施"⟩
theorem rule_e4c982dcb40d_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_e4c982dcb40d_24 s allSeen xs = positive check_e4c982dcb40d_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e4c982dcb40d_24 x) ∧
    (review check_e4c982dcb40d_24 s allSeen xs = negative check_e4c982dcb40d_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e4c982dcb40d_24 xs = .no) :=
  ⟨positive_iff check_e4c982dcb40d_24 s allSeen xs, negative_iff check_e4c982dcb40d_24 s allSeen xs⟩
example : tests check_e4c982dcb40d_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
