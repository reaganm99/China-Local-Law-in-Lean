import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第二十八条（节选）　市和隆林各族自治县、西林县人民政府以及万峰湖保护范围内乡镇人民政府应当依托万峰湖特色资源，发展符合万峰湖保护要求的生态农业、生态旅游、休闲体育等产业，推动多业态融合发展。
义务履行逐份记录核对
-/
def check_ab2bef1e2114_28 : Rule :=
  ⟨"市和隆林各族自治县、西林县人民政府以及万峰湖保护范围内乡镇人民政府", .duty, "依托万峰湖特色资源，发展符合万峰湖保护要求的生态农业、生态旅游、休闲体育等产业，推动多业态融合发展"⟩
theorem rule_ab2bef1e2114_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_ab2bef1e2114_28 s allSeen xs = positive check_ab2bef1e2114_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ab2bef1e2114_28 x) ∧
    (review check_ab2bef1e2114_28 s allSeen xs = negative check_ab2bef1e2114_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ab2bef1e2114_28 xs = .no) :=
  ⟨positive_iff check_ab2bef1e2114_28 s allSeen xs, negative_iff check_ab2bef1e2114_28 s allSeen xs⟩
example : tests check_ab2bef1e2114_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第二十条（节选）　露天停车场的经营者或者管理者应当对场地进行硬化或者透水铺装，采取洒水、冲洗等防尘措施，保持停车场环境卫生整洁。
义务履行逐份记录核对
-/
def check_dda2eaa1bdba_20 : Rule :=
  ⟨"露天停车场的经营者或者管理者", .duty, "对场地进行硬化或者透水铺装，采取洒水、冲洗等防尘措施，保持停车场环境卫生整洁"⟩
theorem rule_dda2eaa1bdba_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_dda2eaa1bdba_20 s allSeen xs = positive check_dda2eaa1bdba_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dda2eaa1bdba_20 x) ∧
    (review check_dda2eaa1bdba_20 s allSeen xs = negative check_dda2eaa1bdba_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dda2eaa1bdba_20 xs = .no) :=
  ⟨positive_iff check_dda2eaa1bdba_20 s allSeen xs, negative_iff check_dda2eaa1bdba_20 s allSeen xs⟩
example : tests check_dda2eaa1bdba_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其文化和旅游主管部门应当充分挖掘和利用非物质文化遗产中的红色资源，鼓励和支持创作以红色文化为主题的非物质文化遗产作品，推动非物质文化遗产与红色文化紧密结合。
义务履行逐份记录核对
-/
def check_7c6bd195432b_23 : Rule :=
  ⟨"市、县（市、区）人民政府及其文化和旅游主管部门", .duty, "充分挖掘和利用非物质文化遗产中的红色资源，鼓励和支持创作以红色文化为主题的非物质文化遗产作品，推动非物质文化遗产与红色文化紧密结合"⟩
theorem rule_7c6bd195432b_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_7c6bd195432b_23 s allSeen xs = positive check_7c6bd195432b_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7c6bd195432b_23 x) ∧
    (review check_7c6bd195432b_23 s allSeen xs = negative check_7c6bd195432b_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7c6bd195432b_23 xs = .no) :=
  ⟨positive_iff check_7c6bd195432b_23 s allSeen xs, negative_iff check_7c6bd195432b_23 s allSeen xs⟩
example : tests check_7c6bd195432b_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
