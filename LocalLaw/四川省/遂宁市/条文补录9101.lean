import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第二十七条（节选）　物业管理、酒店、餐饮、旅游、物流等行业协会，应当在行业规范中明确生活垃圾分类和源头减量要求，指导、督促会员单位履行相应义务。
义务履行逐份记录核对
-/
def check_b6a3b6533ec8_27 : Rule :=
  ⟨"物业管理、酒店、餐饮、旅游、物流等行业协会", .duty, "在行业规范中明确生活垃圾分类和源头减量要求，指导、督促会员单位履行相应义务"⟩
theorem rule_b6a3b6533ec8_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_b6a3b6533ec8_27 s allSeen xs = positive check_b6a3b6533ec8_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b6a3b6533ec8_27 x) ∧
    (review check_b6a3b6533ec8_27 s allSeen xs = negative check_b6a3b6533ec8_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b6a3b6533ec8_27 xs = .no) :=
  ⟨positive_iff check_b6a3b6533ec8_27 s allSeen xs, negative_iff check_b6a3b6533ec8_27 s allSeen xs⟩
example : tests check_b6a3b6533ec8_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第七十六条（节选）　市人民政府可以根据本条例制定城市管理的具体实施办法。
可选行为逐份记录核对
-/
def check_7a4e2b8569ae_76 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定城市管理的具体实施办法"⟩
theorem rule_7a4e2b8569ae_76 (s allSeen : Fact) (xs : List Entry) :
    (review check_7a4e2b8569ae_76 s allSeen xs = positive check_7a4e2b8569ae_76.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7a4e2b8569ae_76 x) ∧
    (review check_7a4e2b8569ae_76 s allSeen xs = negative check_7a4e2b8569ae_76.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7a4e2b8569ae_76 xs = .no) :=
  ⟨positive_iff check_7a4e2b8569ae_76 s allSeen xs, negative_iff check_7a4e2b8569ae_76 s allSeen xs⟩
example : tests check_7a4e2b8569ae_76 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
