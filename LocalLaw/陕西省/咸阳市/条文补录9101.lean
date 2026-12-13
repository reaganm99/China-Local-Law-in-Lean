import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第十五条（节选）　市、县（市、区）人民政府科学技术主管部门和其他有关部门应当坚持科技成果转化的市场需求导向，引导企业、研究开发机构、高等院校围绕市场需求进行科学研究与技术开发。
义务履行逐份记录核对
-/
def check_736701d5a470_15 : Rule :=
  ⟨"市、县（市、区）人民政府科学技术主管部门和其他有关部门", .duty, "坚持科技成果转化的市场需求导向，引导企业、研究开发机构、高等院校围绕市场需求进行科学研究与技术开发"⟩
theorem rule_736701d5a470_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_736701d5a470_15 s allSeen xs = positive check_736701d5a470_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_736701d5a470_15 x) ∧
    (review check_736701d5a470_15 s allSeen xs = negative check_736701d5a470_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_736701d5a470_15 xs = .no) :=
  ⟨positive_iff check_736701d5a470_15 s allSeen xs, negative_iff check_736701d5a470_15 s allSeen xs⟩
example : tests check_736701d5a470_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第八十三条（节选）　市人民代表大会常务委员会应当在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构以及省人民代表大会常务委员会。
义务履行逐份记录核对
-/
def check_6cb0dcf265d9_83 : Rule :=
  ⟨"市人民代表大会常务委员会", .duty, "在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构以及省人民代表大会常务委员会"⟩
theorem rule_6cb0dcf265d9_83 (s allSeen : Fact) (xs : List Entry) :
    (review check_6cb0dcf265d9_83 s allSeen xs = positive check_6cb0dcf265d9_83.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6cb0dcf265d9_83 x) ∧
    (review check_6cb0dcf265d9_83 s allSeen xs = negative check_6cb0dcf265d9_83.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6cb0dcf265d9_83 xs = .no) :=
  ⟨positive_iff check_6cb0dcf265d9_83 s allSeen xs, negative_iff check_6cb0dcf265d9_83 s allSeen xs⟩
example : tests check_6cb0dcf265d9_83 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第十条（节选）　市、县（市、区）文化主管部门应当综合运用文字、图片、音像、数字化等形式，根据非物质文化遗产代表性项目的属性、特点以及存续状况，实行分类保护。
义务履行逐份记录核对
-/
def check_f014826b5d4c_10 : Rule :=
  ⟨"市、县（市、区）文化主管部门", .duty, "综合运用文字、图片、音像、数字化等形式，根据非物质文化遗产代表性项目的属性、特点以及存续状况，实行分类保护"⟩
theorem rule_f014826b5d4c_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_f014826b5d4c_10 s allSeen xs = positive check_f014826b5d4c_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f014826b5d4c_10 x) ∧
    (review check_f014826b5d4c_10 s allSeen xs = negative check_f014826b5d4c_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f014826b5d4c_10 xs = .no) :=
  ⟨positive_iff check_f014826b5d4c_10 s allSeen xs, negative_iff check_f014826b5d4c_10 s allSeen xs⟩
example : tests check_f014826b5d4c_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
