import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第四十二条（节选）　常务委员会组成人员应当按表决器。
义务履行逐份记录核对
-/
def check_10f051256158_42 : Rule :=
  ⟨"常务委员会组成人员", .duty, "按表决器"⟩
theorem rule_10f051256158_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_10f051256158_42 s allSeen xs = positive check_10f051256158_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_10f051256158_42 x) ∧
    (review check_10f051256158_42 s allSeen xs = negative check_10f051256158_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_10f051256158_42 xs = .no) :=
  ⟨positive_iff check_10f051256158_42 s allSeen xs, negative_iff check_10f051256158_42 s allSeen xs⟩
example : tests check_10f051256158_42 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第二十二条（节选）　镜泊湖风景名胜区管理机构应当会同牡丹江海事管理机构、牡丹江市人民政府有关部门，建立健全船舶污染物转移处置联合监管机制。
义务履行逐份记录核对
-/
def check_7621443fc67e_22 : Rule :=
  ⟨"镜泊湖风景名胜区管理机构", .duty, "会同牡丹江海事管理机构、牡丹江市人民政府有关部门，建立健全船舶污染物转移处置联合监管机制"⟩
theorem rule_7621443fc67e_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_7621443fc67e_22 s allSeen xs = positive check_7621443fc67e_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7621443fc67e_22 x) ∧
    (review check_7621443fc67e_22 s allSeen xs = negative check_7621443fc67e_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7621443fc67e_22 xs = .no) :=
  ⟨positive_iff check_7621443fc67e_22 s allSeen xs, negative_iff check_7621443fc67e_22 s allSeen xs⟩
example : tests check_7621443fc67e_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
