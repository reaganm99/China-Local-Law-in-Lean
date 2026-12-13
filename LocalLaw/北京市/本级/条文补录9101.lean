import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第十二条（节选）　通州区人民政府应当加强与城市副中心管理委员会协同联动、机制衔接。
义务履行逐份记录核对
-/
def check_a6bfe7439702_12 : Rule :=
  ⟨"通州区人民政府", .duty, "加强与城市副中心管理委员会协同联动、机制衔接"⟩
theorem rule_a6bfe7439702_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_a6bfe7439702_12 s allSeen xs = positive check_a6bfe7439702_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a6bfe7439702_12 x) ∧
    (review check_a6bfe7439702_12 s allSeen xs = negative check_a6bfe7439702_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a6bfe7439702_12 xs = .no) :=
  ⟨positive_iff check_a6bfe7439702_12 s allSeen xs, negative_iff check_a6bfe7439702_12 s allSeen xs⟩
example : tests check_a6bfe7439702_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市专业技术人员继续教育规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77
原文节选
第九条（节选）　企业、事业单位应当把人才的培养与使用结合起来，建立专业技术人员接受继续教育登记、考核制度，将学习情况和考核结果作为专业技术人员任职与晋职的重要条件。
义务履行逐份记录核对
-/
def check_fb856ee4d24c_9 : Rule :=
  ⟨"企业、事业单位", .duty, "把人才的培养与使用结合起来，建立专业技术人员接受继续教育登记、考核制度，将学习情况和考核结果作为专业技术人员任职与晋职的重要条件"⟩
theorem rule_fb856ee4d24c_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_fb856ee4d24c_9 s allSeen xs = positive check_fb856ee4d24c_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fb856ee4d24c_9 x) ∧
    (review check_fb856ee4d24c_9 s allSeen xs = negative check_fb856ee4d24c_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fb856ee4d24c_9 xs = .no) :=
  ⟨positive_iff check_fb856ee4d24c_9 s allSeen xs, negative_iff check_fb856ee4d24c_9 s allSeen xs⟩
example : tests check_fb856ee4d24c_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市专业技术人员继续教育规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77
原文节选
第十一条（节选）　本市继续教育的学术团体，应当在继续教育的组织、宣传和服务等方面发挥积极作用。
义务履行逐份记录核对
-/
def check_fb856ee4d24c_11 : Rule :=
  ⟨"本市继续教育的学术团体", .duty, "在继续教育的组织、宣传和服务等方面发挥积极作用"⟩
theorem rule_fb856ee4d24c_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_fb856ee4d24c_11 s allSeen xs = positive check_fb856ee4d24c_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fb856ee4d24c_11 x) ∧
    (review check_fb856ee4d24c_11 s allSeen xs = negative check_fb856ee4d24c_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fb856ee4d24c_11 xs = .no) :=
  ⟨positive_iff check_fb856ee4d24c_11 s allSeen xs, negative_iff check_fb856ee4d24c_11 s allSeen xs⟩
example : tests check_fb856ee4d24c_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第六十一条（节选）　市、区人民政府和有关部门应当依据本条例规定，制定具体政策措施。
义务履行逐份记录核对
-/
def check_9233738b5baf_61 : Rule :=
  ⟨"市、区人民政府和有关部门", .duty, "依据本条例规定，制定具体政策措施"⟩
theorem rule_9233738b5baf_61 (s allSeen : Fact) (xs : List Entry) :
    (review check_9233738b5baf_61 s allSeen xs = positive check_9233738b5baf_61.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9233738b5baf_61 x) ∧
    (review check_9233738b5baf_61 s allSeen xs = negative check_9233738b5baf_61.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9233738b5baf_61 xs = .no) :=
  ⟨positive_iff check_9233738b5baf_61 s allSeen xs, negative_iff check_9233738b5baf_61 s allSeen xs⟩
example : tests check_9233738b5baf_61 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第三十条（节选）　工会或者职工协商代表可以与企业事业单位、社会团体、其他组织就本条例规定的相关奖励、假期以及其他福利待遇的具体落实方式进行协商。
可选行为逐份记录核对
-/
def check_5640cfd8d364_30 : Rule :=
  ⟨"工会或者职工协商代表", .permission, "与企业事业单位、社会团体、其他组织就本条例规定的相关奖励、假期以及其他福利待遇的具体落实方式进行协商"⟩
theorem rule_5640cfd8d364_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_5640cfd8d364_30 s allSeen xs = positive check_5640cfd8d364_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5640cfd8d364_30 x) ∧
    (review check_5640cfd8d364_30 s allSeen xs = negative check_5640cfd8d364_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5640cfd8d364_30 xs = .no) :=
  ⟨positive_iff check_5640cfd8d364_30 s allSeen xs, negative_iff check_5640cfd8d364_30 s allSeen xs⟩
example : tests check_5640cfd8d364_30 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第六条（节选）　有关机关、组织应当坚持代表建议、批评和意见办理工作与依法履行职责有机结合，认真采纳代表的建议和意见。
义务履行逐份记录核对
-/
def check_c744bcdb48a6_6 : Rule :=
  ⟨"有关机关、组织", .duty, "坚持代表建议、批评和意见办理工作与依法履行职责有机结合，认真采纳代表的建议和意见"⟩
theorem rule_c744bcdb48a6_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_c744bcdb48a6_6 s allSeen xs = positive check_c744bcdb48a6_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c744bcdb48a6_6 x) ∧
    (review check_c744bcdb48a6_6 s allSeen xs = negative check_c744bcdb48a6_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c744bcdb48a6_6 xs = .no) :=
  ⟨positive_iff check_c744bcdb48a6_6 s allSeen xs, negative_iff check_c744bcdb48a6_6 s allSeen xs⟩
example : tests check_c744bcdb48a6_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第五条（节选）　市人民代表大会专门委员会组成人员必须是市人大代表。
义务履行逐份记录核对
-/
def check_95b0e28bf0f0_5 : Rule :=
  ⟨"市人民代表大会专门委员会组成人员", .duty, "是市人大代表"⟩
theorem rule_95b0e28bf0f0_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_95b0e28bf0f0_5 s allSeen xs = positive check_95b0e28bf0f0_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_95b0e28bf0f0_5 x) ∧
    (review check_95b0e28bf0f0_5 s allSeen xs = negative check_95b0e28bf0f0_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_95b0e28bf0f0_5 xs = .no) :=
  ⟨positive_iff check_95b0e28bf0f0_5 s allSeen xs, negative_iff check_95b0e28bf0f0_5 s allSeen xs⟩
example : tests check_95b0e28bf0f0_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第三十一条（节选）　市人民政府、市监察委员会、市高级人民法院、市人民检察院应当在决议规定的期限内，将执行决议的情况向常务委员会报告。
义务履行逐份记录核对
-/
def check_69b9fa6a7fff_31 : Rule :=
  ⟨"市人民政府、市监察委员会、市高级人民法院、市人民检察院", .duty, "在决议规定的期限内，将执行决议的情况向常务委员会报告"⟩
theorem rule_69b9fa6a7fff_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_69b9fa6a7fff_31 s allSeen xs = positive check_69b9fa6a7fff_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_69b9fa6a7fff_31 x) ∧
    (review check_69b9fa6a7fff_31 s allSeen xs = negative check_69b9fa6a7fff_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_69b9fa6a7fff_31 xs = .no) :=
  ⟨positive_iff check_69b9fa6a7fff_31 s allSeen xs, negative_iff check_69b9fa6a7fff_31 s allSeen xs⟩
example : tests check_69b9fa6a7fff_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第四十八条（节选）　常务委员会组成人员应当按表决器。
义务履行逐份记录核对
-/
def check_69b9fa6a7fff_48 : Rule :=
  ⟨"常务委员会组成人员", .duty, "按表决器"⟩
theorem rule_69b9fa6a7fff_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_69b9fa6a7fff_48 s allSeen xs = positive check_69b9fa6a7fff_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_69b9fa6a7fff_48 x) ∧
    (review check_69b9fa6a7fff_48 s allSeen xs = negative check_69b9fa6a7fff_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_69b9fa6a7fff_48 xs = .no) :=
  ⟨positive_iff check_69b9fa6a7fff_48 s allSeen xs, negative_iff check_69b9fa6a7fff_48 s allSeen xs⟩
example : tests check_69b9fa6a7fff_48 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第九十三条（节选）　政府及有关部门可以依据本条例制定有关实施办法或者实施细则。
可选行为逐份记录核对
-/
def check_00d0640f5c72_93 : Rule :=
  ⟨"政府及有关部门", .permission, "依据本条例制定有关实施办法或者实施细则"⟩
theorem rule_00d0640f5c72_93 (s allSeen : Fact) (xs : List Entry) :
    (review check_00d0640f5c72_93 s allSeen xs = positive check_00d0640f5c72_93.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_00d0640f5c72_93 x) ∧
    (review check_00d0640f5c72_93 s allSeen xs = negative check_00d0640f5c72_93.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_00d0640f5c72_93 xs = .no) :=
  ⟨positive_iff check_00d0640f5c72_93 s allSeen xs, negative_iff check_00d0640f5c72_93 s allSeen xs⟩
example : tests check_00d0640f5c72_93 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第二十九条（节选）　住房租赁企业应当具备与经营规模相适应的自有资金、专业人员和管理能力；
义务履行逐份记录核对
-/
def check_22d355d9b812_29 : Rule :=
  ⟨"住房租赁企业", .duty, "具备与经营规模相适应的自有资金、专业人员和管理能力"⟩
theorem rule_22d355d9b812_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_22d355d9b812_29 s allSeen xs = positive check_22d355d9b812_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_22d355d9b812_29 x) ∧
    (review check_22d355d9b812_29 s allSeen xs = negative check_22d355d9b812_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_22d355d9b812_29 xs = .no) :=
  ⟨positive_iff check_22d355d9b812_29 s allSeen xs, negative_iff check_22d355d9b812_29 s allSeen xs⟩
example : tests check_22d355d9b812_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第十四条（节选）　乡、民族乡、镇人民政府应当规划和建设适合农村特点的公共体育设施，为农村开展体育活动创造条件。
义务履行逐份记录核对
-/
def check_4ef847ad2add_14 : Rule :=
  ⟨"乡、民族乡、镇人民政府", .duty, "规划和建设适合农村特点的公共体育设施，为农村开展体育活动创造条件"⟩
theorem rule_4ef847ad2add_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_4ef847ad2add_14 s allSeen xs = positive check_4ef847ad2add_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4ef847ad2add_14 x) ∧
    (review check_4ef847ad2add_14 s allSeen xs = negative check_4ef847ad2add_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4ef847ad2add_14 xs = .no) :=
  ⟨positive_iff check_4ef847ad2add_14 s allSeen xs, negative_iff check_4ef847ad2add_14 s allSeen xs⟩
example : tests check_4ef847ad2add_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第九条（节选）　中小企业协会和其他中小企业行业组织不得以政府名义或者以政府委托事项等为由擅自设立收费项目、提高收费标准。
禁止行为逐份记录核对
-/
def check_6c2c6488da41_9 : Rule :=
  ⟨"中小企业协会和其他中小企业行业组织", .ban, "以政府名义或者以政府委托事项等为由擅自设立收费项目、提高收费标准"⟩
theorem rule_6c2c6488da41_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_6c2c6488da41_9 s allSeen xs = positive check_6c2c6488da41_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6c2c6488da41_9 x) ∧
    (review check_6c2c6488da41_9 s allSeen xs = negative check_6c2c6488da41_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6c2c6488da41_9 xs = .no) :=
  ⟨positive_iff check_6c2c6488da41_9 s allSeen xs, negative_iff check_6c2c6488da41_9 s allSeen xs⟩
example : tests check_6c2c6488da41_9 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第五十三条（节选）　市和区、县人民政府信访工作机构和政府工作部门应当针对信访人在一定时期内反映的热点、难点问题开展调查研究工作，向本级人民政府及其工作部门或者通过本级向上级人民政府及其工作部门提出完善政策或者改进工作的建议。
义务履行逐份记录核对
-/
def check_dc11849470fc_53 : Rule :=
  ⟨"市和区、县人民政府信访工作机构和政府工作部门", .duty, "针对信访人在一定时期内反映的热点、难点问题开展调查研究工作，向本级人民政府及其工作部门或者通过本级向上级人民政府及其工作部门提出完善政策或者改进工作的建议"⟩
theorem rule_dc11849470fc_53 (s allSeen : Fact) (xs : List Entry) :
    (review check_dc11849470fc_53 s allSeen xs = positive check_dc11849470fc_53.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dc11849470fc_53 x) ∧
    (review check_dc11849470fc_53 s allSeen xs = negative check_dc11849470fc_53.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dc11849470fc_53 xs = .no) :=
  ⟨positive_iff check_dc11849470fc_53 s allSeen xs, negative_iff check_dc11849470fc_53 s allSeen xs⟩
example : tests check_dc11849470fc_53 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第三条（节选）　公民应当坚持健康的生活方式，积极参加全民健身活动。
义务履行逐份记录核对
-/
def check_a0ef8dd9b933_3 : Rule :=
  ⟨"公民", .duty, "坚持健康的生活方式，积极参加全民健身活动"⟩
theorem rule_a0ef8dd9b933_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_a0ef8dd9b933_3 s allSeen xs = positive check_a0ef8dd9b933_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a0ef8dd9b933_3 x) ∧
    (review check_a0ef8dd9b933_3 s allSeen xs = negative check_a0ef8dd9b933_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a0ef8dd9b933_3 xs = .no) :=
  ⟨positive_iff check_a0ef8dd9b933_3 s allSeen xs, negative_iff check_a0ef8dd9b933_3 s allSeen xs⟩
example : tests check_a0ef8dd9b933_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第二十三条（节选）　工会应当依据章程组建员工的健身社会组织或者健身团队，并对健身社会组织、健身团队开展的健身活动，依照有关规定予以资助。
义务履行逐份记录核对
-/
def check_a0ef8dd9b933_23 : Rule :=
  ⟨"工会", .duty, "依据章程组建员工的健身社会组织或者健身团队，并对健身社会组织、健身团队开展的健身活动，依照有关规定予以资助"⟩
theorem rule_a0ef8dd9b933_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_a0ef8dd9b933_23 s allSeen xs = positive check_a0ef8dd9b933_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a0ef8dd9b933_23 x) ∧
    (review check_a0ef8dd9b933_23 s allSeen xs = negative check_a0ef8dd9b933_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a0ef8dd9b933_23 xs = .no) :=
  ⟨positive_iff check_a0ef8dd9b933_23 s allSeen xs, negative_iff check_a0ef8dd9b933_23 s allSeen xs⟩
example : tests check_a0ef8dd9b933_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第七条（节选）　科技、财政部门应当在资金安排、项目组织、创新奖励等方面对农业机械化科研开发项目的技术攻关予以支持。
义务履行逐份记录核对
-/
def check_7a1870422274_7 : Rule :=
  ⟨"科技、财政部门", .duty, "在资金安排、项目组织、创新奖励等方面对农业机械化科研开发项目的技术攻关予以支持"⟩
theorem rule_7a1870422274_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_7a1870422274_7 s allSeen xs = positive check_7a1870422274_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7a1870422274_7 x) ∧
    (review check_7a1870422274_7 s allSeen xs = negative check_7a1870422274_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7a1870422274_7 xs = .no) :=
  ⟨positive_iff check_7a1870422274_7 s allSeen xs, negative_iff check_7a1870422274_7 s allSeen xs⟩
example : tests check_7a1870422274_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第七条（节选）　本市出租汽车经营者以及从业人员，应当依法经营，文明服务。
义务履行逐份记录核对
-/
def check_c78ade3f8e20_7 : Rule :=
  ⟨"本市出租汽车经营者以及从业人员", .duty, "依法经营，文明服务"⟩
theorem rule_c78ade3f8e20_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_c78ade3f8e20_7 s allSeen xs = positive check_c78ade3f8e20_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c78ade3f8e20_7 x) ∧
    (review check_c78ade3f8e20_7 s allSeen xs = negative check_c78ade3f8e20_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c78ade3f8e20_7 xs = .no) :=
  ⟨positive_iff check_c78ade3f8e20_7 s allSeen xs, negative_iff check_c78ade3f8e20_7 s allSeen xs⟩
example : tests check_c78ade3f8e20_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第七十三条（节选）　市人民代表大会常务委员会有关工作机构应当依托常务委员会网站和代表履职服务平台，公布相关立法资料、法规草案公开征求意见情况、法规草案审议意见等信息。
义务履行逐份记录核对
-/
def check_8d2ac0144783_73 : Rule :=
  ⟨"市人民代表大会常务委员会有关工作机构", .duty, "依托常务委员会网站和代表履职服务平台，公布相关立法资料、法规草案公开征求意见情况、法规草案审议意见等信息"⟩
theorem rule_8d2ac0144783_73 (s allSeen : Fact) (xs : List Entry) :
    (review check_8d2ac0144783_73 s allSeen xs = positive check_8d2ac0144783_73.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8d2ac0144783_73 x) ∧
    (review check_8d2ac0144783_73 s allSeen xs = negative check_8d2ac0144783_73.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8d2ac0144783_73 xs = .no) :=
  ⟨positive_iff check_8d2ac0144783_73 s allSeen xs, negative_iff check_8d2ac0144783_73 s allSeen xs⟩
example : tests check_8d2ac0144783_73 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第四条（节选）　消费者、经营者应当考虑预付卡的信用风险和法律风险，理性交易。
义务履行逐份记录核对
-/
def check_490acade2619_4 : Rule :=
  ⟨"消费者、经营者", .duty, "考虑预付卡的信用风险和法律风险，理性交易"⟩
theorem rule_490acade2619_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_490acade2619_4 s allSeen xs = positive check_490acade2619_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_490acade2619_4 x) ∧
    (review check_490acade2619_4 s allSeen xs = negative check_490acade2619_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_490acade2619_4 xs = .no) :=
  ⟨positive_iff check_490acade2619_4 s allSeen xs, negative_iff check_490acade2619_4 s allSeen xs⟩
example : tests check_490acade2619_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第三十九条（节选）　公民、法人和其他组织有权向环境保护行政主管部门或者其他有关部门，举报污染大气环境的单位和个人。
权利行使逐份记录核对
-/
def check_070b03337fb1_39 : Rule :=
  ⟨"公民、法人和其他组织", .right, "向环境保护行政主管部门或者其他有关部门，举报污染大气环境的单位和个人"⟩
theorem rule_070b03337fb1_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_070b03337fb1_39 s allSeen xs = positive check_070b03337fb1_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_070b03337fb1_39 x) ∧
    (review check_070b03337fb1_39 s allSeen xs = negative check_070b03337fb1_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_070b03337fb1_39 xs = .no) :=
  ⟨positive_iff check_070b03337fb1_39 s allSeen xs, negative_iff check_070b03337fb1_39 s allSeen xs⟩
example : tests check_070b03337fb1_39 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第十二条（节选）　学前教育机构应当注重促进学龄前儿童身体素质和心理素质健康发展，养成良好的生活、卫生习惯；
义务履行逐份记录核对
-/
def check_6d5ae69b36cc_12 : Rule :=
  ⟨"学前教育机构", .duty, "注重促进学龄前儿童身体素质和心理素质健康发展，养成良好的生活、卫生习惯"⟩
theorem rule_6d5ae69b36cc_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_6d5ae69b36cc_12 s allSeen xs = positive check_6d5ae69b36cc_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6d5ae69b36cc_12 x) ∧
    (review check_6d5ae69b36cc_12 s allSeen xs = negative check_6d5ae69b36cc_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6d5ae69b36cc_12 xs = .no) :=
  ⟨positive_iff check_6d5ae69b36cc_12 s allSeen xs, negative_iff check_6d5ae69b36cc_12 s allSeen xs⟩
example : tests check_6d5ae69b36cc_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第四条（节选）　本市各级人民代表大会代表应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职。
义务履行逐份记录核对
-/
def check_c2c574d595ee_4 : Rule :=
  ⟨"本市各级人民代表大会代表", .duty, "以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职"⟩
theorem rule_c2c574d595ee_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_c2c574d595ee_4 s allSeen xs = positive check_c2c574d595ee_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c2c574d595ee_4 x) ∧
    (review check_c2c574d595ee_4 s allSeen xs = negative check_c2c574d595ee_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c2c574d595ee_4 xs = .no) :=
  ⟨positive_iff check_c2c574d595ee_4 s allSeen xs, negative_iff check_c2c574d595ee_4 s allSeen xs⟩
example : tests check_c2c574d595ee_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第十七条（节选）　工会应当对新当选的工会主席、副主席、委员以及配备的专职工作人员进行上岗培训。
义务履行逐份记录核对
-/
def check_b6dee3f2f244_17 : Rule :=
  ⟨"工会", .duty, "对新当选的工会主席、副主席、委员以及配备的专职工作人员进行上岗培训"⟩
theorem rule_b6dee3f2f244_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_b6dee3f2f244_17 s allSeen xs = positive check_b6dee3f2f244_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b6dee3f2f244_17 x) ∧
    (review check_b6dee3f2f244_17 s allSeen xs = negative check_b6dee3f2f244_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b6dee3f2f244_17 xs = .no) :=
  ⟨positive_iff check_b6dee3f2f244_17 s allSeen xs, negative_iff check_b6dee3f2f244_17 s allSeen xs⟩
example : tests check_b6dee3f2f244_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第十八条（节选）　市、区总工会应当会同有关部门、相关企业代表组织等建立健全工作协调机制，协调、指导企业、事业单位、社会组织落实职工代表大会制度和其他民主管理制度。
义务履行逐份记录核对
-/
def check_b6dee3f2f244_18 : Rule :=
  ⟨"市、区总工会", .duty, "会同有关部门、相关企业代表组织等建立健全工作协调机制，协调、指导企业、事业单位、社会组织落实职工代表大会制度和其他民主管理制度"⟩
theorem rule_b6dee3f2f244_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_b6dee3f2f244_18 s allSeen xs = positive check_b6dee3f2f244_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b6dee3f2f244_18 x) ∧
    (review check_b6dee3f2f244_18 s allSeen xs = negative check_b6dee3f2f244_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b6dee3f2f244_18 xs = .no) :=
  ⟨positive_iff check_b6dee3f2f244_18 s allSeen xs, negative_iff check_b6dee3f2f244_18 s allSeen xs⟩
example : tests check_b6dee3f2f244_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第二十一条（节选）　企业、事业单位、社会组织应当与工会或者职工协商代表建立平等协商机制，就劳动标准确定、劳动关系调整、重大劳动争议处理以及集体合同签订等直接涉及职工切身利益的重要事项进行平等协商。
义务履行逐份记录核对
-/
def check_b6dee3f2f244_21 : Rule :=
  ⟨"企业、事业单位、社会组织", .duty, "与工会或者职工协商代表建立平等协商机制，就劳动标准确定、劳动关系调整、重大劳动争议处理以及集体合同签订等直接涉及职工切身利益的重要事项进行平等协商"⟩
theorem rule_b6dee3f2f244_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_b6dee3f2f244_21 s allSeen xs = positive check_b6dee3f2f244_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b6dee3f2f244_21 x) ∧
    (review check_b6dee3f2f244_21 s allSeen xs = negative check_b6dee3f2f244_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b6dee3f2f244_21 xs = .no) :=
  ⟨positive_iff check_b6dee3f2f244_21 s allSeen xs, negative_iff check_b6dee3f2f244_21 s allSeen xs⟩
example : tests check_b6dee3f2f244_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第四十一条（节选）　工会应当在职工代表大会或者职工大会召开前广泛听取职工意见和建议，征集议案，提出议题的建议。
义务履行逐份记录核对
-/
def check_b6dee3f2f244_41 : Rule :=
  ⟨"工会", .duty, "在职工代表大会或者职工大会召开前广泛听取职工意见和建议，征集议案，提出议题的建议"⟩
theorem rule_b6dee3f2f244_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_b6dee3f2f244_41 s allSeen xs = positive check_b6dee3f2f244_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b6dee3f2f244_41 x) ∧
    (review check_b6dee3f2f244_41 s allSeen xs = negative check_b6dee3f2f244_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b6dee3f2f244_41 xs = .no) :=
  ⟨positive_iff check_b6dee3f2f244_41 s allSeen xs, negative_iff check_b6dee3f2f244_41 s allSeen xs⟩
example : tests check_b6dee3f2f244_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第二十三条（节选）　村民会议有权撤销或者变更村民代表会议和村民委员会不适当的决定。
权利行使逐份记录核对
-/
def check_7a1c3c943ebe_23 : Rule :=
  ⟨"村民会议", .right, "撤销或者变更村民代表会议和村民委员会不适当的决定"⟩
theorem rule_7a1c3c943ebe_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_7a1c3c943ebe_23 s allSeen xs = positive check_7a1c3c943ebe_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7a1c3c943ebe_23 x) ∧
    (review check_7a1c3c943ebe_23 s allSeen xs = negative check_7a1c3c943ebe_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7a1c3c943ebe_23 xs = .no) :=
  ⟨positive_iff check_7a1c3c943ebe_23 s allSeen xs, negative_iff check_7a1c3c943ebe_23 s allSeen xs⟩
example : tests check_7a1c3c943ebe_23 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第九条（节选）　市、区妇幼保健机构应当在边远山区开展婚前巡回保健服务。
义务履行逐份记录核对
-/
def check_2d953da17fac_9 : Rule :=
  ⟨"市、区妇幼保健机构", .duty, "在边远山区开展婚前巡回保健服务"⟩
theorem rule_2d953da17fac_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_2d953da17fac_9 s allSeen xs = positive check_2d953da17fac_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2d953da17fac_9 x) ∧
    (review check_2d953da17fac_9 s allSeen xs = negative check_2d953da17fac_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2d953da17fac_9 xs = .no) :=
  ⟨positive_iff check_2d953da17fac_9 s allSeen xs, negative_iff check_2d953da17fac_9 s allSeen xs⟩
example : tests check_2d953da17fac_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第二十四条（节选）　民办学校的教师和其他工作人员，有权依照工会法，建立工会组织，维护其合法权益。
权利行使逐份记录核对
-/
def check_637859406bb9_24 : Rule :=
  ⟨"民办学校的教师和其他工作人员", .right, "依照工会法，建立工会组织，维护其合法权益"⟩
theorem rule_637859406bb9_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_637859406bb9_24 s allSeen xs = positive check_637859406bb9_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_637859406bb9_24 x) ∧
    (review check_637859406bb9_24 s allSeen xs = negative check_637859406bb9_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_637859406bb9_24 xs = .no) :=
  ⟨positive_iff check_637859406bb9_24 s allSeen xs, negative_iff check_637859406bb9_24 s allSeen xs⟩
example : tests check_637859406bb9_24 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第六条（节选）　审计机关应当依照国家规定的审计程序开展审计工作。
义务履行逐份记录核对
-/
def check_acffbde165ae_6 : Rule :=
  ⟨"审计机关", .duty, "依照国家规定的审计程序开展审计工作"⟩
theorem rule_acffbde165ae_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_acffbde165ae_6 s allSeen xs = positive check_acffbde165ae_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_acffbde165ae_6 x) ∧
    (review check_acffbde165ae_6 s allSeen xs = negative check_acffbde165ae_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_acffbde165ae_6 xs = .no) :=
  ⟨positive_iff check_acffbde165ae_6 s allSeen xs, negative_iff check_acffbde165ae_6 s allSeen xs⟩
example : tests check_acffbde165ae_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第二十三条（节选）　本市各级人民政府应当重视少数民族文化建设，适当投入经费；
义务履行逐份记录核对
-/
def check_3a418b23f3a3_23 : Rule :=
  ⟨"本市各级人民政府", .duty, "重视少数民族文化建设，适当投入经费"⟩
theorem rule_3a418b23f3a3_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_3a418b23f3a3_23 s allSeen xs = positive check_3a418b23f3a3_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3a418b23f3a3_23 x) ∧
    (review check_3a418b23f3a3_23 s allSeen xs = negative check_3a418b23f3a3_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3a418b23f3a3_23 xs = .no) :=
  ⟨positive_iff check_3a418b23f3a3_23 s allSeen xs, negative_iff check_3a418b23f3a3_23 s allSeen xs⟩
example : tests check_3a418b23f3a3_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第六十六条（节选）　市人民政府可以依据本条例制定本市农村地区市容环境卫生管理规定。
可选行为逐份记录核对
-/
def check_eece1816ecf7_66 : Rule :=
  ⟨"市人民政府", .permission, "依据本条例制定本市农村地区市容环境卫生管理规定"⟩
theorem rule_eece1816ecf7_66 (s allSeen : Fact) (xs : List Entry) :
    (review check_eece1816ecf7_66 s allSeen xs = positive check_eece1816ecf7_66.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_eece1816ecf7_66 x) ∧
    (review check_eece1816ecf7_66 s allSeen xs = negative check_eece1816ecf7_66.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_eece1816ecf7_66 xs = .no) :=
  ⟨positive_iff check_eece1816ecf7_66 s allSeen xs, negative_iff check_eece1816ecf7_66 s allSeen xs⟩
example : tests check_eece1816ecf7_66 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第十八条（节选）　规划和自然资源部门应当在设计文件管理中对建筑绿色发展要求落实情况予以监督。
义务履行逐份记录核对
-/
def check_869b4067cc8c_18 : Rule :=
  ⟨"规划和自然资源部门", .duty, "在设计文件管理中对建筑绿色发展要求落实情况予以监督"⟩
theorem rule_869b4067cc8c_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_869b4067cc8c_18 s allSeen xs = positive check_869b4067cc8c_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_869b4067cc8c_18 x) ∧
    (review check_869b4067cc8c_18 s allSeen xs = negative check_869b4067cc8c_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_869b4067cc8c_18 xs = .no) :=
  ⟨positive_iff check_869b4067cc8c_18 s allSeen xs, negative_iff check_869b4067cc8c_18 s allSeen xs⟩
example : tests check_869b4067cc8c_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第二十条（节选）　房地产开发企业应当在销售现场、房屋销售合同和验房指南中明示绿色建筑等级、装配式建筑要求、建筑节能标准和可再生能源应用等内容。
义务履行逐份记录核对
-/
def check_869b4067cc8c_20 : Rule :=
  ⟨"房地产开发企业", .duty, "在销售现场、房屋销售合同和验房指南中明示绿色建筑等级、装配式建筑要求、建筑节能标准和可再生能源应用等内容"⟩
theorem rule_869b4067cc8c_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_869b4067cc8c_20 s allSeen xs = positive check_869b4067cc8c_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_869b4067cc8c_20 x) ∧
    (review check_869b4067cc8c_20 s allSeen xs = negative check_869b4067cc8c_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_869b4067cc8c_20 xs = .no) :=
  ⟨positive_iff check_869b4067cc8c_20 s allSeen xs, negative_iff check_869b4067cc8c_20 s allSeen xs⟩
example : tests check_869b4067cc8c_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第十三条（节选）　监理单位应当按照法律法规、工程建设标准和施工图设计文件对施工质量实施监理。
义务履行逐份记录核对
-/
def check_635dcb8af2d1_13 : Rule :=
  ⟨"监理单位", .duty, "按照法律法规、工程建设标准和施工图设计文件对施工质量实施监理"⟩
theorem rule_635dcb8af2d1_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_635dcb8af2d1_13 s allSeen xs = positive check_635dcb8af2d1_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_635dcb8af2d1_13 x) ∧
    (review check_635dcb8af2d1_13 s allSeen xs = negative check_635dcb8af2d1_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_635dcb8af2d1_13 xs = .no) :=
  ⟨positive_iff check_635dcb8af2d1_13 s allSeen xs, negative_iff check_635dcb8af2d1_13 s allSeen xs⟩
example : tests check_635dcb8af2d1_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第二十八条（节选）　市民热线服务工作机构应当对记录诉求办理情况的数据进行全口径汇总，向承办单位推送工单记录、回访评价等全量数据，实现互联互通、信息共享；
义务履行逐份记录核对
-/
def check_d0b8878945dc_28 : Rule :=
  ⟨"市民热线服务工作机构", .duty, "对记录诉求办理情况的数据进行全口径汇总，向承办单位推送工单记录、回访评价等全量数据，实现互联互通、信息共享"⟩
theorem rule_d0b8878945dc_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_d0b8878945dc_28 s allSeen xs = positive check_d0b8878945dc_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d0b8878945dc_28 x) ∧
    (review check_d0b8878945dc_28 s allSeen xs = negative check_d0b8878945dc_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d0b8878945dc_28 xs = .no) :=
  ⟨positive_iff check_d0b8878945dc_28 s allSeen xs, negative_iff check_d0b8878945dc_28 s allSeen xs⟩
example : tests check_d0b8878945dc_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第五十四条（节选）　专席人员应当熟悉未成年人身心特点，定期接受专门培训。
义务履行逐份记录核对
-/
def check_1885527c062b_54 : Rule :=
  ⟨"专席人员", .duty, "熟悉未成年人身心特点，定期接受专门培训"⟩
theorem rule_1885527c062b_54 (s allSeen : Fact) (xs : List Entry) :
    (review check_1885527c062b_54 s allSeen xs = positive check_1885527c062b_54.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1885527c062b_54 x) ∧
    (review check_1885527c062b_54 s allSeen xs = negative check_1885527c062b_54.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1885527c062b_54 xs = .no) :=
  ⟨positive_iff check_1885527c062b_54 s allSeen xs, negative_iff check_1885527c062b_54 s allSeen xs⟩
example : tests check_1885527c062b_54 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第十条（节选）　公民、法人和其他组织应当增强防灾避险意识，提高自救互救能力；
义务履行逐份记录核对
-/
def check_3672cad15814_10 : Rule :=
  ⟨"公民、法人和其他组织", .duty, "增强防灾避险意识，提高自救互救能力"⟩
theorem rule_3672cad15814_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_3672cad15814_10 s allSeen xs = positive check_3672cad15814_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3672cad15814_10 x) ∧
    (review check_3672cad15814_10 s allSeen xs = negative check_3672cad15814_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3672cad15814_10 xs = .no) :=
  ⟨positive_iff check_3672cad15814_10 s allSeen xs, negative_iff check_3672cad15814_10 s allSeen xs⟩
example : tests check_3672cad15814_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第二十二条（节选）　生产建设单位应当根据实际情况选用再生建筑材料，减少砂、石、土的使用量和排弃量。
义务履行逐份记录核对
-/
def check_59c897e1fced_22 : Rule :=
  ⟨"生产建设单位", .duty, "根据实际情况选用再生建筑材料，减少砂、石、土的使用量和排弃量"⟩
theorem rule_59c897e1fced_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_59c897e1fced_22 s allSeen xs = positive check_59c897e1fced_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_59c897e1fced_22 x) ∧
    (review check_59c897e1fced_22 s allSeen xs = negative check_59c897e1fced_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_59c897e1fced_22 xs = .no) :=
  ⟨positive_iff check_59c897e1fced_22 s allSeen xs, negative_iff check_59c897e1fced_22 s allSeen xs⟩
example : tests check_59c897e1fced_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第二十条（节选）　市测绘行政主管部门应当依据地下管线竣工资料和报废资料，及时更新城市地下管线数据库。
义务履行逐份记录核对
-/
def check_c48ba73bd3a9_20 : Rule :=
  ⟨"市测绘行政主管部门", .duty, "依据地下管线竣工资料和报废资料，及时更新城市地下管线数据库"⟩
theorem rule_c48ba73bd3a9_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_c48ba73bd3a9_20 s allSeen xs = positive check_c48ba73bd3a9_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c48ba73bd3a9_20 x) ∧
    (review check_c48ba73bd3a9_20 s allSeen xs = negative check_c48ba73bd3a9_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c48ba73bd3a9_20 xs = .no) :=
  ⟨positive_iff check_c48ba73bd3a9_20 s allSeen xs, negative_iff check_c48ba73bd3a9_20 s allSeen xs⟩
example : tests check_c48ba73bd3a9_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第三十四条（节选）　燃气供应企业应当在重要燃气设施或者燃气设施重要部位设置统一、明显的识别标志；
义务履行逐份记录核对
-/
def check_5f15951357a5_34 : Rule :=
  ⟨"燃气供应企业", .duty, "在重要燃气设施或者燃气设施重要部位设置统一、明显的识别标志"⟩
theorem rule_5f15951357a5_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_5f15951357a5_34 s allSeen xs = positive check_5f15951357a5_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5f15951357a5_34 x) ∧
    (review check_5f15951357a5_34 s allSeen xs = negative check_5f15951357a5_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5f15951357a5_34 xs = .no) :=
  ⟨positive_iff check_5f15951357a5_34 s allSeen xs, negative_iff check_5f15951357a5_34 s allSeen xs⟩
example : tests check_5f15951357a5_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第三十三条（节选）　首次业主大会应当通过管理规约、业主大会议事规则，选举产生业主委员会委员和候补委员。
义务履行逐份记录核对
-/
def check_f6387d871123_33 : Rule :=
  ⟨"首次业主大会", .duty, "通过管理规约、业主大会议事规则，选举产生业主委员会委员和候补委员"⟩
theorem rule_f6387d871123_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_f6387d871123_33 s allSeen xs = positive check_f6387d871123_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f6387d871123_33 x) ∧
    (review check_f6387d871123_33 s allSeen xs = negative check_f6387d871123_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f6387d871123_33 xs = .no) :=
  ⟨positive_iff check_f6387d871123_33 s allSeen xs, negative_iff check_f6387d871123_33 s allSeen xs⟩
example : tests check_f6387d871123_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第五十条（节选）　市、有关区人民政府应当将生态涵养区生态保护和绿色发展情况，分别纳入每年向同级人民代表大会常务委员会提交的国民经济和社会发展计划执行情况报告、环境状况和环境保护目标完成情况报告。
义务履行逐份记录核对
-/
def check_3c0366df0d92_50 : Rule :=
  ⟨"市、有关区人民政府", .duty, "将生态涵养区生态保护和绿色发展情况，分别纳入每年向同级人民代表大会常务委员会提交的国民经济和社会发展计划执行情况报告、环境状况和环境保护目标完成情况报告"⟩
theorem rule_3c0366df0d92_50 (s allSeen : Fact) (xs : List Entry) :
    (review check_3c0366df0d92_50 s allSeen xs = positive check_3c0366df0d92_50.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3c0366df0d92_50 x) ∧
    (review check_3c0366df0d92_50 s allSeen xs = negative check_3c0366df0d92_50.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3c0366df0d92_50 xs = .no) :=
  ⟨positive_iff check_3c0366df0d92_50 s allSeen xs, negative_iff check_3c0366df0d92_50 s allSeen xs⟩
example : tests check_3c0366df0d92_50 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第六十条（节选）　市、区人民政府及其相关部门、街道办事处、乡镇人民政府应当支持和鼓励志愿者，志愿服务组织等各类社会组织开展生活垃圾分类投放的宣传、示范等活动，参与生活垃圾治理。
义务履行逐份记录核对
-/
def check_1cbc7a1b3f49_60 : Rule :=
  ⟨"市、区人民政府及其相关部门、街道办事处、乡镇人民政府", .duty, "支持和鼓励志愿者，志愿服务组织等各类社会组织开展生活垃圾分类投放的宣传、示范等活动，参与生活垃圾治理"⟩
theorem rule_1cbc7a1b3f49_60 (s allSeen : Fact) (xs : List Entry) :
    (review check_1cbc7a1b3f49_60 s allSeen xs = positive check_1cbc7a1b3f49_60.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1cbc7a1b3f49_60 x) ∧
    (review check_1cbc7a1b3f49_60 s allSeen xs = negative check_1cbc7a1b3f49_60.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1cbc7a1b3f49_60 xs = .no) :=
  ⟨positive_iff check_1cbc7a1b3f49_60 s allSeen xs, negative_iff check_1cbc7a1b3f49_60 s allSeen xs⟩
example : tests check_1cbc7a1b3f49_60 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第十八条（节选）　电影制作、发行、放映单位应当制作、发行、放映科普电影；
义务履行逐份记录核对
-/
def check_d02355c26278_18 : Rule :=
  ⟨"电影制作、发行、放映单位", .duty, "制作、发行、放映科普电影"⟩
theorem rule_d02355c26278_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_d02355c26278_18 s allSeen xs = positive check_d02355c26278_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d02355c26278_18 x) ∧
    (review check_d02355c26278_18 s allSeen xs = negative check_d02355c26278_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d02355c26278_18 xs = .no) :=
  ⟨positive_iff check_d02355c26278_18 s allSeen xs, negative_iff check_d02355c26278_18 s allSeen xs⟩
example : tests check_d02355c26278_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第十九条（节选）　残联、妇联、共青团、老龄委等社会团体应当针对残疾人、妇女、儿童、青少年、老年人等人群的特点，开展精神卫生知识的宣传、普及工作。
义务履行逐份记录核对
-/
def check_20a816d10e6c_19 : Rule :=
  ⟨"残联、妇联、共青团、老龄委等社会团体", .duty, "针对残疾人、妇女、儿童、青少年、老年人等人群的特点，开展精神卫生知识的宣传、普及工作"⟩
theorem rule_20a816d10e6c_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_20a816d10e6c_19 s allSeen xs = positive check_20a816d10e6c_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_20a816d10e6c_19 x) ∧
    (review check_20a816d10e6c_19 s allSeen xs = negative check_20a816d10e6c_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_20a816d10e6c_19 xs = .no) :=
  ⟨positive_iff check_20a816d10e6c_19 s allSeen xs, negative_iff check_20a816d10e6c_19 s allSeen xs⟩
example : tests check_20a816d10e6c_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第三十六条（节选）　法律咨询、服务机构和法律工作者，应当为维护老年人合法权益提供及时的服务。
义务履行逐份记录核对
-/
def check_e5aafec255f5_36 : Rule :=
  ⟨"法律咨询、服务机构和法律工作者", .duty, "为维护老年人合法权益提供及时的服务"⟩
theorem rule_e5aafec255f5_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_e5aafec255f5_36 s allSeen xs = positive check_e5aafec255f5_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e5aafec255f5_36 x) ∧
    (review check_e5aafec255f5_36 s allSeen xs = negative check_e5aafec255f5_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e5aafec255f5_36 xs = .no) :=
  ⟨positive_iff check_e5aafec255f5_36 s allSeen xs, negative_iff check_e5aafec255f5_36 s allSeen xs⟩
example : tests check_e5aafec255f5_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第十二条（节选）　街道办事处应当依法行政，推进辖区依法治理，依法维护人民群众的合法权益。
义务履行逐份记录核对
-/
def check_bb64a57ec8c1_12 : Rule :=
  ⟨"街道办事处", .duty, "依法行政，推进辖区依法治理，依法维护人民群众的合法权益"⟩
theorem rule_bb64a57ec8c1_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_bb64a57ec8c1_12 s allSeen xs = positive check_bb64a57ec8c1_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bb64a57ec8c1_12 x) ∧
    (review check_bb64a57ec8c1_12 s allSeen xs = negative check_bb64a57ec8c1_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bb64a57ec8c1_12 xs = .no) :=
  ⟨positive_iff check_bb64a57ec8c1_12 s allSeen xs, negative_iff check_bb64a57ec8c1_12 s allSeen xs⟩
example : tests check_bb64a57ec8c1_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第十三条（节选）　街道办事处应当为在街道设立的区人民代表大会常务委员会工作机构和代表之家、代表联络站建设等提供服务保障。
义务履行逐份记录核对
-/
def check_bb64a57ec8c1_13 : Rule :=
  ⟨"街道办事处", .duty, "为在街道设立的区人民代表大会常务委员会工作机构和代表之家、代表联络站建设等提供服务保障"⟩
theorem rule_bb64a57ec8c1_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_bb64a57ec8c1_13 s allSeen xs = positive check_bb64a57ec8c1_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bb64a57ec8c1_13 x) ∧
    (review check_bb64a57ec8c1_13 s allSeen xs = negative check_bb64a57ec8c1_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bb64a57ec8c1_13 xs = .no) :=
  ⟨positive_iff check_bb64a57ec8c1_13 s allSeen xs, negative_iff check_bb64a57ec8c1_13 s allSeen xs⟩
example : tests check_bb64a57ec8c1_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第三十四条（节选）　街道办事处应当支持和保障社区服务站开展工作。
义务履行逐份记录核对
-/
def check_bb64a57ec8c1_34 : Rule :=
  ⟨"街道办事处", .duty, "支持和保障社区服务站开展工作"⟩
theorem rule_bb64a57ec8c1_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_bb64a57ec8c1_34 s allSeen xs = positive check_bb64a57ec8c1_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bb64a57ec8c1_34 x) ∧
    (review check_bb64a57ec8c1_34 s allSeen xs = negative check_bb64a57ec8c1_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bb64a57ec8c1_34 xs = .no) :=
  ⟨positive_iff check_bb64a57ec8c1_34 s allSeen xs, negative_iff check_bb64a57ec8c1_34 s allSeen xs⟩
example : tests check_bb64a57ec8c1_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
