import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第八条（节选）　市、县（市）区人民政府及其人力资源和社会保障、教育等有关部门应当面向域内外宣传人才发展政策、重点人才项目和人才创新创业事迹。
义务履行逐份记录核对
-/
def check_cb17a89e187d_8 : Rule :=
  ⟨"市、县（市）区人民政府及其人力资源和社会保障、教育等有关部门", .duty, "面向域内外宣传人才发展政策、重点人才项目和人才创新创业事迹"⟩
theorem rule_cb17a89e187d_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_cb17a89e187d_8 s allSeen xs = positive check_cb17a89e187d_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cb17a89e187d_8 x) ∧
    (review check_cb17a89e187d_8 s allSeen xs = negative check_cb17a89e187d_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cb17a89e187d_8 xs = .no) :=
  ⟨positive_iff check_cb17a89e187d_8 s allSeen xs, negative_iff check_cb17a89e187d_8 s allSeen xs⟩
example : tests check_cb17a89e187d_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第七条（节选）　市人民代表大会及常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。
义务履行逐份记录核对
-/
def check_0bcc604ae9f4_7 : Rule :=
  ⟨"市人民代表大会及常务委员会", .duty, "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_0bcc604ae9f4_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_0bcc604ae9f4_7 s allSeen xs = positive check_0bcc604ae9f4_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0bcc604ae9f4_7 x) ∧
    (review check_0bcc604ae9f4_7 s allSeen xs = negative check_0bcc604ae9f4_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0bcc604ae9f4_7 xs = .no) :=
  ⟨positive_iff check_0bcc604ae9f4_7 s allSeen xs, negative_iff check_0bcc604ae9f4_7 s allSeen xs⟩
example : tests check_0bcc604ae9f4_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第二十三条（节选）　城市公共供水单位应当在公共供水设施安全保护区设立明显标志。
义务履行逐份记录核对
-/
def check_32a51c9df1f8_23 : Rule :=
  ⟨"城市公共供水单位", .duty, "在公共供水设施安全保护区设立明显标志"⟩
theorem rule_32a51c9df1f8_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_32a51c9df1f8_23 s allSeen xs = positive check_32a51c9df1f8_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_32a51c9df1f8_23 x) ∧
    (review check_32a51c9df1f8_23 s allSeen xs = negative check_32a51c9df1f8_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_32a51c9df1f8_23 xs = .no) :=
  ⟨positive_iff check_32a51c9df1f8_23 s allSeen xs, negative_iff check_32a51c9df1f8_23 s allSeen xs⟩
example : tests check_32a51c9df1f8_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
