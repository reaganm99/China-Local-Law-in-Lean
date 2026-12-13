import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第三十六条（节选）　建设单位应当将有关情况报送省、设区的市交通工程质量安全监督机构或者县级人民政府交通运输主管部门。
义务履行逐份记录核对
-/
def check_27bf1934bd0d_36 : Rule :=
  ⟨"建设单位", .duty, "将有关情况报送省、设区的市交通工程质量安全监督机构或者县级人民政府交通运输主管部门"⟩
theorem rule_27bf1934bd0d_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_27bf1934bd0d_36 s allSeen xs = positive check_27bf1934bd0d_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_27bf1934bd0d_36 x) ∧
    (review check_27bf1934bd0d_36 s allSeen xs = negative check_27bf1934bd0d_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_27bf1934bd0d_36 xs = .no) :=
  ⟨positive_iff check_27bf1934bd0d_36 s allSeen xs, negative_iff check_27bf1934bd0d_36 s allSeen xs⟩
example : tests check_27bf1934bd0d_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第二十三条（节选）　企业工会应当把维护职工合法权益、竭诚服务职工群众作为基本职责。
义务履行逐份记录核对
-/
def check_12f2dd1ceadb_23 : Rule :=
  ⟨"企业工会", .duty, "把维护职工合法权益、竭诚服务职工群众作为基本职责"⟩
theorem rule_12f2dd1ceadb_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_12f2dd1ceadb_23 s allSeen xs = positive check_12f2dd1ceadb_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_12f2dd1ceadb_23 x) ∧
    (review check_12f2dd1ceadb_23 s allSeen xs = negative check_12f2dd1ceadb_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_12f2dd1ceadb_23 xs = .no) :=
  ⟨positive_iff check_12f2dd1ceadb_23 s allSeen xs, negative_iff check_12f2dd1ceadb_23 s allSeen xs⟩
example : tests check_12f2dd1ceadb_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第四十六条（节选）　税务机关应当深化办税便利化改革，优化办税流程、压缩办税时间、精简办税资料、拓宽办税渠道、减少纳税次数、公开办理时限，推行全程网上办税和使用电子发票；
义务履行逐份记录核对
-/
def check_abfeea60a4d5_46 : Rule :=
  ⟨"税务机关", .duty, "深化办税便利化改革，优化办税流程、压缩办税时间、精简办税资料、拓宽办税渠道、减少纳税次数、公开办理时限，推行全程网上办税和使用电子发票"⟩
theorem rule_abfeea60a4d5_46 (s allSeen : Fact) (xs : List Entry) :
    (review check_abfeea60a4d5_46 s allSeen xs = positive check_abfeea60a4d5_46.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_abfeea60a4d5_46 x) ∧
    (review check_abfeea60a4d5_46 s allSeen xs = negative check_abfeea60a4d5_46.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_abfeea60a4d5_46 xs = .no) :=
  ⟨positive_iff check_abfeea60a4d5_46 s allSeen xs, negative_iff check_abfeea60a4d5_46 s allSeen xs⟩
example : tests check_abfeea60a4d5_46 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文节选
第十八条（节选）　县级以上人民政府及自然资源部门应当分级分类保障先进制造业项目用地合理需求，在土地利用年度计划中安排先进制造业项目用地指标；
义务履行逐份记录核对
-/
def check_826a7469f3cf_18 : Rule :=
  ⟨"县级以上人民政府及自然资源部门", .duty, "分级分类保障先进制造业项目用地合理需求，在土地利用年度计划中安排先进制造业项目用地指标"⟩
theorem rule_826a7469f3cf_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_826a7469f3cf_18 s allSeen xs = positive check_826a7469f3cf_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_826a7469f3cf_18 x) ∧
    (review check_826a7469f3cf_18 s allSeen xs = negative check_826a7469f3cf_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_826a7469f3cf_18 xs = .no) :=
  ⟨positive_iff check_826a7469f3cf_18 s allSeen xs, negative_iff check_826a7469f3cf_18 s allSeen xs⟩
example : tests check_826a7469f3cf_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第三十八条（节选）　各级人民政府可以采取政府购买服务、项目补贴、定向资助、贷款贴息等方式，鼓励和支持社会力量为公众提供免费或者优惠的公共文化服务。
可选行为逐份记录核对
-/
def check_4043d8a9983f_38 : Rule :=
  ⟨"各级人民政府", .permission, "采取政府购买服务、项目补贴、定向资助、贷款贴息等方式，鼓励和支持社会力量为公众提供免费或者优惠的公共文化服务"⟩
theorem rule_4043d8a9983f_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_4043d8a9983f_38 s allSeen xs = positive check_4043d8a9983f_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4043d8a9983f_38 x) ∧
    (review check_4043d8a9983f_38 s allSeen xs = negative check_4043d8a9983f_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4043d8a9983f_38 xs = .no) :=
  ⟨positive_iff check_4043d8a9983f_38 s allSeen xs, negative_iff check_4043d8a9983f_38 s allSeen xs⟩
example : tests check_4043d8a9983f_38 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第二十九条（节选）　工会、妇联、工商联、行业协会等社会团体，应当依照章程维护个体工商户、私营企业及其从业人员的合法权益，做好服务工作。
义务履行逐份记录核对
-/
def check_68b5880eb965_29 : Rule :=
  ⟨"工会、妇联、工商联、行业协会等社会团体", .duty, "依照章程维护个体工商户、私营企业及其从业人员的合法权益，做好服务工作"⟩
theorem rule_68b5880eb965_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_68b5880eb965_29 s allSeen xs = positive check_68b5880eb965_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_68b5880eb965_29 x) ∧
    (review check_68b5880eb965_29 s allSeen xs = negative check_68b5880eb965_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_68b5880eb965_29 xs = .no) :=
  ⟨positive_iff check_68b5880eb965_29 s allSeen xs, negative_iff check_68b5880eb965_29 s allSeen xs⟩
example : tests check_68b5880eb965_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第三十五条（节选）　有关机关或者单位应当将查处结果书面报告本级人民代表大会常务委员会或者乡镇人民代表大会。
义务履行逐份记录核对
-/
def check_edbfb52739d6_35 : Rule :=
  ⟨"有关机关或者单位", .duty, "将查处结果书面报告本级人民代表大会常务委员会或者乡镇人民代表大会"⟩
theorem rule_edbfb52739d6_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_edbfb52739d6_35 s allSeen xs = positive check_edbfb52739d6_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_edbfb52739d6_35 x) ∧
    (review check_edbfb52739d6_35 s allSeen xs = negative check_edbfb52739d6_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_edbfb52739d6_35 xs = .no) :=
  ⟨positive_iff check_edbfb52739d6_35 s allSeen xs, negative_iff check_edbfb52739d6_35 s allSeen xs⟩
example : tests check_edbfb52739d6_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第五条（节选）　供销合作社、其他企业事业单位、社会团体以及社会各界的科技人员，应当面向农村开展农业技术推广服务活动。
义务履行逐份记录核对
-/
def check_87477599c5d5_5 : Rule :=
  ⟨"供销合作社、其他企业事业单位、社会团体以及社会各界的科技人员", .duty, "面向农村开展农业技术推广服务活动"⟩
theorem rule_87477599c5d5_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_87477599c5d5_5 s allSeen xs = positive check_87477599c5d5_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_87477599c5d5_5 x) ∧
    (review check_87477599c5d5_5 s allSeen xs = negative check_87477599c5d5_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_87477599c5d5_5 xs = .no) :=
  ⟨positive_iff check_87477599c5d5_5 s allSeen xs, negative_iff check_87477599c5d5_5 s allSeen xs⟩
example : tests check_87477599c5d5_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第十五条（节选）　县以上农业技术推广机构的专业科技人员，应当具有大专以上专业学历，或者经过专业技术培训、函授、进修达到相应的专业技术水平；
义务履行逐份记录核对
-/
def check_87477599c5d5_15 : Rule :=
  ⟨"县以上农业技术推广机构的专业科技人员", .duty, "具有大专以上专业学历，或者经过专业技术培训、函授、进修达到相应的专业技术水平"⟩
theorem rule_87477599c5d5_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_87477599c5d5_15 s allSeen xs = positive check_87477599c5d5_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_87477599c5d5_15 x) ∧
    (review check_87477599c5d5_15 s allSeen xs = negative check_87477599c5d5_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_87477599c5d5_15 xs = .no) :=
  ⟨positive_iff check_87477599c5d5_15 s allSeen xs, negative_iff check_87477599c5d5_15 s allSeen xs⟩
example : tests check_87477599c5d5_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第十八条（节选）　农业技术推广人员应当坚守本职工作岗位，宣传和执行有关农业技术推广的法律、法规和政策；
义务履行逐份记录核对
-/
def check_87477599c5d5_18 : Rule :=
  ⟨"农业技术推广人员", .duty, "坚守本职工作岗位，宣传和执行有关农业技术推广的法律、法规和政策"⟩
theorem rule_87477599c5d5_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_87477599c5d5_18 s allSeen xs = positive check_87477599c5d5_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_87477599c5d5_18 x) ∧
    (review check_87477599c5d5_18 s allSeen xs = negative check_87477599c5d5_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_87477599c5d5_18 xs = .no) :=
  ⟨positive_iff check_87477599c5d5_18 s allSeen xs, negative_iff check_87477599c5d5_18 s allSeen xs⟩
example : tests check_87477599c5d5_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第二十条（节选）　市、区人民政府或者街道办事处应当有计划地对居民委员会成员进行培训，提高他们的政治素质和业务素质。
义务履行逐份记录核对
-/
def check_cd1eb8dfc463_20 : Rule :=
  ⟨"市、区人民政府或者街道办事处", .duty, "有计划地对居民委员会成员进行培训，提高他们的政治素质和业务素质"⟩
theorem rule_cd1eb8dfc463_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_cd1eb8dfc463_20 s allSeen xs = positive check_cd1eb8dfc463_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cd1eb8dfc463_20 x) ∧
    (review check_cd1eb8dfc463_20 s allSeen xs = negative check_cd1eb8dfc463_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cd1eb8dfc463_20 xs = .no) :=
  ⟨positive_iff check_cd1eb8dfc463_20 s allSeen xs, negative_iff check_cd1eb8dfc463_20 s allSeen xs⟩
example : tests check_cd1eb8dfc463_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第三十五条（节选）　学前教育、初等教育和中等教育学校应当为乡（镇）人民政府、街道办事处、村（居）民委员会依法开展的家庭教育活动提供师资等支持。
义务履行逐份记录核对
-/
def check_54b4d3be4eb1_35 : Rule :=
  ⟨"学前教育、初等教育和中等教育学校", .duty, "为乡（镇）人民政府、街道办事处、村（居）民委员会依法开展的家庭教育活动提供师资等支持"⟩
theorem rule_54b4d3be4eb1_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_54b4d3be4eb1_35 s allSeen xs = positive check_54b4d3be4eb1_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_54b4d3be4eb1_35 x) ∧
    (review check_54b4d3be4eb1_35 s allSeen xs = negative check_54b4d3be4eb1_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_54b4d3be4eb1_35 xs = .no) :=
  ⟨positive_iff check_54b4d3be4eb1_35 s allSeen xs, negative_iff check_54b4d3be4eb1_35 s allSeen xs⟩
example : tests check_54b4d3be4eb1_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第四十九条（节选）　工会、共青团、妇联、残联等人民团体应当结合各自职责和工作特点，通过多种方式做好平安建设相关工作，依法维护职工、未成年人、妇女、残疾人等的合法权益。
义务履行逐份记录核对
-/
def check_27be0a16f300_49 : Rule :=
  ⟨"工会、共青团、妇联、残联等人民团体", .duty, "结合各自职责和工作特点，通过多种方式做好平安建设相关工作，依法维护职工、未成年人、妇女、残疾人等的合法权益"⟩
theorem rule_27be0a16f300_49 (s allSeen : Fact) (xs : List Entry) :
    (review check_27be0a16f300_49 s allSeen xs = positive check_27be0a16f300_49.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_27be0a16f300_49 x) ∧
    (review check_27be0a16f300_49 s allSeen xs = negative check_27be0a16f300_49.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_27be0a16f300_49 xs = .no) :=
  ⟨positive_iff check_27be0a16f300_49 s allSeen xs, negative_iff check_27be0a16f300_49 s allSeen xs⟩
example : tests check_27be0a16f300_49 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第六条（节选）　工会、共青团、妇联、红十字会、残联等有关人民团体和群众团体应当发挥各自优势，在各自的工作范围内做好相应的志愿服务工作。
义务履行逐份记录核对
-/
def check_d543a621503f_6 : Rule :=
  ⟨"工会、共青团、妇联、红十字会、残联等有关人民团体和群众团体", .duty, "发挥各自优势，在各自的工作范围内做好相应的志愿服务工作"⟩
theorem rule_d543a621503f_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_d543a621503f_6 s allSeen xs = positive check_d543a621503f_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d543a621503f_6 x) ∧
    (review check_d543a621503f_6 s allSeen xs = negative check_d543a621503f_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d543a621503f_6 xs = .no) :=
  ⟨positive_iff check_d543a621503f_6 s allSeen xs, negative_iff check_d543a621503f_6 s allSeen xs⟩
example : tests check_d543a621503f_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第三十一条（节选）　有关部门应当广泛听取社会各界的意见，改进无障碍环境建设工作。
义务履行逐份记录核对
-/
def check_5a223fca4f85_31 : Rule :=
  ⟨"有关部门", .duty, "广泛听取社会各界的意见，改进无障碍环境建设工作"⟩
theorem rule_5a223fca4f85_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_5a223fca4f85_31 s allSeen xs = positive check_5a223fca4f85_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5a223fca4f85_31 x) ∧
    (review check_5a223fca4f85_31 s allSeen xs = negative check_5a223fca4f85_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5a223fca4f85_31 xs = .no) :=
  ⟨positive_iff check_5a223fca4f85_31 s allSeen xs, negative_iff check_5a223fca4f85_31 s allSeen xs⟩
example : tests check_5a223fca4f85_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第三十二条（节选）　渡口渡船所有人、经营人应当为渡船投保承运人责任保险或者取得相应的财务担保。
义务履行逐份记录核对
-/
def check_44737141bb83_32 : Rule :=
  ⟨"渡口渡船所有人、经营人", .duty, "为渡船投保承运人责任保险或者取得相应的财务担保"⟩
theorem rule_44737141bb83_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_44737141bb83_32 s allSeen xs = positive check_44737141bb83_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_44737141bb83_32 x) ∧
    (review check_44737141bb83_32 s allSeen xs = negative check_44737141bb83_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_44737141bb83_32 xs = .no) :=
  ⟨positive_iff check_44737141bb83_32 s allSeen xs, negative_iff check_44737141bb83_32 s allSeen xs⟩
example : tests check_44737141bb83_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第十条（节选）　各地、各部门应当把法制宣传教育作为社会主义精神文明建设和民主法制建设的重要组成部分，建立健全法制宣传教育工作责任制，实行领导负责制。
义务履行逐份记录核对
-/
def check_cfff438c4e64_10 : Rule :=
  ⟨"各地、各部门", .duty, "把法制宣传教育作为社会主义精神文明建设和民主法制建设的重要组成部分，建立健全法制宣传教育工作责任制，实行领导负责制"⟩
theorem rule_cfff438c4e64_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_cfff438c4e64_10 s allSeen xs = positive check_cfff438c4e64_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cfff438c4e64_10 x) ∧
    (review check_cfff438c4e64_10 s allSeen xs = negative check_cfff438c4e64_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cfff438c4e64_10 xs = .no) :=
  ⟨positive_iff check_cfff438c4e64_10 s allSeen xs, negative_iff check_cfff438c4e64_10 s allSeen xs⟩
example : tests check_cfff438c4e64_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第五十九条（节选）　业主委员会或者物业服务企业应当将收益和使用情况每半年公示一次。
义务履行逐份记录核对
-/
def check_6f620ce6e5e2_59 : Rule :=
  ⟨"业主委员会或者物业服务企业", .duty, "将收益和使用情况每半年公示一次"⟩
theorem rule_6f620ce6e5e2_59 (s allSeen : Fact) (xs : List Entry) :
    (review check_6f620ce6e5e2_59 s allSeen xs = positive check_6f620ce6e5e2_59.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6f620ce6e5e2_59 x) ∧
    (review check_6f620ce6e5e2_59 s allSeen xs = negative check_6f620ce6e5e2_59.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6f620ce6e5e2_59 xs = .no) :=
  ⟨positive_iff check_6f620ce6e5e2_59 s allSeen xs, negative_iff check_6f620ce6e5e2_59 s allSeen xs⟩
example : tests check_6f620ce6e5e2_59 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第二十三条（节选）　机关、企业事业单位、社会团体以及其他组织应当厉行节约、文明餐饮；
义务履行逐份记录核对
-/
def check_65e1f07e5d9b_23 : Rule :=
  ⟨"机关、企业事业单位、社会团体以及其他组织", .duty, "厉行节约、文明餐饮"⟩
theorem rule_65e1f07e5d9b_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_65e1f07e5d9b_23 s allSeen xs = positive check_65e1f07e5d9b_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_65e1f07e5d9b_23 x) ∧
    (review check_65e1f07e5d9b_23 s allSeen xs = negative check_65e1f07e5d9b_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_65e1f07e5d9b_23 xs = .no) :=
  ⟨positive_iff check_65e1f07e5d9b_23 s allSeen xs, negative_iff check_65e1f07e5d9b_23 s allSeen xs⟩
example : tests check_65e1f07e5d9b_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第十七条（节选）　工会、共青团、妇联、科协、残联、红十字会、贸促会、工商联、法学会等团体和消保委等社会组织应当发挥各自的组织优势，依法开展矛盾纠纷多元化解工作。
义务履行逐份记录核对
-/
def check_0c592052d1b8_17 : Rule :=
  ⟨"工会、共青团、妇联、科协、残联、红十字会、贸促会、工商联、法学会等团体和消保委等社会组织", .duty, "发挥各自的组织优势，依法开展矛盾纠纷多元化解工作"⟩
theorem rule_0c592052d1b8_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_0c592052d1b8_17 s allSeen xs = positive check_0c592052d1b8_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0c592052d1b8_17 x) ∧
    (review check_0c592052d1b8_17 s allSeen xs = negative check_0c592052d1b8_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0c592052d1b8_17 xs = .no) :=
  ⟨positive_iff check_0c592052d1b8_17 s allSeen xs, negative_iff check_0c592052d1b8_17 s allSeen xs⟩
example : tests check_0c592052d1b8_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第十四条（节选）　职业学校、职业培训机构及其他教育机构，应当面向城镇劳动者开展以就业为导向的科技教育与职业培训，提高在职职工的学习能力、职业技能和技术创新能力，增强失业人员的就业能力、创业能力和适应职业变化的能力。
义务履行逐份记录核对
-/
def check_3e9b7ef3c1a1_14 : Rule :=
  ⟨"职业学校、职业培训机构及其他教育机构", .duty, "面向城镇劳动者开展以就业为导向的科技教育与职业培训，提高在职职工的学习能力、职业技能和技术创新能力，增强失业人员的就业能力、创业能力和适应职业变化的能力"⟩
theorem rule_3e9b7ef3c1a1_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_3e9b7ef3c1a1_14 s allSeen xs = positive check_3e9b7ef3c1a1_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3e9b7ef3c1a1_14 x) ∧
    (review check_3e9b7ef3c1a1_14 s allSeen xs = negative check_3e9b7ef3c1a1_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3e9b7ef3c1a1_14 xs = .no) :=
  ⟨positive_iff check_3e9b7ef3c1a1_14 s allSeen xs, negative_iff check_3e9b7ef3c1a1_14 s allSeen xs⟩
example : tests check_3e9b7ef3c1a1_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第十五条（节选）　税务机关、外汇管理等单位应当为服务贸易等项目对外支付税务备案提供便利，实现税务机关、外汇管理单位和付汇银行备案信息电子化传递，提高付汇业务办理效率。
义务履行逐份记录核对
-/
def check_10edd4804f41_15 : Rule :=
  ⟨"税务机关、外汇管理等单位", .duty, "为服务贸易等项目对外支付税务备案提供便利，实现税务机关、外汇管理单位和付汇银行备案信息电子化传递，提高付汇业务办理效率"⟩
theorem rule_10edd4804f41_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_10edd4804f41_15 s allSeen xs = positive check_10edd4804f41_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_10edd4804f41_15 x) ∧
    (review check_10edd4804f41_15 s allSeen xs = negative check_10edd4804f41_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_10edd4804f41_15 xs = .no) :=
  ⟨positive_iff check_10edd4804f41_15 s allSeen xs, negative_iff check_10edd4804f41_15 s allSeen xs⟩
example : tests check_10edd4804f41_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第三十二条（节选）　教育、人力资源和社会保障等部门可以采取助学、奖学或者职业培训补贴等方式，资助代表性传承人授徒传艺。
可选行为逐份记录核对
-/
def check_116bace29055_32 : Rule :=
  ⟨"教育、人力资源和社会保障等部门", .permission, "采取助学、奖学或者职业培训补贴等方式，资助代表性传承人授徒传艺"⟩
theorem rule_116bace29055_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_116bace29055_32 s allSeen xs = positive check_116bace29055_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_116bace29055_32 x) ∧
    (review check_116bace29055_32 s allSeen xs = negative check_116bace29055_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_116bace29055_32 xs = .no) :=
  ⟨positive_iff check_116bace29055_32 s allSeen xs, negative_iff check_116bace29055_32 s allSeen xs⟩
example : tests check_116bace29055_32 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第四十七条（节选）　县级以上人民政府审计机关应当在本级人民代表大会常务委员会举行会议听取和审议审计工作报告的三十日前，将审计工作报告等相关材料提交本级人民代表大会财政经济委员会、常务委员会预算工作委员会。
义务履行逐份记录核对
-/
def check_3bed69c150c6_47 : Rule :=
  ⟨"县级以上人民政府审计机关", .duty, "在本级人民代表大会常务委员会举行会议听取和审议审计工作报告的三十日前，将审计工作报告等相关材料提交本级人民代表大会财政经济委员会、常务委员会预算工作委员会"⟩
theorem rule_3bed69c150c6_47 (s allSeen : Fact) (xs : List Entry) :
    (review check_3bed69c150c6_47 s allSeen xs = positive check_3bed69c150c6_47.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3bed69c150c6_47 x) ∧
    (review check_3bed69c150c6_47 s allSeen xs = negative check_3bed69c150c6_47.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3bed69c150c6_47 xs = .no) :=
  ⟨positive_iff check_3bed69c150c6_47 s allSeen xs, negative_iff check_3bed69c150c6_47 s allSeen xs⟩
example : tests check_3bed69c150c6_47 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
