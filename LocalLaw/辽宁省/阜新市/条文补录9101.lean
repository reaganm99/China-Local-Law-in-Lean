import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第十六条（节选）　产生生活垃圾的村民、驻村单位和个人，应当按照农村生活垃圾分类指导目录在指定地点分类投放。
义务履行逐份记录核对
-/
def check_d37c537ce573_16 : Rule :=
  ⟨"产生生活垃圾的村民、驻村单位和个人", .duty, "按照农村生活垃圾分类指导目录在指定地点分类投放"⟩
theorem rule_d37c537ce573_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_d37c537ce573_16 s allSeen xs = positive check_d37c537ce573_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d37c537ce573_16 x) ∧
    (review check_d37c537ce573_16 s allSeen xs = negative check_d37c537ce573_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d37c537ce573_16 xs = .no) :=
  ⟨positive_iff check_d37c537ce573_16 s allSeen xs, negative_iff check_d37c537ce573_16 s allSeen xs⟩
example : tests check_d37c537ce573_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《阜新市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47
原文节选
第二十条（节选）　公民应当文明养犬，采取有效措施管控犬只吠叫，避免干扰他人正常生活；
义务履行逐份记录核对
-/
def check_a14bdb803209_20 : Rule :=
  ⟨"公民", .duty, "文明养犬，采取有效措施管控犬只吠叫，避免干扰他人正常生活"⟩
theorem rule_a14bdb803209_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_a14bdb803209_20 s allSeen xs = positive check_a14bdb803209_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a14bdb803209_20 x) ∧
    (review check_a14bdb803209_20 s allSeen xs = negative check_a14bdb803209_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a14bdb803209_20 xs = .no) :=
  ⟨positive_iff check_a14bdb803209_20 s allSeen xs, negative_iff check_a14bdb803209_20 s allSeen xs⟩
example : tests check_a14bdb803209_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第十四条（节选）　市、细河流域县人民政府应当坚持山水林田湖草沙一体化保护和系统治理，建立健全细河流域生态保护与修复长效机制，提高生态承载能力。
义务履行逐份记录核对
-/
def check_99b2301e1739_14 : Rule :=
  ⟨"市、细河流域县人民政府", .duty, "坚持山水林田湖草沙一体化保护和系统治理，建立健全细河流域生态保护与修复长效机制，提高生态承载能力"⟩
theorem rule_99b2301e1739_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_99b2301e1739_14 s allSeen xs = positive check_99b2301e1739_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_99b2301e1739_14 x) ∧
    (review check_99b2301e1739_14 s allSeen xs = negative check_99b2301e1739_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_99b2301e1739_14 xs = .no) :=
  ⟨positive_iff check_99b2301e1739_14 s allSeen xs, negative_iff check_99b2301e1739_14 s allSeen xs⟩
example : tests check_99b2301e1739_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第二十九条（节选）　市、细河流域县水行政主管部门应当因地制宜采取河道清障、清淤疏浚、岸坡整治、堤防加固、水源涵养与水土保持、河湖管护等治理措施，增强河道、水库防御洪水能力。
义务履行逐份记录核对
-/
def check_99b2301e1739_29 : Rule :=
  ⟨"市、细河流域县水行政主管部门", .duty, "因地制宜采取河道清障、清淤疏浚、岸坡整治、堤防加固、水源涵养与水土保持、河湖管护等治理措施，增强河道、水库防御洪水能力"⟩
theorem rule_99b2301e1739_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_99b2301e1739_29 s allSeen xs = positive check_99b2301e1739_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_99b2301e1739_29 x) ∧
    (review check_99b2301e1739_29 s allSeen xs = negative check_99b2301e1739_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_99b2301e1739_29 xs = .no) :=
  ⟨positive_iff check_99b2301e1739_29 s allSeen xs, negative_iff check_99b2301e1739_29 s allSeen xs⟩
example : tests check_99b2301e1739_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
