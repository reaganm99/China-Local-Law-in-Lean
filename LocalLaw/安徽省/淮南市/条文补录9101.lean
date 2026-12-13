import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第三十二条（节选）　物业服务企业应当单独建账保管，业主大会或者由业主大会授权的业主委员会决定使用。
义务履行逐份记录核对
-/
def check_07db8bafcc31_32 : Rule :=
  ⟨"物业服务企业", .duty, "单独建账保管，业主大会或者由业主大会授权的业主委员会决定使用"⟩
theorem rule_07db8bafcc31_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_07db8bafcc31_32 s allSeen xs = positive check_07db8bafcc31_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_07db8bafcc31_32 x) ∧
    (review check_07db8bafcc31_32 s allSeen xs = negative check_07db8bafcc31_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_07db8bafcc31_32 xs = .no) :=
  ⟨positive_iff check_07db8bafcc31_32 s allSeen xs, negative_iff check_07db8bafcc31_32 s allSeen xs⟩
example : tests check_07db8bafcc31_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第二十五条（节选）　国家机关、企事业单位、社会组织应当对其工作场所、营业场所或者服务区域范围内的不文明行为予以劝阻；
义务履行逐份记录核对
-/
def check_8331c10064b1_25 : Rule :=
  ⟨"国家机关、企事业单位、社会组织", .duty, "对其工作场所、营业场所或者服务区域范围内的不文明行为予以劝阻"⟩
theorem rule_8331c10064b1_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_8331c10064b1_25 s allSeen xs = positive check_8331c10064b1_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8331c10064b1_25 x) ∧
    (review check_8331c10064b1_25 s allSeen xs = negative check_8331c10064b1_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8331c10064b1_25 xs = .no) :=
  ⟨positive_iff check_8331c10064b1_25 s allSeen xs, negative_iff check_8331c10064b1_25 s allSeen xs⟩
example : tests check_8331c10064b1_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
