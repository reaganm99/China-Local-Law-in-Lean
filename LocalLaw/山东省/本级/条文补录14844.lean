import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第十一条（节选）　招标代理机构必须在招标人委托的范围、期限内办理招标事宜，并遵守本办法有关招标人的规定；
义务履行逐份记录核对
-/
def check_6abcebca8cd5_11 : Rule :=
  ⟨"招标代理机构", .duty, "在招标人委托的范围、期限内办理招标事宜，并遵守本办法有关招标人的规定"⟩
theorem rule_6abcebca8cd5_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_6abcebca8cd5_11 s allSeen xs = positive check_6abcebca8cd5_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6abcebca8cd5_11 x) ∧
    (review check_6abcebca8cd5_11 s allSeen xs = negative check_6abcebca8cd5_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6abcebca8cd5_11 xs = .no) :=
  ⟨positive_iff check_6abcebca8cd5_11 s allSeen xs, negative_iff check_6abcebca8cd5_11 s allSeen xs⟩
example : tests check_6abcebca8cd5_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第四十八条（节选）　社会保险经办机构应当对符合条件的失业残疾人依法足额发放失业保险金；
义务履行逐份记录核对
-/
def check_e6aa27b1e2a6_48 : Rule :=
  ⟨"社会保险经办机构", .duty, "对符合条件的失业残疾人依法足额发放失业保险金"⟩
theorem rule_e6aa27b1e2a6_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_e6aa27b1e2a6_48 s allSeen xs = positive check_e6aa27b1e2a6_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e6aa27b1e2a6_48 x) ∧
    (review check_e6aa27b1e2a6_48 s allSeen xs = negative check_e6aa27b1e2a6_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e6aa27b1e2a6_48 xs = .no) :=
  ⟨positive_iff check_e6aa27b1e2a6_48 s allSeen xs, negative_iff check_e6aa27b1e2a6_48 s allSeen xs⟩
example : tests check_e6aa27b1e2a6_48 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第二十五条（节选）　县级以上人民政府应当保证必要的资金投入，用于港口公用的航道、防波堤、锚地等基础设施的建设和维护；
义务履行逐份记录核对
-/
def check_4d5da570eeed_25 : Rule :=
  ⟨"县级以上人民政府", .duty, "保证必要的资金投入，用于港口公用的航道、防波堤、锚地等基础设施的建设和维护"⟩
theorem rule_4d5da570eeed_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_4d5da570eeed_25 s allSeen xs = positive check_4d5da570eeed_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4d5da570eeed_25 x) ∧
    (review check_4d5da570eeed_25 s allSeen xs = negative check_4d5da570eeed_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4d5da570eeed_25 xs = .no) :=
  ⟨positive_iff check_4d5da570eeed_25 s allSeen xs, negative_iff check_4d5da570eeed_25 s allSeen xs⟩
example : tests check_4d5da570eeed_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第二十二条（节选）　县级以上人民政府文化主管部门应当加强对非物质文化遗产代表性项目的保护；
义务履行逐份记录核对
-/
def check_362e5db5185c_22 : Rule :=
  ⟨"县级以上人民政府文化主管部门", .duty, "加强对非物质文化遗产代表性项目的保护"⟩
theorem rule_362e5db5185c_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_362e5db5185c_22 s allSeen xs = positive check_362e5db5185c_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_362e5db5185c_22 x) ∧
    (review check_362e5db5185c_22 s allSeen xs = negative check_362e5db5185c_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_362e5db5185c_22 xs = .no) :=
  ⟨positive_iff check_362e5db5185c_22 s allSeen xs, negative_iff check_362e5db5185c_22 s allSeen xs⟩
example : tests check_362e5db5185c_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第三十条（节选）　县级以上人民政府应当设立非物质文化遗产展示、传承场所，保存和宣传当地的非物质文化遗产；
义务履行逐份记录核对
-/
def check_362e5db5185c_30 : Rule :=
  ⟨"县级以上人民政府", .duty, "设立非物质文化遗产展示、传承场所，保存和宣传当地的非物质文化遗产"⟩
theorem rule_362e5db5185c_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_362e5db5185c_30 s allSeen xs = positive check_362e5db5185c_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_362e5db5185c_30 x) ∧
    (review check_362e5db5185c_30 s allSeen xs = negative check_362e5db5185c_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_362e5db5185c_30 xs = .no) :=
  ⟨positive_iff check_362e5db5185c_30 s allSeen xs, negative_iff check_362e5db5185c_30 s allSeen xs⟩
example : tests check_362e5db5185c_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
