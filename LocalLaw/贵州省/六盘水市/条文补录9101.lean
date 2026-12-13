import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第四十五条（节选）　县级以上人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_772b33a82ed0_45 : Rule :=
  ⟨"县级以上人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_772b33a82ed0_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_772b33a82ed0_45 s allSeen xs = positive check_772b33a82ed0_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_772b33a82ed0_45 x) ∧
    (review check_772b33a82ed0_45 s allSeen xs = negative check_772b33a82ed0_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_772b33a82ed0_45 xs = .no) :=
  ⟨positive_iff check_772b33a82ed0_45 s allSeen xs, negative_iff check_772b33a82ed0_45 s allSeen xs⟩
example : tests check_772b33a82ed0_45 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第六条（节选）　市人民政府水行政、生态环境、林业等行政主管部门应当负责编制水城河流域的防洪、城市供排水、水系整治、水源地保护、水污染防治、林地保护、农村生活污水、垃圾处理等专项规划，报市人民政府批准。
义务履行逐份记录核对
-/
def check_39885dfe01e3_6 : Rule :=
  ⟨"市人民政府水行政、生态环境、林业等行政主管部门", .duty, "负责编制水城河流域的防洪、城市供排水、水系整治、水源地保护、水污染防治、林地保护、农村生活污水、垃圾处理等专项规划，报市人民政府批准"⟩
theorem rule_39885dfe01e3_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_39885dfe01e3_6 s allSeen xs = positive check_39885dfe01e3_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_39885dfe01e3_6 x) ∧
    (review check_39885dfe01e3_6 s allSeen xs = negative check_39885dfe01e3_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_39885dfe01e3_6 xs = .no) :=
  ⟨positive_iff check_39885dfe01e3_6 s allSeen xs, negative_iff check_39885dfe01e3_6 s allSeen xs⟩
example : tests check_39885dfe01e3_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
