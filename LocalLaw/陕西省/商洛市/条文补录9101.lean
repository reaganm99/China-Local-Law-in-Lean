import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第五十五条（节选）　市人民代表大会常务委员会应当在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构及省人民代表大会常务委员会。
义务履行逐份记录核对
-/
def check_00137d7bc0d4_55 : Rule :=
  ⟨"市人民代表大会常务委员会", .duty, "在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构及省人民代表大会常务委员会"⟩
theorem rule_00137d7bc0d4_55 (s allSeen : Fact) (xs : List Entry) :
    (review check_00137d7bc0d4_55 s allSeen xs = positive check_00137d7bc0d4_55.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_00137d7bc0d4_55 x) ∧
    (review check_00137d7bc0d4_55 s allSeen xs = negative check_00137d7bc0d4_55.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_00137d7bc0d4_55 xs = .no) :=
  ⟨positive_iff check_00137d7bc0d4_55 s allSeen xs, negative_iff check_00137d7bc0d4_55 s allSeen xs⟩
example : tests check_00137d7bc0d4_55 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第六条（节选）　市、县（区）人民政府应将排水管理工作经费列入同级财政预算，保障城市公共排水设施建设和运行维护的需要。
义务履行逐份记录核对
-/
def check_25738959af5e_6 : Rule :=
  ⟨"市、县（区）人民政府", .duty, "将排水管理工作经费列入同级财政预算，保障城市公共排水设施建设和运行维护的需要"⟩
theorem rule_25738959af5e_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_25738959af5e_6 s allSeen xs = positive check_25738959af5e_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_25738959af5e_6 x) ∧
    (review check_25738959af5e_6 s allSeen xs = negative check_25738959af5e_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_25738959af5e_6 xs = .no) :=
  ⟨positive_iff check_25738959af5e_6 s allSeen xs, negative_iff check_25738959af5e_6 s allSeen xs⟩
example : tests check_25738959af5e_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第二十七条（节选）　市、县（区）人民政府应当结合实际情况，根据本条例制定实施办法。
义务履行逐份记录核对
-/
def check_b5ce8fb7e257_27 : Rule :=
  ⟨"市、县（区）人民政府", .duty, "结合实际情况，根据本条例制定实施办法"⟩
theorem rule_b5ce8fb7e257_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_b5ce8fb7e257_27 s allSeen xs = positive check_b5ce8fb7e257_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b5ce8fb7e257_27 x) ∧
    (review check_b5ce8fb7e257_27 s allSeen xs = negative check_b5ce8fb7e257_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b5ce8fb7e257_27 xs = .no) :=
  ⟨positive_iff check_b5ce8fb7e257_27 s allSeen xs, negative_iff check_b5ce8fb7e257_27 s allSeen xs⟩
example : tests check_b5ce8fb7e257_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第十三条（节选）　市、县（区）文化主管部门应当对本级人民政府批准公布的非物质文化遗产代表性项目组织制定保护规划。
义务履行逐份记录核对
-/
def check_3a9cfdb4771e_13 : Rule :=
  ⟨"市、县（区）文化主管部门", .duty, "对本级人民政府批准公布的非物质文化遗产代表性项目组织制定保护规划"⟩
theorem rule_3a9cfdb4771e_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_3a9cfdb4771e_13 s allSeen xs = positive check_3a9cfdb4771e_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3a9cfdb4771e_13 x) ∧
    (review check_3a9cfdb4771e_13 s allSeen xs = negative check_3a9cfdb4771e_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3a9cfdb4771e_13 xs = .no) :=
  ⟨positive_iff check_3a9cfdb4771e_13 s allSeen xs, negative_iff check_3a9cfdb4771e_13 s allSeen xs⟩
example : tests check_3a9cfdb4771e_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第十四条（节选）　市、县（区）文化主管部门应当综合运用文字、图片、音像、数字化等形式，根据非物质文化遗产代表性项目的属性、特点以及存续状况，实行分类保护。
义务履行逐份记录核对
-/
def check_3a9cfdb4771e_14 : Rule :=
  ⟨"市、县（区）文化主管部门", .duty, "综合运用文字、图片、音像、数字化等形式，根据非物质文化遗产代表性项目的属性、特点以及存续状况，实行分类保护"⟩
theorem rule_3a9cfdb4771e_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_3a9cfdb4771e_14 s allSeen xs = positive check_3a9cfdb4771e_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3a9cfdb4771e_14 x) ∧
    (review check_3a9cfdb4771e_14 s allSeen xs = negative check_3a9cfdb4771e_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3a9cfdb4771e_14 xs = .no) :=
  ⟨positive_iff check_3a9cfdb4771e_14 s allSeen xs, negative_iff check_3a9cfdb4771e_14 s allSeen xs⟩
example : tests check_3a9cfdb4771e_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
