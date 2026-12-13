import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门和新闻媒体等单位，应当加强园林绿化法律法规、科学知识的宣传和普及，提高全社会绿化意识。
义务履行逐份记录核对
-/
def check_c0c1300d0bb2_7 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门和新闻媒体等单位", .duty, "加强园林绿化法律法规、科学知识的宣传和普及，提高全社会绿化意识"⟩
theorem rule_c0c1300d0bb2_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_c0c1300d0bb2_7 s allSeen xs = positive check_c0c1300d0bb2_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c0c1300d0bb2_7 x) ∧
    (review check_c0c1300d0bb2_7 s allSeen xs = negative check_c0c1300d0bb2_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c0c1300d0bb2_7 xs = .no) :=
  ⟨positive_iff check_c0c1300d0bb2_7 s allSeen xs, negative_iff check_c0c1300d0bb2_7 s allSeen xs⟩
example : tests check_c0c1300d0bb2_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第二十一条（节选）　建设单位、施工单位应当按照批准的园林绿化工程设计方案和施工规范组织施工，接受园林绿化主管部门的监督检查。
义务履行逐份记录核对
-/
def check_c0c1300d0bb2_21 : Rule :=
  ⟨"建设单位、施工单位", .duty, "按照批准的园林绿化工程设计方案和施工规范组织施工，接受园林绿化主管部门的监督检查"⟩
theorem rule_c0c1300d0bb2_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_c0c1300d0bb2_21 s allSeen xs = positive check_c0c1300d0bb2_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c0c1300d0bb2_21 x) ∧
    (review check_c0c1300d0bb2_21 s allSeen xs = negative check_c0c1300d0bb2_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c0c1300d0bb2_21 xs = .no) :=
  ⟨positive_iff check_c0c1300d0bb2_21 s allSeen xs, negative_iff check_c0c1300d0bb2_21 s allSeen xs⟩
example : tests check_c0c1300d0bb2_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第三十一条（节选）　有关单位应当快速处置、及时化解。
义务履行逐份记录核对
-/
def check_4ef4e43f5313_31 : Rule :=
  ⟨"有关单位", .duty, "快速处置、及时化解"⟩
theorem rule_4ef4e43f5313_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_4ef4e43f5313_31 s allSeen xs = positive check_4ef4e43f5313_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4ef4e43f5313_31 x) ∧
    (review check_4ef4e43f5313_31 s allSeen xs = negative check_4ef4e43f5313_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4ef4e43f5313_31 xs = .no) :=
  ⟨positive_iff check_4ef4e43f5313_31 s allSeen xs, negative_iff check_4ef4e43f5313_31 s allSeen xs⟩
example : tests check_4ef4e43f5313_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
