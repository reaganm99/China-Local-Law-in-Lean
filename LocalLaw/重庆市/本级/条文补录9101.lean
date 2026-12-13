import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第十八条（节选）　发展改革、经济信息、人力社保、知识产权等相关部门应当加强与国家有关部门派驻重庆管理机构的合作，依托公共数据平台依法归集中小企业纳税、社保、公用事业缴费、不动产、知识产权、海关企业信用、仓储物流等信息和数据资源，完善中小企业信用信息与融资对接机制。
义务履行逐份记录核对
-/
def check_01a011b1d5d0_18 : Rule :=
  ⟨"发展改革、经济信息、人力社保、知识产权等相关部门", .duty, "加强与国家有关部门派驻重庆管理机构的合作，依托公共数据平台依法归集中小企业纳税、社保、公用事业缴费、不动产、知识产权、海关企业信用、仓储物流等信息和数据资源，完善中小企业信用信息与融资对接机制"⟩
theorem rule_01a011b1d5d0_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_01a011b1d5d0_18 s allSeen xs = positive check_01a011b1d5d0_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_01a011b1d5d0_18 x) ∧
    (review check_01a011b1d5d0_18 s allSeen xs = negative check_01a011b1d5d0_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_01a011b1d5d0_18 xs = .no) :=
  ⟨positive_iff check_01a011b1d5d0_18 s allSeen xs, negative_iff check_01a011b1d5d0_18 s allSeen xs⟩
example : tests check_01a011b1d5d0_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第五十三条（节选）　区县（自治县）人民政府应当适当提高特殊教育学校、专门教育学校、农村寄宿制学校、农村地区规模小的学校和边远地区村级教学点的学生人均公用经费标准。
义务履行逐份记录核对
-/
def check_309203bf7c3a_53 : Rule :=
  ⟨"区县（自治县）人民政府", .duty, "适当提高特殊教育学校、专门教育学校、农村寄宿制学校、农村地区规模小的学校和边远地区村级教学点的学生人均公用经费标准"⟩
theorem rule_309203bf7c3a_53 (s allSeen : Fact) (xs : List Entry) :
    (review check_309203bf7c3a_53 s allSeen xs = positive check_309203bf7c3a_53.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_309203bf7c3a_53 x) ∧
    (review check_309203bf7c3a_53 s allSeen xs = negative check_309203bf7c3a_53.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_309203bf7c3a_53 xs = .no) :=
  ⟨positive_iff check_309203bf7c3a_53 s allSeen xs, negative_iff check_309203bf7c3a_53 s allSeen xs⟩
example : tests check_309203bf7c3a_53 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670
原文节选
第十四条（节选）　市人民政府、市监察委员会、市高级人民法院、市人民检察院应当在规定期限内将执行情况报告市人大常委会。
义务履行逐份记录核对
-/
def check_2fd623423ffc_14 : Rule :=
  ⟨"市人民政府、市监察委员会、市高级人民法院、市人民检察院", .duty, "在规定期限内将执行情况报告市人大常委会"⟩
theorem rule_2fd623423ffc_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_2fd623423ffc_14 s allSeen xs = positive check_2fd623423ffc_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2fd623423ffc_14 x) ∧
    (review check_2fd623423ffc_14 s allSeen xs = negative check_2fd623423ffc_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2fd623423ffc_14 xs = .no) :=
  ⟨positive_iff check_2fd623423ffc_14 s allSeen xs, negative_iff check_2fd623423ffc_14 s allSeen xs⟩
example : tests check_2fd623423ffc_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第十条（节选）　多民族居住地区的人民调解委员会，应当有人数较少的民族的成员。
义务履行逐份记录核对
-/
def check_d7c2c61d3d90_10 : Rule :=
  ⟨"多民族居住地区的人民调解委员会", .duty, "有人数较少的民族的成员"⟩
theorem rule_d7c2c61d3d90_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_d7c2c61d3d90_10 s allSeen xs = positive check_d7c2c61d3d90_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d7c2c61d3d90_10 x) ∧
    (review check_d7c2c61d3d90_10 s allSeen xs = negative check_d7c2c61d3d90_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d7c2c61d3d90_10 xs = .no) :=
  ⟨positive_iff check_d7c2c61d3d90_10 s allSeen xs, negative_iff check_d7c2c61d3d90_10 s allSeen xs⟩
example : tests check_d7c2c61d3d90_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第十一条（节选）　人民调解委员会应将其设立情况向所在地乡镇、街道司法所备案。
义务履行逐份记录核对
-/
def check_d7c2c61d3d90_11 : Rule :=
  ⟨"人民调解委员会", .duty, "将其设立情况向所在地乡镇、街道司法所备案"⟩
theorem rule_d7c2c61d3d90_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_d7c2c61d3d90_11 s allSeen xs = positive check_d7c2c61d3d90_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d7c2c61d3d90_11 x) ∧
    (review check_d7c2c61d3d90_11 s allSeen xs = negative check_d7c2c61d3d90_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d7c2c61d3d90_11 xs = .no) :=
  ⟨positive_iff check_d7c2c61d3d90_11 s allSeen xs, negative_iff check_d7c2c61d3d90_11 s allSeen xs⟩
example : tests check_d7c2c61d3d90_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第十四条（节选）　市、区县（自治县）人民政府应当从财政扶持、费用减免、金融支持、公共服务等方面支持中小企业发展，根据实际情况在本级预算中安排中小企业发展专项资金。
义务履行逐份记录核对
-/
def check_f5a18c8da102_14 : Rule :=
  ⟨"市、区县（自治县）人民政府", .duty, "从财政扶持、费用减免、金融支持、公共服务等方面支持中小企业发展，根据实际情况在本级预算中安排中小企业发展专项资金"⟩
theorem rule_f5a18c8da102_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_f5a18c8da102_14 s allSeen xs = positive check_f5a18c8da102_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f5a18c8da102_14 x) ∧
    (review check_f5a18c8da102_14 s allSeen xs = negative check_f5a18c8da102_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f5a18c8da102_14 xs = .no) :=
  ⟨positive_iff check_f5a18c8da102_14 s allSeen xs, negative_iff check_f5a18c8da102_14 s allSeen xs⟩
example : tests check_f5a18c8da102_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第二十九条（节选）　政府性融资担保机构应当重点为符合产业政策、有市场发展潜力的民营企业、中小企业提供融资担保。
义务履行逐份记录核对
-/
def check_f5a18c8da102_29 : Rule :=
  ⟨"政府性融资担保机构", .duty, "重点为符合产业政策、有市场发展潜力的民营企业、中小企业提供融资担保"⟩
theorem rule_f5a18c8da102_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_f5a18c8da102_29 s allSeen xs = positive check_f5a18c8da102_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f5a18c8da102_29 x) ∧
    (review check_f5a18c8da102_29 s allSeen xs = negative check_f5a18c8da102_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f5a18c8da102_29 xs = .no) :=
  ⟨positive_iff check_f5a18c8da102_29 s allSeen xs, negative_iff check_f5a18c8da102_29 s allSeen xs⟩
example : tests check_f5a18c8da102_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第十七条（节选）　市、区县（自治县）人民政府应当利用国家和地方各项优惠政策，按管理权限加强对北部新区和各类园区的规划与管理，建设功能配套、特色突出、层次分明、布局合理的产业基地和园区发展体系。
义务履行逐份记录核对
-/
def check_6021afe05ab6_17 : Rule :=
  ⟨"市、区县（自治县）人民政府", .duty, "利用国家和地方各项优惠政策，按管理权限加强对北部新区和各类园区的规划与管理，建设功能配套、特色突出、层次分明、布局合理的产业基地和园区发展体系"⟩
theorem rule_6021afe05ab6_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_6021afe05ab6_17 s allSeen xs = positive check_6021afe05ab6_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6021afe05ab6_17 x) ∧
    (review check_6021afe05ab6_17 s allSeen xs = negative check_6021afe05ab6_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6021afe05ab6_17 xs = .no) :=
  ⟨positive_iff check_6021afe05ab6_17 s allSeen xs, negative_iff check_6021afe05ab6_17 s allSeen xs⟩
example : tests check_6021afe05ab6_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4
原文节选
第五条（节选）　企业事业单位和民办非企业单位应当指定专门机构或者人员负责厂务公开的日常工作。
义务履行逐份记录核对
-/
def check_1a19c28aa345_5 : Rule :=
  ⟨"企业事业单位和民办非企业单位", .duty, "指定专门机构或者人员负责厂务公开的日常工作"⟩
theorem rule_1a19c28aa345_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_1a19c28aa345_5 s allSeen xs = positive check_1a19c28aa345_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1a19c28aa345_5 x) ∧
    (review check_1a19c28aa345_5 s allSeen xs = negative check_1a19c28aa345_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1a19c28aa345_5 xs = .no) :=
  ⟨positive_iff check_1a19c28aa345_5 s allSeen xs, negative_iff check_1a19c28aa345_5 s allSeen xs⟩
example : tests check_1a19c28aa345_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第三十五条（节选）　有关部门应当将调查处理情况报告本级人大常委会。
义务履行逐份记录核对
-/
def check_d247b3f1c772_35 : Rule :=
  ⟨"有关部门", .duty, "将调查处理情况报告本级人大常委会"⟩
theorem rule_d247b3f1c772_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_d247b3f1c772_35 s allSeen xs = positive check_d247b3f1c772_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d247b3f1c772_35 x) ∧
    (review check_d247b3f1c772_35 s allSeen xs = negative check_d247b3f1c772_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d247b3f1c772_35 xs = .no) :=
  ⟨positive_iff check_d247b3f1c772_35 s allSeen xs, negative_iff check_d247b3f1c772_35 s allSeen xs⟩
example : tests check_d247b3f1c772_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第十六条（节选）　人大常委会应当在每年第一季度通过公报和门户网站向社会公布上一年度备案登记的规范性文件目录。
义务履行逐份记录核对
-/
def check_db50c4654fe3_16 : Rule :=
  ⟨"人大常委会", .duty, "在每年第一季度通过公报和门户网站向社会公布上一年度备案登记的规范性文件目录"⟩
theorem rule_db50c4654fe3_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_db50c4654fe3_16 s allSeen xs = positive check_db50c4654fe3_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_db50c4654fe3_16 x) ∧
    (review check_db50c4654fe3_16 s allSeen xs = negative check_db50c4654fe3_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_db50c4654fe3_16 xs = .no) :=
  ⟨positive_iff check_db50c4654fe3_16 s allSeen xs, negative_iff check_db50c4654fe3_16 s allSeen xs⟩
example : tests check_db50c4654fe3_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第十四条（节选）　市教育考试机构应当分类建立命题人员库，根据命题工作的需要，适时调整命题人员。
义务履行逐份记录核对
-/
def check_dcc49163d979_14 : Rule :=
  ⟨"市教育考试机构", .duty, "分类建立命题人员库，根据命题工作的需要，适时调整命题人员"⟩
theorem rule_dcc49163d979_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_dcc49163d979_14 s allSeen xs = positive check_dcc49163d979_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dcc49163d979_14 x) ∧
    (review check_dcc49163d979_14 s allSeen xs = negative check_dcc49163d979_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dcc49163d979_14 xs = .no) :=
  ⟨positive_iff check_dcc49163d979_14 s allSeen xs, negative_iff check_dcc49163d979_14 s allSeen xs⟩
example : tests check_dcc49163d979_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第二十五条（节选）　市和区县（自治县）教育考试机构应当在国家教育考试期间实行值班、检查和报告制度。
义务履行逐份记录核对
-/
def check_dcc49163d979_25 : Rule :=
  ⟨"市和区县（自治县）教育考试机构", .duty, "在国家教育考试期间实行值班、检查和报告制度"⟩
theorem rule_dcc49163d979_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_dcc49163d979_25 s allSeen xs = positive check_dcc49163d979_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dcc49163d979_25 x) ∧
    (review check_dcc49163d979_25 s allSeen xs = negative check_dcc49163d979_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dcc49163d979_25 xs = .no) :=
  ⟨positive_iff check_dcc49163d979_25 s allSeen xs, negative_iff check_dcc49163d979_25 s allSeen xs⟩
example : tests check_dcc49163d979_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第二十六条（节选）　区县（自治县）民政部门以及乡（镇）人民政府、街道办事处应当对获得最低生活保障家庭的人口、收入、财产和消费支出状况定期核查。
义务履行逐份记录核对
-/
def check_5d91112b9b8a_26 : Rule :=
  ⟨"区县（自治县）民政部门以及乡（镇）人民政府、街道办事处", .duty, "对获得最低生活保障家庭的人口、收入、财产和消费支出状况定期核查"⟩
theorem rule_5d91112b9b8a_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_5d91112b9b8a_26 s allSeen xs = positive check_5d91112b9b8a_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5d91112b9b8a_26 x) ∧
    (review check_5d91112b9b8a_26 s allSeen xs = negative check_5d91112b9b8a_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5d91112b9b8a_26 xs = .no) :=
  ⟨positive_iff check_5d91112b9b8a_26 s allSeen xs, negative_iff check_5d91112b9b8a_26 s allSeen xs⟩
example : tests check_5d91112b9b8a_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第三十二条（节选）　基层法律服务所和基层法律服务工作者应当依法纳税。
义务履行逐份记录核对
-/
def check_6ddbca4bca15_32 : Rule :=
  ⟨"基层法律服务所和基层法律服务工作者", .duty, "依法纳税"⟩
theorem rule_6ddbca4bca15_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_6ddbca4bca15_32 s allSeen xs = positive check_6ddbca4bca15_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6ddbca4bca15_32 x) ∧
    (review check_6ddbca4bca15_32 s allSeen xs = negative check_6ddbca4bca15_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6ddbca4bca15_32 xs = .no) :=
  ⟨positive_iff check_6ddbca4bca15_32 s allSeen xs, negative_iff check_6ddbca4bca15_32 s allSeen xs⟩
example : tests check_6ddbca4bca15_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第八条（节选）　妇女权益保障委员会的成员单位，应当在各自的职责范围内，做好妇女权益保障工作。
义务履行逐份记录核对
-/
def check_9d665c54bbbc_8 : Rule :=
  ⟨"妇女权益保障委员会的成员单位", .duty, "在各自的职责范围内，做好妇女权益保障工作"⟩
theorem rule_9d665c54bbbc_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_9d665c54bbbc_8 s allSeen xs = positive check_9d665c54bbbc_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9d665c54bbbc_8 x) ∧
    (review check_9d665c54bbbc_8 s allSeen xs = negative check_9d665c54bbbc_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9d665c54bbbc_8 xs = .no) :=
  ⟨positive_iff check_9d665c54bbbc_8 s allSeen xs, negative_iff check_9d665c54bbbc_8 s allSeen xs⟩
example : tests check_9d665c54bbbc_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第十七条（节选）　企业、事业单位和城乡基层群众自治性组织应当积极为妇女提供文化教育和体育活动的机会或条件，提高妇女的专业技术水平和从业能力，促进妇女的身心健康。
义务履行逐份记录核对
-/
def check_9d665c54bbbc_17 : Rule :=
  ⟨"企业、事业单位和城乡基层群众自治性组织", .duty, "积极为妇女提供文化教育和体育活动的机会或条件，提高妇女的专业技术水平和从业能力，促进妇女的身心健康"⟩
theorem rule_9d665c54bbbc_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_9d665c54bbbc_17 s allSeen xs = positive check_9d665c54bbbc_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9d665c54bbbc_17 x) ∧
    (review check_9d665c54bbbc_17 s allSeen xs = negative check_9d665c54bbbc_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9d665c54bbbc_17 xs = .no) :=
  ⟨positive_iff check_9d665c54bbbc_17 s allSeen xs, negative_iff check_9d665c54bbbc_17 s allSeen xs⟩
example : tests check_9d665c54bbbc_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第四条（节选）　本市各级人民代表大会代表应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职。
义务履行逐份记录核对
-/
def check_a75e051f3c19_4 : Rule :=
  ⟨"本市各级人民代表大会代表", .duty, "以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职"⟩
theorem rule_a75e051f3c19_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_a75e051f3c19_4 s allSeen xs = positive check_a75e051f3c19_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a75e051f3c19_4 x) ∧
    (review check_a75e051f3c19_4 s allSeen xs = negative check_a75e051f3c19_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a75e051f3c19_4 xs = .no) :=
  ⟨positive_iff check_a75e051f3c19_4 s allSeen xs, negative_iff check_a75e051f3c19_4 s allSeen xs⟩
example : tests check_a75e051f3c19_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第十六条（节选）　代表可以被推选或者受邀请列席大会主席团会议、专门委员会会议，发表意见。
可选行为逐份记录核对
-/
def check_a75e051f3c19_16 : Rule :=
  ⟨"代表", .permission, "被推选或者受邀请列席大会主席团会议、专门委员会会议，发表意见"⟩
theorem rule_a75e051f3c19_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_a75e051f3c19_16 s allSeen xs = positive check_a75e051f3c19_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a75e051f3c19_16 x) ∧
    (review check_a75e051f3c19_16 s allSeen xs = negative check_a75e051f3c19_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a75e051f3c19_16 xs = .no) :=
  ⟨positive_iff check_a75e051f3c19_16 s allSeen xs, negative_iff check_a75e051f3c19_16 s allSeen xs⟩
example : tests check_a75e051f3c19_16 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第三十三条（节选）　广播电视播出、传输机构应当播出和传输列入区县（自治县）公共文化服务目录的广播电视和网络视听节目。
义务履行逐份记录核对
-/
def check_e5e70d0fa486_33 : Rule :=
  ⟨"广播电视播出、传输机构", .duty, "播出和传输列入区县（自治县）公共文化服务目录的广播电视和网络视听节目"⟩
theorem rule_e5e70d0fa486_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_e5e70d0fa486_33 s allSeen xs = positive check_e5e70d0fa486_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e5e70d0fa486_33 x) ∧
    (review check_e5e70d0fa486_33 s allSeen xs = negative check_e5e70d0fa486_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e5e70d0fa486_33 xs = .no) :=
  ⟨positive_iff check_e5e70d0fa486_33 s allSeen xs, negative_iff check_e5e70d0fa486_33 s allSeen xs⟩
example : tests check_e5e70d0fa486_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第六条（节选）　各级人民政府应加强对农业技术推广工作的领导，组织有关部门和单位采取措施，促进农业技术推广事业的发展。
义务履行逐份记录核对
-/
def check_103868b70616_6 : Rule :=
  ⟨"各级人民政府", .duty, "加强对农业技术推广工作的领导，组织有关部门和单位采取措施，促进农业技术推广事业的发展"⟩
theorem rule_103868b70616_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_103868b70616_6 s allSeen xs = positive check_103868b70616_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_103868b70616_6 x) ∧
    (review check_103868b70616_6 s allSeen xs = negative check_103868b70616_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_103868b70616_6 xs = .no) :=
  ⟨positive_iff check_103868b70616_6 s allSeen xs, negative_iff check_103868b70616_6 s allSeen xs⟩
example : tests check_103868b70616_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第二十八条（节选）　市、区县（自治县）农业农村以及其他有关部门应当依法及时公开、更新与农民专业合作社有关的生产经营信息，免费提供信息服务。
义务履行逐份记录核对
-/
def check_e7d876fb22de_28 : Rule :=
  ⟨"市、区县（自治县）农业农村以及其他有关部门", .duty, "依法及时公开、更新与农民专业合作社有关的生产经营信息，免费提供信息服务"⟩
theorem rule_e7d876fb22de_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_e7d876fb22de_28 s allSeen xs = positive check_e7d876fb22de_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e7d876fb22de_28 x) ∧
    (review check_e7d876fb22de_28 s allSeen xs = negative check_e7d876fb22de_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e7d876fb22de_28 xs = .no) :=
  ⟨positive_iff check_e7d876fb22de_28 s allSeen xs, negative_iff check_e7d876fb22de_28 s allSeen xs⟩
example : tests check_e7d876fb22de_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第二十四条（节选）　市科技行政主管部门应加大对民族自治地方科技工作的指导和扶持力度，帮助民族自治地方加快先进实用技术的推广应用，促进民族自治地方提升科技创新能力。
义务履行逐份记录核对
-/
def check_637354c87c7d_24 : Rule :=
  ⟨"市科技行政主管部门", .duty, "加大对民族自治地方科技工作的指导和扶持力度，帮助民族自治地方加快先进实用技术的推广应用，促进民族自治地方提升科技创新能力"⟩
theorem rule_637354c87c7d_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_637354c87c7d_24 s allSeen xs = positive check_637354c87c7d_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_637354c87c7d_24 x) ∧
    (review check_637354c87c7d_24 s allSeen xs = negative check_637354c87c7d_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_637354c87c7d_24 xs = .no) :=
  ⟨positive_iff check_637354c87c7d_24 s allSeen xs, negative_iff check_637354c87c7d_24 s allSeen xs⟩
example : tests check_637354c87c7d_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第八条（节选）　市、区县（自治县）人民政府应当有计划地组织开展水土保持宣传教育工作，把水土保持教育纳入公民素质教育和公务员培训内容，普及水土保持科学知识和法律、法规。
义务履行逐份记录核对
-/
def check_8216a44c56b8_8 : Rule :=
  ⟨"市、区县（自治县）人民政府", .duty, "有计划地组织开展水土保持宣传教育工作，把水土保持教育纳入公民素质教育和公务员培训内容，普及水土保持科学知识和法律、法规"⟩
theorem rule_8216a44c56b8_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_8216a44c56b8_8 s allSeen xs = positive check_8216a44c56b8_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8216a44c56b8_8 x) ∧
    (review check_8216a44c56b8_8 s allSeen xs = negative check_8216a44c56b8_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8216a44c56b8_8 xs = .no) :=
  ⟨positive_iff check_8216a44c56b8_8 s allSeen xs, negative_iff check_8216a44c56b8_8 s allSeen xs⟩
example : tests check_8216a44c56b8_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第五条（节选）　市和区县（自治县）人民政府应按照库区环境保护建设规划和本市三峡库区生态经济区发展规划，坚持可持续发展战略，加强库区水土保持、环境保护和生态环境建设。
义务履行逐份记录核对
-/
def check_540e00300e52_5 : Rule :=
  ⟨"市和区县（自治县）人民政府", .duty, "按照库区环境保护建设规划和本市三峡库区生态经济区发展规划，坚持可持续发展战略，加强库区水土保持、环境保护和生态环境建设"⟩
theorem rule_540e00300e52_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_540e00300e52_5 s allSeen xs = positive check_540e00300e52_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_540e00300e52_5 x) ∧
    (review check_540e00300e52_5 s allSeen xs = negative check_540e00300e52_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_540e00300e52_5 xs = .no) :=
  ⟨positive_iff check_540e00300e52_5 s allSeen xs, negative_iff check_540e00300e52_5 s allSeen xs⟩
example : tests check_540e00300e52_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第二十二条（节选）　市和区县（自治县）人民政府及有关行政部门，应加强对迁建（复建）项目的全过程管理、监督。
义务履行逐份记录核对
-/
def check_540e00300e52_22 : Rule :=
  ⟨"市和区县（自治县）人民政府及有关行政部门", .duty, "加强对迁建（复建）项目的全过程管理、监督"⟩
theorem rule_540e00300e52_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_540e00300e52_22 s allSeen xs = positive check_540e00300e52_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_540e00300e52_22 x) ∧
    (review check_540e00300e52_22 s allSeen xs = negative check_540e00300e52_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_540e00300e52_22 xs = .no) :=
  ⟨positive_iff check_540e00300e52_22 s allSeen xs, negative_iff check_540e00300e52_22 s allSeen xs⟩
example : tests check_540e00300e52_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第五十三条（节选）　区县（自治县）和乡（镇）人民政府、街道办事处、移民行政部门及相关单位和个人应当积极配合，如实提供或交换有关资料。
义务履行逐份记录核对
-/
def check_540e00300e52_53 : Rule :=
  ⟨"区县（自治县）和乡（镇）人民政府、街道办事处、移民行政部门及相关单位和个人", .duty, "积极配合，如实提供或交换有关资料"⟩
theorem rule_540e00300e52_53 (s allSeen : Fact) (xs : List Entry) :
    (review check_540e00300e52_53 s allSeen xs = positive check_540e00300e52_53.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_540e00300e52_53 x) ∧
    (review check_540e00300e52_53 s allSeen xs = negative check_540e00300e52_53.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_540e00300e52_53 xs = .no) :=
  ⟨positive_iff check_540e00300e52_53 s allSeen xs, negative_iff check_540e00300e52_53 s allSeen xs⟩
example : tests check_540e00300e52_53 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第五十五条（节选）　市和区县（自治县）人民政府及相关部门应支持具备一定条件的受淹区县（自治县）向国家申报列入农村水电初级电气化县和生态农业试点示范县。
义务履行逐份记录核对
-/
def check_540e00300e52_55 : Rule :=
  ⟨"市和区县（自治县）人民政府及相关部门", .duty, "支持具备一定条件的受淹区县（自治县）向国家申报列入农村水电初级电气化县和生态农业试点示范县"⟩
theorem rule_540e00300e52_55 (s allSeen : Fact) (xs : List Entry) :
    (review check_540e00300e52_55 s allSeen xs = positive check_540e00300e52_55.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_540e00300e52_55 x) ∧
    (review check_540e00300e52_55 s allSeen xs = negative check_540e00300e52_55.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_540e00300e52_55 xs = .no) :=
  ⟨positive_iff check_540e00300e52_55 s allSeen xs, negative_iff check_540e00300e52_55 s allSeen xs⟩
example : tests check_540e00300e52_55 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第五十七条（节选）　市和区县（自治县）人民政府及相关行政部门应制定对口支援实施方案，加强与中央各部委和其他省、自治区、直辖市与库区受援区县（自治县）的联系，落实对口支援项目计划。
义务履行逐份记录核对
-/
def check_540e00300e52_57 : Rule :=
  ⟨"市和区县（自治县）人民政府及相关行政部门", .duty, "制定对口支援实施方案，加强与中央各部委和其他省、自治区、直辖市与库区受援区县（自治县）的联系，落实对口支援项目计划"⟩
theorem rule_540e00300e52_57 (s allSeen : Fact) (xs : List Entry) :
    (review check_540e00300e52_57 s allSeen xs = positive check_540e00300e52_57.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_540e00300e52_57 x) ∧
    (review check_540e00300e52_57 s allSeen xs = negative check_540e00300e52_57.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_540e00300e52_57 xs = .no) :=
  ⟨positive_iff check_540e00300e52_57 s allSeen xs, negative_iff check_540e00300e52_57 s allSeen xs⟩
example : tests check_540e00300e52_57 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第十八条（节选）　审计机关可以对预算管理或者国有资源、国有资产管理使用等与财政收支有关的特定事项，向有关地方、部门、单位进行专项审计调查。
可选行为逐份记录核对
-/
def check_81c1be8200d1_18 : Rule :=
  ⟨"审计机关", .permission, "对预算管理或者国有资源、国有资产管理使用等与财政收支有关的特定事项，向有关地方、部门、单位进行专项审计调查"⟩
theorem rule_81c1be8200d1_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_81c1be8200d1_18 s allSeen xs = positive check_81c1be8200d1_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_81c1be8200d1_18 x) ∧
    (review check_81c1be8200d1_18 s allSeen xs = negative check_81c1be8200d1_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_81c1be8200d1_18 xs = .no) :=
  ⟨positive_iff check_81c1be8200d1_18 s allSeen xs, negative_iff check_81c1be8200d1_18 s allSeen xs⟩
example : tests check_81c1be8200d1_18 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第十条（节选）　父母或者其他监护人应当对未成年子女进行社会公德、家庭美德、生活技能、行为习惯和身心健康教育以及法律、法规规定的其他教育，促进未成年人全面发展。
义务履行逐份记录核对
-/
def check_c88e19429304_10 : Rule :=
  ⟨"父母或者其他监护人", .duty, "对未成年子女进行社会公德、家庭美德、生活技能、行为习惯和身心健康教育以及法律、法规规定的其他教育，促进未成年人全面发展"⟩
theorem rule_c88e19429304_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_c88e19429304_10 s allSeen xs = positive check_c88e19429304_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c88e19429304_10 x) ∧
    (review check_c88e19429304_10 s allSeen xs = negative check_c88e19429304_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c88e19429304_10 xs = .no) :=
  ⟨positive_iff check_c88e19429304_10 s allSeen xs, negative_iff check_c88e19429304_10 s allSeen xs⟩
example : tests check_c88e19429304_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第十二条（节选）　父母或者其他监护人应当言传身教，以健康的思想、良好的品行，教育和影响未成年人健康成长。
义务履行逐份记录核对
-/
def check_c88e19429304_12 : Rule :=
  ⟨"父母或者其他监护人", .duty, "言传身教，以健康的思想、良好的品行，教育和影响未成年人健康成长"⟩
theorem rule_c88e19429304_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_c88e19429304_12 s allSeen xs = positive check_c88e19429304_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c88e19429304_12 x) ∧
    (review check_c88e19429304_12 s allSeen xs = negative check_c88e19429304_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c88e19429304_12 xs = .no) :=
  ⟨positive_iff check_c88e19429304_12 s allSeen xs, negative_iff check_c88e19429304_12 s allSeen xs⟩
example : tests check_c88e19429304_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第三十七条（节选）　市、区县（自治县）人民政府应当运用各种媒体和宣传手段，普及家庭教育知识，营造家庭教育文化氛围。
义务履行逐份记录核对
-/
def check_c88e19429304_37 : Rule :=
  ⟨"市、区县（自治县）人民政府", .duty, "运用各种媒体和宣传手段，普及家庭教育知识，营造家庭教育文化氛围"⟩
theorem rule_c88e19429304_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_c88e19429304_37 s allSeen xs = positive check_c88e19429304_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c88e19429304_37 x) ∧
    (review check_c88e19429304_37 s allSeen xs = negative check_c88e19429304_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c88e19429304_37 xs = .no) :=
  ⟨positive_iff check_c88e19429304_37 s allSeen xs, negative_iff check_c88e19429304_37 s allSeen xs⟩
example : tests check_c88e19429304_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第二十条（节选）　市、区县（自治县）人民政府应当多渠道筹集创业投资引导资金，设立创业孵化基地和创业园区等，采取低价租赁或者免费等方式为劳动者创业提供经营场地。
义务履行逐份记录核对
-/
def check_e3ea40d64a96_20 : Rule :=
  ⟨"市、区县（自治县）人民政府", .duty, "多渠道筹集创业投资引导资金，设立创业孵化基地和创业园区等，采取低价租赁或者免费等方式为劳动者创业提供经营场地"⟩
theorem rule_e3ea40d64a96_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_e3ea40d64a96_20 s allSeen xs = positive check_e3ea40d64a96_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e3ea40d64a96_20 x) ∧
    (review check_e3ea40d64a96_20 s allSeen xs = negative check_e3ea40d64a96_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e3ea40d64a96_20 xs = .no) :=
  ⟨positive_iff check_e3ea40d64a96_20 s allSeen xs, negative_iff check_e3ea40d64a96_20 s allSeen xs⟩
example : tests check_e3ea40d64a96_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第二十三条（节选）　市、区县（自治县）人民政府应当培育和完善统一开放、功能齐全、布局合理、竞争有序的人力资源市场，为用人单位用工和劳动者就业提供服务。
义务履行逐份记录核对
-/
def check_e3ea40d64a96_23 : Rule :=
  ⟨"市、区县（自治县）人民政府", .duty, "培育和完善统一开放、功能齐全、布局合理、竞争有序的人力资源市场，为用人单位用工和劳动者就业提供服务"⟩
theorem rule_e3ea40d64a96_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_e3ea40d64a96_23 s allSeen xs = positive check_e3ea40d64a96_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e3ea40d64a96_23 x) ∧
    (review check_e3ea40d64a96_23 s allSeen xs = negative check_e3ea40d64a96_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e3ea40d64a96_23 xs = .no) :=
  ⟨positive_iff check_e3ea40d64a96_23 s allSeen xs, negative_iff check_e3ea40d64a96_23 s allSeen xs⟩
example : tests check_e3ea40d64a96_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第二条（节选）　本市行政区域内的国家机关、企业事业单位及其他用人单位（以下统称单位）和工会，应当遵守本条例。
义务履行逐份记录核对
-/
def check_bbaa37f8d789_2 : Rule :=
  ⟨"本市行政区域内的国家机关、企业事业单位及其他用人单位（以下统称单位）和工会", .duty, "遵守本条例"⟩
theorem rule_bbaa37f8d789_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_bbaa37f8d789_2 s allSeen xs = positive check_bbaa37f8d789_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bbaa37f8d789_2 x) ∧
    (review check_bbaa37f8d789_2 s allSeen xs = negative check_bbaa37f8d789_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bbaa37f8d789_2 xs = .no) :=
  ⟨positive_iff check_bbaa37f8d789_2 s allSeen xs, negative_iff check_bbaa37f8d789_2 s allSeen xs⟩
example : tests check_bbaa37f8d789_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第十条（节选）　工会、共青团、妇联、残联等人民团体应当结合各自职责和工作特点开展平安建设相关工作，依法维护职工、未成年人、妇女、残疾人等的合法权益。
义务履行逐份记录核对
-/
def check_0efdf1de99bd_10 : Rule :=
  ⟨"工会、共青团、妇联、残联等人民团体", .duty, "结合各自职责和工作特点开展平安建设相关工作，依法维护职工、未成年人、妇女、残疾人等的合法权益"⟩
theorem rule_0efdf1de99bd_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_0efdf1de99bd_10 s allSeen xs = positive check_0efdf1de99bd_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0efdf1de99bd_10 x) ∧
    (review check_0efdf1de99bd_10 s allSeen xs = negative check_0efdf1de99bd_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0efdf1de99bd_10 xs = .no) :=
  ⟨positive_iff check_0efdf1de99bd_10 s allSeen xs, negative_iff check_0efdf1de99bd_10 s allSeen xs⟩
example : tests check_0efdf1de99bd_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第五条（节选）　区县（自治县）人民政府应当根据科技创新中心建设规划，结合区域优势和产业特点，明确本行政区域内的重点任务和具体举措。
义务履行逐份记录核对
-/
def check_502b691b0830_5 : Rule :=
  ⟨"区县（自治县）人民政府", .duty, "根据科技创新中心建设规划，结合区域优势和产业特点，明确本行政区域内的重点任务和具体举措"⟩
theorem rule_502b691b0830_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_502b691b0830_5 s allSeen xs = positive check_502b691b0830_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_502b691b0830_5 x) ∧
    (review check_502b691b0830_5 s allSeen xs = negative check_502b691b0830_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_502b691b0830_5 xs = .no) :=
  ⟨positive_iff check_502b691b0830_5 s allSeen xs, negative_iff check_502b691b0830_5 s allSeen xs⟩
example : tests check_502b691b0830_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第三十四条（节选）　各级人民政府及有关部门应保障少数民族公民的宗教信仰自由，保护合法的宗教活动。
义务履行逐份记录核对
-/
def check_e64bb3ae9cd4_34 : Rule :=
  ⟨"各级人民政府及有关部门", .duty, "保障少数民族公民的宗教信仰自由，保护合法的宗教活动"⟩
theorem rule_e64bb3ae9cd4_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_e64bb3ae9cd4_34 s allSeen xs = positive check_e64bb3ae9cd4_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e64bb3ae9cd4_34 x) ∧
    (review check_e64bb3ae9cd4_34 s allSeen xs = negative check_e64bb3ae9cd4_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e64bb3ae9cd4_34 xs = .no) :=
  ⟨positive_iff check_e64bb3ae9cd4_34 s allSeen xs, negative_iff check_e64bb3ae9cd4_34 s allSeen xs⟩
example : tests check_e64bb3ae9cd4_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第七条（节选）　国家机关、社会公共服务机构应当在文明行为促进工作中发挥示范作用。
义务履行逐份记录核对
-/
def check_5d1e7e210deb_7 : Rule :=
  ⟨"国家机关、社会公共服务机构", .duty, "在文明行为促进工作中发挥示范作用"⟩
theorem rule_5d1e7e210deb_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_5d1e7e210deb_7 s allSeen xs = positive check_5d1e7e210deb_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5d1e7e210deb_7 x) ∧
    (review check_5d1e7e210deb_7 s allSeen xs = negative check_5d1e7e210deb_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5d1e7e210deb_7 xs = .no) :=
  ⟨positive_iff check_5d1e7e210deb_7 s allSeen xs, negative_iff check_5d1e7e210deb_7 s allSeen xs⟩
example : tests check_5d1e7e210deb_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第二十三条（节选）　市、区县（自治县）人民政府应当根据土地利用总体规划，结合旅游发展规划，合理预留旅游建设用地。
义务履行逐份记录核对
-/
def check_f9de6045d20c_23 : Rule :=
  ⟨"市、区县（自治县）人民政府", .duty, "根据土地利用总体规划，结合旅游发展规划，合理预留旅游建设用地"⟩
theorem rule_f9de6045d20c_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_f9de6045d20c_23 s allSeen xs = positive check_f9de6045d20c_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f9de6045d20c_23 x) ∧
    (review check_f9de6045d20c_23 s allSeen xs = negative check_f9de6045d20c_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f9de6045d20c_23 xs = .no) :=
  ⟨positive_iff check_f9de6045d20c_23 s allSeen xs, negative_iff check_f9de6045d20c_23 s allSeen xs⟩
example : tests check_f9de6045d20c_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第十三条（节选）　父母或者其他监护人应当引导和监督未成年人正确使用互联网，审慎开通移动通信终端上网接入服务，防止未成年人沉迷网络。
义务履行逐份记录核对
-/
def check_3319b6f498f7_13 : Rule :=
  ⟨"父母或者其他监护人", .duty, "引导和监督未成年人正确使用互联网，审慎开通移动通信终端上网接入服务，防止未成年人沉迷网络"⟩
theorem rule_3319b6f498f7_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_3319b6f498f7_13 s allSeen xs = positive check_3319b6f498f7_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3319b6f498f7_13 x) ∧
    (review check_3319b6f498f7_13 s allSeen xs = negative check_3319b6f498f7_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3319b6f498f7_13 xs = .no) :=
  ⟨positive_iff check_3319b6f498f7_13 s allSeen xs, negative_iff check_3319b6f498f7_13 s allSeen xs⟩
example : tests check_3319b6f498f7_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第七条（节选）　档案主管部门、档案馆以及机关、团体、企业事业单位和其他组织应当为档案工作人员的教育培训、职称评审、岗位聘用等提供条件，不断提高档案工作人员业务素质。
义务履行逐份记录核对
-/
def check_c2fc4ef72123_7 : Rule :=
  ⟨"档案主管部门、档案馆以及机关、团体、企业事业单位和其他组织", .duty, "为档案工作人员的教育培训、职称评审、岗位聘用等提供条件，不断提高档案工作人员业务素质"⟩
theorem rule_c2fc4ef72123_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_c2fc4ef72123_7 s allSeen xs = positive check_c2fc4ef72123_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c2fc4ef72123_7 x) ∧
    (review check_c2fc4ef72123_7 s allSeen xs = negative check_c2fc4ef72123_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c2fc4ef72123_7 xs = .no) :=
  ⟨positive_iff check_c2fc4ef72123_7 s allSeen xs, negative_iff check_c2fc4ef72123_7 s allSeen xs⟩
example : tests check_c2fc4ef72123_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第四十七条（节选）　相关单位和个人应当在规定期限内，向档案主管部门报告整改情况。
义务履行逐份记录核对
-/
def check_c2fc4ef72123_47 : Rule :=
  ⟨"相关单位和个人", .duty, "在规定期限内，向档案主管部门报告整改情况"⟩
theorem rule_c2fc4ef72123_47 (s allSeen : Fact) (xs : List Entry) :
    (review check_c2fc4ef72123_47 s allSeen xs = positive check_c2fc4ef72123_47.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c2fc4ef72123_47 x) ∧
    (review check_c2fc4ef72123_47 s allSeen xs = negative check_c2fc4ef72123_47.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c2fc4ef72123_47 xs = .no) :=
  ⟨positive_iff check_c2fc4ef72123_47 s allSeen xs, negative_iff check_c2fc4ef72123_47 s allSeen xs⟩
example : tests check_c2fc4ef72123_47 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第八条（节选）　烟草公司应根据需要与便民相结合的原则，设立烟叶收购站点。
义务履行逐份记录核对
-/
def check_a833291cc530_8 : Rule :=
  ⟨"烟草公司", .duty, "根据需要与便民相结合的原则，设立烟叶收购站点"⟩
theorem rule_a833291cc530_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_a833291cc530_8 s allSeen xs = positive check_a833291cc530_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a833291cc530_8 x) ∧
    (review check_a833291cc530_8 s allSeen xs = negative check_a833291cc530_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a833291cc530_8 xs = .no) :=
  ⟨positive_iff check_a833291cc530_8 s allSeen xs, negative_iff check_a833291cc530_8 s allSeen xs⟩
example : tests check_a833291cc530_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第八条（节选）　单位应配备专（兼）职工作人员，负责本单位的爱国卫生日常管理工作。
义务履行逐份记录核对
-/
def check_bd80839530a4_8 : Rule :=
  ⟨"单位", .duty, "配备专（兼）职工作人员，负责本单位的爱国卫生日常管理工作"⟩
theorem rule_bd80839530a4_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_bd80839530a4_8 s allSeen xs = positive check_bd80839530a4_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bd80839530a4_8 x) ∧
    (review check_bd80839530a4_8 s allSeen xs = negative check_bd80839530a4_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bd80839530a4_8 xs = .no) :=
  ⟨positive_iff check_bd80839530a4_8 s allSeen xs, negative_iff check_bd80839530a4_8 s allSeen xs⟩
example : tests check_bd80839530a4_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第十三条（节选）　乡（镇）人民政府应结合村镇建设规划，组织开展以改善农村饮水卫生条件、修建卫生厕所和搞好环境卫生为重点的卫生镇、村建设。
义务履行逐份记录核对
-/
def check_bd80839530a4_13 : Rule :=
  ⟨"乡（镇）人民政府", .duty, "结合村镇建设规划，组织开展以改善农村饮水卫生条件、修建卫生厕所和搞好环境卫生为重点的卫生镇、村建设"⟩
theorem rule_bd80839530a4_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_bd80839530a4_13 s allSeen xs = positive check_bd80839530a4_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bd80839530a4_13 x) ∧
    (review check_bd80839530a4_13 s allSeen xs = negative check_bd80839530a4_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bd80839530a4_13 xs = .no) :=
  ⟨positive_iff check_bd80839530a4_13 s allSeen xs, negative_iff check_bd80839530a4_13 s allSeen xs⟩
example : tests check_bd80839530a4_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第十六条（节选）　单位和个人应按居民委员会或村民委员会要求进行灭杀老鼠、苍蝇、蚊子、蟑螂的活动，消除其孳生环境条件。
义务履行逐份记录核对
-/
def check_bd80839530a4_16 : Rule :=
  ⟨"单位和个人", .duty, "按居民委员会或村民委员会要求进行灭杀老鼠、苍蝇、蚊子、蟑螂的活动，消除其孳生环境条件"⟩
theorem rule_bd80839530a4_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_bd80839530a4_16 s allSeen xs = positive check_bd80839530a4_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bd80839530a4_16 x) ∧
    (review check_bd80839530a4_16 s allSeen xs = negative check_bd80839530a4_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bd80839530a4_16 xs = .no) :=
  ⟨positive_iff check_bd80839530a4_16 s allSeen xs, negative_iff check_bd80839530a4_16 s allSeen xs⟩
example : tests check_bd80839530a4_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第六条（节选）　企业事业单位、群团组织和其他社会组织应当结合各自工作内容，依法开展生态文明宣传教育活动。
义务履行逐份记录核对
-/
def check_37dd5b3ab33a_6 : Rule :=
  ⟨"企业事业单位、群团组织和其他社会组织", .duty, "结合各自工作内容，依法开展生态文明宣传教育活动"⟩
theorem rule_37dd5b3ab33a_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_37dd5b3ab33a_6 s allSeen xs = positive check_37dd5b3ab33a_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_37dd5b3ab33a_6 x) ∧
    (review check_37dd5b3ab33a_6 s allSeen xs = negative check_37dd5b3ab33a_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_37dd5b3ab33a_6 xs = .no) :=
  ⟨positive_iff check_37dd5b3ab33a_6 s allSeen xs, negative_iff check_37dd5b3ab33a_6 s allSeen xs⟩
example : tests check_37dd5b3ab33a_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第四条（节选）　企业可以依据本条例对任何单位及其工作人员非法增加其负担的行为进行投诉和举报。
可选行为逐份记录核对
-/
def check_e2af3ded93f5_4 : Rule :=
  ⟨"企业", .permission, "依据本条例对任何单位及其工作人员非法增加其负担的行为进行投诉和举报"⟩
theorem rule_e2af3ded93f5_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_e2af3ded93f5_4 s allSeen xs = positive check_e2af3ded93f5_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e2af3ded93f5_4 x) ∧
    (review check_e2af3ded93f5_4 s allSeen xs = negative check_e2af3ded93f5_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e2af3ded93f5_4 xs = .no) :=
  ⟨positive_iff check_e2af3ded93f5_4 s allSeen xs, negative_iff check_e2af3ded93f5_4 s allSeen xs⟩
example : tests check_e2af3ded93f5_4 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第十五条（节选）　市和区县（自治县）人民政府应表彰和奖励在科协工作和科学技术活动中做出突出成绩的组织和个人。
义务履行逐份记录核对
-/
def check_0f5af2aa51fa_15 : Rule :=
  ⟨"市和区县（自治县）人民政府", .duty, "表彰和奖励在科协工作和科学技术活动中做出突出成绩的组织和个人"⟩
theorem rule_0f5af2aa51fa_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_0f5af2aa51fa_15 s allSeen xs = positive check_0f5af2aa51fa_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0f5af2aa51fa_15 x) ∧
    (review check_0f5af2aa51fa_15 s allSeen xs = negative check_0f5af2aa51fa_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0f5af2aa51fa_15 xs = .no) :=
  ⟨positive_iff check_0f5af2aa51fa_15 s allSeen xs, negative_iff check_0f5af2aa51fa_15 s allSeen xs⟩
example : tests check_0f5af2aa51fa_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第十七条（节选）　科协基层组织和各级学会在编（岗）的专兼职工作人员，应当享受与所在单位同职级工作人员同等待遇。
义务履行逐份记录核对
-/
def check_0f5af2aa51fa_17 : Rule :=
  ⟨"科协基层组织和各级学会在编（岗）的专兼职工作人员", .duty, "享受与所在单位同职级工作人员同等待遇"⟩
theorem rule_0f5af2aa51fa_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_0f5af2aa51fa_17 s allSeen xs = positive check_0f5af2aa51fa_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0f5af2aa51fa_17 x) ∧
    (review check_0f5af2aa51fa_17 s allSeen xs = negative check_0f5af2aa51fa_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0f5af2aa51fa_17 xs = .no) :=
  ⟨positive_iff check_0f5af2aa51fa_17 s allSeen xs, negative_iff check_0f5af2aa51fa_17 s allSeen xs⟩
example : tests check_0f5af2aa51fa_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第十八条（节选）　市和区县（自治县）人民政府应将科学技术馆、青少年科学技术活动中心等科普设施纳入市政规划和社会发展计划，保障其建设和发展。
义务履行逐份记录核对
-/
def check_0f5af2aa51fa_18 : Rule :=
  ⟨"市和区县（自治县）人民政府", .duty, "将科学技术馆、青少年科学技术活动中心等科普设施纳入市政规划和社会发展计划，保障其建设和发展"⟩
theorem rule_0f5af2aa51fa_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_0f5af2aa51fa_18 s allSeen xs = positive check_0f5af2aa51fa_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0f5af2aa51fa_18 x) ∧
    (review check_0f5af2aa51fa_18 s allSeen xs = negative check_0f5af2aa51fa_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0f5af2aa51fa_18 xs = .no) :=
  ⟨positive_iff check_0f5af2aa51fa_18 s allSeen xs, negative_iff check_0f5af2aa51fa_18 s allSeen xs⟩
example : tests check_0f5af2aa51fa_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第二十条（节选）　新闻出版、广播电视、工商、科技、教育、文化等行政管理部门应支持科协开展科学技术普及宣传活动。
义务履行逐份记录核对
-/
def check_0f5af2aa51fa_20 : Rule :=
  ⟨"新闻出版、广播电视、工商、科技、教育、文化等行政管理部门", .duty, "支持科协开展科学技术普及宣传活动"⟩
theorem rule_0f5af2aa51fa_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_0f5af2aa51fa_20 s allSeen xs = positive check_0f5af2aa51fa_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0f5af2aa51fa_20 x) ∧
    (review check_0f5af2aa51fa_20 s allSeen xs = negative check_0f5af2aa51fa_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0f5af2aa51fa_20 xs = .no) :=
  ⟨positive_iff check_0f5af2aa51fa_20 s allSeen xs, negative_iff check_0f5af2aa51fa_20 s allSeen xs⟩
example : tests check_0f5af2aa51fa_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第二十条（节选）　居民委员会及社区应当统筹安排、充分利用所在地的科技、教育、文化、卫生、体育、旅游等资源，通过举办科普讲座、建立科普画廊、科普宣传栏或者科普活动室(站)等方式，开展科普活动。
义务履行逐份记录核对
-/
def check_2d5068a3b091_20 : Rule :=
  ⟨"居民委员会及社区", .duty, "统筹安排、充分利用所在地的科技、教育、文化、卫生、体育、旅游等资源，通过举办科普讲座、建立科普画廊、科普宣传栏或者科普活动室(站)等方式，开展科普活动"⟩
theorem rule_2d5068a3b091_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_2d5068a3b091_20 s allSeen xs = positive check_2d5068a3b091_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2d5068a3b091_20 x) ∧
    (review check_2d5068a3b091_20 s allSeen xs = negative check_2d5068a3b091_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2d5068a3b091_20 xs = .no) :=
  ⟨positive_iff check_2d5068a3b091_20 s allSeen xs, negative_iff check_2d5068a3b091_20 s allSeen xs⟩
example : tests check_2d5068a3b091_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第十一条（节选）　县级以上地方人民政府应参照绿化目标制定本行政区绿化的阶段目标或者任期目标，报同级人民代表大会或其常务委员会通过后，组织实施。
义务履行逐份记录核对
-/
def check_6a51f6bb66ea_11 : Rule :=
  ⟨"县级以上地方人民政府", .duty, "参照绿化目标制定本行政区绿化的阶段目标或者任期目标，报同级人民代表大会或其常务委员会通过后，组织实施"⟩
theorem rule_6a51f6bb66ea_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_6a51f6bb66ea_11 s allSeen xs = positive check_6a51f6bb66ea_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6a51f6bb66ea_11 x) ∧
    (review check_6a51f6bb66ea_11 s allSeen xs = negative check_6a51f6bb66ea_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6a51f6bb66ea_11 xs = .no) :=
  ⟨positive_iff check_6a51f6bb66ea_11 s allSeen xs, negative_iff check_6a51f6bb66ea_11 s allSeen xs⟩
example : tests check_6a51f6bb66ea_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第十八条（节选）　地方各级人民政府应鼓励单位和个人种植纪念树、营造纪念林或者以其它形式兴办绿化事业。
义务履行逐份记录核对
-/
def check_6a51f6bb66ea_18 : Rule :=
  ⟨"地方各级人民政府", .duty, "鼓励单位和个人种植纪念树、营造纪念林或者以其它形式兴办绿化事业"⟩
theorem rule_6a51f6bb66ea_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_6a51f6bb66ea_18 s allSeen xs = positive check_6a51f6bb66ea_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6a51f6bb66ea_18 x) ∧
    (review check_6a51f6bb66ea_18 s allSeen xs = negative check_6a51f6bb66ea_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6a51f6bb66ea_18 xs = .no) :=
  ⟨positive_iff check_6a51f6bb66ea_18 s allSeen xs, negative_iff check_6a51f6bb66ea_18 s allSeen xs⟩
example : tests check_6a51f6bb66ea_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第三十五条（节选）　市、区县（自治县）交通主管部门应当与毗邻省、市（自治州）、县（自治县）交通主管部门统筹考虑连通航道上的航道工程建设时序。
义务履行逐份记录核对
-/
def check_01b1d183b832_35 : Rule :=
  ⟨"市、区县（自治县）交通主管部门", .duty, "与毗邻省、市（自治州）、县（自治县）交通主管部门统筹考虑连通航道上的航道工程建设时序"⟩
theorem rule_01b1d183b832_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_01b1d183b832_35 s allSeen xs = positive check_01b1d183b832_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_01b1d183b832_35 x) ∧
    (review check_01b1d183b832_35 s allSeen xs = negative check_01b1d183b832_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_01b1d183b832_35 xs = .no) :=
  ⟨positive_iff check_01b1d183b832_35 s allSeen xs, negative_iff check_01b1d183b832_35 s allSeen xs⟩
example : tests check_01b1d183b832_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第七条（节选）　市蚕种行政主管部门应组织有条件的科研、教学、生产单位对全市蚕品种资源进行搜集、整理、鉴定保存和研究。
义务履行逐份记录核对
-/
def check_bc4b0a915e8e_7 : Rule :=
  ⟨"市蚕种行政主管部门", .duty, "组织有条件的科研、教学、生产单位对全市蚕品种资源进行搜集、整理、鉴定保存和研究"⟩
theorem rule_bc4b0a915e8e_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_bc4b0a915e8e_7 s allSeen xs = positive check_bc4b0a915e8e_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bc4b0a915e8e_7 x) ∧
    (review check_bc4b0a915e8e_7 s allSeen xs = negative check_bc4b0a915e8e_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bc4b0a915e8e_7 xs = .no) :=
  ⟨positive_iff check_bc4b0a915e8e_7 s allSeen xs, negative_iff check_bc4b0a915e8e_7 s allSeen xs⟩
example : tests check_bc4b0a915e8e_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第二十一条（节选）　蚕种生产和冷藏单位，应当分别依照《蚕种生产许可证》和《蚕种冷藏许可证》核定的地点、数量组织生产或冷藏。
义务履行逐份记录核对
-/
def check_bc4b0a915e8e_21 : Rule :=
  ⟨"蚕种生产和冷藏单位", .duty, "分别依照《蚕种生产许可证》和《蚕种冷藏许可证》核定的地点、数量组织生产或冷藏"⟩
theorem rule_bc4b0a915e8e_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_bc4b0a915e8e_21 s allSeen xs = positive check_bc4b0a915e8e_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bc4b0a915e8e_21 x) ∧
    (review check_bc4b0a915e8e_21 s allSeen xs = negative check_bc4b0a915e8e_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bc4b0a915e8e_21 xs = .no) :=
  ⟨positive_iff check_bc4b0a915e8e_21 s allSeen xs, negative_iff check_bc4b0a915e8e_21 s allSeen xs⟩
example : tests check_bc4b0a915e8e_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第二十条（节选）　收费单位应在收费点的显著位置公示收费项目、收费标准、收费范围、收费单位等内容。
义务履行逐份记录核对
-/
def check_c7cd60342733_20 : Rule :=
  ⟨"收费单位", .duty, "在收费点的显著位置公示收费项目、收费标准、收费范围、收费单位等内容"⟩
theorem rule_c7cd60342733_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_c7cd60342733_20 s allSeen xs = positive check_c7cd60342733_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c7cd60342733_20 x) ∧
    (review check_c7cd60342733_20 s allSeen xs = negative check_c7cd60342733_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c7cd60342733_20 xs = .no) :=
  ⟨positive_iff check_c7cd60342733_20 s allSeen xs, negative_iff check_c7cd60342733_20 s allSeen xs⟩
example : tests check_c7cd60342733_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第二十一条（节选）　市财政部门与市价格主管部门应根据本条例规定的职责，定期对本市已设定的行政事业性收费的必要性、标准的合理性和收费行为进行研究，根据研究情况及时向市人民政府提出调整或取消收费建议。
义务履行逐份记录核对
-/
def check_c7cd60342733_21 : Rule :=
  ⟨"市财政部门与市价格主管部门", .duty, "根据本条例规定的职责，定期对本市已设定的行政事业性收费的必要性、标准的合理性和收费行为进行研究，根据研究情况及时向市人民政府提出调整或取消收费建议"⟩
theorem rule_c7cd60342733_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_c7cd60342733_21 s allSeen xs = positive check_c7cd60342733_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c7cd60342733_21 x) ∧
    (review check_c7cd60342733_21 s allSeen xs = negative check_c7cd60342733_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c7cd60342733_21 xs = .no) :=
  ⟨positive_iff check_c7cd60342733_21 s allSeen xs, negative_iff check_c7cd60342733_21 s allSeen xs⟩
example : tests check_c7cd60342733_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第九条（节选）　制造、修理计量器具的企业、事业单位，应当具有与所制造、修理的计量器具相适应的设施、人员和检定仪器设备。
义务履行逐份记录核对
-/
def check_450c84cac489_9 : Rule :=
  ⟨"制造、修理计量器具的企业、事业单位", .duty, "具有与所制造、修理的计量器具相适应的设施、人员和检定仪器设备"⟩
theorem rule_450c84cac489_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_450c84cac489_9 s allSeen xs = positive check_450c84cac489_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_450c84cac489_9 x) ∧
    (review check_450c84cac489_9 s allSeen xs = negative check_450c84cac489_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_450c84cac489_9 xs = .no) :=
  ⟨positive_iff check_450c84cac489_9 s allSeen xs, negative_iff check_450c84cac489_9 s allSeen xs⟩
example : tests check_450c84cac489_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第二十七条（节选）　广播、电视等新闻单位应当根据市、区县（自治县）人民政府防汛抗旱指挥机构提供的汛情、旱情，及时向公众发布防汛抗旱信息。
义务履行逐份记录核对
-/
def check_fc6ab9ce9327_27 : Rule :=
  ⟨"广播、电视等新闻单位", .duty, "根据市、区县（自治县）人民政府防汛抗旱指挥机构提供的汛情、旱情，及时向公众发布防汛抗旱信息"⟩
theorem rule_fc6ab9ce9327_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_fc6ab9ce9327_27 s allSeen xs = positive check_fc6ab9ce9327_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fc6ab9ce9327_27 x) ∧
    (review check_fc6ab9ce9327_27 s allSeen xs = negative check_fc6ab9ce9327_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fc6ab9ce9327_27 xs = .no) :=
  ⟨positive_iff check_fc6ab9ce9327_27 s allSeen xs, negative_iff check_fc6ab9ce9327_27 s allSeen xs⟩
example : tests check_fc6ab9ce9327_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第八条（节选）　双方协商代表不得相互兼任。
禁止行为逐份记录核对
-/
def check_eb6d09f35f2d_8 : Rule :=
  ⟨"双方协商代表", .ban, "相互兼任"⟩
theorem rule_eb6d09f35f2d_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_eb6d09f35f2d_8 s allSeen xs = positive check_eb6d09f35f2d_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_eb6d09f35f2d_8 x) ∧
    (review check_eb6d09f35f2d_8 s allSeen xs = negative check_eb6d09f35f2d_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_eb6d09f35f2d_8 xs = .no) :=
  ⟨positive_iff check_eb6d09f35f2d_8 s allSeen xs, negative_iff check_eb6d09f35f2d_8 s allSeen xs⟩
example : tests check_eb6d09f35f2d_8 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第十三条（节选）　区县（自治县）人民政府可以从本级非物质文化遗产代表性项目名录中向市文化主管部门推荐列入市级非物质文化遗产代表性项目名录的项目，并按照本条例第十二条的规定提交推荐材料。
可选行为逐份记录核对
-/
def check_004e049e1fa0_13 : Rule :=
  ⟨"区县（自治县）人民政府", .permission, "从本级非物质文化遗产代表性项目名录中向市文化主管部门推荐列入市级非物质文化遗产代表性项目名录的项目，并按照本条例第十二条的规定提交推荐材料"⟩
theorem rule_004e049e1fa0_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_004e049e1fa0_13 s allSeen xs = positive check_004e049e1fa0_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_004e049e1fa0_13 x) ∧
    (review check_004e049e1fa0_13 s allSeen xs = negative check_004e049e1fa0_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_004e049e1fa0_13 xs = .no) :=
  ⟨positive_iff check_004e049e1fa0_13 s allSeen xs, negative_iff check_004e049e1fa0_13 s allSeen xs⟩
example : tests check_004e049e1fa0_13 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第二十二条（节选）　市、区县（自治县）人民政府应当在每年六月至九月期间，向本级人大常委会报告本年度上一阶段预算的执行情况。
义务履行逐份记录核对
-/
def check_cba3fcc5f6a4_22 : Rule :=
  ⟨"市、区县（自治县）人民政府", .duty, "在每年六月至九月期间，向本级人大常委会报告本年度上一阶段预算的执行情况"⟩
theorem rule_cba3fcc5f6a4_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_cba3fcc5f6a4_22 s allSeen xs = positive check_cba3fcc5f6a4_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cba3fcc5f6a4_22 x) ∧
    (review check_cba3fcc5f6a4_22 s allSeen xs = negative check_cba3fcc5f6a4_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cba3fcc5f6a4_22 xs = .no) :=
  ⟨positive_iff check_cba3fcc5f6a4_22 s allSeen xs, negative_iff check_cba3fcc5f6a4_22 s allSeen xs⟩
example : tests check_cba3fcc5f6a4_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第三十一条（节选）　市、区县（自治县）政府应当在每年六月至九月期间，向本级人大常委会提交上一年度本级决算草案和决算草案的报告，以及本级预算执行和其他财政收支的审计工作报告。
义务履行逐份记录核对
-/
def check_cba3fcc5f6a4_31 : Rule :=
  ⟨"市、区县（自治县）政府", .duty, "在每年六月至九月期间，向本级人大常委会提交上一年度本级决算草案和决算草案的报告，以及本级预算执行和其他财政收支的审计工作报告"⟩
theorem rule_cba3fcc5f6a4_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_cba3fcc5f6a4_31 s allSeen xs = positive check_cba3fcc5f6a4_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cba3fcc5f6a4_31 x) ∧
    (review check_cba3fcc5f6a4_31 s allSeen xs = negative check_cba3fcc5f6a4_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cba3fcc5f6a4_31 xs = .no) :=
  ⟨positive_iff check_cba3fcc5f6a4_31 s allSeen xs, negative_iff check_cba3fcc5f6a4_31 s allSeen xs⟩
example : tests check_cba3fcc5f6a4_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第三十四条（节选）　市、区县（自治县）政府审计部门应当在本级人大常委会举行会议审查和批准本级决算草案的三十日前，向本级人大财经委、人大常委会预算工委提交对本级预算执行、决算和其他财政收支的审计结果，以及查出问题的处理情况和有关材料。
义务履行逐份记录核对
-/
def check_cba3fcc5f6a4_34 : Rule :=
  ⟨"市、区县（自治县）政府审计部门", .duty, "在本级人大常委会举行会议审查和批准本级决算草案的三十日前，向本级人大财经委、人大常委会预算工委提交对本级预算执行、决算和其他财政收支的审计结果，以及查出问题的处理情况和有关材料"⟩
theorem rule_cba3fcc5f6a4_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_cba3fcc5f6a4_34 s allSeen xs = positive check_cba3fcc5f6a4_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cba3fcc5f6a4_34 x) ∧
    (review check_cba3fcc5f6a4_34 s allSeen xs = negative check_cba3fcc5f6a4_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cba3fcc5f6a4_34 xs = .no) :=
  ⟨positive_iff check_cba3fcc5f6a4_34 s allSeen xs, negative_iff check_cba3fcc5f6a4_34 s allSeen xs⟩
example : tests check_cba3fcc5f6a4_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文节选
第六条（节选）　市规划管理部门应将高等级公路工程沿线附近地区的规划或规划动态和有关技术资料及时提供给有关管线建设主管部门和管线建设单位。
义务履行逐份记录核对
-/
def check_6a3a61f06dc8_6 : Rule :=
  ⟨"市规划管理部门", .duty, "将高等级公路工程沿线附近地区的规划或规划动态和有关技术资料及时提供给有关管线建设主管部门和管线建设单位"⟩
theorem rule_6a3a61f06dc8_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_6a3a61f06dc8_6 s allSeen xs = positive check_6a3a61f06dc8_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6a3a61f06dc8_6 x) ∧
    (review check_6a3a61f06dc8_6 s allSeen xs = negative check_6a3a61f06dc8_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6a3a61f06dc8_6 xs = .no) :=
  ⟨positive_iff check_6a3a61f06dc8_6 s allSeen xs, negative_iff check_6a3a61f06dc8_6 s allSeen xs⟩
example : tests check_6a3a61f06dc8_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文节选
第二十条（节选）　市人民政府可以根据本条例制定有关实施办法。
可选行为逐份记录核对
-/
def check_6a3a61f06dc8_20 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定有关实施办法"⟩
theorem rule_6a3a61f06dc8_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_6a3a61f06dc8_20 s allSeen xs = positive check_6a3a61f06dc8_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6a3a61f06dc8_20 x) ∧
    (review check_6a3a61f06dc8_20 s allSeen xs = negative check_6a3a61f06dc8_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6a3a61f06dc8_20 xs = .no) :=
  ⟨positive_iff check_6a3a61f06dc8_20 s allSeen xs, negative_iff check_6a3a61f06dc8_20 s allSeen xs⟩
example : tests check_6a3a61f06dc8_20 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第二十四条（节选）　文化旅游、商务等部门应当挖掘、搜集重庆火锅文化资源，加强重庆火锅文献档案等文化资源数字化保护。
义务履行逐份记录核对
-/
def check_e17ec1af8ed5_24 : Rule :=
  ⟨"文化旅游、商务等部门", .duty, "挖掘、搜集重庆火锅文化资源，加强重庆火锅文献档案等文化资源数字化保护"⟩
theorem rule_e17ec1af8ed5_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_e17ec1af8ed5_24 s allSeen xs = positive check_e17ec1af8ed5_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e17ec1af8ed5_24 x) ∧
    (review check_e17ec1af8ed5_24 s allSeen xs = negative check_e17ec1af8ed5_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e17ec1af8ed5_24 xs = .no) :=
  ⟨positive_iff check_e17ec1af8ed5_24 s allSeen xs, negative_iff check_e17ec1af8ed5_24 s allSeen xs⟩
example : tests check_e17ec1af8ed5_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
