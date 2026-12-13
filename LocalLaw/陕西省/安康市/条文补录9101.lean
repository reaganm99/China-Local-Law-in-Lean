import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第二十条（节选）　企业可以根据需要自行制定硒产品企业标准，或者与其他企业联合制定硒产品企业标准。
可选行为逐份记录核对
-/
def check_cb192b0190a6_20 : Rule :=
  ⟨"企业", .permission, "根据需要自行制定硒产品企业标准，或者与其他企业联合制定硒产品企业标准"⟩
theorem rule_cb192b0190a6_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_cb192b0190a6_20 s allSeen xs = positive check_cb192b0190a6_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cb192b0190a6_20 x) ∧
    (review check_cb192b0190a6_20 s allSeen xs = negative check_cb192b0190a6_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cb192b0190a6_20 xs = .no) :=
  ⟨positive_iff check_cb192b0190a6_20 s allSeen xs, negative_iff check_cb192b0190a6_20 s allSeen xs⟩
example : tests check_cb192b0190a6_20 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当结合实际情况，根据本条例制定实施办法。
义务履行逐份记录核对
-/
def check_335dc8225a58_27 : Rule :=
  ⟨"市、县（市、区）人民政府", .duty, "结合实际情况，根据本条例制定实施办法"⟩
theorem rule_335dc8225a58_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_335dc8225a58_27 s allSeen xs = positive check_335dc8225a58_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_335dc8225a58_27 x) ∧
    (review check_335dc8225a58_27 s allSeen xs = negative check_335dc8225a58_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_335dc8225a58_27 xs = .no) :=
  ⟨positive_iff check_335dc8225a58_27 s allSeen xs, negative_iff check_335dc8225a58_27 s allSeen xs⟩
example : tests check_335dc8225a58_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
