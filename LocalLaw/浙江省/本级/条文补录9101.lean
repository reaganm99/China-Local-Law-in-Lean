import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第二十七条（节选）　主席团应当在组织代表听取和讨论专项工作报告前，组织代表对有关工作进行视察或者专题调查研究。
义务履行逐份记录核对
-/
def check_9b4fa6d2f573_27 : Rule :=
  ⟨"主席团", .duty, "在组织代表听取和讨论专项工作报告前，组织代表对有关工作进行视察或者专题调查研究"⟩
theorem rule_9b4fa6d2f573_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_9b4fa6d2f573_27 s allSeen xs = positive check_9b4fa6d2f573_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9b4fa6d2f573_27 x) ∧
    (review check_9b4fa6d2f573_27 s allSeen xs = negative check_9b4fa6d2f573_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9b4fa6d2f573_27 xs = .no) :=
  ⟨positive_iff check_9b4fa6d2f573_27 s allSeen xs, negative_iff check_9b4fa6d2f573_27 s allSeen xs⟩
example : tests check_9b4fa6d2f573_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第三十一条（节选）　主席团应当有计划地组织代表视察、调研本行政区域内财政资金投资的环境保护、交通、农田水利、供水、供电、供气、文化、卫生、教育、社会养老服务等工程建设情况和设施运行维护情况，并向相关单位或者部门提出建议、意见。
义务履行逐份记录核对
-/
def check_9b4fa6d2f573_31 : Rule :=
  ⟨"主席团", .duty, "有计划地组织代表视察、调研本行政区域内财政资金投资的环境保护、交通、农田水利、供水、供电、供气、文化、卫生、教育、社会养老服务等工程建设情况和设施运行维护情况，并向相关单位或者部门提出建议、意见"⟩
theorem rule_9b4fa6d2f573_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_9b4fa6d2f573_31 s allSeen xs = positive check_9b4fa6d2f573_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9b4fa6d2f573_31 x) ∧
    (review check_9b4fa6d2f573_31 s allSeen xs = negative check_9b4fa6d2f573_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9b4fa6d2f573_31 xs = .no) :=
  ⟨positive_iff check_9b4fa6d2f573_31 s allSeen xs, negative_iff check_9b4fa6d2f573_31 s allSeen xs⟩
example : tests check_9b4fa6d2f573_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第四十一条（节选）　省人民代表大会常务委员会可以采取开展常委会领导接待代表活动、召开办理工作座谈会或者组织代表视察、评议、跟踪督办、第三方评估等形式，加强对代表建议、批评和意见办理工作的检查督促。
可选行为逐份记录核对
-/
def check_79caa0aa885c_41 : Rule :=
  ⟨"省人民代表大会常务委员会", .permission, "采取开展常委会领导接待代表活动、召开办理工作座谈会或者组织代表视察、评议、跟踪督办、第三方评估等形式，加强对代表建议、批评和意见办理工作的检查督促"⟩
theorem rule_79caa0aa885c_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_79caa0aa885c_41 s allSeen xs = positive check_79caa0aa885c_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_79caa0aa885c_41 x) ∧
    (review check_79caa0aa885c_41 s allSeen xs = negative check_79caa0aa885c_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_79caa0aa885c_41 xs = .no) :=
  ⟨positive_iff check_79caa0aa885c_41 s allSeen xs, negative_iff check_79caa0aa885c_41 s allSeen xs⟩
example : tests check_79caa0aa885c_41 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第四十三条（节选）　县（市、区）人民政府应当将乡镇会计代理机构的办公条件、人员工资等所需经费，列入财政预算。
义务履行逐份记录核对
-/
def check_5d5bd3105c82_43 : Rule :=
  ⟨"县（市、区）人民政府", .duty, "将乡镇会计代理机构的办公条件、人员工资等所需经费，列入财政预算"⟩
theorem rule_5d5bd3105c82_43 (s allSeen : Fact) (xs : List Entry) :
    (review check_5d5bd3105c82_43 s allSeen xs = positive check_5d5bd3105c82_43.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5d5bd3105c82_43 x) ∧
    (review check_5d5bd3105c82_43 s allSeen xs = negative check_5d5bd3105c82_43.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5d5bd3105c82_43 xs = .no) :=
  ⟨positive_iff check_5d5bd3105c82_43 s allSeen xs, negative_iff check_5d5bd3105c82_43 s allSeen xs⟩
example : tests check_5d5bd3105c82_43 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第三十一条（节选）　城市、县级人民政府应当在历史文化街区、名镇、名村核心保护范围的主要出入口设置保护标志。
义务履行逐份记录核对
-/
def check_40b7dda35bc5_31 : Rule :=
  ⟨"城市、县级人民政府", .duty, "在历史文化街区、名镇、名村核心保护范围的主要出入口设置保护标志"⟩
theorem rule_40b7dda35bc5_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_40b7dda35bc5_31 s allSeen xs = positive check_40b7dda35bc5_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_40b7dda35bc5_31 x) ∧
    (review check_40b7dda35bc5_31 s allSeen xs = negative check_40b7dda35bc5_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_40b7dda35bc5_31 xs = .no) :=
  ⟨positive_iff check_40b7dda35bc5_31 s allSeen xs, negative_iff check_40b7dda35bc5_31 s allSeen xs⟩
example : tests check_40b7dda35bc5_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第六条（节选）　村民委员会、村经济合作社以及国有农场（林场、渔场）等农业生产经营组织，应当支持、配合和参与土地整治工作。
义务履行逐份记录核对
-/
def check_0c33a0f57465_6 : Rule :=
  ⟨"村民委员会、村经济合作社以及国有农场（林场、渔场）等农业生产经营组织", .duty, "支持、配合和参与土地整治工作"⟩
theorem rule_0c33a0f57465_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_0c33a0f57465_6 s allSeen xs = positive check_0c33a0f57465_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0c33a0f57465_6 x) ∧
    (review check_0c33a0f57465_6 s allSeen xs = negative check_0c33a0f57465_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0c33a0f57465_6 xs = .no) :=
  ⟨positive_iff check_0c33a0f57465_6 s allSeen xs, negative_iff check_0c33a0f57465_6 s allSeen xs⟩
example : tests check_0c33a0f57465_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第四条（节选）　县级以上人民政府应加强对土地监察工作的领导，依法对土地监察活动实施监督检查。
义务履行逐份记录核对
-/
def check_148161758c79_4 : Rule :=
  ⟨"县级以上人民政府", .duty, "加强对土地监察工作的领导，依法对土地监察活动实施监督检查"⟩
theorem rule_148161758c79_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_148161758c79_4 s allSeen xs = positive check_148161758c79_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_148161758c79_4 x) ∧
    (review check_148161758c79_4 s allSeen xs = negative check_148161758c79_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_148161758c79_4 xs = .no) :=
  ⟨positive_iff check_148161758c79_4 s allSeen xs, negative_iff check_148161758c79_4 s allSeen xs⟩
example : tests check_148161758c79_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第七条（节选）　农业、林业部门应按国家有关规定加强对基本农田和林地保护情况的监督。
义务履行逐份记录核对
-/
def check_148161758c79_7 : Rule :=
  ⟨"农业、林业部门", .duty, "按国家有关规定加强对基本农田和林地保护情况的监督"⟩
theorem rule_148161758c79_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_148161758c79_7 s allSeen xs = positive check_148161758c79_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_148161758c79_7 x) ∧
    (review check_148161758c79_7 s allSeen xs = negative check_148161758c79_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_148161758c79_7 xs = .no) :=
  ⟨positive_iff check_148161758c79_7 s allSeen xs, negative_iff check_148161758c79_7 s allSeen xs⟩
example : tests check_148161758c79_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第九条（节选）　土地管理部门应建立健全监督检查制度，定期对本辖区的土地管理工作进行全面检查，并根据实际需要进行专项检查。
义务履行逐份记录核对
-/
def check_148161758c79_9 : Rule :=
  ⟨"土地管理部门", .duty, "建立健全监督检查制度，定期对本辖区的土地管理工作进行全面检查，并根据实际需要进行专项检查"⟩
theorem rule_148161758c79_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_148161758c79_9 s allSeen xs = positive check_148161758c79_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_148161758c79_9 x) ∧
    (review check_148161758c79_9 s allSeen xs = negative check_148161758c79_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_148161758c79_9 xs = .no) :=
  ⟨positive_iff check_148161758c79_9 s allSeen xs, negative_iff check_148161758c79_9 s allSeen xs⟩
example : tests check_148161758c79_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第十四条（节选）　各级人民政府应加强对下级人民政府和同级土地管理部门土地行政行为的监督、检查。
义务履行逐份记录核对
-/
def check_148161758c79_14 : Rule :=
  ⟨"各级人民政府", .duty, "加强对下级人民政府和同级土地管理部门土地行政行为的监督、检查"⟩
theorem rule_148161758c79_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_148161758c79_14 s allSeen xs = positive check_148161758c79_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_148161758c79_14 x) ∧
    (review check_148161758c79_14 s allSeen xs = negative check_148161758c79_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_148161758c79_14 xs = .no) :=
  ⟨positive_iff check_148161758c79_14 s allSeen xs, negative_iff check_148161758c79_14 s allSeen xs⟩
example : tests check_148161758c79_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第二十七条（节选）　土地管理部门应建立土地监察队伍，根据土地监察任务配备土地监察人员，具体办理土地监察日常工作。
义务履行逐份记录核对
-/
def check_148161758c79_27 : Rule :=
  ⟨"土地管理部门", .duty, "建立土地监察队伍，根据土地监察任务配备土地监察人员，具体办理土地监察日常工作"⟩
theorem rule_148161758c79_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_148161758c79_27 s allSeen xs = positive check_148161758c79_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_148161758c79_27 x) ∧
    (review check_148161758c79_27 s allSeen xs = negative check_148161758c79_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_148161758c79_27 xs = .no) :=
  ⟨positive_iff check_148161758c79_27 s allSeen xs, negative_iff check_148161758c79_27 s allSeen xs⟩
example : tests check_148161758c79_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第十七条（节选）　代表应当通过调研、视察、走访、代表接待日、主题活动、网络平台、代表联络站等多种方式和渠道听取、反映原选区选民或者原选举单位的意见和要求。
义务履行逐份记录核对
-/
def check_476f77a6b93b_17 : Rule :=
  ⟨"代表", .duty, "通过调研、视察、走访、代表接待日、主题活动、网络平台、代表联络站等多种方式和渠道听取、反映原选区选民或者原选举单位的意见和要求"⟩
theorem rule_476f77a6b93b_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_476f77a6b93b_17 s allSeen xs = positive check_476f77a6b93b_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_476f77a6b93b_17 x) ∧
    (review check_476f77a6b93b_17 s allSeen xs = negative check_476f77a6b93b_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_476f77a6b93b_17 xs = .no) :=
  ⟨positive_iff check_476f77a6b93b_17 s allSeen xs, negative_iff check_476f77a6b93b_17 s allSeen xs⟩
example : tests check_476f77a6b93b_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第十八条（节选）　代表小组可以按照选区或者选举单位联合组成代表中心组。
可选行为逐份记录核对
-/
def check_476f77a6b93b_18 : Rule :=
  ⟨"代表小组", .permission, "按照选区或者选举单位联合组成代表中心组"⟩
theorem rule_476f77a6b93b_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_476f77a6b93b_18 s allSeen xs = positive check_476f77a6b93b_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_476f77a6b93b_18 x) ∧
    (review check_476f77a6b93b_18 s allSeen xs = negative check_476f77a6b93b_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_476f77a6b93b_18 xs = .no) :=
  ⟨positive_iff check_476f77a6b93b_18 s allSeen xs, negative_iff check_476f77a6b93b_18 s allSeen xs⟩
example : tests check_476f77a6b93b_18 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第二十七条（节选）　乡（镇）、村集体经济组织应当从其兴办企业的以工补农、建农资金中提取一定数额，用于本乡镇、本村农业技术推广的投入，具体数额由乡镇人民政府根据当地情况确定。
义务履行逐份记录核对
-/
def check_f05d2daff2d5_27 : Rule :=
  ⟨"乡（镇）、村集体经济组织", .duty, "从其兴办企业的以工补农、建农资金中提取一定数额，用于本乡镇、本村农业技术推广的投入，具体数额由乡镇人民政府根据当地情况确定"⟩
theorem rule_f05d2daff2d5_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_f05d2daff2d5_27 s allSeen xs = positive check_f05d2daff2d5_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f05d2daff2d5_27 x) ∧
    (review check_f05d2daff2d5_27 s allSeen xs = negative check_f05d2daff2d5_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f05d2daff2d5_27 xs = .no) :=
  ⟨positive_iff check_f05d2daff2d5_27 s allSeen xs, negative_iff check_f05d2daff2d5_27 s allSeen xs⟩
example : tests check_f05d2daff2d5_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第四十一条（节选）　农村社区应当建立由本社区居民和驻在社区的单位组成的社区议事协商组织，协商决定社区建设的重大事务。
义务履行逐份记录核对
-/
def check_d911870738d1_41 : Rule :=
  ⟨"农村社区", .duty, "建立由本社区居民和驻在社区的单位组成的社区议事协商组织，协商决定社区建设的重大事务"⟩
theorem rule_d911870738d1_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_d911870738d1_41 s allSeen xs = positive check_d911870738d1_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d911870738d1_41 x) ∧
    (review check_d911870738d1_41 s allSeen xs = negative check_d911870738d1_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d911870738d1_41 xs = .no) :=
  ⟨positive_iff check_d911870738d1_41 s allSeen xs, negative_iff check_d911870738d1_41 s allSeen xs⟩
example : tests check_d911870738d1_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第三十九条（节选）　省社会保险行政部门应当加强指导。
义务履行逐份记录核对
-/
def check_01e6c2befb13_39 : Rule :=
  ⟨"省社会保险行政部门", .duty, "加强指导"⟩
theorem rule_01e6c2befb13_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_01e6c2befb13_39 s allSeen xs = positive check_01e6c2befb13_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_01e6c2befb13_39 x) ∧
    (review check_01e6c2befb13_39 s allSeen xs = negative check_01e6c2befb13_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_01e6c2befb13_39 xs = .no) :=
  ⟨positive_iff check_01e6c2befb13_39 s allSeen xs, negative_iff check_01e6c2befb13_39 s allSeen xs⟩
example : tests check_01e6c2befb13_39 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第二十九条（节选）　建筑业中介服务机构应按核准的资质等级和经营范围从事业务。
义务履行逐份记录核对
-/
def check_f1f575bc8621_29 : Rule :=
  ⟨"建筑业中介服务机构", .duty, "按核准的资质等级和经营范围从事业务"⟩
theorem rule_f1f575bc8621_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_f1f575bc8621_29 s allSeen xs = positive check_f1f575bc8621_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f1f575bc8621_29 x) ∧
    (review check_f1f575bc8621_29 s allSeen xs = negative check_f1f575bc8621_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f1f575bc8621_29 xs = .no) :=
  ⟨positive_iff check_f1f575bc8621_29 s allSeen xs, negative_iff check_f1f575bc8621_29 s allSeen xs⟩
example : tests check_f1f575bc8621_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第三十七条（节选）　各级建设行政主管部门应加强对建设工程价格的指导和管理，根据市场情况发布工程造价要素指导价格。
义务履行逐份记录核对
-/
def check_f1f575bc8621_37 : Rule :=
  ⟨"各级建设行政主管部门", .duty, "加强对建设工程价格的指导和管理，根据市场情况发布工程造价要素指导价格"⟩
theorem rule_f1f575bc8621_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_f1f575bc8621_37 s allSeen xs = positive check_f1f575bc8621_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f1f575bc8621_37 x) ∧
    (review check_f1f575bc8621_37 s allSeen xs = negative check_f1f575bc8621_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f1f575bc8621_37 xs = .no) :=
  ⟨positive_iff check_f1f575bc8621_37 s allSeen xs, negative_iff check_f1f575bc8621_37 s allSeen xs⟩
example : tests check_f1f575bc8621_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第三十九条（节选）　各级建设行政主管部门应加强对建设工程合同的监督检查，协调解决建设工程合同争议。
义务履行逐份记录核对
-/
def check_f1f575bc8621_39 : Rule :=
  ⟨"各级建设行政主管部门", .duty, "加强对建设工程合同的监督检查，协调解决建设工程合同争议"⟩
theorem rule_f1f575bc8621_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_f1f575bc8621_39 s allSeen xs = positive check_f1f575bc8621_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f1f575bc8621_39 x) ∧
    (review check_f1f575bc8621_39 s allSeen xs = negative check_f1f575bc8621_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f1f575bc8621_39 xs = .no) :=
  ⟨positive_iff check_f1f575bc8621_39 s allSeen xs, negative_iff check_f1f575bc8621_39 s allSeen xs⟩
example : tests check_f1f575bc8621_39 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第五条（节选）　建设工程勘察设计、施工承包商及建设监理机构应建立有效的企业质量保证体系，落实质量责任制，保证建设工程质量。
义务履行逐份记录核对
-/
def check_8ef5f872e704_5 : Rule :=
  ⟨"建设工程勘察设计、施工承包商及建设监理机构", .duty, "建立有效的企业质量保证体系，落实质量责任制，保证建设工程质量"⟩
theorem rule_8ef5f872e704_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_8ef5f872e704_5 s allSeen xs = positive check_8ef5f872e704_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8ef5f872e704_5 x) ∧
    (review check_8ef5f872e704_5 s allSeen xs = negative check_8ef5f872e704_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8ef5f872e704_5 xs = .no) :=
  ⟨positive_iff check_8ef5f872e704_5 s allSeen xs, negative_iff check_8ef5f872e704_5 s allSeen xs⟩
example : tests check_8ef5f872e704_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第十条（节选）　业主应按规定参加初步设计文件的会审，并及时组织勘察设计承包商与施工承包商进行施工图纸设计交底。
义务履行逐份记录核对
-/
def check_8ef5f872e704_10 : Rule :=
  ⟨"业主", .duty, "按规定参加初步设计文件的会审，并及时组织勘察设计承包商与施工承包商进行施工图纸设计交底"⟩
theorem rule_8ef5f872e704_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_8ef5f872e704_10 s allSeen xs = positive check_8ef5f872e704_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8ef5f872e704_10 x) ∧
    (review check_8ef5f872e704_10 s allSeen xs = negative check_8ef5f872e704_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8ef5f872e704_10 xs = .no) :=
  ⟨positive_iff check_8ef5f872e704_10 s allSeen xs, negative_iff check_8ef5f872e704_10 s allSeen xs⟩
example : tests check_8ef5f872e704_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第十四条（节选）　业主应按国家和省有关工程价格管理的规定与承包商在合同中合理确定建设工程价格。
义务履行逐份记录核对
-/
def check_8ef5f872e704_14 : Rule :=
  ⟨"业主", .duty, "按国家和省有关工程价格管理的规定与承包商在合同中合理确定建设工程价格"⟩
theorem rule_8ef5f872e704_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_8ef5f872e704_14 s allSeen xs = positive check_8ef5f872e704_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8ef5f872e704_14 x) ∧
    (review check_8ef5f872e704_14 s allSeen xs = negative check_8ef5f872e704_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8ef5f872e704_14 xs = .no) :=
  ⟨positive_iff check_8ef5f872e704_14 s allSeen xs, negative_iff check_8ef5f872e704_14 s allSeen xs⟩
example : tests check_8ef5f872e704_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第十九条（节选）　特殊工种作业人员应持证上岗。
义务履行逐份记录核对
-/
def check_8ef5f872e704_19 : Rule :=
  ⟨"特殊工种作业人员", .duty, "持证上岗"⟩
theorem rule_8ef5f872e704_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_8ef5f872e704_19 s allSeen xs = positive check_8ef5f872e704_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8ef5f872e704_19 x) ∧
    (review check_8ef5f872e704_19 s allSeen xs = negative check_8ef5f872e704_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8ef5f872e704_19 xs = .no) :=
  ⟨positive_iff check_8ef5f872e704_19 s allSeen xs, negative_iff check_8ef5f872e704_19 s allSeen xs⟩
example : tests check_8ef5f872e704_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第二十六条（节选）　建设监理机构应按核定的资质等级承担监理业务，建立监理质量责任制，接受建设工程质量监督机构的监督。
义务履行逐份记录核对
-/
def check_8ef5f872e704_26 : Rule :=
  ⟨"建设监理机构", .duty, "按核定的资质等级承担监理业务，建立监理质量责任制，接受建设工程质量监督机构的监督"⟩
theorem rule_8ef5f872e704_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_8ef5f872e704_26 s allSeen xs = positive check_8ef5f872e704_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8ef5f872e704_26 x) ∧
    (review check_8ef5f872e704_26 s allSeen xs = negative check_8ef5f872e704_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8ef5f872e704_26 xs = .no) :=
  ⟨positive_iff check_8ef5f872e704_26 s allSeen xs, negative_iff check_8ef5f872e704_26 s allSeen xs⟩
example : tests check_8ef5f872e704_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第二十七条（节选）　建设监理机构应就工程质量控制程序及其方法、验收办法等编制具体的监理计划，在监理前提交业主并通知承包商。
义务履行逐份记录核对
-/
def check_8ef5f872e704_27 : Rule :=
  ⟨"建设监理机构", .duty, "就工程质量控制程序及其方法、验收办法等编制具体的监理计划，在监理前提交业主并通知承包商"⟩
theorem rule_8ef5f872e704_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_8ef5f872e704_27 s allSeen xs = positive check_8ef5f872e704_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8ef5f872e704_27 x) ∧
    (review check_8ef5f872e704_27 s allSeen xs = negative check_8ef5f872e704_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8ef5f872e704_27 xs = .no) :=
  ⟨positive_iff check_8ef5f872e704_27 s allSeen xs, negative_iff check_8ef5f872e704_27 s allSeen xs⟩
example : tests check_8ef5f872e704_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第三十五条（节选）　各级建设行政主管部门和其他有关部门应加强对工程建设强制性标准执行情况的监督检查。
义务履行逐份记录核对
-/
def check_8ef5f872e704_35 : Rule :=
  ⟨"各级建设行政主管部门和其他有关部门", .duty, "加强对工程建设强制性标准执行情况的监督检查"⟩
theorem rule_8ef5f872e704_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_8ef5f872e704_35 s allSeen xs = positive check_8ef5f872e704_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8ef5f872e704_35 x) ∧
    (review check_8ef5f872e704_35 s allSeen xs = negative check_8ef5f872e704_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8ef5f872e704_35 xs = .no) :=
  ⟨positive_iff check_8ef5f872e704_35 s allSeen xs, negative_iff check_8ef5f872e704_35 s allSeen xs⟩
example : tests check_8ef5f872e704_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第三十二条（节选）　协会、商会等社会组织不得以代行政府职能或者利用行政资源擅自设立面向民营企业的收费项目。
禁止行为逐份记录核对
-/
def check_e1daa62f07b2_32 : Rule :=
  ⟨"协会、商会等社会组织", .ban, "以代行政府职能或者利用行政资源擅自设立面向民营企业的收费项目"⟩
theorem rule_e1daa62f07b2_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_e1daa62f07b2_32 s allSeen xs = positive check_e1daa62f07b2_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e1daa62f07b2_32 x) ∧
    (review check_e1daa62f07b2_32 s allSeen xs = negative check_e1daa62f07b2_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e1daa62f07b2_32 xs = .no) :=
  ⟨positive_iff check_e1daa62f07b2_32 s allSeen xs, negative_iff check_e1daa62f07b2_32 s allSeen xs⟩
example : tests check_e1daa62f07b2_32 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第三十二条（节选）　渔业生产者应当按照国家标准、行业标准或者地方标准组织生产，保证水产品符合质量安全要求。
义务履行逐份记录核对
-/
def check_1ff1733f35b3_32 : Rule :=
  ⟨"渔业生产者", .duty, "按照国家标准、行业标准或者地方标准组织生产，保证水产品符合质量安全要求"⟩
theorem rule_1ff1733f35b3_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_1ff1733f35b3_32 s allSeen xs = positive check_1ff1733f35b3_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1ff1733f35b3_32 x) ∧
    (review check_1ff1733f35b3_32 s allSeen xs = negative check_1ff1733f35b3_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1ff1733f35b3_32 xs = .no) :=
  ⟨positive_iff check_1ff1733f35b3_32 s allSeen xs, negative_iff check_1ff1733f35b3_32 s allSeen xs⟩
example : tests check_1ff1733f35b3_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第十七条（节选）　计量主管部门应当对在用的强制检定计量器具组织现场核查；
义务履行逐份记录核对
-/
def check_1bc26374fed5_17 : Rule :=
  ⟨"计量主管部门", .duty, "对在用的强制检定计量器具组织现场核查"⟩
theorem rule_1bc26374fed5_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_1bc26374fed5_17 s allSeen xs = positive check_1bc26374fed5_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1bc26374fed5_17 x) ∧
    (review check_1bc26374fed5_17 s allSeen xs = negative check_1bc26374fed5_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1bc26374fed5_17 xs = .no) :=
  ⟨positive_iff check_1bc26374fed5_17 s allSeen xs, negative_iff check_1bc26374fed5_17 s allSeen xs⟩
example : tests check_1bc26374fed5_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第十八条（节选）　金融机构应当将民间借贷当事人履行备案义务的情况作为重要信用信息予以采信；
义务履行逐份记录核对
-/
def check_4dca232a2ed6_18 : Rule :=
  ⟨"金融机构", .duty, "将民间借贷当事人履行备案义务的情况作为重要信用信息予以采信"⟩
theorem rule_4dca232a2ed6_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_4dca232a2ed6_18 s allSeen xs = positive check_4dca232a2ed6_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4dca232a2ed6_18 x) ∧
    (review check_4dca232a2ed6_18 s allSeen xs = negative check_4dca232a2ed6_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4dca232a2ed6_18 xs = .no) :=
  ⟨positive_iff check_4dca232a2ed6_18 s allSeen xs, negative_iff check_4dca232a2ed6_18 s allSeen xs⟩
example : tests check_4dca232a2ed6_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
