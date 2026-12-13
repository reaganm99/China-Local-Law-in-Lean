import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第三十三条（节选）　专门委员会和常务委员会办事机构、工作机构应当深化代表对立法工作的参与，根据提出议案的情况，邀请代表参加立法项目征集和论证以及法规草案起草、调研、审议、评估等工作。
义务履行逐份记录核对
-/
def check_6e1a6b7767d7_33 : Rule :=
  ⟨"专门委员会和常务委员会办事机构、工作机构", .duty, "深化代表对立法工作的参与，根据提出议案的情况，邀请代表参加立法项目征集和论证以及法规草案起草、调研、审议、评估等工作"⟩
theorem rule_6e1a6b7767d7_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_6e1a6b7767d7_33 s allSeen xs = positive check_6e1a6b7767d7_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6e1a6b7767d7_33 x) ∧
    (review check_6e1a6b7767d7_33 s allSeen xs = negative check_6e1a6b7767d7_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6e1a6b7767d7_33 xs = .no) :=
  ⟨positive_iff check_6e1a6b7767d7_33 s allSeen xs, negative_iff check_6e1a6b7767d7_33 s allSeen xs⟩
example : tests check_6e1a6b7767d7_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第九条（节选）　公证协会、公证机构应当全面提升公证服务能力，采取利企便民措施，为自治区经济社会高质量发展提供优质、高效的公证服务。
义务履行逐份记录核对
-/
def check_72f411ea4910_9 : Rule :=
  ⟨"公证协会、公证机构", .duty, "全面提升公证服务能力，采取利企便民措施，为自治区经济社会高质量发展提供优质、高效的公证服务"⟩
theorem rule_72f411ea4910_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_72f411ea4910_9 s allSeen xs = positive check_72f411ea4910_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_72f411ea4910_9 x) ∧
    (review check_72f411ea4910_9 s allSeen xs = negative check_72f411ea4910_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_72f411ea4910_9 xs = .no) :=
  ⟨positive_iff check_72f411ea4910_9 s allSeen xs, negative_iff check_72f411ea4910_9 s allSeen xs⟩
example : tests check_72f411ea4910_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第四条（节选）　旗县级以上人民政府应当组织、协调、督促有关部门依法履行农用薄膜污染防治监督管理职责。
义务履行逐份记录核对
-/
def check_9d63519564a1_4 : Rule :=
  ⟨"旗县级以上人民政府", .duty, "组织、协调、督促有关部门依法履行农用薄膜污染防治监督管理职责"⟩
theorem rule_9d63519564a1_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_9d63519564a1_4 s allSeen xs = positive check_9d63519564a1_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9d63519564a1_4 x) ∧
    (review check_9d63519564a1_4 s allSeen xs = negative check_9d63519564a1_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9d63519564a1_4 xs = .no) :=
  ⟨positive_iff check_9d63519564a1_4 s allSeen xs, negative_iff check_9d63519564a1_4 s allSeen xs⟩
example : tests check_9d63519564a1_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第二十二条（节选）　旗县级人民政府应当对禁采区内已有地下水取水工程予以限期封闭或者停止使用。
义务履行逐份记录核对
-/
def check_68fb8c479f28_22 : Rule :=
  ⟨"旗县级人民政府", .duty, "对禁采区内已有地下水取水工程予以限期封闭或者停止使用"⟩
theorem rule_68fb8c479f28_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_68fb8c479f28_22 s allSeen xs = positive check_68fb8c479f28_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_68fb8c479f28_22 x) ∧
    (review check_68fb8c479f28_22 s allSeen xs = negative check_68fb8c479f28_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_68fb8c479f28_22 xs = .no) :=
  ⟨positive_iff check_68fb8c479f28_22 s allSeen xs, negative_iff check_68fb8c479f28_22 s allSeen xs⟩
example : tests check_68fb8c479f28_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第二十四条（节选）　受理部门应当进行调查处理，及时予以答复。
义务履行逐份记录核对
-/
def check_8b478eeaee30_24 : Rule :=
  ⟨"受理部门", .duty, "进行调查处理，及时予以答复"⟩
theorem rule_8b478eeaee30_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_8b478eeaee30_24 s allSeen xs = positive check_8b478eeaee30_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8b478eeaee30_24 x) ∧
    (review check_8b478eeaee30_24 s allSeen xs = negative check_8b478eeaee30_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8b478eeaee30_24 xs = .no) :=
  ⟨positive_iff check_8b478eeaee30_24 s allSeen xs, negative_iff check_8b478eeaee30_24 s allSeen xs⟩
example : tests check_8b478eeaee30_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第七条（节选）　工会、共产主义青年团、残疾人联合会、红十字会等群团组织应当在各自的工作范围内，做好维护妇女权益的工作。
义务履行逐份记录核对
-/
def check_f4b089e6a679_7 : Rule :=
  ⟨"工会、共产主义青年团、残疾人联合会、红十字会等群团组织", .duty, "在各自的工作范围内，做好维护妇女权益的工作"⟩
theorem rule_f4b089e6a679_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_f4b089e6a679_7 s allSeen xs = positive check_f4b089e6a679_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f4b089e6a679_7 x) ∧
    (review check_f4b089e6a679_7 s allSeen xs = negative check_f4b089e6a679_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f4b089e6a679_7 xs = .no) :=
  ⟨positive_iff check_f4b089e6a679_7 s allSeen xs, negative_iff check_f4b089e6a679_7 s allSeen xs⟩
example : tests check_f4b089e6a679_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第三十四条（节选）　集体企业的工会委员会，应当支持和组织职工通过职工代表大会和其他形式参加民主管理和民主监督，维护职工选举和罢免管理人员、决定经营管理的重大问题的权力。
义务履行逐份记录核对
-/
def check_f543a1a9dfc6_34 : Rule :=
  ⟨"集体企业的工会委员会", .duty, "支持和组织职工通过职工代表大会和其他形式参加民主管理和民主监督，维护职工选举和罢免管理人员、决定经营管理的重大问题的权力"⟩
theorem rule_f543a1a9dfc6_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_f543a1a9dfc6_34 s allSeen xs = positive check_f543a1a9dfc6_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f543a1a9dfc6_34 x) ∧
    (review check_f543a1a9dfc6_34 s allSeen xs = negative check_f543a1a9dfc6_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f543a1a9dfc6_34 xs = .no) :=
  ⟨positive_iff check_f543a1a9dfc6_34 s allSeen xs, negative_iff check_f543a1a9dfc6_34 s allSeen xs⟩
example : tests check_f543a1a9dfc6_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第二十三条（节选）　符合办学条件的儿童福利机构、残疾儿童定点康复机构可以向所在地的旗县级人民政府教育行政部门申请独立或者与特殊教育学校联合设立特教班（部），将残疾儿童纳入学籍管理，按规定享受特殊教育公用经费政策和学生资助政策。
可选行为逐份记录核对
-/
def check_19b0aed66228_23 : Rule :=
  ⟨"符合办学条件的儿童福利机构、残疾儿童定点康复机构", .permission, "向所在地的旗县级人民政府教育行政部门申请独立或者与特殊教育学校联合设立特教班（部），将残疾儿童纳入学籍管理，按规定享受特殊教育公用经费政策和学生资助政策"⟩
theorem rule_19b0aed66228_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_19b0aed66228_23 s allSeen xs = positive check_19b0aed66228_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_19b0aed66228_23 x) ∧
    (review check_19b0aed66228_23 s allSeen xs = negative check_19b0aed66228_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_19b0aed66228_23 xs = .no) :=
  ⟨positive_iff check_19b0aed66228_23 s allSeen xs, negative_iff check_19b0aed66228_23 s allSeen xs⟩
example : tests check_19b0aed66228_23 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第二十九条（节选）　旗县级以上人民政府防汛指挥机构可以根据汛情宣布提前或者延长本行政区域的防汛期，并报上一级人民政府防汛指挥机构。
可选行为逐份记录核对
-/
def check_0f110ce352aa_29 : Rule :=
  ⟨"旗县级以上人民政府防汛指挥机构", .permission, "根据汛情宣布提前或者延长本行政区域的防汛期，并报上一级人民政府防汛指挥机构"⟩
theorem rule_0f110ce352aa_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_0f110ce352aa_29 s allSeen xs = positive check_0f110ce352aa_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0f110ce352aa_29 x) ∧
    (review check_0f110ce352aa_29 s allSeen xs = negative check_0f110ce352aa_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0f110ce352aa_29 xs = .no) :=
  ⟨positive_iff check_0f110ce352aa_29 s allSeen xs, negative_iff check_0f110ce352aa_29 s allSeen xs⟩
example : tests check_0f110ce352aa_29 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第四十二条（节选）　中小学校、幼儿园教师应当研究家校合作、家园共育的内容、方法等，与家庭协调一致促进未成年人的身心健康发展。
义务履行逐份记录核对
-/
def check_96cd3e3aa08c_42 : Rule :=
  ⟨"中小学校、幼儿园教师", .duty, "研究家校合作、家园共育的内容、方法等，与家庭协调一致促进未成年人的身心健康发展"⟩
theorem rule_96cd3e3aa08c_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_96cd3e3aa08c_42 s allSeen xs = positive check_96cd3e3aa08c_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_96cd3e3aa08c_42 x) ∧
    (review check_96cd3e3aa08c_42 s allSeen xs = negative check_96cd3e3aa08c_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_96cd3e3aa08c_42 xs = .no) :=
  ⟨positive_iff check_96cd3e3aa08c_42 s allSeen xs, negative_iff check_96cd3e3aa08c_42 s allSeen xs⟩
example : tests check_96cd3e3aa08c_42 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第五十九条（节选）　旗县级以上人民政府及农牧、工业和信息化等部门应当全方位、高标准构建现代化农牧业发展体系，以扩大数量、提高质量、增加产量为重点，建设农畜产品生产加工产业集群。
义务履行逐份记录核对
-/
def check_2f8fc2b24433_59 : Rule :=
  ⟨"旗县级以上人民政府及农牧、工业和信息化等部门", .duty, "全方位、高标准构建现代化农牧业发展体系，以扩大数量、提高质量、增加产量为重点，建设农畜产品生产加工产业集群"⟩
theorem rule_2f8fc2b24433_59 (s allSeen : Fact) (xs : List Entry) :
    (review check_2f8fc2b24433_59 s allSeen xs = positive check_2f8fc2b24433_59.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2f8fc2b24433_59 x) ∧
    (review check_2f8fc2b24433_59 s allSeen xs = negative check_2f8fc2b24433_59.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2f8fc2b24433_59 xs = .no) :=
  ⟨positive_iff check_2f8fc2b24433_59 s allSeen xs, negative_iff check_2f8fc2b24433_59 s allSeen xs⟩
example : tests check_2f8fc2b24433_59 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第八十条（节选）　国家机关、人民团体、企业事业单位、社会组织应当开展与建设国家向北开放重要桥头堡相关的宣传教育工作。
义务履行逐份记录核对
-/
def check_2f8fc2b24433_80 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位、社会组织", .duty, "开展与建设国家向北开放重要桥头堡相关的宣传教育工作"⟩
theorem rule_2f8fc2b24433_80 (s allSeen : Fact) (xs : List Entry) :
    (review check_2f8fc2b24433_80 s allSeen xs = positive check_2f8fc2b24433_80.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2f8fc2b24433_80 x) ∧
    (review check_2f8fc2b24433_80 s allSeen xs = negative check_2f8fc2b24433_80.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2f8fc2b24433_80 xs = .no) :=
  ⟨positive_iff check_2f8fc2b24433_80 s allSeen xs, negative_iff check_2f8fc2b24433_80 s allSeen xs⟩
example : tests check_2f8fc2b24433_80 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第四十二条（节选）　旗县级以上人民政府应当优化结构布局，根据人口变动趋势和实际情况，新建、改建或者扩建普通高中教育学校。
义务履行逐份记录核对
-/
def check_b3f9693070ff_42 : Rule :=
  ⟨"旗县级以上人民政府", .duty, "优化结构布局，根据人口变动趋势和实际情况，新建、改建或者扩建普通高中教育学校"⟩
theorem rule_b3f9693070ff_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_b3f9693070ff_42 s allSeen xs = positive check_b3f9693070ff_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b3f9693070ff_42 x) ∧
    (review check_b3f9693070ff_42 s allSeen xs = negative check_b3f9693070ff_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b3f9693070ff_42 xs = .no) :=
  ⟨positive_iff check_b3f9693070ff_42 s allSeen xs, negative_iff check_b3f9693070ff_42 s allSeen xs⟩
example : tests check_b3f9693070ff_42 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第三十四条（节选）　旗县级以上人民政府及发展改革、科技、工业和信息化、商务、市场监督管理、数据管理等有关部门应当引导和支持数字经济领域的龙头企业、高新技术企业、科技型中小企业以及专业化、精细化、特色化、新颖化中小企业发展，培育多层次递进式数字企业梯队，营造健康数字经济产业生态。
义务履行逐份记录核对
-/
def check_dcd531c30732_34 : Rule :=
  ⟨"旗县级以上人民政府及发展改革、科技、工业和信息化、商务、市场监督管理、数据管理等有关部门", .duty, "引导和支持数字经济领域的龙头企业、高新技术企业、科技型中小企业以及专业化、精细化、特色化、新颖化中小企业发展，培育多层次递进式数字企业梯队，营造健康数字经济产业生态"⟩
theorem rule_dcd531c30732_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_dcd531c30732_34 s allSeen xs = positive check_dcd531c30732_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dcd531c30732_34 x) ∧
    (review check_dcd531c30732_34 s allSeen xs = negative check_dcd531c30732_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dcd531c30732_34 xs = .no) :=
  ⟨positive_iff check_dcd531c30732_34 s allSeen xs, negative_iff check_dcd531c30732_34 s allSeen xs⟩
example : tests check_dcd531c30732_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第三十二条（节选）　有关机关应及时向常务委员会报告执行情况。
义务履行逐份记录核对
-/
def check_af4a7468d5b3_32 : Rule :=
  ⟨"有关机关", .duty, "及时向常务委员会报告执行情况"⟩
theorem rule_af4a7468d5b3_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_af4a7468d5b3_32 s allSeen xs = positive check_af4a7468d5b3_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_af4a7468d5b3_32 x) ∧
    (review check_af4a7468d5b3_32 s allSeen xs = negative check_af4a7468d5b3_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_af4a7468d5b3_32 xs = .no) :=
  ⟨positive_iff check_af4a7468d5b3_32 s allSeen xs, negative_iff check_af4a7468d5b3_32 s allSeen xs⟩
example : tests check_af4a7468d5b3_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第三十五条（节选）　有关机关和组织应及时将办理情况报告常务委员会。
义务履行逐份记录核对
-/
def check_af4a7468d5b3_35 : Rule :=
  ⟨"有关机关和组织", .duty, "及时将办理情况报告常务委员会"⟩
theorem rule_af4a7468d5b3_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_af4a7468d5b3_35 s allSeen xs = positive check_af4a7468d5b3_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_af4a7468d5b3_35 x) ∧
    (review check_af4a7468d5b3_35 s allSeen xs = negative check_af4a7468d5b3_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_af4a7468d5b3_35 xs = .no) :=
  ⟨positive_iff check_af4a7468d5b3_35 s allSeen xs, negative_iff check_af4a7468d5b3_35 s allSeen xs⟩
example : tests check_af4a7468d5b3_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第五十三条（节选）　常务委员会应组织代表进行多种形式的视察活动。
义务履行逐份记录核对
-/
def check_af4a7468d5b3_53 : Rule :=
  ⟨"常务委员会", .duty, "组织代表进行多种形式的视察活动"⟩
theorem rule_af4a7468d5b3_53 (s allSeen : Fact) (xs : List Entry) :
    (review check_af4a7468d5b3_53 s allSeen xs = positive check_af4a7468d5b3_53.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_af4a7468d5b3_53 x) ∧
    (review check_af4a7468d5b3_53 s allSeen xs = negative check_af4a7468d5b3_53.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_af4a7468d5b3_53 xs = .no) :=
  ⟨positive_iff check_af4a7468d5b3_53 s allSeen xs, negative_iff check_af4a7468d5b3_53 s allSeen xs⟩
example : tests check_af4a7468d5b3_53 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第二十九条（节选）　财政经济委员会或者常务委员会应当将本年度预算草案初步方案及上一年度预算执行情况的初步审查意见和财政部门反馈的处理情况报告印发本级人民代表大会代表。
义务履行逐份记录核对
-/
def check_b0bcb7d13d80_29 : Rule :=
  ⟨"财政经济委员会或者常务委员会", .duty, "将本年度预算草案初步方案及上一年度预算执行情况的初步审查意见和财政部门反馈的处理情况报告印发本级人民代表大会代表"⟩
theorem rule_b0bcb7d13d80_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_b0bcb7d13d80_29 s allSeen xs = positive check_b0bcb7d13d80_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b0bcb7d13d80_29 x) ∧
    (review check_b0bcb7d13d80_29 s allSeen xs = negative check_b0bcb7d13d80_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b0bcb7d13d80_29 xs = .no) :=
  ⟨positive_iff check_b0bcb7d13d80_29 s allSeen xs, negative_iff check_b0bcb7d13d80_29 s allSeen xs⟩
example : tests check_b0bcb7d13d80_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第三十五条（节选）　学校、监护人和相关部门应当对有发明创新能力或者突出成就的未成年人予以鼓励，并为其探索、发明、创新，创造有利条件。
义务履行逐份记录核对
-/
def check_061993441a02_35 : Rule :=
  ⟨"学校、监护人和相关部门", .duty, "对有发明创新能力或者突出成就的未成年人予以鼓励，并为其探索、发明、创新，创造有利条件"⟩
theorem rule_061993441a02_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_061993441a02_35 s allSeen xs = positive check_061993441a02_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_061993441a02_35 x) ∧
    (review check_061993441a02_35 s allSeen xs = negative check_061993441a02_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_061993441a02_35 xs = .no) :=
  ⟨positive_iff check_061993441a02_35 s allSeen xs, negative_iff check_061993441a02_35 s allSeen xs⟩
example : tests check_061993441a02_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第八条（节选）　森林、林木、林地和天然草原、人工草地的经营单位和个人应当在其经营范围内承担森林草原防火责任。
义务履行逐份记录核对
-/
def check_462d6246078b_8 : Rule :=
  ⟨"森林、林木、林地和天然草原、人工草地的经营单位和个人", .duty, "在其经营范围内承担森林草原防火责任"⟩
theorem rule_462d6246078b_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_462d6246078b_8 s allSeen xs = positive check_462d6246078b_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_462d6246078b_8 x) ∧
    (review check_462d6246078b_8 s allSeen xs = negative check_462d6246078b_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_462d6246078b_8 xs = .no) :=
  ⟨positive_iff check_462d6246078b_8 s allSeen xs, negative_iff check_462d6246078b_8 s allSeen xs⟩
example : tests check_462d6246078b_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第二十九条（节选）　旗县级人民政府可以根据本行政区域内自然气候条件和火灾发生规律，决定提前进入或者延期结束防火期。
可选行为逐份记录核对
-/
def check_462d6246078b_29 : Rule :=
  ⟨"旗县级人民政府", .permission, "根据本行政区域内自然气候条件和火灾发生规律，决定提前进入或者延期结束防火期"⟩
theorem rule_462d6246078b_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_462d6246078b_29 s allSeen xs = positive check_462d6246078b_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_462d6246078b_29 x) ∧
    (review check_462d6246078b_29 s allSeen xs = negative check_462d6246078b_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_462d6246078b_29 xs = .no) :=
  ⟨positive_iff check_462d6246078b_29 s allSeen xs, negative_iff check_462d6246078b_29 s allSeen xs⟩
example : tests check_462d6246078b_29 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第二十条（节选）　苏木乡镇人民政府、街道办事处应当宣传与基层群众生产生活密切相关的法律法规，引导群众依法维护权益、表达诉求、化解纠纷，提高群众参与基层自治和社会管理活动的意识和能力。
义务履行逐份记录核对
-/
def check_b811b8fb2bad_20 : Rule :=
  ⟨"苏木乡镇人民政府、街道办事处", .duty, "宣传与基层群众生产生活密切相关的法律法规，引导群众依法维护权益、表达诉求、化解纠纷，提高群众参与基层自治和社会管理活动的意识和能力"⟩
theorem rule_b811b8fb2bad_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_b811b8fb2bad_20 s allSeen xs = positive check_b811b8fb2bad_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b811b8fb2bad_20 x) ∧
    (review check_b811b8fb2bad_20 s allSeen xs = negative check_b811b8fb2bad_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b811b8fb2bad_20 xs = .no) :=
  ⟨positive_iff check_b811b8fb2bad_20 s allSeen xs, negative_iff check_b811b8fb2bad_20 s allSeen xs⟩
example : tests check_b811b8fb2bad_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第四十六条（节选）　国家机关可以通过政府购买服务方式，将矛盾纠纷多元化解工作委托社会力量承担，所需服务事项纳入相关部门政府购买服务指导性目录。
可选行为逐份记录核对
-/
def check_e2f459ca545e_46 : Rule :=
  ⟨"国家机关", .permission, "通过政府购买服务方式，将矛盾纠纷多元化解工作委托社会力量承担，所需服务事项纳入相关部门政府购买服务指导性目录"⟩
theorem rule_e2f459ca545e_46 (s allSeen : Fact) (xs : List Entry) :
    (review check_e2f459ca545e_46 s allSeen xs = positive check_e2f459ca545e_46.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e2f459ca545e_46 x) ∧
    (review check_e2f459ca545e_46 s allSeen xs = negative check_e2f459ca545e_46.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e2f459ca545e_46 xs = .no) :=
  ⟨positive_iff check_e2f459ca545e_46 s allSeen xs, negative_iff check_e2f459ca545e_46 s allSeen xs⟩
example : tests check_e2f459ca545e_46 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第十二条（节选）　各级人民政府、有关部门和单位应当集中组织开展贴近实际、贴近生活、贴近公众的社会科学普及活动。
义务履行逐份记录核对
-/
def check_2b2d1807d4ea_12 : Rule :=
  ⟨"各级人民政府、有关部门和单位", .duty, "集中组织开展贴近实际、贴近生活、贴近公众的社会科学普及活动"⟩
theorem rule_2b2d1807d4ea_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_2b2d1807d4ea_12 s allSeen xs = positive check_2b2d1807d4ea_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2b2d1807d4ea_12 x) ∧
    (review check_2b2d1807d4ea_12 s allSeen xs = negative check_2b2d1807d4ea_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2b2d1807d4ea_12 xs = .no) :=
  ⟨positive_iff check_2b2d1807d4ea_12 s allSeen xs, negative_iff check_2b2d1807d4ea_12 s allSeen xs⟩
example : tests check_2b2d1807d4ea_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第二十三条（节选）　各级人民政府应当鼓励和扶持社会科学普及产业发展；
义务履行逐份记录核对
-/
def check_2b2d1807d4ea_23 : Rule :=
  ⟨"各级人民政府", .duty, "鼓励和扶持社会科学普及产业发展"⟩
theorem rule_2b2d1807d4ea_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_2b2d1807d4ea_23 s allSeen xs = positive check_2b2d1807d4ea_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2b2d1807d4ea_23 x) ∧
    (review check_2b2d1807d4ea_23 s allSeen xs = negative check_2b2d1807d4ea_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2b2d1807d4ea_23 xs = .no) :=
  ⟨positive_iff check_2b2d1807d4ea_23 s allSeen xs, negative_iff check_2b2d1807d4ea_23 s allSeen xs⟩
example : tests check_2b2d1807d4ea_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第十四条（节选）　用人单位应当创造有益于职工身心健康的工作环境；
义务履行逐份记录核对
-/
def check_b498fa8ea938_14 : Rule :=
  ⟨"用人单位", .duty, "创造有益于职工身心健康的工作环境"⟩
theorem rule_b498fa8ea938_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_b498fa8ea938_14 s allSeen xs = positive check_b498fa8ea938_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b498fa8ea938_14 x) ∧
    (review check_b498fa8ea938_14 s allSeen xs = negative check_b498fa8ea938_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b498fa8ea938_14 xs = .no) :=
  ⟨positive_iff check_b498fa8ea938_14 s allSeen xs, negative_iff check_b498fa8ea938_14 s allSeen xs⟩
example : tests check_b498fa8ea938_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第二十五条（节选）　旗县级以上人民政府统计机关，有权对同级各主管部门和下级人民政府使用的统计资料进行监督、检查。
权利行使逐份记录核对
-/
def check_1ff5b670963e_25 : Rule :=
  ⟨"旗县级以上人民政府统计机关", .right, "对同级各主管部门和下级人民政府使用的统计资料进行监督、检查"⟩
theorem rule_1ff5b670963e_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_1ff5b670963e_25 s allSeen xs = positive check_1ff5b670963e_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1ff5b670963e_25 x) ∧
    (review check_1ff5b670963e_25 s allSeen xs = negative check_1ff5b670963e_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1ff5b670963e_25 xs = .no) :=
  ⟨positive_iff check_1ff5b670963e_25 s allSeen xs, negative_iff check_1ff5b670963e_25 s allSeen xs⟩
example : tests check_1ff5b670963e_25 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第五十条（节选）　临时占用草原的单位或者个人，应当按照占用时限给予草原承包经营者一次性补偿；
义务履行逐份记录核对
-/
def check_0a9b6a3c3d84_50 : Rule :=
  ⟨"临时占用草原的单位或者个人", .duty, "按照占用时限给予草原承包经营者一次性补偿"⟩
theorem rule_0a9b6a3c3d84_50 (s allSeen : Fact) (xs : List Entry) :
    (review check_0a9b6a3c3d84_50 s allSeen xs = positive check_0a9b6a3c3d84_50.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0a9b6a3c3d84_50 x) ∧
    (review check_0a9b6a3c3d84_50 s allSeen xs = negative check_0a9b6a3c3d84_50.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0a9b6a3c3d84_50 xs = .no) :=
  ⟨positive_iff check_0a9b6a3c3d84_50 s allSeen xs, negative_iff check_0a9b6a3c3d84_50 s allSeen xs⟩
example : tests check_0a9b6a3c3d84_50 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第十七条（节选）　供水、供电、供气等经营者，应当按照消费者使用的终端计量器具显示的量值，作为到户结算的依据。
义务履行逐份记录核对
-/
def check_67c8054eef66_17 : Rule :=
  ⟨"供水、供电、供气等经营者", .duty, "按照消费者使用的终端计量器具显示的量值，作为到户结算的依据"⟩
theorem rule_67c8054eef66_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_67c8054eef66_17 s allSeen xs = positive check_67c8054eef66_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_67c8054eef66_17 x) ∧
    (review check_67c8054eef66_17 s allSeen xs = negative check_67c8054eef66_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_67c8054eef66_17 xs = .no) :=
  ⟨positive_iff check_67c8054eef66_17 s allSeen xs, negative_iff check_67c8054eef66_17 s allSeen xs⟩
example : tests check_67c8054eef66_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第七条（节选）　旗县级以上人民政府应当重视少数民族非物质文化遗产保护工作；
义务履行逐份记录核对
-/
def check_6aff1fe5dfaf_7 : Rule :=
  ⟨"旗县级以上人民政府", .duty, "重视少数民族非物质文化遗产保护工作"⟩
theorem rule_6aff1fe5dfaf_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_6aff1fe5dfaf_7 s allSeen xs = positive check_6aff1fe5dfaf_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6aff1fe5dfaf_7 x) ∧
    (review check_6aff1fe5dfaf_7 s allSeen xs = negative check_6aff1fe5dfaf_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6aff1fe5dfaf_7 xs = .no) :=
  ⟨positive_iff check_6aff1fe5dfaf_7 s allSeen xs, negative_iff check_6aff1fe5dfaf_7 s allSeen xs⟩
example : tests check_6aff1fe5dfaf_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第十四条（节选）　旗县级以上人民政府可以通过政策引导、资金扶持等措施，鼓励社会组织或者个人以投资、捐助、捐赠、提供专业技术支持、志愿服务等方式参与革命文物保护利用工作。
可选行为逐份记录核对
-/
def check_2076cf565ee9_14 : Rule :=
  ⟨"旗县级以上人民政府", .permission, "通过政策引导、资金扶持等措施，鼓励社会组织或者个人以投资、捐助、捐赠、提供专业技术支持、志愿服务等方式参与革命文物保护利用工作"⟩
theorem rule_2076cf565ee9_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_2076cf565ee9_14 s allSeen xs = positive check_2076cf565ee9_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2076cf565ee9_14 x) ∧
    (review check_2076cf565ee9_14 s allSeen xs = negative check_2076cf565ee9_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2076cf565ee9_14 xs = .no) :=
  ⟨positive_iff check_2076cf565ee9_14 s allSeen xs, negative_iff check_2076cf565ee9_14 s allSeen xs⟩
example : tests check_2076cf565ee9_14 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第十九条（节选）　政府财政部门应当将初步审查意见落实情况在规定时间内书面反馈人民代表大会财政经济委员会或者常务委员会预算工作机构。
义务履行逐份记录核对
-/
def check_2d1d29bf5950_19 : Rule :=
  ⟨"政府财政部门", .duty, "将初步审查意见落实情况在规定时间内书面反馈人民代表大会财政经济委员会或者常务委员会预算工作机构"⟩
theorem rule_2d1d29bf5950_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_2d1d29bf5950_19 s allSeen xs = positive check_2d1d29bf5950_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2d1d29bf5950_19 x) ∧
    (review check_2d1d29bf5950_19 s allSeen xs = negative check_2d1d29bf5950_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2d1d29bf5950_19 xs = .no) :=
  ⟨positive_iff check_2d1d29bf5950_19 s allSeen xs, negative_iff check_2d1d29bf5950_19 s allSeen xs⟩
example : tests check_2d1d29bf5950_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第二十八条（节选）　高速公路建设项目法人或者高速公路经营者应当在高速公路入口处及隧道等相关设施的显著位置，设置车辆限载、限高、限宽、限长标志。
义务履行逐份记录核对
-/
def check_3e52f676acb8_28 : Rule :=
  ⟨"高速公路建设项目法人或者高速公路经营者", .duty, "在高速公路入口处及隧道等相关设施的显著位置，设置车辆限载、限高、限宽、限长标志"⟩
theorem rule_3e52f676acb8_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_3e52f676acb8_28 s allSeen xs = positive check_3e52f676acb8_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3e52f676acb8_28 x) ∧
    (review check_3e52f676acb8_28 s allSeen xs = negative check_3e52f676acb8_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3e52f676acb8_28 xs = .no) :=
  ⟨positive_iff check_3e52f676acb8_28 s allSeen xs, negative_iff check_3e52f676acb8_28 s allSeen xs⟩
example : tests check_3e52f676acb8_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
