import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第三十三条（节选）　区人力资源主管部门应当核查或者抽查经营情况年度报告，依法向社会公示或者引导经营性人力资源服务机构公示年度报告的有关内容。
义务履行逐份记录核对
-/
def check_c217686a9158_33 : Rule :=
  ⟨"区人力资源主管部门", .duty, "核查或者抽查经营情况年度报告，依法向社会公示或者引导经营性人力资源服务机构公示年度报告的有关内容"⟩
theorem rule_c217686a9158_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_c217686a9158_33 s allSeen xs = positive check_c217686a9158_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c217686a9158_33 x) ∧
    (review check_c217686a9158_33 s allSeen xs = negative check_c217686a9158_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c217686a9158_33 xs = .no) :=
  ⟨positive_iff check_c217686a9158_33 s allSeen xs, negative_iff check_c217686a9158_33 s allSeen xs⟩
example : tests check_c217686a9158_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第三十二条（节选）　市人民政府、市中级人民法院、市人民检察院应当在下一次市人民代表大会会议召开前，将建议的办理情况向市人民代表大会常务委员会会议报告。
义务履行逐份记录核对
-/
def check_17f5b6d06518_32 : Rule :=
  ⟨"市人民政府、市中级人民法院、市人民检察院", .duty, "在下一次市人民代表大会会议召开前，将建议的办理情况向市人民代表大会常务委员会会议报告"⟩
theorem rule_17f5b6d06518_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_17f5b6d06518_32 s allSeen xs = positive check_17f5b6d06518_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_17f5b6d06518_32 x) ∧
    (review check_17f5b6d06518_32 s allSeen xs = negative check_17f5b6d06518_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_17f5b6d06518_32 xs = .no) :=
  ⟨positive_iff check_17f5b6d06518_32 s allSeen xs, negative_iff check_17f5b6d06518_32 s allSeen xs⟩
example : tests check_17f5b6d06518_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第十三条（节选）　少数民族聚居地的人民调解委员会，应当有少数民族的成员。
义务履行逐份记录核对
-/
def check_48547aa4c076_13 : Rule :=
  ⟨"少数民族聚居地的人民调解委员会", .duty, "有少数民族的成员"⟩
theorem rule_48547aa4c076_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_48547aa4c076_13 s allSeen xs = positive check_48547aa4c076_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_48547aa4c076_13 x) ∧
    (review check_48547aa4c076_13 s allSeen xs = negative check_48547aa4c076_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_48547aa4c076_13 xs = .no) :=
  ⟨positive_iff check_48547aa4c076_13 s allSeen xs, negative_iff check_48547aa4c076_13 s allSeen xs⟩
example : tests check_48547aa4c076_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第六条（节选）　市和区人民政府应将科技成果的转化纳入国民经济和社会发展计划，协调解决科技成果转化中的有关问题。
义务履行逐份记录核对
-/
def check_ce65f8a77d3f_6 : Rule :=
  ⟨"市和区人民政府", .duty, "将科技成果的转化纳入国民经济和社会发展计划，协调解决科技成果转化中的有关问题"⟩
theorem rule_ce65f8a77d3f_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_ce65f8a77d3f_6 s allSeen xs = positive check_ce65f8a77d3f_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ce65f8a77d3f_6 x) ∧
    (review check_ce65f8a77d3f_6 s allSeen xs = negative check_ce65f8a77d3f_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ce65f8a77d3f_6 xs = .no) :=
  ⟨positive_iff check_ce65f8a77d3f_6 s allSeen xs, negative_iff check_ce65f8a77d3f_6 s allSeen xs⟩
example : tests check_ce65f8a77d3f_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第二十六条（节选）　科学技术行政部门和其他有关部门应建立科技成果信息数据库，完善科技成果信息网络，面向社会提供服务。
义务履行逐份记录核对
-/
def check_ce65f8a77d3f_26 : Rule :=
  ⟨"科学技术行政部门和其他有关部门", .duty, "建立科技成果信息数据库，完善科技成果信息网络，面向社会提供服务"⟩
theorem rule_ce65f8a77d3f_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_ce65f8a77d3f_26 s allSeen xs = positive check_ce65f8a77d3f_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ce65f8a77d3f_26 x) ∧
    (review check_ce65f8a77d3f_26 s allSeen xs = negative check_ce65f8a77d3f_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ce65f8a77d3f_26 xs = .no) :=
  ⟨positive_iff check_ce65f8a77d3f_26 s allSeen xs, negative_iff check_ce65f8a77d3f_26 s allSeen xs⟩
example : tests check_ce65f8a77d3f_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第十七条（节选）　市人民政府、革命老区所在地的区人民政府应当建立与本行政区域革命老区发展相适应的财政投入及增长机制，在年度预算资金安排中向革命老区街（乡镇）倾斜。
义务履行逐份记录核对
-/
def check_c3fad2fc045b_17 : Rule :=
  ⟨"市人民政府、革命老区所在地的区人民政府", .duty, "建立与本行政区域革命老区发展相适应的财政投入及增长机制，在年度预算资金安排中向革命老区街（乡镇）倾斜"⟩
theorem rule_c3fad2fc045b_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_c3fad2fc045b_17 s allSeen xs = positive check_c3fad2fc045b_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c3fad2fc045b_17 x) ∧
    (review check_c3fad2fc045b_17 s allSeen xs = negative check_c3fad2fc045b_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c3fad2fc045b_17 xs = .no) :=
  ⟨positive_iff check_c3fad2fc045b_17 s allSeen xs, negative_iff check_c3fad2fc045b_17 s allSeen xs⟩
example : tests check_c3fad2fc045b_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第十四条（节选）　住宅区的业主委员会或者其选聘的物业管理企业，应当开放、维护本住宅区的健身场地和设施，供本住宅区居民进行健身活动。
义务履行逐份记录核对
-/
def check_bb68b8c52b37_14 : Rule :=
  ⟨"住宅区的业主委员会或者其选聘的物业管理企业", .duty, "开放、维护本住宅区的健身场地和设施，供本住宅区居民进行健身活动"⟩
theorem rule_bb68b8c52b37_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_bb68b8c52b37_14 s allSeen xs = positive check_bb68b8c52b37_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bb68b8c52b37_14 x) ∧
    (review check_bb68b8c52b37_14 s allSeen xs = negative check_bb68b8c52b37_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bb68b8c52b37_14 xs = .no) :=
  ⟨positive_iff check_bb68b8c52b37_14 s allSeen xs, negative_iff check_bb68b8c52b37_14 s allSeen xs⟩
example : tests check_bb68b8c52b37_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第三十六条（节选）　房屋主管部门应当对优秀历史建筑的维护、修缮予以督促和指导。
义务履行逐份记录核对
-/
def check_a8199ea501d2_36 : Rule :=
  ⟨"房屋主管部门", .duty, "对优秀历史建筑的维护、修缮予以督促和指导"⟩
theorem rule_a8199ea501d2_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_a8199ea501d2_36 s allSeen xs = positive check_a8199ea501d2_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a8199ea501d2_36 x) ∧
    (review check_a8199ea501d2_36 s allSeen xs = negative check_a8199ea501d2_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a8199ea501d2_36 xs = .no) :=
  ⟨positive_iff check_a8199ea501d2_36 s allSeen xs, negative_iff check_a8199ea501d2_36 s allSeen xs⟩
example : tests check_a8199ea501d2_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第九条（节选）　供水、供电、供气、供热、邮政、通信、公共交通和物业服务等单位，应当在各自经营服务范围内按照服务合同约定提供公共服务，承担设施维修养护责任，配合做好城市综合管理相关工作。
义务履行逐份记录核对
-/
def check_3af3303b7a9b_9 : Rule :=
  ⟨"供水、供电、供气、供热、邮政、通信、公共交通和物业服务等单位", .duty, "在各自经营服务范围内按照服务合同约定提供公共服务，承担设施维修养护责任，配合做好城市综合管理相关工作"⟩
theorem rule_3af3303b7a9b_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_3af3303b7a9b_9 s allSeen xs = positive check_3af3303b7a9b_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3af3303b7a9b_9 x) ∧
    (review check_3af3303b7a9b_9 s allSeen xs = negative check_3af3303b7a9b_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3af3303b7a9b_9 xs = .no) :=
  ⟨positive_iff check_3af3303b7a9b_9 s allSeen xs, negative_iff check_3af3303b7a9b_9 s allSeen xs⟩
example : tests check_3af3303b7a9b_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第三十八条（节选）　国家机关、人民团体可以通过购买服务等方式，将适合的纠纷化解工作委托社会力量办理，所需社会服务纳入本级人民政府购买服务指导性目录。
可选行为逐份记录核对
-/
def check_a15f76180be2_38 : Rule :=
  ⟨"国家机关、人民团体", .permission, "通过购买服务等方式，将适合的纠纷化解工作委托社会力量办理，所需社会服务纳入本级人民政府购买服务指导性目录"⟩
theorem rule_a15f76180be2_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_a15f76180be2_38 s allSeen xs = positive check_a15f76180be2_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a15f76180be2_38 x) ∧
    (review check_a15f76180be2_38 s allSeen xs = negative check_a15f76180be2_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a15f76180be2_38 xs = .no) :=
  ⟨positive_iff check_a15f76180be2_38 s allSeen xs, negative_iff check_a15f76180be2_38 s allSeen xs⟩
example : tests check_a15f76180be2_38 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第四条（节选）　各级人民政府应加强对民族工作的领导，将适应本地区少数民族需要的经济、文化、教育、卫生、科技等事业列入国民经济和社会发展计划，协调处理民族工作中的问题。
义务履行逐份记录核对
-/
def check_99f506cd5744_4 : Rule :=
  ⟨"各级人民政府", .duty, "加强对民族工作的领导，将适应本地区少数民族需要的经济、文化、教育、卫生、科技等事业列入国民经济和社会发展计划，协调处理民族工作中的问题"⟩
theorem rule_99f506cd5744_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_99f506cd5744_4 s allSeen xs = positive check_99f506cd5744_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_99f506cd5744_4 x) ∧
    (review check_99f506cd5744_4 s allSeen xs = negative check_99f506cd5744_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_99f506cd5744_4 xs = .no) :=
  ⟨positive_iff check_99f506cd5744_4 s allSeen xs, negative_iff check_99f506cd5744_4 s allSeen xs⟩
example : tests check_99f506cd5744_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第十条（节选）　各级国家机关和有关部门应制定计划，培养、选拔和使用德才兼备的少数民族干部。
义务履行逐份记录核对
-/
def check_99f506cd5744_10 : Rule :=
  ⟨"各级国家机关和有关部门", .duty, "制定计划，培养、选拔和使用德才兼备的少数民族干部"⟩
theorem rule_99f506cd5744_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_99f506cd5744_10 s allSeen xs = positive check_99f506cd5744_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_99f506cd5744_10 x) ∧
    (review check_99f506cd5744_10 s allSeen xs = negative check_99f506cd5744_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_99f506cd5744_10 xs = .no) :=
  ⟨positive_iff check_99f506cd5744_10 s allSeen xs, negative_iff check_99f506cd5744_10 s allSeen xs⟩
example : tests check_99f506cd5744_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第十三条（节选）　区、乡镇民政部门和街道办事处应采取措施，切实保障丧失劳动能力且无经济来源的少数民族公民的基本生活。
义务履行逐份记录核对
-/
def check_99f506cd5744_13 : Rule :=
  ⟨"区、乡镇民政部门和街道办事处", .duty, "采取措施，切实保障丧失劳动能力且无经济来源的少数民族公民的基本生活"⟩
theorem rule_99f506cd5744_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_99f506cd5744_13 s allSeen xs = positive check_99f506cd5744_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_99f506cd5744_13 x) ∧
    (review check_99f506cd5744_13 s allSeen xs = negative check_99f506cd5744_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_99f506cd5744_13 xs = .no) :=
  ⟨positive_iff check_99f506cd5744_13 s allSeen xs, negative_iff check_99f506cd5744_13 s allSeen xs⟩
example : tests check_99f506cd5744_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第十五条（节选）　市、区人民政府应根据本行政区域内少数民族人口数量设立少数民族事业费，并纳入财政预算。
义务履行逐份记录核对
-/
def check_99f506cd5744_15 : Rule :=
  ⟨"市、区人民政府", .duty, "根据本行政区域内少数民族人口数量设立少数民族事业费，并纳入财政预算"⟩
theorem rule_99f506cd5744_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_99f506cd5744_15 s allSeen xs = positive check_99f506cd5744_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_99f506cd5744_15 x) ∧
    (review check_99f506cd5744_15 s allSeen xs = negative check_99f506cd5744_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_99f506cd5744_15 xs = .no) :=
  ⟨positive_iff check_99f506cd5744_15 s allSeen xs, negative_iff check_99f506cd5744_15 s allSeen xs⟩
example : tests check_99f506cd5744_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第十八条（节选）　各级人民政府应扶持、帮助少数民族聚居村和散杂居贫困少数民族公民发展经济。
义务履行逐份记录核对
-/
def check_99f506cd5744_18 : Rule :=
  ⟨"各级人民政府", .duty, "扶持、帮助少数民族聚居村和散杂居贫困少数民族公民发展经济"⟩
theorem rule_99f506cd5744_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_99f506cd5744_18 s allSeen xs = positive check_99f506cd5744_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_99f506cd5744_18 x) ∧
    (review check_99f506cd5744_18 s allSeen xs = negative check_99f506cd5744_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_99f506cd5744_18 xs = .no) :=
  ⟨positive_iff check_99f506cd5744_18 s allSeen xs, negative_iff check_99f506cd5744_18 s allSeen xs⟩
example : tests check_99f506cd5744_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第二十条（节选）　各类学校应进行民族理论、民族政策和民族知识的宣传教育，并列入计划。
义务履行逐份记录核对
-/
def check_99f506cd5744_20 : Rule :=
  ⟨"各类学校", .duty, "进行民族理论、民族政策和民族知识的宣传教育，并列入计划"⟩
theorem rule_99f506cd5744_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_99f506cd5744_20 s allSeen xs = positive check_99f506cd5744_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_99f506cd5744_20 x) ∧
    (review check_99f506cd5744_20 s allSeen xs = negative check_99f506cd5744_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_99f506cd5744_20 xs = .no) :=
  ⟨positive_iff check_99f506cd5744_20 s allSeen xs, negative_iff check_99f506cd5744_20 s allSeen xs⟩
example : tests check_99f506cd5744_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第二十三条（节选）　少数民族流动人员应自觉遵守国家法律、法规，服从当地人民政府及其有关部门的管理。
义务履行逐份记录核对
-/
def check_99f506cd5744_23 : Rule :=
  ⟨"少数民族流动人员", .duty, "自觉遵守国家法律、法规，服从当地人民政府及其有关部门的管理"⟩
theorem rule_99f506cd5744_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_99f506cd5744_23 s allSeen xs = positive check_99f506cd5744_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_99f506cd5744_23 x) ∧
    (review check_99f506cd5744_23 s allSeen xs = negative check_99f506cd5744_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_99f506cd5744_23 xs = .no) :=
  ⟨positive_iff check_99f506cd5744_23 s allSeen xs, negative_iff check_99f506cd5744_23 s allSeen xs⟩
example : tests check_99f506cd5744_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第二十五条（节选）　各级人民政府应把清真食品供应网点的设置纳入规划，合理布局。
义务履行逐份记录核对
-/
def check_99f506cd5744_25 : Rule :=
  ⟨"各级人民政府", .duty, "把清真食品供应网点的设置纳入规划，合理布局"⟩
theorem rule_99f506cd5744_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_99f506cd5744_25 s allSeen xs = positive check_99f506cd5744_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_99f506cd5744_25 x) ∧
    (review check_99f506cd5744_25 s allSeen xs = negative check_99f506cd5744_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_99f506cd5744_25 xs = .no) :=
  ⟨positive_iff check_99f506cd5744_25 s allSeen xs, negative_iff check_99f506cd5744_25 s allSeen xs⟩
example : tests check_99f506cd5744_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第二条（节选）　工会应当帮助、指导和吸收流动从业的劳动者参加工会组织。
义务履行逐份记录核对
-/
def check_045fd4103b9f_2 : Rule :=
  ⟨"工会", .duty, "帮助、指导和吸收流动从业的劳动者参加工会组织"⟩
theorem rule_045fd4103b9f_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_045fd4103b9f_2 s allSeen xs = positive check_045fd4103b9f_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_045fd4103b9f_2 x) ∧
    (review check_045fd4103b9f_2 s allSeen xs = negative check_045fd4103b9f_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_045fd4103b9f_2 xs = .no) :=
  ⟨positive_iff check_045fd4103b9f_2 s allSeen xs, negative_iff check_045fd4103b9f_2 s allSeen xs⟩
example : tests check_045fd4103b9f_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第十条（节选）　上级工会应当帮助和指导企业、事业单位、机关和其他单位及其职工组建工会。
义务履行逐份记录核对
-/
def check_045fd4103b9f_10 : Rule :=
  ⟨"上级工会", .duty, "帮助和指导企业、事业单位、机关和其他单位及其职工组建工会"⟩
theorem rule_045fd4103b9f_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_045fd4103b9f_10 s allSeen xs = positive check_045fd4103b9f_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_045fd4103b9f_10 x) ∧
    (review check_045fd4103b9f_10 s allSeen xs = negative check_045fd4103b9f_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_045fd4103b9f_10 xs = .no) :=
  ⟨positive_iff check_045fd4103b9f_10 s allSeen xs, negative_iff check_045fd4103b9f_10 s allSeen xs⟩
example : tests check_045fd4103b9f_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第十七条（节选）　街道和社区的基层工会应当接转失业和退休人员的会籍关系，组织他们参加工会活动。
义务履行逐份记录核对
-/
def check_045fd4103b9f_17 : Rule :=
  ⟨"街道和社区的基层工会", .duty, "接转失业和退休人员的会籍关系，组织他们参加工会活动"⟩
theorem rule_045fd4103b9f_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_045fd4103b9f_17 s allSeen xs = positive check_045fd4103b9f_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_045fd4103b9f_17 x) ∧
    (review check_045fd4103b9f_17 s allSeen xs = negative check_045fd4103b9f_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_045fd4103b9f_17 xs = .no) :=
  ⟨positive_iff check_045fd4103b9f_17 s allSeen xs, negative_iff check_045fd4103b9f_17 s allSeen xs⟩
example : tests check_045fd4103b9f_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第十一条（节选）　房屋承租人、借用人等使用人应当按照法律法规的规定以及合同约定合理使用房屋，承担房屋安全责任。
义务履行逐份记录核对
-/
def check_de65460be91e_11 : Rule :=
  ⟨"房屋承租人、借用人等使用人", .duty, "按照法律法规的规定以及合同约定合理使用房屋，承担房屋安全责任"⟩
theorem rule_de65460be91e_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_de65460be91e_11 s allSeen xs = positive check_de65460be91e_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_de65460be91e_11 x) ∧
    (review check_de65460be91e_11 s allSeen xs = negative check_de65460be91e_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_de65460be91e_11 xs = .no) :=
  ⟨positive_iff check_de65460be91e_11 s allSeen xs, negative_iff check_de65460be91e_11 s allSeen xs⟩
example : tests check_de65460be91e_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第五条（节选）　文化市场管理部门应促进文化市场的健康发展，保护从事文化经营活动的单位和个人以及消费者的合法权益。
义务履行逐份记录核对
-/
def check_1ec5836c191b_5 : Rule :=
  ⟨"文化市场管理部门", .duty, "促进文化市场的健康发展，保护从事文化经营活动的单位和个人以及消费者的合法权益"⟩
theorem rule_1ec5836c191b_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_1ec5836c191b_5 s allSeen xs = positive check_1ec5836c191b_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1ec5836c191b_5 x) ∧
    (review check_1ec5836c191b_5 s allSeen xs = negative check_1ec5836c191b_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1ec5836c191b_5 xs = .no) :=
  ⟨positive_iff check_1ec5836c191b_5 s allSeen xs, negative_iff check_1ec5836c191b_5 s allSeen xs⟩
example : tests check_1ec5836c191b_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第二十条（节选）　专门档案馆、部门档案馆、企业事业单位档案馆和其他档案工作机构，应定期向综合档案馆报送档案数据，逐步实现档案信息网络化。
义务履行逐份记录核对
-/
def check_2b7db9dc2ddb_20 : Rule :=
  ⟨"专门档案馆、部门档案馆、企业事业单位档案馆和其他档案工作机构", .duty, "定期向综合档案馆报送档案数据，逐步实现档案信息网络化"⟩
theorem rule_2b7db9dc2ddb_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_2b7db9dc2ddb_20 s allSeen xs = positive check_2b7db9dc2ddb_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2b7db9dc2ddb_20 x) ∧
    (review check_2b7db9dc2ddb_20 s allSeen xs = negative check_2b7db9dc2ddb_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2b7db9dc2ddb_20 xs = .no) :=
  ⟨positive_iff check_2b7db9dc2ddb_20 s allSeen xs, negative_iff check_2b7db9dc2ddb_20 s allSeen xs⟩
example : tests check_2b7db9dc2ddb_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第三十条（节选）　知识产权主管部门可以根据专利权人或者利害关系人的请求，依法对专利侵权纠纷作出行政裁决。
可选行为逐份记录核对
-/
def check_be4e22bd5afe_30 : Rule :=
  ⟨"知识产权主管部门", .permission, "根据专利权人或者利害关系人的请求，依法对专利侵权纠纷作出行政裁决"⟩
theorem rule_be4e22bd5afe_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_be4e22bd5afe_30 s allSeen xs = positive check_be4e22bd5afe_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_be4e22bd5afe_30 x) ∧
    (review check_be4e22bd5afe_30 s allSeen xs = negative check_be4e22bd5afe_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_be4e22bd5afe_30 xs = .no) :=
  ⟨positive_iff check_be4e22bd5afe_30 s allSeen xs, negative_iff check_be4e22bd5afe_30 s allSeen xs⟩
example : tests check_be4e22bd5afe_30 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第二十条（节选）　工会、共青团、妇联、残联等社会团体和老龄工作机构应当分别针对相关人群的特点，开展精神健康知识宣传、普及工作。
义务履行逐份记录核对
-/
def check_61745e5b11f8_20 : Rule :=
  ⟨"工会、共青团、妇联、残联等社会团体和老龄工作机构", .duty, "分别针对相关人群的特点，开展精神健康知识宣传、普及工作"⟩
theorem rule_61745e5b11f8_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_61745e5b11f8_20 s allSeen xs = positive check_61745e5b11f8_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_61745e5b11f8_20 x) ∧
    (review check_61745e5b11f8_20 s allSeen xs = negative check_61745e5b11f8_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_61745e5b11f8_20 xs = .no) :=
  ⟨positive_iff check_61745e5b11f8_20 s allSeen xs, negative_iff check_61745e5b11f8_20 s allSeen xs⟩
example : tests check_61745e5b11f8_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文节选
第九条（节选）　街道办事处应当制定和完善内部工作规则，明确议事、决策和执行等工作程序，建立岗位职责、业务培训和考核奖惩等工作制度。
义务履行逐份记录核对
-/
def check_c6903295ebfb_9 : Rule :=
  ⟨"街道办事处", .duty, "制定和完善内部工作规则，明确议事、决策和执行等工作程序，建立岗位职责、业务培训和考核奖惩等工作制度"⟩
theorem rule_c6903295ebfb_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_c6903295ebfb_9 s allSeen xs = positive check_c6903295ebfb_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c6903295ebfb_9 x) ∧
    (review check_c6903295ebfb_9 s allSeen xs = negative check_c6903295ebfb_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c6903295ebfb_9 xs = .no) :=
  ⟨positive_iff check_c6903295ebfb_9 s allSeen xs, negative_iff check_c6903295ebfb_9 s allSeen xs⟩
example : tests check_c6903295ebfb_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第二十八条（节选）　市交通运输主管部门应当制定并公布轨道交通服务规范和轨道交通乘客守则，加强轨道交通安全宣传，指导和监督轨道交通运营活动；
义务履行逐份记录核对
-/
def check_172e9ad8f38b_28 : Rule :=
  ⟨"市交通运输主管部门", .duty, "制定并公布轨道交通服务规范和轨道交通乘客守则，加强轨道交通安全宣传，指导和监督轨道交通运营活动"⟩
theorem rule_172e9ad8f38b_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_172e9ad8f38b_28 s allSeen xs = positive check_172e9ad8f38b_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_172e9ad8f38b_28 x) ∧
    (review check_172e9ad8f38b_28 s allSeen xs = negative check_172e9ad8f38b_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_172e9ad8f38b_28 xs = .no) :=
  ⟨positive_iff check_172e9ad8f38b_28 s allSeen xs, negative_iff check_172e9ad8f38b_28 s allSeen xs⟩
example : tests check_172e9ad8f38b_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第四条（节选）　市人民代表大会有关专门委员会、市人大常委会有关工作机构可以对相关部门预算或者专项资金安排及使用情况开展调查研究，提出意见建议。
可选行为逐份记录核对
-/
def check_335eeeeaddca_4 : Rule :=
  ⟨"市人民代表大会有关专门委员会、市人大常委会有关工作机构", .permission, "对相关部门预算或者专项资金安排及使用情况开展调查研究，提出意见建议"⟩
theorem rule_335eeeeaddca_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_335eeeeaddca_4 s allSeen xs = positive check_335eeeeaddca_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_335eeeeaddca_4 x) ∧
    (review check_335eeeeaddca_4 s allSeen xs = negative check_335eeeeaddca_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_335eeeeaddca_4 xs = .no) :=
  ⟨positive_iff check_335eeeeaddca_4 s allSeen xs, negative_iff check_335eeeeaddca_4 s allSeen xs⟩
example : tests check_335eeeeaddca_4 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第十八条（节选）　开发区内的企业、事业单位应按有关规定在银行设立帐户；
义务履行逐份记录核对
-/
def check_159c8e3f5e67_18 : Rule :=
  ⟨"开发区内的企业、事业单位", .duty, "按有关规定在银行设立帐户"⟩
theorem rule_159c8e3f5e67_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_159c8e3f5e67_18 s allSeen xs = positive check_159c8e3f5e67_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_159c8e3f5e67_18 x) ∧
    (review check_159c8e3f5e67_18 s allSeen xs = negative check_159c8e3f5e67_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_159c8e3f5e67_18 xs = .no) :=
  ⟨positive_iff check_159c8e3f5e67_18 s allSeen xs, negative_iff check_159c8e3f5e67_18 s allSeen xs⟩
example : tests check_159c8e3f5e67_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
