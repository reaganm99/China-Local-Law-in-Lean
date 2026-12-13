import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第七条（节选）　企业、事业单位应当根据现代科学技术的发展，结合本单位的实际需要，确定继续教育工作的计划和内容。
义务履行逐份记录核对
-/
def check_8d91c83b2b61_7 : Rule :=
  ⟨"企业、事业单位", .duty, "根据现代科学技术的发展，结合本单位的实际需要，确定继续教育工作的计划和内容"⟩
theorem rule_8d91c83b2b61_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_8d91c83b2b61_7 s allSeen xs = positive check_8d91c83b2b61_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8d91c83b2b61_7 x) ∧
    (review check_8d91c83b2b61_7 s allSeen xs = negative check_8d91c83b2b61_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8d91c83b2b61_7 xs = .no) :=
  ⟨positive_iff check_8d91c83b2b61_7 s allSeen xs, negative_iff check_8d91c83b2b61_7 s allSeen xs⟩
example : tests check_8d91c83b2b61_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第十四条（节选）　个体工商户和私营企业申请贷款以及在国家和省的各类开发区兴办企业，应与国有企业、集体企业同等对待。
义务履行逐份记录核对
-/
def check_0ba4a75d5e8c_14 : Rule :=
  ⟨"个体工商户和私营企业申请贷款以及在国家和省的各类开发区兴办企业", .duty, "与国有企业、集体企业同等对待"⟩
theorem rule_0ba4a75d5e8c_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_0ba4a75d5e8c_14 s allSeen xs = positive check_0ba4a75d5e8c_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0ba4a75d5e8c_14 x) ∧
    (review check_0ba4a75d5e8c_14 s allSeen xs = negative check_0ba4a75d5e8c_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0ba4a75d5e8c_14 xs = .no) :=
  ⟨positive_iff check_0ba4a75d5e8c_14 s allSeen xs, negative_iff check_0ba4a75d5e8c_14 s allSeen xs⟩
example : tests check_0ba4a75d5e8c_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第四十四条（节选）　常务委员会组成人员应当按表决器。
义务履行逐份记录核对
-/
def check_3160e2171dd0_44 : Rule :=
  ⟨"常务委员会组成人员", .duty, "按表决器"⟩
theorem rule_3160e2171dd0_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_3160e2171dd0_44 s allSeen xs = positive check_3160e2171dd0_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3160e2171dd0_44 x) ∧
    (review check_3160e2171dd0_44 s allSeen xs = negative check_3160e2171dd0_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3160e2171dd0_44 xs = .no) :=
  ⟨positive_iff check_3160e2171dd0_44 s allSeen xs, negative_iff check_3160e2171dd0_44 s allSeen xs⟩
example : tests check_3160e2171dd0_44 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第十一条（节选）　协商双方首席代表可以聘请熟悉劳动工资、财务、企业管理、经济、法律、政策等方面业务的专业人员，作为本方协商顾问。
可选行为逐份记录核对
-/
def check_0cffaca70271_11 : Rule :=
  ⟨"协商双方首席代表", .permission, "聘请熟悉劳动工资、财务、企业管理、经济、法律、政策等方面业务的专业人员，作为本方协商顾问"⟩
theorem rule_0cffaca70271_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_0cffaca70271_11 s allSeen xs = positive check_0cffaca70271_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0cffaca70271_11 x) ∧
    (review check_0cffaca70271_11 s allSeen xs = negative check_0cffaca70271_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0cffaca70271_11 xs = .no) :=
  ⟨positive_iff check_0cffaca70271_11 s allSeen xs, negative_iff check_0cffaca70271_11 s allSeen xs⟩
example : tests check_0cffaca70271_11 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第二十六条（节选）　供电企业应当根据城乡电网的建设与改造规划有计划地实施。
义务履行逐份记录核对
-/
def check_84dfb87b5f1a_26 : Rule :=
  ⟨"供电企业", .duty, "根据城乡电网的建设与改造规划有计划地实施"⟩
theorem rule_84dfb87b5f1a_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_84dfb87b5f1a_26 s allSeen xs = positive check_84dfb87b5f1a_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_84dfb87b5f1a_26 x) ∧
    (review check_84dfb87b5f1a_26 s allSeen xs = negative check_84dfb87b5f1a_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_84dfb87b5f1a_26 xs = .no) :=
  ⟨positive_iff check_84dfb87b5f1a_26 s allSeen xs, negative_iff check_84dfb87b5f1a_26 s allSeen xs⟩
example : tests check_84dfb87b5f1a_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第七条（节选）　省人民政府应座加强对民族自治地方科学技术进步的领导，制定促进民族自治地方科学技术进步的政策和措施；
义务履行逐份记录核对
-/
def check_7a5747c9611a_7 : Rule :=
  ⟨"省人民政府", .duty, "座加强对民族自治地方科学技术进步的领导，制定促进民族自治地方科学技术进步的政策和措施"⟩
theorem rule_7a5747c9611a_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_7a5747c9611a_7 s allSeen xs = positive check_7a5747c9611a_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7a5747c9611a_7 x) ∧
    (review check_7a5747c9611a_7 s allSeen xs = negative check_7a5747c9611a_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7a5747c9611a_7 xs = .no) :=
  ⟨positive_iff check_7a5747c9611a_7 s allSeen xs, negative_iff check_7a5747c9611a_7 s allSeen xs⟩
example : tests check_7a5747c9611a_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第十四条（节选）　发展改革、科技等部门应当支持企业与研发机构、高等院校及其他组织建立协同创新平台、技术创新联盟、新型研发机构、科技成果转化专业服务机构等，共同开展研究开发、成果应用与推广、标准制定等活动。
义务履行逐份记录核对
-/
def check_063ba18f75c9_14 : Rule :=
  ⟨"发展改革、科技等部门", .duty, "支持企业与研发机构、高等院校及其他组织建立协同创新平台、技术创新联盟、新型研发机构、科技成果转化专业服务机构等，共同开展研究开发、成果应用与推广、标准制定等活动"⟩
theorem rule_063ba18f75c9_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_063ba18f75c9_14 s allSeen xs = positive check_063ba18f75c9_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_063ba18f75c9_14 x) ∧
    (review check_063ba18f75c9_14 s allSeen xs = negative check_063ba18f75c9_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_063ba18f75c9_14 xs = .no) :=
  ⟨positive_iff check_063ba18f75c9_14 s allSeen xs, negative_iff check_063ba18f75c9_14 s allSeen xs⟩
example : tests check_063ba18f75c9_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第二十一条（节选）　研发机构、高等院校应当将从事科技成果转化活动人员的科技成果转化工作实绩，作为其职称评定、岗位履职考核的重要依据。
义务履行逐份记录核对
-/
def check_063ba18f75c9_21 : Rule :=
  ⟨"研发机构、高等院校", .duty, "将从事科技成果转化活动人员的科技成果转化工作实绩，作为其职称评定、岗位履职考核的重要依据"⟩
theorem rule_063ba18f75c9_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_063ba18f75c9_21 s allSeen xs = positive check_063ba18f75c9_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_063ba18f75c9_21 x) ∧
    (review check_063ba18f75c9_21 s allSeen xs = negative check_063ba18f75c9_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_063ba18f75c9_21 xs = .no) :=
  ⟨positive_iff check_063ba18f75c9_21 s allSeen xs, negative_iff check_063ba18f75c9_21 s allSeen xs⟩
example : tests check_063ba18f75c9_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第七条（节选）　县级以上人民政府体育等行政主管部门及有关组织，应当根据国家确定的全民健身活动宣传周的主题，组织开展有益身心健康、丰富多彩的各种全民健身活动。
义务履行逐份记录核对
-/
def check_f94b97ff836f_7 : Rule :=
  ⟨"县级以上人民政府体育等行政主管部门及有关组织", .duty, "根据国家确定的全民健身活动宣传周的主题，组织开展有益身心健康、丰富多彩的各种全民健身活动"⟩
theorem rule_f94b97ff836f_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_f94b97ff836f_7 s allSeen xs = positive check_f94b97ff836f_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f94b97ff836f_7 x) ∧
    (review check_f94b97ff836f_7 s allSeen xs = negative check_f94b97ff836f_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f94b97ff836f_7 xs = .no) :=
  ⟨positive_iff check_f94b97ff836f_7 s allSeen xs, negative_iff check_f94b97ff836f_7 s allSeen xs⟩
example : tests check_f94b97ff836f_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第十六条（节选）　个体清真食品经营者，必须是具有清真饮食习惯的公民。
义务履行逐份记录核对
-/
def check_68a1d5296313_16 : Rule :=
  ⟨"个体清真食品经营者", .duty, "是具有清真饮食习惯的公民"⟩
theorem rule_68a1d5296313_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_68a1d5296313_16 s allSeen xs = positive check_68a1d5296313_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_68a1d5296313_16 x) ∧
    (review check_68a1d5296313_16 s allSeen xs = negative check_68a1d5296313_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_68a1d5296313_16 xs = .no) :=
  ⟨positive_iff check_68a1d5296313_16 s allSeen xs, negative_iff check_68a1d5296313_16 s allSeen xs⟩
example : tests check_68a1d5296313_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第二十五条（节选）　城市人民政府民族事务主管部门，应当会同有关部门对本条例第十三条所列企业和以少数民族名称冠称的第三产业加强监督检查，促进其健康发展。
义务履行逐份记录核对
-/
def check_68a1d5296313_25 : Rule :=
  ⟨"城市人民政府民族事务主管部门", .duty, "会同有关部门对本条例第十三条所列企业和以少数民族名称冠称的第三产业加强监督检查，促进其健康发展"⟩
theorem rule_68a1d5296313_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_68a1d5296313_25 s allSeen xs = positive check_68a1d5296313_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_68a1d5296313_25 x) ∧
    (review check_68a1d5296313_25 s allSeen xs = negative check_68a1d5296313_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_68a1d5296313_25 xs = .no) :=
  ⟨positive_iff check_68a1d5296313_25 s allSeen xs, negative_iff check_68a1d5296313_25 s allSeen xs⟩
example : tests check_68a1d5296313_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第四条（节选）　代表应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职。
义务履行逐份记录核对
-/
def check_45c62a798ac7_4 : Rule :=
  ⟨"代表", .duty, "以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职"⟩
theorem rule_45c62a798ac7_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_45c62a798ac7_4 s allSeen xs = positive check_45c62a798ac7_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_45c62a798ac7_4 x) ∧
    (review check_45c62a798ac7_4 s allSeen xs = negative check_45c62a798ac7_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_45c62a798ac7_4 xs = .no) :=
  ⟨positive_iff check_45c62a798ac7_4 s allSeen xs, negative_iff check_45c62a798ac7_4 s allSeen xs⟩
example : tests check_45c62a798ac7_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第八条（节选）　各级人民政府及其农业技术推广行政部门，应当有计划地选派农业技术人员到有关学校进修、外出学习考察和开展技术交流，不断提高农业技术人员的业务素质。
义务履行逐份记录核对
-/
def check_793b1d32662b_8 : Rule :=
  ⟨"各级人民政府及其农业技术推广行政部门", .duty, "有计划地选派农业技术人员到有关学校进修、外出学习考察和开展技术交流，不断提高农业技术人员的业务素质"⟩
theorem rule_793b1d32662b_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_793b1d32662b_8 s allSeen xs = positive check_793b1d32662b_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_793b1d32662b_8 x) ∧
    (review check_793b1d32662b_8 s allSeen xs = negative check_793b1d32662b_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_793b1d32662b_8 xs = .no) :=
  ⟨positive_iff check_793b1d32662b_8 s allSeen xs, negative_iff check_793b1d32662b_8 s allSeen xs⟩
example : tests check_793b1d32662b_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第十八条（节选）　人民政府、监察委员会、人民法院或者人民检察院应当在决议规定的期限内，将执行决议的情况向常务委员会报告。
义务履行逐份记录核对
-/
def check_3bc990566fe4_18 : Rule :=
  ⟨"人民政府、监察委员会、人民法院或者人民检察院", .duty, "在决议规定的期限内，将执行决议的情况向常务委员会报告"⟩
theorem rule_3bc990566fe4_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_3bc990566fe4_18 s allSeen xs = positive check_3bc990566fe4_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3bc990566fe4_18 x) ∧
    (review check_3bc990566fe4_18 s allSeen xs = negative check_3bc990566fe4_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3bc990566fe4_18 xs = .no) :=
  ⟨positive_iff check_3bc990566fe4_18 s allSeen xs, negative_iff check_3bc990566fe4_18 s allSeen xs⟩
example : tests check_3bc990566fe4_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第十条（节选）　街道办事处或者镇人民政府应当成立选举指导小组，具体指导居民委员会的换届选举工作，并将选举结果报上一级人民政府民政主管部门备案。
义务履行逐份记录核对
-/
def check_ec663dc1983d_10 : Rule :=
  ⟨"街道办事处或者镇人民政府", .duty, "成立选举指导小组，具体指导居民委员会的换届选举工作，并将选举结果报上一级人民政府民政主管部门备案"⟩
theorem rule_ec663dc1983d_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_ec663dc1983d_10 s allSeen xs = positive check_ec663dc1983d_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ec663dc1983d_10 x) ∧
    (review check_ec663dc1983d_10 s allSeen xs = negative check_ec663dc1983d_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ec663dc1983d_10 xs = .no) :=
  ⟨positive_iff check_ec663dc1983d_10 s allSeen xs, negative_iff check_ec663dc1983d_10 s allSeen xs⟩
example : tests check_ec663dc1983d_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第十二条（节选）　各级财政、税务等行政部门应当对民族贸易和民族特需用品定点生产企业制定具体扶持措施。
义务履行逐份记录核对
-/
def check_f6470282491c_12 : Rule :=
  ⟨"各级财政、税务等行政部门", .duty, "对民族贸易和民族特需用品定点生产企业制定具体扶持措施"⟩
theorem rule_f6470282491c_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_f6470282491c_12 s allSeen xs = positive check_f6470282491c_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f6470282491c_12 x) ∧
    (review check_f6470282491c_12 s allSeen xs = negative check_f6470282491c_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f6470282491c_12 xs = .no) :=
  ⟨positive_iff check_f6470282491c_12 s allSeen xs, negative_iff check_f6470282491c_12 s allSeen xs⟩
example : tests check_f6470282491c_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第四十四条（节选）　上级国家机关应当有计划地选派民族自治地方的少数民族干部到上级机关、发达地区挂职锻炼；
义务履行逐份记录核对
-/
def check_f6470282491c_44 : Rule :=
  ⟨"上级国家机关", .duty, "有计划地选派民族自治地方的少数民族干部到上级机关、发达地区挂职锻炼"⟩
theorem rule_f6470282491c_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_f6470282491c_44 s allSeen xs = positive check_f6470282491c_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f6470282491c_44 x) ∧
    (review check_f6470282491c_44 s allSeen xs = negative check_f6470282491c_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f6470282491c_44 xs = .no) :=
  ⟨positive_iff check_f6470282491c_44 s allSeen xs, negative_iff check_f6470282491c_44 s allSeen xs⟩
example : tests check_f6470282491c_44 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第二十九条（节选）　新建、改建、扩建取水建设项目的单位和个人应当按照批准权限向县级以上人民政府水行政主管部门申请办理取水许可手续。
义务履行逐份记录核对
-/
def check_69744c08ff10_29 : Rule :=
  ⟨"新建、改建、扩建取水建设项目的单位和个人", .duty, "按照批准权限向县级以上人民政府水行政主管部门申请办理取水许可手续"⟩
theorem rule_69744c08ff10_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_69744c08ff10_29 s allSeen xs = positive check_69744c08ff10_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_69744c08ff10_29 x) ∧
    (review check_69744c08ff10_29 s allSeen xs = negative check_69744c08ff10_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_69744c08ff10_29 xs = .no) :=
  ⟨positive_iff check_69744c08ff10_29 s allSeen xs, negative_iff check_69744c08ff10_29 s allSeen xs⟩
example : tests check_69744c08ff10_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第五条（节选）　国家工作人员应当带头树立良好家风，履行家庭教育责任。
义务履行逐份记录核对
-/
def check_d0a85bb772f3_5 : Rule :=
  ⟨"国家工作人员", .duty, "带头树立良好家风，履行家庭教育责任"⟩
theorem rule_d0a85bb772f3_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_d0a85bb772f3_5 s allSeen xs = positive check_d0a85bb772f3_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d0a85bb772f3_5 x) ∧
    (review check_d0a85bb772f3_5 s allSeen xs = negative check_d0a85bb772f3_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d0a85bb772f3_5 xs = .no) :=
  ⟨positive_iff check_d0a85bb772f3_5 s allSeen xs, negative_iff check_d0a85bb772f3_5 s allSeen xs⟩
example : tests check_d0a85bb772f3_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第二十八条（节选）　婴幼儿照护服务机构、早期教育服务机构应当为未成年人的父母或者其他监护人提供科学养育指导等家庭教育指导服务。
义务履行逐份记录核对
-/
def check_d0a85bb772f3_28 : Rule :=
  ⟨"婴幼儿照护服务机构、早期教育服务机构", .duty, "为未成年人的父母或者其他监护人提供科学养育指导等家庭教育指导服务"⟩
theorem rule_d0a85bb772f3_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_d0a85bb772f3_28 s allSeen xs = positive check_d0a85bb772f3_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d0a85bb772f3_28 x) ∧
    (review check_d0a85bb772f3_28 s allSeen xs = negative check_d0a85bb772f3_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d0a85bb772f3_28 xs = .no) :=
  ⟨positive_iff check_d0a85bb772f3_28 s allSeen xs, negative_iff check_d0a85bb772f3_28 s allSeen xs⟩
example : tests check_d0a85bb772f3_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第二十三条（节选）　各级人民政府应当按照国家标准优先为民族地区的学校配置基础设施和教学设备，配齐学科教师；
义务履行逐份记录核对
-/
def check_e0f5dbee46f3_23 : Rule :=
  ⟨"各级人民政府", .duty, "按照国家标准优先为民族地区的学校配置基础设施和教学设备，配齐学科教师"⟩
theorem rule_e0f5dbee46f3_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_e0f5dbee46f3_23 s allSeen xs = positive check_e0f5dbee46f3_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e0f5dbee46f3_23 x) ∧
    (review check_e0f5dbee46f3_23 s allSeen xs = negative check_e0f5dbee46f3_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e0f5dbee46f3_23 xs = .no) :=
  ⟨positive_iff check_e0f5dbee46f3_23 s allSeen xs, negative_iff check_e0f5dbee46f3_23 s allSeen xs⟩
example : tests check_e0f5dbee46f3_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第十条（节选）　各级人民政府应当培养和配备通晓国家通用语言文字和少数民族语言文字的国家工作人员和各类专业人才；
义务履行逐份记录核对
-/
def check_8eb53944d164_10 : Rule :=
  ⟨"各级人民政府", .duty, "培养和配备通晓国家通用语言文字和少数民族语言文字的国家工作人员和各类专业人才"⟩
theorem rule_8eb53944d164_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_8eb53944d164_10 s allSeen xs = positive check_8eb53944d164_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8eb53944d164_10 x) ∧
    (review check_8eb53944d164_10 s allSeen xs = negative check_8eb53944d164_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8eb53944d164_10 xs = .no) :=
  ⟨positive_iff check_8eb53944d164_10 s allSeen xs, negative_iff check_8eb53944d164_10 s allSeen xs⟩
example : tests check_8eb53944d164_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第七条（节选）　各级工会应当对劳务派遣单位和用工单位遵守劳动法律、法规，保障劳务派遣人员合法权益的情况进行监督。
义务履行逐份记录核对
-/
def check_b1b055269ebd_7 : Rule :=
  ⟨"各级工会", .duty, "对劳务派遣单位和用工单位遵守劳动法律、法规，保障劳务派遣人员合法权益的情况进行监督"⟩
theorem rule_b1b055269ebd_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_b1b055269ebd_7 s allSeen xs = positive check_b1b055269ebd_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b1b055269ebd_7 x) ∧
    (review check_b1b055269ebd_7 s allSeen xs = negative check_b1b055269ebd_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b1b055269ebd_7 xs = .no) :=
  ⟨positive_iff check_b1b055269ebd_7 s allSeen xs, negative_iff check_b1b055269ebd_7 s allSeen xs⟩
example : tests check_b1b055269ebd_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第三十五条（节选）　省总工会可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_b1b055269ebd_35 : Rule :=
  ⟨"省总工会", .permission, "根据本条例制定实施细则"⟩
theorem rule_b1b055269ebd_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_b1b055269ebd_35 s allSeen xs = positive check_b1b055269ebd_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b1b055269ebd_35 x) ∧
    (review check_b1b055269ebd_35 s allSeen xs = negative check_b1b055269ebd_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b1b055269ebd_35 xs = .no) :=
  ⟨positive_iff check_b1b055269ebd_35 s allSeen xs, negative_iff check_b1b055269ebd_35 s allSeen xs⟩
example : tests check_b1b055269ebd_35 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第二十七条（节选）　工程总承包单位将工程分包给其他承包单位，应与其签订分包合同。
义务履行逐份记录核对
-/
def check_5ef6de54a6c4_27 : Rule :=
  ⟨"工程总承包单位将工程分包给其他承包单位", .duty, "与其签订分包合同"⟩
theorem rule_5ef6de54a6c4_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_5ef6de54a6c4_27 s allSeen xs = positive check_5ef6de54a6c4_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5ef6de54a6c4_27 x) ∧
    (review check_5ef6de54a6c4_27 s allSeen xs = negative check_5ef6de54a6c4_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5ef6de54a6c4_27 xs = .no) :=
  ⟨positive_iff check_5ef6de54a6c4_27 s allSeen xs, negative_iff check_5ef6de54a6c4_27 s allSeen xs⟩
example : tests check_5ef6de54a6c4_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第二十六条（节选）　施工、监理单位应当按照审查合格的施工图进行施工、监理，确保建设工程达到抗震设防要求。
义务履行逐份记录核对
-/
def check_6f45621a6835_26 : Rule :=
  ⟨"施工、监理单位", .duty, "按照审查合格的施工图进行施工、监理，确保建设工程达到抗震设防要求"⟩
theorem rule_6f45621a6835_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_6f45621a6835_26 s allSeen xs = positive check_6f45621a6835_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6f45621a6835_26 x) ∧
    (review check_6f45621a6835_26 s allSeen xs = negative check_6f45621a6835_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6f45621a6835_26 xs = .no) :=
  ⟨positive_iff check_6f45621a6835_26 s allSeen xs, negative_iff check_6f45621a6835_26 s allSeen xs⟩
example : tests check_6f45621a6835_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第二十三条（节选）　县级以上人民政府防汛抗旱指挥机构应当通过新闻媒体向社会发布本行政区域内的旱灾及抗旱救灾工作情况等信息；
义务履行逐份记录核对
-/
def check_a6530fa5b52f_23 : Rule :=
  ⟨"县级以上人民政府防汛抗旱指挥机构", .duty, "通过新闻媒体向社会发布本行政区域内的旱灾及抗旱救灾工作情况等信息"⟩
theorem rule_a6530fa5b52f_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_a6530fa5b52f_23 s allSeen xs = positive check_a6530fa5b52f_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a6530fa5b52f_23 x) ∧
    (review check_a6530fa5b52f_23 s allSeen xs = negative check_a6530fa5b52f_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a6530fa5b52f_23 xs = .no) :=
  ⟨positive_iff check_a6530fa5b52f_23 s allSeen xs, negative_iff check_a6530fa5b52f_23 s allSeen xs⟩
example : tests check_a6530fa5b52f_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第二十三条（节选）　现有高污染、高耗水、高耗能企业应当全部迁出抚仙湖流域。
义务履行逐份记录核对
-/
def check_825220ef7a38_23 : Rule :=
  ⟨"现有高污染、高耗水、高耗能企业", .duty, "全部迁出抚仙湖流域"⟩
theorem rule_825220ef7a38_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_825220ef7a38_23 s allSeen xs = positive check_825220ef7a38_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_825220ef7a38_23 x) ∧
    (review check_825220ef7a38_23 s allSeen xs = negative check_825220ef7a38_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_825220ef7a38_23 xs = .no) :=
  ⟨positive_iff check_825220ef7a38_23 s allSeen xs, negative_iff check_825220ef7a38_23 s allSeen xs⟩
example : tests check_825220ef7a38_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第八条（节选）　预拌混凝土、预拌砂浆和水泥制品（构件）生产企业应当全部使用散装水泥。
义务履行逐份记录核对
-/
def check_8d5c6e2b6953_8 : Rule :=
  ⟨"预拌混凝土、预拌砂浆和水泥制品（构件）生产企业", .duty, "全部使用散装水泥"⟩
theorem rule_8d5c6e2b6953_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_8d5c6e2b6953_8 s allSeen xs = positive check_8d5c6e2b6953_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8d5c6e2b6953_8 x) ∧
    (review check_8d5c6e2b6953_8 s allSeen xs = negative check_8d5c6e2b6953_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8d5c6e2b6953_8 xs = .no) :=
  ⟨positive_iff check_8d5c6e2b6953_8 s allSeen xs, negative_iff check_8d5c6e2b6953_8 s allSeen xs⟩
example : tests check_8d5c6e2b6953_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第五十六条（节选）　县级以上人民政府可以根据本条例制定城市管理的具体实施办法。
可选行为逐份记录核对
-/
def check_1b5e79f708cb_56 : Rule :=
  ⟨"县级以上人民政府", .permission, "根据本条例制定城市管理的具体实施办法"⟩
theorem rule_1b5e79f708cb_56 (s allSeen : Fact) (xs : List Entry) :
    (review check_1b5e79f708cb_56 s allSeen xs = positive check_1b5e79f708cb_56.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1b5e79f708cb_56 x) ∧
    (review check_1b5e79f708cb_56 s allSeen xs = negative check_1b5e79f708cb_56.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1b5e79f708cb_56 xs = .no) :=
  ⟨positive_iff check_1b5e79f708cb_56 s allSeen xs, negative_iff check_1b5e79f708cb_56 s allSeen xs⟩
example : tests check_1b5e79f708cb_56 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第二十一条（节选）　州（市）、县（市、区）机构编制管理机关应当在上级下达的事业编制总量内分配使用事业编制。
义务履行逐份记录核对
-/
def check_9e3bf129cc3b_21 : Rule :=
  ⟨"州（市）、县（市、区）机构编制管理机关", .duty, "在上级下达的事业编制总量内分配使用事业编制"⟩
theorem rule_9e3bf129cc3b_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_9e3bf129cc3b_21 s allSeen xs = positive check_9e3bf129cc3b_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9e3bf129cc3b_21 x) ∧
    (review check_9e3bf129cc3b_21 s allSeen xs = negative check_9e3bf129cc3b_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9e3bf129cc3b_21 xs = .no) :=
  ⟨positive_iff check_9e3bf129cc3b_21 s allSeen xs, negative_iff check_9e3bf129cc3b_21 s allSeen xs⟩
example : tests check_9e3bf129cc3b_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第六十五条（节选）　上级人民政府应当对负有杞麓湖保护监管职责的本级部门和下一级人民政府及其负责人进行考核评价。
义务履行逐份记录核对
-/
def check_3987c82b6028_65 : Rule :=
  ⟨"上级人民政府", .duty, "对负有杞麓湖保护监管职责的本级部门和下一级人民政府及其负责人进行考核评价"⟩
theorem rule_3987c82b6028_65 (s allSeen : Fact) (xs : List Entry) :
    (review check_3987c82b6028_65 s allSeen xs = positive check_3987c82b6028_65.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3987c82b6028_65 x) ∧
    (review check_3987c82b6028_65 s allSeen xs = negative check_3987c82b6028_65.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3987c82b6028_65 xs = .no) :=
  ⟨positive_iff check_3987c82b6028_65 s allSeen xs, negative_iff check_3987c82b6028_65 s allSeen xs⟩
example : tests check_3987c82b6028_65 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第九条（节选）　民族乡人民政府配备工作人员，应当尽量配备建立民族乡的民族和其他少数民族人员。
义务履行逐份记录核对
-/
def check_31b103bfedbe_9 : Rule :=
  ⟨"民族乡人民政府配备工作人员", .duty, "尽量配备建立民族乡的民族和其他少数民族人员"⟩
theorem rule_31b103bfedbe_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_31b103bfedbe_9 s allSeen xs = positive check_31b103bfedbe_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_31b103bfedbe_9 x) ∧
    (review check_31b103bfedbe_9 s allSeen xs = negative check_31b103bfedbe_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_31b103bfedbe_9 xs = .no) :=
  ⟨positive_iff check_31b103bfedbe_9 s allSeen xs, negative_iff check_31b103bfedbe_9 s allSeen xs⟩
example : tests check_31b103bfedbe_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第三十二条（节选）　上级人口和计划生育行政部门应当对民族乡实施计划生育手术的贫困群众给予优惠和照顾。
义务履行逐份记录核对
-/
def check_31b103bfedbe_32 : Rule :=
  ⟨"上级人口和计划生育行政部门", .duty, "对民族乡实施计划生育手术的贫困群众给予优惠和照顾"⟩
theorem rule_31b103bfedbe_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_31b103bfedbe_32 s allSeen xs = positive check_31b103bfedbe_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_31b103bfedbe_32 x) ∧
    (review check_31b103bfedbe_32 s allSeen xs = negative check_31b103bfedbe_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_31b103bfedbe_32 xs = .no) :=
  ⟨positive_iff check_31b103bfedbe_32 s allSeen xs, negative_iff check_31b103bfedbe_32 s allSeen xs⟩
example : tests check_31b103bfedbe_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第六十五条（节选）　省、市、县人民政府应当与四川省同级人民政府协同推进泸沽湖流域基础设施建设，提升泸沽湖流域对内对外基础设施互联互通水平；
义务履行逐份记录核对
-/
def check_73344a18beca_65 : Rule :=
  ⟨"省、市、县人民政府", .duty, "与四川省同级人民政府协同推进泸沽湖流域基础设施建设，提升泸沽湖流域对内对外基础设施互联互通水平"⟩
theorem rule_73344a18beca_65 (s allSeen : Fact) (xs : List Entry) :
    (review check_73344a18beca_65 s allSeen xs = positive check_73344a18beca_65.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_73344a18beca_65 x) ∧
    (review check_73344a18beca_65 s allSeen xs = negative check_73344a18beca_65.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_73344a18beca_65 xs = .no) :=
  ⟨positive_iff check_73344a18beca_65 s allSeen xs, negative_iff check_73344a18beca_65 s allSeen xs⟩
example : tests check_73344a18beca_65 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第二十条（节选）　县级以上人民政府有关行政主管部门及高等院校、科研机构、企业应当广泛开展国际合作与交流，争取外资开展清洁生产，引进国外先进清洁生产技术和设备。
义务履行逐份记录核对
-/
def check_a63e96a1814e_20 : Rule :=
  ⟨"县级以上人民政府有关行政主管部门及高等院校、科研机构、企业", .duty, "广泛开展国际合作与交流，争取外资开展清洁生产，引进国外先进清洁生产技术和设备"⟩
theorem rule_a63e96a1814e_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_a63e96a1814e_20 s allSeen xs = positive check_a63e96a1814e_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a63e96a1814e_20 x) ∧
    (review check_a63e96a1814e_20 s allSeen xs = negative check_a63e96a1814e_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a63e96a1814e_20 xs = .no) :=
  ⟨positive_iff check_a63e96a1814e_20 s allSeen xs, negative_iff check_a63e96a1814e_20 s allSeen xs⟩
example : tests check_a63e96a1814e_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第四十四条（节选）　符合政府购买服务主体资格的各级国家机关，可以通过政府购买服务等方式，支持有条件的社会组织化解矛盾纠纷，所需服务事项纳入政府购买服务指导性目录。
可选行为逐份记录核对
-/
def check_107e7062defb_44 : Rule :=
  ⟨"符合政府购买服务主体资格的各级国家机关", .permission, "通过政府购买服务等方式，支持有条件的社会组织化解矛盾纠纷，所需服务事项纳入政府购买服务指导性目录"⟩
theorem rule_107e7062defb_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_107e7062defb_44 s allSeen xs = positive check_107e7062defb_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_107e7062defb_44 x) ∧
    (review check_107e7062defb_44 s allSeen xs = negative check_107e7062defb_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_107e7062defb_44 xs = .no) :=
  ⟨positive_iff check_107e7062defb_44 s allSeen xs, negative_iff check_107e7062defb_44 s allSeen xs⟩
example : tests check_107e7062defb_44 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第十四条（节选）　缴费单位应当根据本单位职工人数、职工工资总额等，定期向社会保险经办机构如实申报社会保险费缴费数额；
义务履行逐份记录核对
-/
def check_86cf78450574_14 : Rule :=
  ⟨"缴费单位", .duty, "根据本单位职工人数、职工工资总额等，定期向社会保险经办机构如实申报社会保险费缴费数额"⟩
theorem rule_86cf78450574_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_86cf78450574_14 s allSeen xs = positive check_86cf78450574_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_86cf78450574_14 x) ∧
    (review check_86cf78450574_14 s allSeen xs = negative check_86cf78450574_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_86cf78450574_14 xs = .no) :=
  ⟨positive_iff check_86cf78450574_14 s allSeen xs, negative_iff check_86cf78450574_14 s allSeen xs⟩
example : tests check_86cf78450574_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第九条（节选）　县级以上人民政府和有关部门、乡（镇）人民政府、街道办事处应当集中组织开展社会科学普及活动。
义务履行逐份记录核对
-/
def check_60ebaf5d7016_9 : Rule :=
  ⟨"县级以上人民政府和有关部门、乡（镇）人民政府、街道办事处", .duty, "集中组织开展社会科学普及活动"⟩
theorem rule_60ebaf5d7016_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_60ebaf5d7016_9 s allSeen xs = positive check_60ebaf5d7016_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_60ebaf5d7016_9 x) ∧
    (review check_60ebaf5d7016_9 s allSeen xs = negative check_60ebaf5d7016_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_60ebaf5d7016_9 xs = .no) :=
  ⟨positive_iff check_60ebaf5d7016_9 s allSeen xs, negative_iff check_60ebaf5d7016_9 s allSeen xs⟩
example : tests check_60ebaf5d7016_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第十七条（节选）　工会、共青团、妇联等群团组织应当按照社会科学普及规划和工作计划，根据工作对象的特点开展社会科学普及活动。
义务履行逐份记录核对
-/
def check_60ebaf5d7016_17 : Rule :=
  ⟨"工会、共青团、妇联等群团组织", .duty, "按照社会科学普及规划和工作计划，根据工作对象的特点开展社会科学普及活动"⟩
theorem rule_60ebaf5d7016_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_60ebaf5d7016_17 s allSeen xs = positive check_60ebaf5d7016_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_60ebaf5d7016_17 x) ∧
    (review check_60ebaf5d7016_17 s allSeen xs = negative check_60ebaf5d7016_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_60ebaf5d7016_17 xs = .no) :=
  ⟨positive_iff check_60ebaf5d7016_17 s allSeen xs, negative_iff check_60ebaf5d7016_17 s allSeen xs⟩
example : tests check_60ebaf5d7016_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第三十二条（节选）　受理单位应当依法办理。
义务履行逐份记录核对
-/
def check_70e25de10976_32 : Rule :=
  ⟨"受理单位", .duty, "依法办理"⟩
theorem rule_70e25de10976_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_70e25de10976_32 s allSeen xs = positive check_70e25de10976_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_70e25de10976_32 x) ∧
    (review check_70e25de10976_32 s allSeen xs = negative check_70e25de10976_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_70e25de10976_32 xs = .no) :=
  ⟨positive_iff check_70e25de10976_32 s allSeen xs, negative_iff check_70e25de10976_32 s allSeen xs⟩
example : tests check_70e25de10976_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第四十九条（节选）　人力资源社会保障等部门、单位应当对有劳动能力且有就业愿望的感染者和病人协助提供就业岗位、职业培训与就业服务。
义务履行逐份记录核对
-/
def check_e18947a3f914_49 : Rule :=
  ⟨"人力资源社会保障等部门、单位", .duty, "对有劳动能力且有就业愿望的感染者和病人协助提供就业岗位、职业培训与就业服务"⟩
theorem rule_e18947a3f914_49 (s allSeen : Fact) (xs : List Entry) :
    (review check_e18947a3f914_49 s allSeen xs = positive check_e18947a3f914_49.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e18947a3f914_49 x) ∧
    (review check_e18947a3f914_49 s allSeen xs = negative check_e18947a3f914_49.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e18947a3f914_49 xs = .no) :=
  ⟨positive_iff check_e18947a3f914_49 s allSeen xs, negative_iff check_e18947a3f914_49 s allSeen xs⟩
example : tests check_e18947a3f914_49 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第十一条（节选）　水行政主管部门应当对取水和用水总量达到或者超过控制指标的地区，暂停审批建设项目新增取水；
义务履行逐份记录核对
-/
def check_61bb90e5f8bb_11 : Rule :=
  ⟨"水行政主管部门", .duty, "对取水和用水总量达到或者超过控制指标的地区，暂停审批建设项目新增取水"⟩
theorem rule_61bb90e5f8bb_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_61bb90e5f8bb_11 s allSeen xs = positive check_61bb90e5f8bb_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_61bb90e5f8bb_11 x) ∧
    (review check_61bb90e5f8bb_11 s allSeen xs = negative check_61bb90e5f8bb_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_61bb90e5f8bb_11 xs = .no) :=
  ⟨positive_iff check_61bb90e5f8bb_11 s allSeen xs, negative_iff check_61bb90e5f8bb_11 s allSeen xs⟩
example : tests check_61bb90e5f8bb_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第三十七条（节选）　机动车维修经营者应当按照备案的维修类别悬挂统一的维修标志牌、质量信誉等级标志牌。
义务履行逐份记录核对
-/
def check_6110da471c08_37 : Rule :=
  ⟨"机动车维修经营者", .duty, "按照备案的维修类别悬挂统一的维修标志牌、质量信誉等级标志牌"⟩
theorem rule_6110da471c08_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_6110da471c08_37 s allSeen xs = positive check_6110da471c08_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6110da471c08_37 x) ∧
    (review check_6110da471c08_37 s allSeen xs = negative check_6110da471c08_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6110da471c08_37 xs = .no) :=
  ⟨positive_iff check_6110da471c08_37 s allSeen xs, negative_iff check_6110da471c08_37 s allSeen xs⟩
example : tests check_6110da471c08_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第十四条（节选）　铁路运输企业应当派员对施工现场实行安全监督。
义务履行逐份记录核对
-/
def check_89d26a5e34bd_14 : Rule :=
  ⟨"铁路运输企业", .duty, "派员对施工现场实行安全监督"⟩
theorem rule_89d26a5e34bd_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_89d26a5e34bd_14 s allSeen xs = positive check_89d26a5e34bd_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_89d26a5e34bd_14 x) ∧
    (review check_89d26a5e34bd_14 s allSeen xs = negative check_89d26a5e34bd_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_89d26a5e34bd_14 xs = .no) :=
  ⟨positive_iff check_89d26a5e34bd_14 s allSeen xs, negative_iff check_89d26a5e34bd_14 s allSeen xs⟩
example : tests check_89d26a5e34bd_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文节选
第十四条（节选）　黄龙玉矿山企业、加工企业、个体加工户和玉雕培训机构应当珍惜黄龙玉资源，提高黄龙玉产品的设计、加工水平和资源利用率。
义务履行逐份记录核对
-/
def check_abaa2ad4b8a0_14 : Rule :=
  ⟨"黄龙玉矿山企业、加工企业、个体加工户和玉雕培训机构", .duty, "珍惜黄龙玉资源，提高黄龙玉产品的设计、加工水平和资源利用率"⟩
theorem rule_abaa2ad4b8a0_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_abaa2ad4b8a0_14 s allSeen xs = positive check_abaa2ad4b8a0_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_abaa2ad4b8a0_14 x) ∧
    (review check_abaa2ad4b8a0_14 s allSeen xs = negative check_abaa2ad4b8a0_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_abaa2ad4b8a0_14 xs = .no) :=
  ⟨positive_iff check_abaa2ad4b8a0_14 s allSeen xs, negative_iff check_abaa2ad4b8a0_14 s allSeen xs⟩
example : tests check_abaa2ad4b8a0_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
