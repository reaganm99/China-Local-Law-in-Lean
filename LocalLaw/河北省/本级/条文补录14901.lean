import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第五十四条（节选）　林业和草原、应急管理部门和公安机关应当按照规定开展火灾调查,对火灾发生原因、肇事者、事故责任、损失情况进行调查、评估,并向本级人民政府提交调查报告和处理意见建议。
明示主体的整句履行义务
-/
def check_53829ec33b70_54 : Rule :=
  ⟨"林业和草原、应急管理部门和公安机关", "林业和草原、应急管理部门和公安机关", "", "按照规定开展火灾调查,对火灾发生原因、肇事者、事故责任、损失情况进行调查、评估,并向本级人民政府提交调查报告和处理意见建议", .duty⟩
theorem rule_53829ec33b70_54 (e : Evidence) :
    review check_53829ec33b70_54 e = outcome check_53829ec33b70_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_53829ec33b70_54.context = .yes ∧ e.party check_53829ec33b70_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53829ec33b70_54.action = .yes ∧ qualification check_53829ec33b70_54 e = .yes :=
  review_iff check_53829ec33b70_54 e
example : tests check_53829ec33b70_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第六条（节选）　代表应当坚持以人民为中心的发展思想，忠实代表人民的利益和意志，通过专题调研、视察、代表小组活动和座谈、走访等多种形式，深入基层、结合实际，了解全省和本行政区域内的重要社情民意，听取原选举单位和人民群众的意见和要求，在此基础上认真提出明确具体的建议、批评和意见，努力做到民有所呼、我有所应，充分发挥代表作为党和国家联系人民群众的桥梁纽带作用。
明示主体的整句履行义务
-/
def check_4a7ff8c618e2_6 : Rule :=
  ⟨"代表", "代表", "", "坚持以人民为中心的发展思想，忠实代表人民的利益和意志，通过专题调研、视察、代表小组活动和座谈、走访等多种形式，深入基层、结合实际，了解全省和本行政区域内的重要社情民意，听取原选举单位和人民群众的意见和要求，在此基础上认真提出明确具体的建议、批评和意见，努力做到民有所呼、我有所应，充分发挥代表作为党和国家联系人民群众的桥梁纽带作用", .duty⟩
theorem rule_4a7ff8c618e2_6 (e : Evidence) :
    review check_4a7ff8c618e2_6 e = outcome check_4a7ff8c618e2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a7ff8c618e2_6.context = .yes ∧ e.party check_4a7ff8c618e2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a7ff8c618e2_6.action = .yes ∧ qualification check_4a7ff8c618e2_6 e = .yes :=
  review_iff check_4a7ff8c618e2_6 e
example : tests check_4a7ff8c618e2_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第二十五条（节选）　当地人民政府公安机关交通管理部门应当及时办理。
明示主体的整句履行义务
-/
def check_9a942f8bab6c_25 : Rule :=
  ⟨"当地人民政府公安机关交通管理部门", "当地人民政府公安机关交通管理部门", "", "及时办理", .duty⟩
theorem rule_9a942f8bab6c_25 (e : Evidence) :
    review check_9a942f8bab6c_25 e = outcome check_9a942f8bab6c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a942f8bab6c_25.context = .yes ∧ e.party check_9a942f8bab6c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a942f8bab6c_25.action = .yes ∧ qualification check_9a942f8bab6c_25 e = .yes :=
  review_iff check_9a942f8bab6c_25 e
example : tests check_9a942f8bab6c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第六十四条（节选）　收集、贮存、运输、利用、处置危险废物的单位应当按照国家有关规定，投保环境污染责任强制保险，提高对环境污染事故的赔付能力。
明示主体的整句履行义务
-/
def check_9283ed4b6456_64 : Rule :=
  ⟨"收集、贮存、运输、利用、处置危险废物的单位", "收集、贮存、运输、利用、处置危险废物的单位", "", "按照国家有关规定，投保环境污染责任强制保险，提高对环境污染事故的赔付能力", .duty⟩
theorem rule_9283ed4b6456_64 (e : Evidence) :
    review check_9283ed4b6456_64 e = outcome check_9283ed4b6456_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_9283ed4b6456_64.context = .yes ∧ e.party check_9283ed4b6456_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9283ed4b6456_64.action = .yes ∧ qualification check_9283ed4b6456_64 e = .yes :=
  review_iff check_9283ed4b6456_64 e
example : tests check_9283ed4b6456_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第三十四条（节选）　拟征收土地的所有权人、使用权人应当在征地补偿安置公告规定的期限内，持相关不动产权属证明材料到公告指定的地点办理补偿登记。
明示主体的整句履行义务
-/
def check_ee9f3207d4c1_34 : Rule :=
  ⟨"拟征收土地的所有权人、使用权人", "拟征收土地的所有权人、使用权人", "", "在征地补偿安置公告规定的期限内，持相关不动产权属证明材料到公告指定的地点办理补偿登记", .duty⟩
theorem rule_ee9f3207d4c1_34 (e : Evidence) :
    review check_ee9f3207d4c1_34 e = outcome check_ee9f3207d4c1_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee9f3207d4c1_34.context = .yes ∧ e.party check_ee9f3207d4c1_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee9f3207d4c1_34.action = .yes ∧ qualification check_ee9f3207d4c1_34 e = .yes :=
  review_iff check_ee9f3207d4c1_34 e
example : tests check_ee9f3207d4c1_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第五十六条（节选）　企业事业单位和其他生产经营者、公民应当配合政府及其有关部门采取的重污染天气应急响应措施。
明示主体的整句履行义务
-/
def check_72943cdb3206_56 : Rule :=
  ⟨"企业事业单位和其他生产经营者、公民", "企业事业单位和其他生产经营者、公民", "", "配合政府及其有关部门采取的重污染天气应急响应措施", .duty⟩
theorem rule_72943cdb3206_56 (e : Evidence) :
    review check_72943cdb3206_56 e = outcome check_72943cdb3206_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_72943cdb3206_56.context = .yes ∧ e.party check_72943cdb3206_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72943cdb3206_56.action = .yes ∧ qualification check_72943cdb3206_56 e = .yes :=
  review_iff check_72943cdb3206_56 e
example : tests check_72943cdb3206_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第二十九条（节选）　医院和其他医疗单位应当为教师就诊、住院和转院提供方便。
明示主体的整句履行义务
-/
def check_63b1c111e238_29 : Rule :=
  ⟨"医院和其他医疗单位", "医院和其他医疗单位", "", "为教师就诊、住院和转院提供方便", .duty⟩
theorem rule_63b1c111e238_29 (e : Evidence) :
    review check_63b1c111e238_29 e = outcome check_63b1c111e238_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_63b1c111e238_29.context = .yes ∧ e.party check_63b1c111e238_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63b1c111e238_29.action = .yes ∧ qualification check_63b1c111e238_29 e = .yes :=
  review_iff check_63b1c111e238_29 e
example : tests check_63b1c111e238_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第十一条（节选）　公安机关交通管理部门应当提供网络查询、手机短信查询、电话查询和交通警察帮助查询等方式，方便有关单位和个人查询交通安全信息。
明示主体的整句履行义务
-/
def check_50416c5d08e1_11 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "提供网络查询、手机短信查询、电话查询和交通警察帮助查询等方式，方便有关单位和个人查询交通安全信息", .duty⟩
theorem rule_50416c5d08e1_11 (e : Evidence) :
    review check_50416c5d08e1_11 e = outcome check_50416c5d08e1_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_50416c5d08e1_11.context = .yes ∧ e.party check_50416c5d08e1_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50416c5d08e1_11.action = .yes ∧ qualification check_50416c5d08e1_11 e = .yes :=
  review_iff check_50416c5d08e1_11 e
example : tests check_50416c5d08e1_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第三十二条（节选）　乡、镇人民政府、街道办事处、村民委员会、居民委员会和学校、医院、商场、旅游景区、交通枢纽、文化体育场（馆）、社区等人员密集场所的管理单位应当确定气象灾害防御协理员、信息员或者联络员。
明示主体的整句履行义务
-/
def check_4f4e48859405_32 : Rule :=
  ⟨"乡、镇人民政府、街道办事处、村民委员会、居民委员会和学校、医院、商场、旅游景区、交通枢纽、文化体育场（馆）、社区等人员密集场所的管理单位", "乡、镇人民政府、街道办事处、村民委员会、居民委员会和学校、医院、商场、旅游景区、交通枢纽、文化体育场（馆）、社区等人员密集场所的管理单位", "", "确定气象灾害防御协理员、信息员或者联络员", .duty⟩
theorem rule_4f4e48859405_32 (e : Evidence) :
    review check_4f4e48859405_32 e = outcome check_4f4e48859405_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f4e48859405_32.context = .yes ∧ e.party check_4f4e48859405_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f4e48859405_32.action = .yes ∧ qualification check_4f4e48859405_32 e = .yes :=
  review_iff check_4f4e48859405_32 e
example : tests check_4f4e48859405_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第二十条（节选）　县（市、区）人民政府卫生健康主管部门应当会同城市管理、公安、交通运输、电力等部门合理设置流动献血车道路停放点及其指示牌，为流动献血车的通行、供电、停放以及献血宣传等活动提供支持。
明示主体的整句履行义务
-/
def check_f605177db084_20 : Rule :=
  ⟨"县（市、区）人民政府卫生健康主管部门", "县（市、区）人民政府卫生健康主管部门", "", "会同城市管理、公安、交通运输、电力等部门合理设置流动献血车道路停放点及其指示牌，为流动献血车的通行、供电、停放以及献血宣传等活动提供支持", .duty⟩
theorem rule_f605177db084_20 (e : Evidence) :
    review check_f605177db084_20 e = outcome check_f605177db084_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f605177db084_20.context = .yes ∧ e.party check_f605177db084_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f605177db084_20.action = .yes ∧ qualification check_f605177db084_20 e = .yes :=
  review_iff check_f605177db084_20 e
example : tests check_f605177db084_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第四十二条（节选）　信用主体有权知晓自身信用信息的归集、使用等情况，以及本人信用报告载明的信息来源和变动理由。
明示主体的整句行使权利
-/
def check_c80fa973b298_42 : Rule :=
  ⟨"信用主体", "信用主体", "", "知晓自身信用信息的归集、使用等情况，以及本人信用报告载明的信息来源和变动理由", .right⟩
theorem rule_c80fa973b298_42 (e : Evidence) :
    review check_c80fa973b298_42 e = outcome check_c80fa973b298_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_c80fa973b298_42.context = .yes ∧ e.party check_c80fa973b298_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c80fa973b298_42.action = .yes ∧ qualification check_c80fa973b298_42 e = .yes :=
  review_iff check_c80fa973b298_42 e
example : tests check_c80fa973b298_42 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第三十八条（节选）　白洋淀流域县级以上人民政府应当根据区域卫生规划，合理布局、建设、运行、管理医疗废物集中处置设施，加强对医疗废物收集、贮存、运输、处置的监督管理，防止污染环境。
明示主体的整句履行义务
-/
def check_907bf1a50a3d_38 : Rule :=
  ⟨"白洋淀流域县级以上人民政府", "白洋淀流域县级以上人民政府", "", "根据区域卫生规划，合理布局、建设、运行、管理医疗废物集中处置设施，加强对医疗废物收集、贮存、运输、处置的监督管理，防止污染环境", .duty⟩
theorem rule_907bf1a50a3d_38 (e : Evidence) :
    review check_907bf1a50a3d_38 e = outcome check_907bf1a50a3d_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_907bf1a50a3d_38.context = .yes ∧ e.party check_907bf1a50a3d_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_907bf1a50a3d_38.action = .yes ∧ qualification check_907bf1a50a3d_38 e = .yes :=
  review_iff check_907bf1a50a3d_38 e
example : tests check_907bf1a50a3d_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
