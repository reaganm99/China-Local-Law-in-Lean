import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第十九条（节选）　市人民代表大会有关的专门委员会或者常务委员会工作机构、法制工作委员会应当提前参与有关方面的地方性法规草案起草工作。
义务履行逐份记录核对
-/
def check_3cc0e546483a_19 : Rule :=
  ⟨"市人民代表大会有关的专门委员会或者常务委员会工作机构、法制工作委员会", .duty, "提前参与有关方面的地方性法规草案起草工作"⟩
theorem rule_3cc0e546483a_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_3cc0e546483a_19 s allSeen xs = positive check_3cc0e546483a_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3cc0e546483a_19 x) ∧
    (review check_3cc0e546483a_19 s allSeen xs = negative check_3cc0e546483a_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3cc0e546483a_19 xs = .no) :=
  ⟨positive_iff check_3cc0e546483a_19 s allSeen xs, negative_iff check_3cc0e546483a_19 s allSeen xs⟩
example : tests check_3cc0e546483a_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第四十八条（节选）　城乡规划、住房和城乡建设等主管部门应当将建设单位或者个人执行城乡规划的情况依法纳入信用管理体系。
义务履行逐份记录核对
-/
def check_28c886dec12c_48 : Rule :=
  ⟨"城乡规划、住房和城乡建设等主管部门", .duty, "将建设单位或者个人执行城乡规划的情况依法纳入信用管理体系"⟩
theorem rule_28c886dec12c_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_28c886dec12c_48 s allSeen xs = positive check_28c886dec12c_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_28c886dec12c_48 x) ∧
    (review check_28c886dec12c_48 s allSeen xs = negative check_28c886dec12c_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_28c886dec12c_48 xs = .no) :=
  ⟨positive_iff check_28c886dec12c_48 s allSeen xs, negative_iff check_28c886dec12c_48 s allSeen xs⟩
example : tests check_28c886dec12c_48 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第五十二条（节选）　教育、人力资源和社会保障等部门以及考试组织单位应当为参加升学考试、职业资格考试和任职考试的残疾人提供便利服务。
义务履行逐份记录核对
-/
def check_2b8fd40a3316_52 : Rule :=
  ⟨"教育、人力资源和社会保障等部门以及考试组织单位", .duty, "为参加升学考试、职业资格考试和任职考试的残疾人提供便利服务"⟩
theorem rule_2b8fd40a3316_52 (s allSeen : Fact) (xs : List Entry) :
    (review check_2b8fd40a3316_52 s allSeen xs = positive check_2b8fd40a3316_52.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2b8fd40a3316_52 x) ∧
    (review check_2b8fd40a3316_52 s allSeen xs = negative check_2b8fd40a3316_52.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2b8fd40a3316_52 xs = .no) :=
  ⟨positive_iff check_2b8fd40a3316_52 s allSeen xs, negative_iff check_2b8fd40a3316_52 s allSeen xs⟩
example : tests check_2b8fd40a3316_52 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第二十六条（节选）　市、县（市、区）人民政府文化主管部门和其他有关部门，应当举办淮剧展演活动，加强对外交流合作，扩大淮剧影响力。
义务履行逐份记录核对
-/
def check_d3e36e1a80fc_26 : Rule :=
  ⟨"市、县（市、区）人民政府文化主管部门和其他有关部门", .duty, "举办淮剧展演活动，加强对外交流合作，扩大淮剧影响力"⟩
theorem rule_d3e36e1a80fc_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_d3e36e1a80fc_26 s allSeen xs = positive check_d3e36e1a80fc_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d3e36e1a80fc_26 x) ∧
    (review check_d3e36e1a80fc_26 s allSeen xs = negative check_d3e36e1a80fc_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d3e36e1a80fc_26 xs = .no) :=
  ⟨positive_iff check_d3e36e1a80fc_26 s allSeen xs, negative_iff check_d3e36e1a80fc_26 s allSeen xs⟩
example : tests check_d3e36e1a80fc_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第三十二条（节选）　市、县（市、区）人民政府及其文化主管部门应当利用旅游景区（点）、特色街区、节庆活动，传播、展示淮剧艺术。
义务履行逐份记录核对
-/
def check_d3e36e1a80fc_32 : Rule :=
  ⟨"市、县（市、区）人民政府及其文化主管部门", .duty, "利用旅游景区（点）、特色街区、节庆活动，传播、展示淮剧艺术"⟩
theorem rule_d3e36e1a80fc_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_d3e36e1a80fc_32 s allSeen xs = positive check_d3e36e1a80fc_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d3e36e1a80fc_32 x) ∧
    (review check_d3e36e1a80fc_32 s allSeen xs = negative check_d3e36e1a80fc_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d3e36e1a80fc_32 xs = .no) :=
  ⟨positive_iff check_d3e36e1a80fc_32 s allSeen xs, negative_iff check_d3e36e1a80fc_32 s allSeen xs⟩
example : tests check_d3e36e1a80fc_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第三十二条（节选）　国家机关、企业事业单位、社会组织应当利用革命遗址和纪念设施，开展爱国主义教育和革命传统教育，传承弘扬新四军铁军精神。
义务履行逐份记录核对
-/
def check_5af94f86c7f5_32 : Rule :=
  ⟨"国家机关、企业事业单位、社会组织", .duty, "利用革命遗址和纪念设施，开展爱国主义教育和革命传统教育，传承弘扬新四军铁军精神"⟩
theorem rule_5af94f86c7f5_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_5af94f86c7f5_32 s allSeen xs = positive check_5af94f86c7f5_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5af94f86c7f5_32 x) ∧
    (review check_5af94f86c7f5_32 s allSeen xs = negative check_5af94f86c7f5_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5af94f86c7f5_32 xs = .no) :=
  ⟨positive_iff check_5af94f86c7f5_32 s allSeen xs, negative_iff check_5af94f86c7f5_32 s allSeen xs⟩
example : tests check_5af94f86c7f5_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
