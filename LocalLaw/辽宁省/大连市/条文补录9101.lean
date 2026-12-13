import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第二十二条（节选）　市及区（市）、县人民政府及其工作部门，可以把专业性、技术性较强，适宜由科技中介机构开展的工作，委托有条件的科技中介服务机构办理。
可选行为逐份记录核对
-/
def check_48f4f5e7cbf3_22 : Rule :=
  ⟨"市及区（市）、县人民政府及其工作部门", .permission, "把专业性、技术性较强，适宜由科技中介机构开展的工作，委托有条件的科技中介服务机构办理"⟩
theorem rule_48f4f5e7cbf3_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_48f4f5e7cbf3_22 s allSeen xs = positive check_48f4f5e7cbf3_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_48f4f5e7cbf3_22 x) ∧
    (review check_48f4f5e7cbf3_22 s allSeen xs = negative check_48f4f5e7cbf3_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_48f4f5e7cbf3_22 xs = .no) :=
  ⟨positive_iff check_48f4f5e7cbf3_22 s allSeen xs, negative_iff check_48f4f5e7cbf3_22 s allSeen xs⟩
example : tests check_48f4f5e7cbf3_22 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第二十九条（节选）　大连市人民政府可以依照本条例制定单项行政规章。
可选行为逐份记录核对
-/
def check_a3e1d093d421_29 : Rule :=
  ⟨"大连市人民政府", .permission, "依照本条例制定单项行政规章"⟩
theorem rule_a3e1d093d421_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_a3e1d093d421_29 s allSeen xs = positive check_a3e1d093d421_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a3e1d093d421_29 x) ∧
    (review check_a3e1d093d421_29 s allSeen xs = negative check_a3e1d093d421_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a3e1d093d421_29 xs = .no) :=
  ⟨positive_iff check_a3e1d093d421_29 s allSeen xs, negative_iff check_a3e1d093d421_29 s allSeen xs⟩
example : tests check_a3e1d093d421_29 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第三十八条（节选）　乡镇人民政府、街道办事处、城乡社区应当为群团组织、社会组织、社会工作者、社区志愿者和社会慈善资源等社会力量参与基层社会治理或者开展服务活动，提供必要的支持和便利。
义务履行逐份记录核对
-/
def check_39094a5725f9_38 : Rule :=
  ⟨"乡镇人民政府、街道办事处、城乡社区", .duty, "为群团组织、社会组织、社会工作者、社区志愿者和社会慈善资源等社会力量参与基层社会治理或者开展服务活动，提供必要的支持和便利"⟩
theorem rule_39094a5725f9_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_39094a5725f9_38 s allSeen xs = positive check_39094a5725f9_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_39094a5725f9_38 x) ∧
    (review check_39094a5725f9_38 s allSeen xs = negative check_39094a5725f9_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_39094a5725f9_38 xs = .no) :=
  ⟨positive_iff check_39094a5725f9_38 s allSeen xs, negative_iff check_39094a5725f9_38 s allSeen xs⟩
example : tests check_39094a5725f9_38 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第四十二条（节选）　乡镇人民代表大会主席团、街道人大工作委员会应当组织、引导人大代表参与基层社会治理活动。
义务履行逐份记录核对
-/
def check_39094a5725f9_42 : Rule :=
  ⟨"乡镇人民代表大会主席团、街道人大工作委员会", .duty, "组织、引导人大代表参与基层社会治理活动"⟩
theorem rule_39094a5725f9_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_39094a5725f9_42 s allSeen xs = positive check_39094a5725f9_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_39094a5725f9_42 x) ∧
    (review check_39094a5725f9_42 s allSeen xs = negative check_39094a5725f9_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_39094a5725f9_42 xs = .no) :=
  ⟨positive_iff check_39094a5725f9_42 s allSeen xs, negative_iff check_39094a5725f9_42 s allSeen xs⟩
example : tests check_39094a5725f9_42 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第十九条（节选）　城市公共设施的所有人或者使用人应当采取措施，加强对城市公共设施的管理和维护，延长其使用寿命。
义务履行逐份记录核对
-/
def check_97356cbeecd9_19 : Rule :=
  ⟨"城市公共设施的所有人或者使用人", .duty, "采取措施，加强对城市公共设施的管理和维护，延长其使用寿命"⟩
theorem rule_97356cbeecd9_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_97356cbeecd9_19 s allSeen xs = positive check_97356cbeecd9_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_97356cbeecd9_19 x) ∧
    (review check_97356cbeecd9_19 s allSeen xs = negative check_97356cbeecd9_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_97356cbeecd9_19 xs = .no) :=
  ⟨positive_iff check_97356cbeecd9_19 s allSeen xs, negative_iff check_97356cbeecd9_19 s allSeen xs⟩
example : tests check_97356cbeecd9_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第四条（节选）　工商、技术监督、财政、税务、物价、审计等部门应依照各自的职责分工，共同做好技术市场的管理工作。
义务履行逐份记录核对
-/
def check_24e467591258_4 : Rule :=
  ⟨"工商、技术监督、财政、税务、物价、审计等部门", .duty, "依照各自的职责分工，共同做好技术市场的管理工作"⟩
theorem rule_24e467591258_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_24e467591258_4 s allSeen xs = positive check_24e467591258_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_24e467591258_4 x) ∧
    (review check_24e467591258_4 s allSeen xs = negative check_24e467591258_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_24e467591258_4 xs = .no) :=
  ⟨positive_iff check_24e467591258_4 s allSeen xs, negative_iff check_24e467591258_4 s allSeen xs⟩
example : tests check_24e467591258_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第六十七条（节选）　街道办事处、乡镇人民政府应当聘请相关领域专业人员，充实人民调解委员会，专门调解物业服务纠纷。
义务履行逐份记录核对
-/
def check_588eaf6617b7_67 : Rule :=
  ⟨"街道办事处、乡镇人民政府", .duty, "聘请相关领域专业人员，充实人民调解委员会，专门调解物业服务纠纷"⟩
theorem rule_588eaf6617b7_67 (s allSeen : Fact) (xs : List Entry) :
    (review check_588eaf6617b7_67 s allSeen xs = positive check_588eaf6617b7_67.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_588eaf6617b7_67 x) ∧
    (review check_588eaf6617b7_67 s allSeen xs = negative check_588eaf6617b7_67.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_588eaf6617b7_67 xs = .no) :=
  ⟨positive_iff check_588eaf6617b7_67 s allSeen xs, negative_iff check_588eaf6617b7_67 s allSeen xs⟩
example : tests check_588eaf6617b7_67 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第十条（节选）　生产主要农作物和林木商品种子的单位和个人，应按《种子生产许可证》核定的地点、种类、品种、面积、用途等进行生产。
义务履行逐份记录核对
-/
def check_11720c215635_10 : Rule :=
  ⟨"生产主要农作物和林木商品种子的单位和个人", .duty, "按《种子生产许可证》核定的地点、种类、品种、面积、用途等进行生产"⟩
theorem rule_11720c215635_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_11720c215635_10 s allSeen xs = positive check_11720c215635_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_11720c215635_10 x) ∧
    (review check_11720c215635_10 s allSeen xs = negative check_11720c215635_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_11720c215635_10 xs = .no) :=
  ⟨positive_iff check_11720c215635_10 s allSeen xs, negative_iff check_11720c215635_10 s allSeen xs⟩
example : tests check_11720c215635_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第十二条（节选）　民用建筑的建设单位、产权人、管理人以及使用人，应当为电信业务经营者使用区域内的配套通信基础设施提供平等的接入和使用条件。
义务履行逐份记录核对
-/
def check_b27b22a96bca_12 : Rule :=
  ⟨"民用建筑的建设单位、产权人、管理人以及使用人", .duty, "为电信业务经营者使用区域内的配套通信基础设施提供平等的接入和使用条件"⟩
theorem rule_b27b22a96bca_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_b27b22a96bca_12 s allSeen xs = positive check_b27b22a96bca_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b27b22a96bca_12 x) ∧
    (review check_b27b22a96bca_12 s allSeen xs = negative check_b27b22a96bca_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b27b22a96bca_12 xs = .no) :=
  ⟨positive_iff check_b27b22a96bca_12 s allSeen xs, negative_iff check_b27b22a96bca_12 s allSeen xs⟩
example : tests check_b27b22a96bca_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《大连市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd
原文节选
第十六条（节选）　建设工程的设计、施工、监理等单位应当按照抗震设防要求和工程建设强制性标准进行抗震设计、施工、监理。
义务履行逐份记录核对
-/
def check_ed5be2a05b62_16 : Rule :=
  ⟨"建设工程的设计、施工、监理等单位", .duty, "按照抗震设防要求和工程建设强制性标准进行抗震设计、施工、监理"⟩
theorem rule_ed5be2a05b62_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_ed5be2a05b62_16 s allSeen xs = positive check_ed5be2a05b62_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ed5be2a05b62_16 x) ∧
    (review check_ed5be2a05b62_16 s allSeen xs = negative check_ed5be2a05b62_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ed5be2a05b62_16 xs = .no) :=
  ⟨positive_iff check_ed5be2a05b62_16 s allSeen xs, negative_iff check_ed5be2a05b62_16 s allSeen xs⟩
example : tests check_ed5be2a05b62_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
