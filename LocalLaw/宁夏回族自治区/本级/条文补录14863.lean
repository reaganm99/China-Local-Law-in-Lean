import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第四条（节选）　县级以上人民政府应当加强对农业机械管理工作的领导，将推进农业机械化纳入国民经济和社会发展计划，增加对农业机械化事业的投入；
义务履行逐份记录核对
-/
def check_7e82613b92be_4 : Rule :=
  ⟨"县级以上人民政府", .duty, "加强对农业机械管理工作的领导，将推进农业机械化纳入国民经济和社会发展计划，增加对农业机械化事业的投入"⟩
theorem rule_7e82613b92be_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_7e82613b92be_4 s allSeen xs = positive check_7e82613b92be_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7e82613b92be_4 x) ∧
    (review check_7e82613b92be_4 s allSeen xs = negative check_7e82613b92be_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7e82613b92be_4 xs = .no) :=
  ⟨positive_iff check_7e82613b92be_4 s allSeen xs, negative_iff check_7e82613b92be_4 s allSeen xs⟩
example : tests check_7e82613b92be_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第四条（节选）　各级人民政府应当鼓励和支持农业科技人员和农业劳动者推广应用先进的农业技术；
义务履行逐份记录核对
-/
def check_70da0b228b39_4 : Rule :=
  ⟨"各级人民政府", .duty, "鼓励和支持农业科技人员和农业劳动者推广应用先进的农业技术"⟩
theorem rule_70da0b228b39_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_70da0b228b39_4 s allSeen xs = positive check_70da0b228b39_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_70da0b228b39_4 x) ∧
    (review check_70da0b228b39_4 s allSeen xs = negative check_70da0b228b39_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_70da0b228b39_4 xs = .no) :=
  ⟨positive_iff check_70da0b228b39_4 s allSeen xs, negative_iff check_70da0b228b39_4 s allSeen xs⟩
example : tests check_70da0b228b39_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第十六条（节选）　各级国家农业技术推广机构应当根据当地实际情况，选定农业技术推广项目；
义务履行逐份记录核对
-/
def check_70da0b228b39_16 : Rule :=
  ⟨"各级国家农业技术推广机构", .duty, "根据当地实际情况，选定农业技术推广项目"⟩
theorem rule_70da0b228b39_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_70da0b228b39_16 s allSeen xs = positive check_70da0b228b39_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_70da0b228b39_16 x) ∧
    (review check_70da0b228b39_16 s allSeen xs = negative check_70da0b228b39_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_70da0b228b39_16 xs = .no) :=
  ⟨positive_iff check_70da0b228b39_16 s allSeen xs, negative_iff check_70da0b228b39_16 s allSeen xs⟩
example : tests check_70da0b228b39_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第三条（节选）　县级以上人民政府应当制定教师队伍建设规划，并负责组织实施；
义务履行逐份记录核对
-/
def check_0b1039559448_3 : Rule :=
  ⟨"县级以上人民政府", .duty, "制定教师队伍建设规划，并负责组织实施"⟩
theorem rule_0b1039559448_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_0b1039559448_3 s allSeen xs = positive check_0b1039559448_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0b1039559448_3 x) ∧
    (review check_0b1039559448_3 s allSeen xs = negative check_0b1039559448_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0b1039559448_3 xs = .no) :=
  ⟨positive_iff check_0b1039559448_3 s allSeen xs, negative_iff check_0b1039559448_3 s allSeen xs⟩
example : tests check_0b1039559448_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
