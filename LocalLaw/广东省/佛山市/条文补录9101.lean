import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第二十六条（节选）　业主大会可以在住房城乡建设主管部门指导下建立业主委员会任中审计和离任审计制度；
可选行为逐份记录核对
-/
def check_d79d5dd38fd4_26 : Rule :=
  ⟨"业主大会", .permission, "在住房城乡建设主管部门指导下建立业主委员会任中审计和离任审计制度"⟩
theorem rule_d79d5dd38fd4_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_d79d5dd38fd4_26 s allSeen xs = positive check_d79d5dd38fd4_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d79d5dd38fd4_26 x) ∧
    (review check_d79d5dd38fd4_26 s allSeen xs = negative check_d79d5dd38fd4_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d79d5dd38fd4_26 xs = .no) :=
  ⟨positive_iff check_d79d5dd38fd4_26 s allSeen xs, negative_iff check_d79d5dd38fd4_26 s allSeen xs⟩
example : tests check_d79d5dd38fd4_26 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第八条（节选）　住房城乡建设部门应当在房屋租赁合同、转让合同范本中明确经营性自建房使用安全事项的具体情形。
义务履行逐份记录核对
-/
def check_e9b4d559a1b3_8 : Rule :=
  ⟨"住房城乡建设部门", .duty, "在房屋租赁合同、转让合同范本中明确经营性自建房使用安全事项的具体情形"⟩
theorem rule_e9b4d559a1b3_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_e9b4d559a1b3_8 s allSeen xs = positive check_e9b4d559a1b3_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e9b4d559a1b3_8 x) ∧
    (review check_e9b4d559a1b3_8 s allSeen xs = negative check_e9b4d559a1b3_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e9b4d559a1b3_8 xs = .no) :=
  ⟨positive_iff check_e9b4d559a1b3_8 s allSeen xs, negative_iff check_e9b4d559a1b3_8 s allSeen xs⟩
example : tests check_e9b4d559a1b3_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
