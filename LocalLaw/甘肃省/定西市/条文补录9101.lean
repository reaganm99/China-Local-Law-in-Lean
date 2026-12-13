import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第八条（节选）　工会、共青团、妇联等群众团体应当发挥各自优势，组织开展红色资源保护传承相关工作。
义务履行逐份记录核对
-/
def check_36b7e20ad8e0_8 : Rule :=
  ⟨"工会、共青团、妇联等群众团体", .duty, "发挥各自优势，组织开展红色资源保护传承相关工作"⟩
theorem rule_36b7e20ad8e0_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_36b7e20ad8e0_8 s allSeen xs = positive check_36b7e20ad8e0_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_36b7e20ad8e0_8 x) ∧
    (review check_36b7e20ad8e0_8 s allSeen xs = negative check_36b7e20ad8e0_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_36b7e20ad8e0_8 xs = .no) :=
  ⟨positive_iff check_36b7e20ad8e0_8 s allSeen xs, negative_iff check_36b7e20ad8e0_8 s allSeen xs⟩
example : tests check_36b7e20ad8e0_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第七条（节选）　临洮县洮阳镇、辛店镇和衙下集镇人民政府应当在职责范围内依法做好遗址的保护、管理和利用工作。
义务履行逐份记录核对
-/
def check_d193f1f3c781_7 : Rule :=
  ⟨"临洮县洮阳镇、辛店镇和衙下集镇人民政府", .duty, "在职责范围内依法做好遗址的保护、管理和利用工作"⟩
theorem rule_d193f1f3c781_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_d193f1f3c781_7 s allSeen xs = positive check_d193f1f3c781_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d193f1f3c781_7 x) ∧
    (review check_d193f1f3c781_7 s allSeen xs = negative check_d193f1f3c781_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d193f1f3c781_7 xs = .no) :=
  ⟨positive_iff check_d193f1f3c781_7 s allSeen xs, negative_iff check_d193f1f3c781_7 s allSeen xs⟩
example : tests check_d193f1f3c781_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
