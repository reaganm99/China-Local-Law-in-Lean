import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第二十八条（节选）　国家机关、基层自治组织、企业事业单位和社会组织应当对其工作场所、营业场所或者服务区域范围内的不文明行为予以劝阻；
义务履行逐份记录核对
-/
def check_94b247d91894_28 : Rule :=
  ⟨"国家机关、基层自治组织、企业事业单位和社会组织", .duty, "对其工作场所、营业场所或者服务区域范围内的不文明行为予以劝阻"⟩
theorem rule_94b247d91894_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_94b247d91894_28 s allSeen xs = positive check_94b247d91894_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_94b247d91894_28 x) ∧
    (review check_94b247d91894_28 s allSeen xs = negative check_94b247d91894_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_94b247d91894_28 xs = .no) :=
  ⟨positive_iff check_94b247d91894_28 s allSeen xs, negative_iff check_94b247d91894_28 s allSeen xs⟩
example : tests check_94b247d91894_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第十七条（节选）　国家机关、事业单位、国有企业应当带头使用有利于保护环境的产品、设备和设施，优先采购可循环利用的产品，减少使用一次性用品。
义务履行逐份记录核对
-/
def check_83e6d764a761_17 : Rule :=
  ⟨"国家机关、事业单位、国有企业", .duty, "带头使用有利于保护环境的产品、设备和设施，优先采购可循环利用的产品，减少使用一次性用品"⟩
theorem rule_83e6d764a761_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_83e6d764a761_17 s allSeen xs = positive check_83e6d764a761_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_83e6d764a761_17 x) ∧
    (review check_83e6d764a761_17 s allSeen xs = negative check_83e6d764a761_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_83e6d764a761_17 xs = .no) :=
  ⟨positive_iff check_83e6d764a761_17 s allSeen xs, negative_iff check_83e6d764a761_17 s allSeen xs⟩
example : tests check_83e6d764a761_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第二十七条（节选）　生活垃圾收集、运输单位应当每日定时对厨余垃圾和其他垃圾进行分类收集、分类运输。
义务履行逐份记录核对
-/
def check_83e6d764a761_27 : Rule :=
  ⟨"生活垃圾收集、运输单位", .duty, "每日定时对厨余垃圾和其他垃圾进行分类收集、分类运输"⟩
theorem rule_83e6d764a761_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_83e6d764a761_27 s allSeen xs = positive check_83e6d764a761_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_83e6d764a761_27 x) ∧
    (review check_83e6d764a761_27 s allSeen xs = negative check_83e6d764a761_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_83e6d764a761_27 xs = .no) :=
  ⟨positive_iff check_83e6d764a761_27 s allSeen xs, negative_iff check_83e6d764a761_27 s allSeen xs⟩
example : tests check_83e6d764a761_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
