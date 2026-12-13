import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第十二条（节选）　建设单位或者前期物业服务人应当将业主入住情况以书面方式及时报告街道办事处、乡镇人民政府。
义务履行逐份记录核对
-/
def check_03e880ae9453_12 : Rule :=
  ⟨"建设单位或者前期物业服务人", .duty, "将业主入住情况以书面方式及时报告街道办事处、乡镇人民政府"⟩
theorem rule_03e880ae9453_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_03e880ae9453_12 s allSeen xs = positive check_03e880ae9453_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_03e880ae9453_12 x) ∧
    (review check_03e880ae9453_12 s allSeen xs = negative check_03e880ae9453_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_03e880ae9453_12 xs = .no) :=
  ⟨positive_iff check_03e880ae9453_12 s allSeen xs, negative_iff check_03e880ae9453_12 s allSeen xs⟩
example : tests check_03e880ae9453_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第三十二条（节选）　乡镇、村集体经济组织应当从经营性收入中提取一定比例的资金，用于本乡镇、村农业技术推广的投入。
义务履行逐份记录核对
-/
def check_d819d76c342a_32 : Rule :=
  ⟨"乡镇、村集体经济组织", .duty, "从经营性收入中提取一定比例的资金，用于本乡镇、村农业技术推广的投入"⟩
theorem rule_d819d76c342a_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_d819d76c342a_32 s allSeen xs = positive check_d819d76c342a_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d819d76c342a_32 x) ∧
    (review check_d819d76c342a_32 s allSeen xs = negative check_d819d76c342a_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d819d76c342a_32 xs = .no) :=
  ⟨positive_iff check_d819d76c342a_32 s allSeen xs, negative_iff check_d819d76c342a_32 s allSeen xs⟩
example : tests check_d819d76c342a_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第五十条（节选）　市人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_7677cf8e5ebb_50 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_7677cf8e5ebb_50 (s allSeen : Fact) (xs : List Entry) :
    (review check_7677cf8e5ebb_50 s allSeen xs = positive check_7677cf8e5ebb_50.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7677cf8e5ebb_50 x) ∧
    (review check_7677cf8e5ebb_50 s allSeen xs = negative check_7677cf8e5ebb_50.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7677cf8e5ebb_50 xs = .no) :=
  ⟨positive_iff check_7677cf8e5ebb_50 s allSeen xs, negative_iff check_7677cf8e5ebb_50 s allSeen xs⟩
example : tests check_7677cf8e5ebb_50 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第二十九条（节选）　公共场所管理单位、清扫保洁单位、居民住宅区物业服务人等分类投放管理责任人，应当定时将生活垃圾集中收集至市容环境卫生行政主管部门指定的分类收集站。
义务履行逐份记录核对
-/
def check_6677b34f8a8a_29 : Rule :=
  ⟨"公共场所管理单位、清扫保洁单位、居民住宅区物业服务人等分类投放管理责任人", .duty, "定时将生活垃圾集中收集至市容环境卫生行政主管部门指定的分类收集站"⟩
theorem rule_6677b34f8a8a_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_6677b34f8a8a_29 s allSeen xs = positive check_6677b34f8a8a_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6677b34f8a8a_29 x) ∧
    (review check_6677b34f8a8a_29 s allSeen xs = negative check_6677b34f8a8a_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6677b34f8a8a_29 xs = .no) :=
  ⟨positive_iff check_6677b34f8a8a_29 s allSeen xs, negative_iff check_6677b34f8a8a_29 s allSeen xs⟩
example : tests check_6677b34f8a8a_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第十四条（节选）　国家机关、企业事业单位、社会组织应将文明行为培训纳入本单位入职教育、岗位培训、日常培训内容。
义务履行逐份记录核对
-/
def check_5234542de907_14 : Rule :=
  ⟨"国家机关、企业事业单位、社会组织", .duty, "将文明行为培训纳入本单位入职教育、岗位培训、日常培训内容"⟩
theorem rule_5234542de907_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_5234542de907_14 s allSeen xs = positive check_5234542de907_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5234542de907_14 x) ∧
    (review check_5234542de907_14 s allSeen xs = negative check_5234542de907_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5234542de907_14 xs = .no) :=
  ⟨positive_iff check_5234542de907_14 s allSeen xs, negative_iff check_5234542de907_14 s allSeen xs⟩
example : tests check_5234542de907_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文节选
第十六条（节选）　档案主管部门、档案馆和机关、团体、企业事业单位以及其他组织应当为档案工作人员的教育培训、职称评审、岗位聘用等创造条件，不断提高档案工作人员的专业知识水平和业务能力，保持档案工作人员稳定。
义务履行逐份记录核对
-/
def check_a537dee8cf8f_16 : Rule :=
  ⟨"档案主管部门、档案馆和机关、团体、企业事业单位以及其他组织", .duty, "为档案工作人员的教育培训、职称评审、岗位聘用等创造条件，不断提高档案工作人员的专业知识水平和业务能力，保持档案工作人员稳定"⟩
theorem rule_a537dee8cf8f_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_a537dee8cf8f_16 s allSeen xs = positive check_a537dee8cf8f_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a537dee8cf8f_16 x) ∧
    (review check_a537dee8cf8f_16 s allSeen xs = negative check_a537dee8cf8f_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a537dee8cf8f_16 xs = .no) :=
  ⟨positive_iff check_a537dee8cf8f_16 s allSeen xs, negative_iff check_a537dee8cf8f_16 s allSeen xs⟩
example : tests check_a537dee8cf8f_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第十三条（节选）　梅里斯达斡尔族区国家机关应注意培养和使用少数民族的科技、经济管理和其他专业人才以及妇女干部。
义务履行逐份记录核对
-/
def check_9ebc8a4e6165_13 : Rule :=
  ⟨"梅里斯达斡尔族区国家机关", .duty, "注意培养和使用少数民族的科技、经济管理和其他专业人才以及妇女干部"⟩
theorem rule_9ebc8a4e6165_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_9ebc8a4e6165_13 s allSeen xs = positive check_9ebc8a4e6165_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9ebc8a4e6165_13 x) ∧
    (review check_9ebc8a4e6165_13 s allSeen xs = negative check_9ebc8a4e6165_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9ebc8a4e6165_13 xs = .no) :=
  ⟨positive_iff check_9ebc8a4e6165_13 s allSeen xs, negative_iff check_9ebc8a4e6165_13 s allSeen xs⟩
example : tests check_9ebc8a4e6165_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第十六条（节选）　梅里斯达斡尔族区国家机关应根据本地的情况，制定符合实际的经济发展方针、政策和计划，促进本地区经济和各项社会事业发展。
义务履行逐份记录核对
-/
def check_9ebc8a4e6165_16 : Rule :=
  ⟨"梅里斯达斡尔族区国家机关", .duty, "根据本地的情况，制定符合实际的经济发展方针、政策和计划，促进本地区经济和各项社会事业发展"⟩
theorem rule_9ebc8a4e6165_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_9ebc8a4e6165_16 s allSeen xs = positive check_9ebc8a4e6165_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9ebc8a4e6165_16 x) ∧
    (review check_9ebc8a4e6165_16 s allSeen xs = negative check_9ebc8a4e6165_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9ebc8a4e6165_16 xs = .no) :=
  ⟨positive_iff check_9ebc8a4e6165_16 s allSeen xs, negative_iff check_9ebc8a4e6165_16 s allSeen xs⟩
example : tests check_9ebc8a4e6165_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第十九条（节选）　市人民政府应支持梅里斯达斡尔族区调整产业结构，开展对外经济技术合作和民族贸易活动，大力发展农、畜产品精深加工产业。
义务履行逐份记录核对
-/
def check_9ebc8a4e6165_19 : Rule :=
  ⟨"市人民政府", .duty, "支持梅里斯达斡尔族区调整产业结构，开展对外经济技术合作和民族贸易活动，大力发展农、畜产品精深加工产业"⟩
theorem rule_9ebc8a4e6165_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_9ebc8a4e6165_19 s allSeen xs = positive check_9ebc8a4e6165_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9ebc8a4e6165_19 x) ∧
    (review check_9ebc8a4e6165_19 s allSeen xs = negative check_9ebc8a4e6165_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9ebc8a4e6165_19 xs = .no) :=
  ⟨positive_iff check_9ebc8a4e6165_19 s allSeen xs, negative_iff check_9ebc8a4e6165_19 s allSeen xs⟩
example : tests check_9ebc8a4e6165_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第二十条（节选）　市人民政府和上级有关部门应扶持梅里斯达斡尔族区加快发展交通、邮电、电力等城乡基础设施建设。
义务履行逐份记录核对
-/
def check_9ebc8a4e6165_20 : Rule :=
  ⟨"市人民政府和上级有关部门", .duty, "扶持梅里斯达斡尔族区加快发展交通、邮电、电力等城乡基础设施建设"⟩
theorem rule_9ebc8a4e6165_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_9ebc8a4e6165_20 s allSeen xs = positive check_9ebc8a4e6165_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9ebc8a4e6165_20 x) ∧
    (review check_9ebc8a4e6165_20 s allSeen xs = negative check_9ebc8a4e6165_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9ebc8a4e6165_20 xs = .no) :=
  ⟨positive_iff check_9ebc8a4e6165_20 s allSeen xs, negative_iff check_9ebc8a4e6165_20 s allSeen xs⟩
example : tests check_9ebc8a4e6165_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
