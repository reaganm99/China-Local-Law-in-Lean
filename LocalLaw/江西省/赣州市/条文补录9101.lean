import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第二十九条（节选）　各级人民政府应当传承、弘扬与赣南客家围屋相依存的民俗风情、民间艺术等非物质文化遗产；
义务履行逐份记录核对
-/
def check_c6344acd3aa4_29 : Rule :=
  ⟨"各级人民政府", .duty, "传承、弘扬与赣南客家围屋相依存的民俗风情、民间艺术等非物质文化遗产"⟩
theorem rule_c6344acd3aa4_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_c6344acd3aa4_29 s allSeen xs = positive check_c6344acd3aa4_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c6344acd3aa4_29 x) ∧
    (review check_c6344acd3aa4_29 s allSeen xs = negative check_c6344acd3aa4_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c6344acd3aa4_29 xs = .no) :=
  ⟨positive_iff check_c6344acd3aa4_29 s allSeen xs, negative_iff check_c6344acd3aa4_29 s allSeen xs⟩
example : tests check_c6344acd3aa4_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第八条（节选）　工会、共青团、妇联、工商联、贸促会、法学会等群团组织和消保委、行业协会等社会组织应当发挥各自的优势，参与矛盾纠纷多元化解机制建设，共同做好预防、排查和化解矛盾纠纷工作。
义务履行逐份记录核对
-/
def check_12aaa2da370d_8 : Rule :=
  ⟨"工会、共青团、妇联、工商联、贸促会、法学会等群团组织和消保委、行业协会等社会组织", .duty, "发挥各自的优势，参与矛盾纠纷多元化解机制建设，共同做好预防、排查和化解矛盾纠纷工作"⟩
theorem rule_12aaa2da370d_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_12aaa2da370d_8 s allSeen xs = positive check_12aaa2da370d_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_12aaa2da370d_8 x) ∧
    (review check_12aaa2da370d_8 s allSeen xs = negative check_12aaa2da370d_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_12aaa2da370d_8 xs = .no) :=
  ⟨positive_iff check_12aaa2da370d_8 s allSeen xs, negative_iff check_12aaa2da370d_8 s allSeen xs⟩
example : tests check_12aaa2da370d_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
