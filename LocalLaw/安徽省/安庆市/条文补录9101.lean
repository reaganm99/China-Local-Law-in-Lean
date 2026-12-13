import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第十一条（节选）　建设单位应当在住宅小区竣工验收备案前，将筹备经费存入乡镇人民政府、街道办事处指定的银行账户。
义务履行逐份记录核对
-/
def check_469875f9e9c1_11 : Rule :=
  ⟨"建设单位", .duty, "在住宅小区竣工验收备案前，将筹备经费存入乡镇人民政府、街道办事处指定的银行账户"⟩
theorem rule_469875f9e9c1_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_469875f9e9c1_11 s allSeen xs = positive check_469875f9e9c1_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_469875f9e9c1_11 x) ∧
    (review check_469875f9e9c1_11 s allSeen xs = negative check_469875f9e9c1_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_469875f9e9c1_11 xs = .no) :=
  ⟨positive_iff check_469875f9e9c1_11 s allSeen xs, negative_iff check_469875f9e9c1_11 s allSeen xs⟩
example : tests check_469875f9e9c1_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第三十一条（节选）　进入风景名胜区的旅游者和其他人员，应当爱护风景名胜资源和各项公共设施，维护环境卫生，遵守风景名胜区的游览秩序、安全制度等有关管理规定。
义务履行逐份记录核对
-/
def check_1477b432ceba_31 : Rule :=
  ⟨"进入风景名胜区的旅游者和其他人员", .duty, "爱护风景名胜资源和各项公共设施，维护环境卫生，遵守风景名胜区的游览秩序、安全制度等有关管理规定"⟩
theorem rule_1477b432ceba_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_1477b432ceba_31 s allSeen xs = positive check_1477b432ceba_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1477b432ceba_31 x) ∧
    (review check_1477b432ceba_31 s allSeen xs = negative check_1477b432ceba_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1477b432ceba_31 xs = .no) :=
  ⟨positive_iff check_1477b432ceba_31 s allSeen xs, negative_iff check_1477b432ceba_31 s allSeen xs⟩
example : tests check_1477b432ceba_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
