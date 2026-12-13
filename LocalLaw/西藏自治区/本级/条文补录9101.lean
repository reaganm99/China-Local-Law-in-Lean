import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
原文节选
第三条（节选）　人大地区工作委员会组成人员中自治区人民代表大会代表应占有一定比例。
义务履行逐份记录核对
-/
def check_0e96f363da99_3 : Rule :=
  ⟨"人大地区工作委员会组成人员中自治区人民代表大会代表", .duty, "占有一定比例"⟩
theorem rule_0e96f363da99_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_0e96f363da99_3 s allSeen xs = positive check_0e96f363da99_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0e96f363da99_3 x) ∧
    (review check_0e96f363da99_3 s allSeen xs = negative check_0e96f363da99_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0e96f363da99_3 xs = .no) :=
  ⟨positive_iff check_0e96f363da99_3 s allSeen xs, negative_iff check_0e96f363da99_3 s allSeen xs⟩
example : tests check_0e96f363da99_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第三十八条（节选）　公路沿线县级人民政府，应当根据公路养护需要，结合当地实际，依法划拨公路养护料场和养护道班（工区）生活用地、废料弃放地。
义务履行逐份记录核对
-/
def check_e82a8b2dd0b1_38 : Rule :=
  ⟨"公路沿线县级人民政府", .duty, "根据公路养护需要，结合当地实际，依法划拨公路养护料场和养护道班（工区）生活用地、废料弃放地"⟩
theorem rule_e82a8b2dd0b1_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_e82a8b2dd0b1_38 s allSeen xs = positive check_e82a8b2dd0b1_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e82a8b2dd0b1_38 x) ∧
    (review check_e82a8b2dd0b1_38 s allSeen xs = negative check_e82a8b2dd0b1_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e82a8b2dd0b1_38 xs = .no) :=
  ⟨positive_iff check_e82a8b2dd0b1_38 s allSeen xs, negative_iff check_e82a8b2dd0b1_38 s allSeen xs⟩
example : tests check_e82a8b2dd0b1_38 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第十条（节选）　地（市）、县（区）人民政府应当根据自治区国家生态文明高地建设规划，结合本行政区域的实际情况，制定实施方案。
义务履行逐份记录核对
-/
def check_a6481f2fc140_10 : Rule :=
  ⟨"地（市）、县（区）人民政府", .duty, "根据自治区国家生态文明高地建设规划，结合本行政区域的实际情况，制定实施方案"⟩
theorem rule_a6481f2fc140_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_a6481f2fc140_10 s allSeen xs = positive check_a6481f2fc140_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a6481f2fc140_10 x) ∧
    (review check_a6481f2fc140_10 s allSeen xs = negative check_a6481f2fc140_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a6481f2fc140_10 xs = .no) :=
  ⟨positive_iff check_a6481f2fc140_10 s allSeen xs, negative_iff check_a6481f2fc140_10 s allSeen xs⟩
example : tests check_a6481f2fc140_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第四十五条（节选）　工会、共青团、妇联、文联、工商联、社科联、科协、佛协、残联、红十字会等社会团体，应当结合各自特点和优势，组织动员社会群体参与国家生态文明高地建设。
义务履行逐份记录核对
-/
def check_a6481f2fc140_45 : Rule :=
  ⟨"工会、共青团、妇联、文联、工商联、社科联、科协、佛协、残联、红十字会等社会团体", .duty, "结合各自特点和优势，组织动员社会群体参与国家生态文明高地建设"⟩
theorem rule_a6481f2fc140_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_a6481f2fc140_45 s allSeen xs = positive check_a6481f2fc140_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a6481f2fc140_45 x) ∧
    (review check_a6481f2fc140_45 s allSeen xs = negative check_a6481f2fc140_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a6481f2fc140_45 xs = .no) :=
  ⟨positive_iff check_a6481f2fc140_45 s allSeen xs, negative_iff check_a6481f2fc140_45 s allSeen xs⟩
example : tests check_a6481f2fc140_45 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第二十二条（节选）　县级以上人民政府住房和城乡建设、市容环境卫生、交通运输、自然资源、农业农村、林业和草原、水利等部门，应当根据本级人民政府确定的职责对沙（扬）尘污染防治实施监督管理，建立完善沙（扬）尘污染信息共享机制，共同做好沙（扬）尘污染防治工作。
义务履行逐份记录核对
-/
def check_1c5e40ec8ca9_22 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设、市容环境卫生、交通运输、自然资源、农业农村、林业和草原、水利等部门", .duty, "根据本级人民政府确定的职责对沙（扬）尘污染防治实施监督管理，建立完善沙（扬）尘污染信息共享机制，共同做好沙（扬）尘污染防治工作"⟩
theorem rule_1c5e40ec8ca9_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c5e40ec8ca9_22 s allSeen xs = positive check_1c5e40ec8ca9_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c5e40ec8ca9_22 x) ∧
    (review check_1c5e40ec8ca9_22 s allSeen xs = negative check_1c5e40ec8ca9_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c5e40ec8ca9_22 xs = .no) :=
  ⟨positive_iff check_1c5e40ec8ca9_22 s allSeen xs, negative_iff check_1c5e40ec8ca9_22 s allSeen xs⟩
example : tests check_1c5e40ec8ca9_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第三十六条（节选）　机动车所有人不得拆除、停用、擅自改装机动车污染控制装置。
禁止行为逐份记录核对
-/
def check_1c5e40ec8ca9_36 : Rule :=
  ⟨"机动车所有人", .ban, "拆除、停用、擅自改装机动车污染控制装置"⟩
theorem rule_1c5e40ec8ca9_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c5e40ec8ca9_36 s allSeen xs = positive check_1c5e40ec8ca9_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c5e40ec8ca9_36 x) ∧
    (review check_1c5e40ec8ca9_36 s allSeen xs = negative check_1c5e40ec8ca9_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c5e40ec8ca9_36 xs = .no) :=
  ⟨positive_iff check_1c5e40ec8ca9_36 s allSeen xs, negative_iff check_1c5e40ec8ca9_36 s allSeen xs⟩
example : tests check_1c5e40ec8ca9_36 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第十四条（节选）　宗教院校应当以坚持我国宗教中国化为办学方向，走中国特色宗教院校办学道路，培养政治上靠得住、宗教上有造诣、品德上能服众、关键时起作用的宗教教职人员。
义务履行逐份记录核对
-/
def check_72b689561d53_14 : Rule :=
  ⟨"宗教院校", .duty, "以坚持我国宗教中国化为办学方向，走中国特色宗教院校办学道路，培养政治上靠得住、宗教上有造诣、品德上能服众、关键时起作用的宗教教职人员"⟩
theorem rule_72b689561d53_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_72b689561d53_14 s allSeen xs = positive check_72b689561d53_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_72b689561d53_14 x) ∧
    (review check_72b689561d53_14 s allSeen xs = negative check_72b689561d53_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_72b689561d53_14 xs = .no) :=
  ⟨positive_iff check_72b689561d53_14 s allSeen xs, negative_iff check_72b689561d53_14 s allSeen xs⟩
example : tests check_72b689561d53_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第二十二条（节选）　企业可以通过公平竞争，独立或者与其他单位联合承担政府组织实施的科技研究开发和科技成果转化项目。
可选行为逐份记录核对
-/
def check_62a7c8aac3fc_22 : Rule :=
  ⟨"企业", .permission, "通过公平竞争，独立或者与其他单位联合承担政府组织实施的科技研究开发和科技成果转化项目"⟩
theorem rule_62a7c8aac3fc_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_62a7c8aac3fc_22 s allSeen xs = positive check_62a7c8aac3fc_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_62a7c8aac3fc_22 x) ∧
    (review check_62a7c8aac3fc_22 s allSeen xs = negative check_62a7c8aac3fc_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_62a7c8aac3fc_22 xs = .no) :=
  ⟨positive_iff check_62a7c8aac3fc_22 s allSeen xs, negative_iff check_62a7c8aac3fc_22 s allSeen xs⟩
example : tests check_62a7c8aac3fc_22 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第四条（节选）　代表应当学习贯彻中国共产党的理论和路线、方针、政策，熟悉宪法和人民代表大会制度，掌握履职所需的法律知识和其他专业知识。
义务履行逐份记录核对
-/
def check_0dd80e945d31_4 : Rule :=
  ⟨"代表", .duty, "学习贯彻中国共产党的理论和路线、方针、政策，熟悉宪法和人民代表大会制度，掌握履职所需的法律知识和其他专业知识"⟩
theorem rule_0dd80e945d31_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_0dd80e945d31_4 s allSeen xs = positive check_0dd80e945d31_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0dd80e945d31_4 x) ∧
    (review check_0dd80e945d31_4 s allSeen xs = negative check_0dd80e945d31_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0dd80e945d31_4 xs = .no) :=
  ⟨positive_iff check_0dd80e945d31_4 s allSeen xs, negative_iff check_0dd80e945d31_4 s allSeen xs⟩
example : tests check_0dd80e945d31_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第二十七条（节选）　县级以上的各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团，应当用好代表之家、代表联络站（室、点）、基层立法联系点等代表履职平台，为代表依法履职提供便利和条件。
义务履行逐份记录核对
-/
def check_0dd80e945d31_27 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", .duty, "用好代表之家、代表联络站（室、点）、基层立法联系点等代表履职平台，为代表依法履职提供便利和条件"⟩
theorem rule_0dd80e945d31_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_0dd80e945d31_27 s allSeen xs = positive check_0dd80e945d31_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0dd80e945d31_27 x) ∧
    (review check_0dd80e945d31_27 s allSeen xs = negative check_0dd80e945d31_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0dd80e945d31_27 xs = .no) :=
  ⟨positive_iff check_0dd80e945d31_27 s allSeen xs, negative_iff check_0dd80e945d31_27 s allSeen xs⟩
example : tests check_0dd80e945d31_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第二十条（节选）　县级人民政府有关部门、乡镇人民政府、街道办事处、村（居）民委员会、人民调解组织，应当依法及时调解处理涉及农牧民专业合作社的矛盾纠纷。
义务履行逐份记录核对
-/
def check_d65b11640eb8_20 : Rule :=
  ⟨"县级人民政府有关部门、乡镇人民政府、街道办事处、村（居）民委员会、人民调解组织", .duty, "依法及时调解处理涉及农牧民专业合作社的矛盾纠纷"⟩
theorem rule_d65b11640eb8_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_d65b11640eb8_20 s allSeen xs = positive check_d65b11640eb8_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d65b11640eb8_20 x) ∧
    (review check_d65b11640eb8_20 s allSeen xs = negative check_d65b11640eb8_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d65b11640eb8_20 xs = .no) :=
  ⟨positive_iff check_d65b11640eb8_20 s allSeen xs, negative_iff check_d65b11640eb8_20 s allSeen xs⟩
example : tests check_d65b11640eb8_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第五条（节选）　工会、共产主义青年团、残疾人联合会等人民团体应当在各自的工作职责范围内，做好维护妇女权益工作。
义务履行逐份记录核对
-/
def check_c06d4353a3e2_5 : Rule :=
  ⟨"工会、共产主义青年团、残疾人联合会等人民团体", .duty, "在各自的工作职责范围内，做好维护妇女权益工作"⟩
theorem rule_c06d4353a3e2_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_c06d4353a3e2_5 s allSeen xs = positive check_c06d4353a3e2_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c06d4353a3e2_5 x) ∧
    (review check_c06d4353a3e2_5 s allSeen xs = negative check_c06d4353a3e2_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c06d4353a3e2_5 xs = .no) :=
  ⟨positive_iff check_c06d4353a3e2_5 s allSeen xs, negative_iff check_c06d4353a3e2_5 s allSeen xs⟩
example : tests check_c06d4353a3e2_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第三十六条（节选）　用人单位应当根据残疾人的残疾类别、特点,安排适当的工种和岗位，合理确定劳动定额；
义务履行逐份记录核对
-/
def check_c2c340bb3ca0_36 : Rule :=
  ⟨"用人单位", .duty, "根据残疾人的残疾类别、特点,安排适当的工种和岗位，合理确定劳动定额"⟩
theorem rule_c2c340bb3ca0_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_c2c340bb3ca0_36 s allSeen xs = positive check_c2c340bb3ca0_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c2c340bb3ca0_36 x) ∧
    (review check_c2c340bb3ca0_36 s allSeen xs = negative check_c2c340bb3ca0_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c2c340bb3ca0_36 xs = .no) :=
  ⟨positive_iff check_c2c340bb3ca0_36 s allSeen xs, negative_iff check_c2c340bb3ca0_36 s allSeen xs⟩
example : tests check_c2c340bb3ca0_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第四十七条（节选）　文化、科技部门应当鼓励和帮助残疾人开展文学、艺术、科学技术等方面的创造性劳动。
义务履行逐份记录核对
-/
def check_1dfd55235607_47 : Rule :=
  ⟨"文化、科技部门", .duty, "鼓励和帮助残疾人开展文学、艺术、科学技术等方面的创造性劳动"⟩
theorem rule_1dfd55235607_47 (s allSeen : Fact) (xs : List Entry) :
    (review check_1dfd55235607_47 s allSeen xs = positive check_1dfd55235607_47.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1dfd55235607_47 x) ∧
    (review check_1dfd55235607_47 s allSeen xs = negative check_1dfd55235607_47.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1dfd55235607_47 xs = .no) :=
  ⟨positive_iff check_1dfd55235607_47 s allSeen xs, negative_iff check_1dfd55235607_47 s allSeen xs⟩
example : tests check_1dfd55235607_47 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第四十二条（节选）　修理、加工业经营者应当按照国家规定、双方约定或者商业惯例保证服务质量，按期交货。
义务履行逐份记录核对
-/
def check_eb986fca3ed3_42 : Rule :=
  ⟨"修理、加工业经营者", .duty, "按照国家规定、双方约定或者商业惯例保证服务质量，按期交货"⟩
theorem rule_eb986fca3ed3_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_eb986fca3ed3_42 s allSeen xs = positive check_eb986fca3ed3_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_eb986fca3ed3_42 x) ∧
    (review check_eb986fca3ed3_42 s allSeen xs = negative check_eb986fca3ed3_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_eb986fca3ed3_42 xs = .no) :=
  ⟨positive_iff check_eb986fca3ed3_42 s allSeen xs, negative_iff check_eb986fca3ed3_42 s allSeen xs⟩
example : tests check_eb986fca3ed3_42 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第三十五条（节选）　矿山企业应按照不同作业场所的要求，设置矿山安全标志。
义务履行逐份记录核对
-/
def check_6dd67b2d6b66_35 : Rule :=
  ⟨"矿山企业", .duty, "按照不同作业场所的要求，设置矿山安全标志"⟩
theorem rule_6dd67b2d6b66_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_6dd67b2d6b66_35 s allSeen xs = positive check_6dd67b2d6b66_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6dd67b2d6b66_35 x) ∧
    (review check_6dd67b2d6b66_35 s allSeen xs = negative check_6dd67b2d6b66_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6dd67b2d6b66_35 xs = .no) :=
  ⟨positive_iff check_6dd67b2d6b66_35 s allSeen xs, negative_iff check_6dd67b2d6b66_35 s allSeen xs⟩
example : tests check_6dd67b2d6b66_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第二十一条（节选）　城镇基层组织及社区应当利用所在地的科技、教育、文化、卫生、旅游等资源，结合居民的生活、学习、健康娱乐等需要，开展科普活动。
义务履行逐份记录核对
-/
def check_e2d48b415f45_21 : Rule :=
  ⟨"城镇基层组织及社区", .duty, "利用所在地的科技、教育、文化、卫生、旅游等资源，结合居民的生活、学习、健康娱乐等需要，开展科普活动"⟩
theorem rule_e2d48b415f45_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_e2d48b415f45_21 s allSeen xs = positive check_e2d48b415f45_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e2d48b415f45_21 x) ∧
    (review check_e2d48b415f45_21 s allSeen xs = negative check_e2d48b415f45_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e2d48b415f45_21 xs = .no) :=
  ⟨positive_iff check_e2d48b415f45_21 s allSeen xs, negative_iff check_e2d48b415f45_21 s allSeen xs⟩
example : tests check_e2d48b415f45_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第二十二条（节选）　公园、商场、机场、车站等各类公共场所的经营管理单位，应当在所辖范围内加强科普宣传。
义务履行逐份记录核对
-/
def check_e2d48b415f45_22 : Rule :=
  ⟨"公园、商场、机场、车站等各类公共场所的经营管理单位", .duty, "在所辖范围内加强科普宣传"⟩
theorem rule_e2d48b415f45_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_e2d48b415f45_22 s allSeen xs = positive check_e2d48b415f45_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e2d48b415f45_22 x) ∧
    (review check_e2d48b415f45_22 s allSeen xs = negative check_e2d48b415f45_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e2d48b415f45_22 xs = .no) :=
  ⟨positive_iff check_e2d48b415f45_22 s allSeen xs, negative_iff check_e2d48b415f45_22 s allSeen xs⟩
example : tests check_e2d48b415f45_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第十四条（节选）　国家机关、社会团体、企事业单位应当根据老年人的意愿和专长，鼓励支持其依照国家规定开展经济、科技、教育、法律等服务活动和社会公益活动。
义务履行逐份记录核对
-/
def check_d526e8aaf9ea_14 : Rule :=
  ⟨"国家机关、社会团体、企事业单位", .duty, "根据老年人的意愿和专长，鼓励支持其依照国家规定开展经济、科技、教育、法律等服务活动和社会公益活动"⟩
theorem rule_d526e8aaf9ea_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_d526e8aaf9ea_14 s allSeen xs = positive check_d526e8aaf9ea_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d526e8aaf9ea_14 x) ∧
    (review check_d526e8aaf9ea_14 s allSeen xs = negative check_d526e8aaf9ea_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d526e8aaf9ea_14 xs = .no) :=
  ⟨positive_iff check_d526e8aaf9ea_14 s allSeen xs, negative_iff check_d526e8aaf9ea_14 s allSeen xs⟩
example : tests check_d526e8aaf9ea_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第十条（节选）　各级人民政府和人民政府野生动物行政主管部门应采取多种形式大力宣传保护野生动物的重要性，提高全民对野生动物保护的意识。
义务履行逐份记录核对
-/
def check_87584af74f84_10 : Rule :=
  ⟨"各级人民政府和人民政府野生动物行政主管部门", .duty, "采取多种形式大力宣传保护野生动物的重要性，提高全民对野生动物保护的意识"⟩
theorem rule_87584af74f84_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_87584af74f84_10 s allSeen xs = positive check_87584af74f84_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_87584af74f84_10 x) ∧
    (review check_87584af74f84_10 s allSeen xs = negative check_87584af74f84_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_87584af74f84_10 xs = .no) :=
  ⟨positive_iff check_87584af74f84_10 s allSeen xs, negative_iff check_87584af74f84_10 s allSeen xs⟩
example : tests check_87584af74f84_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第八条（节选）　无线电主管部门应当加强无线电管理相关法律、法规以及无线电知识的宣传和普及，增强公众依法使用无线电频谱资源和保护无线电电磁环境的意识。
义务履行逐份记录核对
-/
def check_0bb85db506d1_8 : Rule :=
  ⟨"无线电主管部门", .duty, "加强无线电管理相关法律、法规以及无线电知识的宣传和普及，增强公众依法使用无线电频谱资源和保护无线电电磁环境的意识"⟩
theorem rule_0bb85db506d1_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_0bb85db506d1_8 s allSeen xs = positive check_0bb85db506d1_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0bb85db506d1_8 x) ∧
    (review check_0bb85db506d1_8 s allSeen xs = negative check_0bb85db506d1_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0bb85db506d1_8 xs = .no) :=
  ⟨positive_iff check_0bb85db506d1_8 s allSeen xs, negative_iff check_0bb85db506d1_8 s allSeen xs⟩
example : tests check_0bb85db506d1_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第二十三条（节选）　工会、共产主义青年团、妇女联合会、工商业联合会、文学艺术界联合会、科学技术协会和其他群团组织，应当结合各自特点和优势，开展各领域民族团结进步模范创建工作。
义务履行逐份记录核对
-/
def check_a8e2555458c8_23 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、工商业联合会、文学艺术界联合会、科学技术协会和其他群团组织", .duty, "结合各自特点和优势，开展各领域民族团结进步模范创建工作"⟩
theorem rule_a8e2555458c8_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_a8e2555458c8_23 s allSeen xs = positive check_a8e2555458c8_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a8e2555458c8_23 x) ∧
    (review check_a8e2555458c8_23 s allSeen xs = negative check_a8e2555458c8_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a8e2555458c8_23 xs = .no) :=
  ⟨positive_iff check_a8e2555458c8_23 s allSeen xs, negative_iff check_a8e2555458c8_23 s allSeen xs⟩
example : tests check_a8e2555458c8_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第二十五条（节选）　中小学校应当聘请具有法律专业知识和法治实务经验的人员担任法治副校长（法治辅导员），指导、协助学校开展法治宣传教育活动。
义务履行逐份记录核对
-/
def check_ea614c42eb4b_25 : Rule :=
  ⟨"中小学校", .duty, "聘请具有法律专业知识和法治实务经验的人员担任法治副校长（法治辅导员），指导、协助学校开展法治宣传教育活动"⟩
theorem rule_ea614c42eb4b_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_ea614c42eb4b_25 s allSeen xs = positive check_ea614c42eb4b_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ea614c42eb4b_25 x) ∧
    (review check_ea614c42eb4b_25 s allSeen xs = negative check_ea614c42eb4b_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ea614c42eb4b_25 xs = .no) :=
  ⟨positive_iff check_ea614c42eb4b_25 s allSeen xs, negative_iff check_ea614c42eb4b_25 s allSeen xs⟩
example : tests check_ea614c42eb4b_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第三十九条（节选）　机关、社会团体、企业事业单位、住宅区物业服务企业以及其他组织，应当为邮政企业投递邮件提供便利，保障邮件的正常投递。
义务履行逐份记录核对
-/
def check_0d2d1d5d9e34_39 : Rule :=
  ⟨"机关、社会团体、企业事业单位、住宅区物业服务企业以及其他组织", .duty, "为邮政企业投递邮件提供便利，保障邮件的正常投递"⟩
theorem rule_0d2d1d5d9e34_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_0d2d1d5d9e34_39 s allSeen xs = positive check_0d2d1d5d9e34_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0d2d1d5d9e34_39 x) ∧
    (review check_0d2d1d5d9e34_39 s allSeen xs = negative check_0d2d1d5d9e34_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0d2d1d5d9e34_39 xs = .no) :=
  ⟨positive_iff check_0d2d1d5d9e34_39 s allSeen xs, negative_iff check_0d2d1d5d9e34_39 s allSeen xs⟩
example : tests check_0d2d1d5d9e34_39 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第六条（节选）　各级人民政府有关部门应积极支持邮电部门做好邮电通信建设和管理工作。
义务履行逐份记录核对
-/
def check_c351da1cef2c_6 : Rule :=
  ⟨"各级人民政府有关部门", .duty, "积极支持邮电部门做好邮电通信建设和管理工作"⟩
theorem rule_c351da1cef2c_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_c351da1cef2c_6 s allSeen xs = positive check_c351da1cef2c_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c351da1cef2c_6 x) ∧
    (review check_c351da1cef2c_6 s allSeen xs = negative check_c351da1cef2c_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c351da1cef2c_6 xs = .no) :=
  ⟨positive_iff check_c351da1cef2c_6 s allSeen xs, negative_iff check_c351da1cef2c_6 s allSeen xs⟩
example : tests check_c351da1cef2c_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第十八条（节选）　各级人民政府应加快农牧区电话的发展，制定优惠政策，加大资金投入。
义务履行逐份记录核对
-/
def check_c351da1cef2c_18 : Rule :=
  ⟨"各级人民政府", .duty, "加快农牧区电话的发展，制定优惠政策，加大资金投入"⟩
theorem rule_c351da1cef2c_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_c351da1cef2c_18 s allSeen xs = positive check_c351da1cef2c_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c351da1cef2c_18 x) ∧
    (review check_c351da1cef2c_18 s allSeen xs = negative check_c351da1cef2c_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c351da1cef2c_18 xs = .no) :=
  ⟨positive_iff check_c351da1cef2c_18 s allSeen xs, negative_iff check_c351da1cef2c_18 s allSeen xs⟩
example : tests check_c351da1cef2c_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第四十八条（节选）　邮件、电报投递人员应按规定的频次、时限和范围，并按收件单位或收件人街道名称、门牌号码、信报箱号码、地址，及时、准确投递邮件、电报。
义务履行逐份记录核对
-/
def check_c351da1cef2c_48 : Rule :=
  ⟨"邮件、电报投递人员", .duty, "按规定的频次、时限和范围，并按收件单位或收件人街道名称、门牌号码、信报箱号码、地址，及时、准确投递邮件、电报"⟩
theorem rule_c351da1cef2c_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_c351da1cef2c_48 s allSeen xs = positive check_c351da1cef2c_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c351da1cef2c_48 x) ∧
    (review check_c351da1cef2c_48 s allSeen xs = negative check_c351da1cef2c_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c351da1cef2c_48 xs = .no) :=
  ⟨positive_iff check_c351da1cef2c_48 s allSeen xs, negative_iff check_c351da1cef2c_48 s allSeen xs⟩
example : tests check_c351da1cef2c_48 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
