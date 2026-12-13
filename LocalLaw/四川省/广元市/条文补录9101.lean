import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第三十条（节选）　市、县区人民政府应当正确处理科学保护和传承利用红色革命遗址遗迹的关系。
义务履行逐份记录核对
-/
def check_51abef99a56e_30 : Rule :=
  ⟨"市、县区人民政府", .duty, "正确处理科学保护和传承利用红色革命遗址遗迹的关系"⟩
theorem rule_51abef99a56e_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_51abef99a56e_30 s allSeen xs = positive check_51abef99a56e_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_51abef99a56e_30 x) ∧
    (review check_51abef99a56e_30 s allSeen xs = negative check_51abef99a56e_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_51abef99a56e_30 xs = .no) :=
  ⟨positive_iff check_51abef99a56e_30 s allSeen xs, negative_iff check_51abef99a56e_30 s allSeen xs⟩
example : tests check_51abef99a56e_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第六条（节选）　市、县区人民政府应当综合平衡饮用水水源地使用、保护等各方利益，建立生态补偿机制，促进保护区和其他地区的协调发展。
义务履行逐份记录核对
-/
def check_8c227f46cd81_6 : Rule :=
  ⟨"市、县区人民政府", .duty, "综合平衡饮用水水源地使用、保护等各方利益，建立生态补偿机制，促进保护区和其他地区的协调发展"⟩
theorem rule_8c227f46cd81_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_8c227f46cd81_6 s allSeen xs = positive check_8c227f46cd81_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8c227f46cd81_6 x) ∧
    (review check_8c227f46cd81_6 s allSeen xs = negative check_8c227f46cd81_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8c227f46cd81_6 xs = .no) :=
  ⟨positive_iff check_8c227f46cd81_6 s allSeen xs, negative_iff check_8c227f46cd81_6 s allSeen xs⟩
example : tests check_8c227f46cd81_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
