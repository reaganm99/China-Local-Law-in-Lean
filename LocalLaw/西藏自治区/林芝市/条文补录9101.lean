import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第四十三条（节选）　主席团应当将候选人的基本情况印发代表。
义务履行逐份记录核对
-/
def check_bbf407120c28_43 : Rule :=
  ⟨"主席团", .duty, "将候选人的基本情况印发代表"⟩
theorem rule_bbf407120c28_43 (s allSeen : Fact) (xs : List Entry) :
    (review check_bbf407120c28_43 s allSeen xs = positive check_bbf407120c28_43.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bbf407120c28_43 x) ∧
    (review check_bbf407120c28_43 s allSeen xs = negative check_bbf407120c28_43.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bbf407120c28_43 xs = .no) :=
  ⟨positive_iff check_bbf407120c28_43 s allSeen xs, negative_iff check_bbf407120c28_43 s allSeen xs⟩
example : tests check_bbf407120c28_43 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第四条（节选）　市人民代表大会及其常务委员会，应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。
义务履行逐份记录核对
-/
def check_50e926db5f3d_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .duty, "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性"⟩
theorem rule_50e926db5f3d_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_50e926db5f3d_4 s allSeen xs = positive check_50e926db5f3d_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_50e926db5f3d_4 x) ∧
    (review check_50e926db5f3d_4 s allSeen xs = negative check_50e926db5f3d_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_50e926db5f3d_4 xs = .no) :=
  ⟨positive_iff check_50e926db5f3d_4 s allSeen xs, negative_iff check_50e926db5f3d_4 s allSeen xs⟩
example : tests check_50e926db5f3d_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第五十八条（节选）　市人民代表大会常务委员会法制工作委员会可以对市人民代表大会及其常务委员会制定的地方性法规的有关具体问题的询问予以答复，并报市人民代表大会常务委员会备案。
可选行为逐份记录核对
-/
def check_50e926db5f3d_58 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", .permission, "对市人民代表大会及其常务委员会制定的地方性法规的有关具体问题的询问予以答复，并报市人民代表大会常务委员会备案"⟩
theorem rule_50e926db5f3d_58 (s allSeen : Fact) (xs : List Entry) :
    (review check_50e926db5f3d_58 s allSeen xs = positive check_50e926db5f3d_58.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_50e926db5f3d_58 x) ∧
    (review check_50e926db5f3d_58 s allSeen xs = negative check_50e926db5f3d_58.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_50e926db5f3d_58 xs = .no) :=
  ⟨positive_iff check_50e926db5f3d_58 s allSeen xs, negative_iff check_50e926db5f3d_58 s allSeen xs⟩
example : tests check_50e926db5f3d_58 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第五十八条（节选）　市、县（区）人民政府可以根据本条例制定实施细则或者管理办法。
可选行为逐份记录核对
-/
def check_c6fdfacb15a4_58 : Rule :=
  ⟨"市、县（区）人民政府", .permission, "根据本条例制定实施细则或者管理办法"⟩
theorem rule_c6fdfacb15a4_58 (s allSeen : Fact) (xs : List Entry) :
    (review check_c6fdfacb15a4_58 s allSeen xs = positive check_c6fdfacb15a4_58.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c6fdfacb15a4_58 x) ∧
    (review check_c6fdfacb15a4_58 s allSeen xs = negative check_c6fdfacb15a4_58.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c6fdfacb15a4_58 xs = .no) :=
  ⟨positive_iff check_c6fdfacb15a4_58 s allSeen xs, negative_iff check_c6fdfacb15a4_58 s allSeen xs⟩
example : tests check_c6fdfacb15a4_58 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第三十八条（节选）　市人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_f5e18b26812c_38 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_f5e18b26812c_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_f5e18b26812c_38 s allSeen xs = positive check_f5e18b26812c_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f5e18b26812c_38 x) ∧
    (review check_f5e18b26812c_38 s allSeen xs = negative check_f5e18b26812c_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f5e18b26812c_38 xs = .no) :=
  ⟨positive_iff check_f5e18b26812c_38 s allSeen xs, negative_iff check_f5e18b26812c_38 s allSeen xs⟩
example : tests check_f5e18b26812c_38 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
