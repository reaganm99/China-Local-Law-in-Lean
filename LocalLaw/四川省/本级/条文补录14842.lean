import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第五条（节选）　县级以上渔业行政主管部门应加强水产品质量标准体系建设，做好无公害水产品的管理工作。
义务履行逐份记录核对
-/
def check_9fa4ccb2e777_5 : Rule :=
  ⟨"县级以上渔业行政主管部门", .duty, "加强水产品质量标准体系建设，做好无公害水产品的管理工作"⟩
theorem rule_9fa4ccb2e777_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_9fa4ccb2e777_5 s allSeen xs = positive check_9fa4ccb2e777_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9fa4ccb2e777_5 x) ∧
    (review check_9fa4ccb2e777_5 s allSeen xs = negative check_9fa4ccb2e777_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9fa4ccb2e777_5 xs = .no) :=
  ⟨positive_iff check_9fa4ccb2e777_5 s allSeen xs, negative_iff check_9fa4ccb2e777_5 s allSeen xs⟩
example : tests check_9fa4ccb2e777_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第四条（节选）　县级以上人民政府应加强对公墓管理工作的领导，把公墓建设纳入城乡建设规划。
义务履行逐份记录核对
-/
def check_1c5f20a953df_4 : Rule :=
  ⟨"县级以上人民政府", .duty, "加强对公墓管理工作的领导，把公墓建设纳入城乡建设规划"⟩
theorem rule_1c5f20a953df_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c5f20a953df_4 s allSeen xs = positive check_1c5f20a953df_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c5f20a953df_4 x) ∧
    (review check_1c5f20a953df_4 s allSeen xs = negative check_1c5f20a953df_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c5f20a953df_4 xs = .no) :=
  ⟨positive_iff check_1c5f20a953df_4 s allSeen xs, negative_iff check_1c5f20a953df_4 s allSeen xs⟩
example : tests check_1c5f20a953df_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第十三条（节选）　招标人或招标代理机构应在事后5个工作日内逐项向有关行政主管部门提交备案材料。
义务履行逐份记录核对
-/
def check_14484e8f536d_13 : Rule :=
  ⟨"招标人或招标代理机构", .duty, "在事后5个工作日内逐项向有关行政主管部门提交备案材料"⟩
theorem rule_14484e8f536d_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_14484e8f536d_13 s allSeen xs = positive check_14484e8f536d_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_14484e8f536d_13 x) ∧
    (review check_14484e8f536d_13 s allSeen xs = negative check_14484e8f536d_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_14484e8f536d_13 xs = .no) :=
  ⟨positive_iff check_14484e8f536d_13 s allSeen xs, negative_iff check_14484e8f536d_13 s allSeen xs⟩
example : tests check_14484e8f536d_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
