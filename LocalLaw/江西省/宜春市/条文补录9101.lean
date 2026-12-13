import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第十一条（节选）　开发建设单位应当在房屋买卖合同中明示登记的物业管理区域和物业共用部位场所、共用设施设备的配置和建设标准。
义务履行逐份记录核对
-/
def check_a7d2d527fada_11 : Rule :=
  ⟨"开发建设单位", .duty, "在房屋买卖合同中明示登记的物业管理区域和物业共用部位场所、共用设施设备的配置和建设标准"⟩
theorem rule_a7d2d527fada_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_a7d2d527fada_11 s allSeen xs = positive check_a7d2d527fada_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a7d2d527fada_11 x) ∧
    (review check_a7d2d527fada_11 s allSeen xs = negative check_a7d2d527fada_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a7d2d527fada_11 xs = .no) :=
  ⟨positive_iff check_a7d2d527fada_11 s allSeen xs, negative_iff check_a7d2d527fada_11 s allSeen xs⟩
example : tests check_a7d2d527fada_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第五十四条（节选）　市人民代表大会有关的专门委员会、常务委员会有关工作机构应当对法规的实施情况进行监督。
义务履行逐份记录核对
-/
def check_c51bdda93d44_54 : Rule :=
  ⟨"市人民代表大会有关的专门委员会、常务委员会有关工作机构", .duty, "对法规的实施情况进行监督"⟩
theorem rule_c51bdda93d44_54 (s allSeen : Fact) (xs : List Entry) :
    (review check_c51bdda93d44_54 s allSeen xs = positive check_c51bdda93d44_54.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c51bdda93d44_54 x) ∧
    (review check_c51bdda93d44_54 s allSeen xs = negative check_c51bdda93d44_54.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c51bdda93d44_54 xs = .no) :=
  ⟨positive_iff check_c51bdda93d44_54 s allSeen xs, negative_iff check_c51bdda93d44_54 s allSeen xs⟩
example : tests check_c51bdda93d44_54 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
