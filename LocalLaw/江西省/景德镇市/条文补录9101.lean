import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第二十一条（节选）　市、县（市、区）人民政府以及有关部门应当科学规划、合理布局公共服务设施，保障文明行为促进活动的开展。
义务履行逐份记录核对
-/
def check_1a007cf594d0_21 : Rule :=
  ⟨"市、县（市、区）人民政府以及有关部门", .duty, "科学规划、合理布局公共服务设施，保障文明行为促进活动的开展"⟩
theorem rule_1a007cf594d0_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_1a007cf594d0_21 s allSeen xs = positive check_1a007cf594d0_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1a007cf594d0_21 x) ∧
    (review check_1a007cf594d0_21 s allSeen xs = negative check_1a007cf594d0_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1a007cf594d0_21 xs = .no) :=
  ⟨positive_iff check_1a007cf594d0_21 s allSeen xs, negative_iff check_1a007cf594d0_21 s allSeen xs⟩
example : tests check_1a007cf594d0_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第五十五条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当对地方性法规的实施情况进行监督。
义务履行逐份记录核对
-/
def check_f5c889cb55a4_55 : Rule :=
  ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .duty, "对地方性法规的实施情况进行监督"⟩
theorem rule_f5c889cb55a4_55 (s allSeen : Fact) (xs : List Entry) :
    (review check_f5c889cb55a4_55 s allSeen xs = positive check_f5c889cb55a4_55.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f5c889cb55a4_55 x) ∧
    (review check_f5c889cb55a4_55 s allSeen xs = negative check_f5c889cb55a4_55.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f5c889cb55a4_55 xs = .no) :=
  ⟨positive_iff check_f5c889cb55a4_55 s allSeen xs, negative_iff check_f5c889cb55a4_55 s allSeen xs⟩
example : tests check_f5c889cb55a4_55 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
