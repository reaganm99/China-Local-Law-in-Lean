import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第二十五条（节选）　县级以上人民政府可以通过参股、奖补等形式，支持社会资本发起设立股权和创业投资基金，参与投资中小企业。
许可条件与方式
-/
def check_b953d58365b5_25 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过参股、奖补等形式", "支持社会资本发起设立股权和创业投资基金，参与投资中小企业"⟩
theorem rule_b953d58365b5_25 (e : Evidence) :
    review check_b953d58365b5_25 e = .allowed ↔ established check_b953d58365b5_25 e :=
  established_iff check_b953d58365b5_25 e
example : tests check_b953d58365b5_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第五十八条（节选）　县级以上人民政府可以定期委托第三方机构开展本区域中小企业发展环境评估，评估结果向社会公布。
许可条件与完整事项
-/
def check_b953d58365b5_58 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "定期委托第三方机构开展本区域中小企业发展环境评估，评估结果向社会公布"⟩
theorem rule_b953d58365b5_58 (e : Evidence) :
    review check_b953d58365b5_58 e = .allowed ↔ established check_b953d58365b5_58 e :=
  established_iff check_b953d58365b5_58 e
example : tests check_b953d58365b5_58 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第四十一条（节选）　县级以上人民政府人力资源和社会保障主管部门可以依托社会组织、人力资源服务机构、职业培训机构等开展人力资源服务行业从业人员培训，提升从业人员专业化、职业化水平。
许可条件与完整事项
-/
def check_c2c209d22cd7_41 : Rule := ⟨.may, none, some "县级以上人民政府人力资源和社会保障主管部门", .none, "依托社会组织、人力资源服务机构、职业培训机构等开展人力资源服务行业从业人员培训，提升从业人员专业化、职业化水平"⟩
theorem rule_c2c209d22cd7_41 (e : Evidence) :
    review check_c2c209d22cd7_41 e = .allowed ↔ established check_c2c209d22cd7_41 e :=
  established_iff check_c2c209d22cd7_41 e
example : tests check_c2c209d22cd7_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第十一条（节选）　主任会议可以委托常务委员会办公厅、工作委员会拟订议案草案，并委托其向常务委员会会议作说明。
许可条件与完整事项
-/
def check_5b9d75f7c1e4_11 : Rule := ⟨.may, none, some "主任会议", .none, "委托常务委员会办公厅、工作委员会拟订议案草案，并委托其向常务委员会会议作说明"⟩
theorem rule_5b9d75f7c1e4_11 (e : Evidence) :
    review check_5b9d75f7c1e4_11 e = .allowed ↔ established check_5b9d75f7c1e4_11 e :=
  established_iff check_5b9d75f7c1e4_11 e
example : tests check_5b9d75f7c1e4_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第二十二条（节选）　主任会议可以决定将工作报告交有关的专门委员会审议，提出意见。
许可条件与完整事项
-/
def check_5b9d75f7c1e4_22 : Rule := ⟨.may, none, some "主任会议", .none, "决定将工作报告交有关的专门委员会审议，提出意见"⟩
theorem rule_5b9d75f7c1e4_22 (e : Evidence) :
    review check_5b9d75f7c1e4_22 e = .allowed ↔ established check_5b9d75f7c1e4_22 e :=
  established_iff check_5b9d75f7c1e4_22 e
example : tests check_5b9d75f7c1e4_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第八条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_c00bf9c04d49_8 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_c00bf9c04d49_8 (e : Evidence) :
    review check_c00bf9c04d49_8 e = .allowed ↔ established check_c00bf9c04d49_8 e :=
  established_iff check_c00bf9c04d49_8 e
example : tests check_c00bf9c04d49_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第十六条（节选）　主席团可以召开省人民代表大会全体会议进行大会发言，就议案和有关报告听取代表意见。
许可条件与完整事项
-/
def check_c00bf9c04d49_16 : Rule := ⟨.may, none, some "主席团", .none, "召开省人民代表大会全体会议进行大会发言，就议案和有关报告听取代表意见"⟩
theorem rule_c00bf9c04d49_16 (e : Evidence) :
    review check_c00bf9c04d49_16 e = .allowed ↔ established check_c00bf9c04d49_16 e :=
  established_iff check_c00bf9c04d49_16 e
example : tests check_c00bf9c04d49_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第十八条（节选）　企业工会根据工作需要，可以在分公司（厂）、车间（科室）建立分公司（厂）、车间（科室）工会委员会。
许可条件与完整事项
-/
def check_12f2dd1ceadb_18 : Rule := ⟨.may, some "企业工会根据工作需要", none, .none, "在分公司（厂）、车间（科室）建立分公司（厂）、车间（科室）工会委员会"⟩
theorem rule_12f2dd1ceadb_18 (e : Evidence) :
    review check_12f2dd1ceadb_18 e = .allowed ↔ established check_12f2dd1ceadb_18 e :=
  established_iff check_12f2dd1ceadb_18 e
example : tests check_12f2dd1ceadb_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第三十八条（节选）　传统村落所在地集体经济组织可以利用传统建筑、自然资源发展乡村旅游，鼓励当地村（居）民从事旅游经营等相关活动，明确当地村（居）民合法权益的保障措施。
许可条件与完整事项
-/
def check_ec49ceb88006_38 : Rule := ⟨.may, none, some "传统村落所在地集体经济组织", .none, "利用传统建筑、自然资源发展乡村旅游，鼓励当地村（居）民从事旅游经营等相关活动，明确当地村（居）民合法权益的保障措施"⟩
theorem rule_ec49ceb88006_38 (e : Evidence) :
    review check_ec49ceb88006_38 e = .allowed ↔ established check_ec49ceb88006_38 e :=
  established_iff check_ec49ceb88006_38 e
example : tests check_ec49ceb88006_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第五条（节选）　省人民政府有关主管部门和设区的市人民政府根据需要，可以发布本行业、本地区的科技成果目录和重点科技成果转化项目指南。
许可条件与完整事项
-/
def check_496b06ea21d0_5 : Rule := ⟨.may, some "省人民政府有关主管部门和设区的市人民政府根据需要", none, .none, "发布本行业、本地区的科技成果目录和重点科技成果转化项目指南"⟩
theorem rule_496b06ea21d0_5 (e : Evidence) :
    review check_496b06ea21d0_5 e = .allowed ↔ established check_496b06ea21d0_5 e :=
  established_iff check_496b06ea21d0_5 e
example : tests check_496b06ea21d0_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第二十条（节选）　公路发生坍塌、隆起、损毁等严重影响公路通行、交通安全需要应急养护的情形，公路养护责任单位可以委托符合条件的养护作业单位实施应急养护。
许可条件与完整事项
-/
def check_831da815302e_20 : Rule := ⟨.may, some "公路发生坍塌、隆起、损毁等严重影响公路通行、交通安全需要应急养护的情形", some "公路养护责任单位", .none, "委托符合条件的养护作业单位实施应急养护"⟩
theorem rule_831da815302e_20 (e : Evidence) :
    review check_831da815302e_20 e = .allowed ↔ established check_831da815302e_20 e :=
  established_iff check_831da815302e_20 e
example : tests check_831da815302e_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第二十七条（节选）　抚恤优待对象较多和驻军相对集中地区的人民政府可以根据实际情况，规定具体优待办法。
许可条件与依据
-/
def check_4fc0fa2ae057_27 : Rule := ⟨.may, none, some "抚恤优待对象较多和驻军相对集中地区的人民政府", .basis "根据实际情况", "规定具体优待办法"⟩
theorem rule_4fc0fa2ae057_27 (e : Evidence) :
    review check_4fc0fa2ae057_27 e = .allowed ↔ established check_4fc0fa2ae057_27 e :=
  established_iff check_4fc0fa2ae057_27 e
example : tests check_4fc0fa2ae057_27 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第四十条（节选）　县级以上人民政府可以采取保险费补贴等措施支持发展农作物种子生产保险，保障农作物种子生产者的利益。
许可条件与完整事项
-/
def check_71ae564d8fc3_40 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "采取保险费补贴等措施支持发展农作物种子生产保险，保障农作物种子生产者的利益"⟩
theorem rule_71ae564d8fc3_40 (e : Evidence) :
    review check_71ae564d8fc3_40 e = .allowed ↔ established check_71ae564d8fc3_40 e :=
  established_iff check_71ae564d8fc3_40 e
example : tests check_71ae564d8fc3_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第十一条（节选）　农民专业合作社自愿联合组成农民专业合作社联合社的，可以向市场监督管理部门申请设立登记，按照法律、法规和章程的规定开展生产经营活动。
许可条件与完整事项
-/
def check_b3e0c991adfe_11 : Rule := ⟨.may, some "农民专业合作社自愿联合组成农民专业合作社联合社的", none, .none, "向市场监督管理部门申请设立登记，按照法律、法规和章程的规定开展生产经营活动"⟩
theorem rule_b3e0c991adfe_11 (e : Evidence) :
    review check_b3e0c991adfe_11 e = .allowed ↔ established check_b3e0c991adfe_11 e :=
  established_iff check_b3e0c991adfe_11 e
example : tests check_b3e0c991adfe_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第二十五条（节选）　监督检查部门调查处理不正当竞争行为时，可以根据案件需要听取有关行业组织的意见，考量行业特性、交易习惯等因素。
许可条件与依据
-/
def check_d7b7cc1a341d_25 : Rule := ⟨.may, some "监督检查部门调查处理不正当竞争行为时", none, .basis "根据案件需要听取有关行业组织的意见", "考量行业特性、交易习惯等因素"⟩
theorem rule_d7b7cc1a341d_25 (e : Evidence) :
    review check_d7b7cc1a341d_25 e = .allowed ↔ established check_d7b7cc1a341d_25 e :=
  established_iff check_d7b7cc1a341d_25 e
example : tests check_d7b7cc1a341d_25 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第三十八条（节选）　国家安全机关根据反间谍工作需要，可以依法对单位、个人安装使用的卫星地面接收设施开展电子查验，防范、发现和查处利用卫星地面接收设施从事危害国家安全的活动。
许可条件与完整事项
-/
def check_a2d805f53855_38 : Rule := ⟨.may, some "国家安全机关根据反间谍工作需要", none, .none, "依法对单位、个人安装使用的卫星地面接收设施开展电子查验，防范、发现和查处利用卫星地面接收设施从事危害国家安全的活动"⟩
theorem rule_a2d805f53855_38 (e : Evidence) :
    review check_a2d805f53855_38 e = .allowed ↔ established check_a2d805f53855_38 e :=
  established_iff check_a2d805f53855_38 e
example : tests check_a2d805f53855_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第三十四条（节选）　选民居住比较集中的，可以召开选举大会，进行选举；
许可条件与完整事项
-/
def check_a29e12877af3_34 : Rule := ⟨.may, some "选民居住比较集中的", none, .none, "召开选举大会，进行选举"⟩
theorem rule_a29e12877af3_34 (e : Evidence) :
    review check_a29e12877af3_34 e = .allowed ↔ established check_a29e12877af3_34 e :=
  established_iff check_a29e12877af3_34 e
example : tests check_a29e12877af3_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2
原文节选
第十六条（节选）　设区的市和（县、区）人民代表大会常务委员会可以根据本规定，结合本地实际，制定具体办法。
许可条件与完整事项
-/
def check_fb2e093ab1c9_16 : Rule := ⟨.may, none, some "设区的市和（县、区）人民代表大会常务委员会", .none, "根据本规定，结合本地实际，制定具体办法"⟩
theorem rule_fb2e093ab1c9_16 (e : Evidence) :
    review check_fb2e093ab1c9_16 e = .allowed ↔ established check_fb2e093ab1c9_16 e :=
  established_iff check_fb2e093ab1c9_16 e
example : tests check_fb2e093ab1c9_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第六十五条（节选）　省人民政府可以向所辖城市派驻城乡规划督察员，对派驻地城乡规划的实施情况进行监督检查。
许可条件与完整事项
-/
def check_e1b3cf9d3cad_65 : Rule := ⟨.may, none, some "省人民政府", .none, "向所辖城市派驻城乡规划督察员，对派驻地城乡规划的实施情况进行监督检查"⟩
theorem rule_e1b3cf9d3cad_65 (e : Evidence) :
    review check_e1b3cf9d3cad_65 e = .allowed ↔ established check_e1b3cf9d3cad_65 e :=
  established_iff check_e1b3cf9d3cad_65 e
example : tests check_e1b3cf9d3cad_65 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第十四条（节选）　逾期未付清的，土地主管部门有权解除合同，已收定金不予退还。
行使条件与完整事项
-/
def check_0a05f7f7fd9a_14 : Rule := ⟨.right, some "逾期未付清的", some "土地主管部门", .none, "解除合同，已收定金不予退还"⟩
theorem rule_0a05f7f7fd9a_14 (e : Evidence) :
    review check_0a05f7f7fd9a_14 e = .entitled ↔ established check_0a05f7f7fd9a_14 e :=
  established_iff check_0a05f7f7fd9a_14 e
example : tests check_0a05f7f7fd9a_14 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第五十二条（节选）　省人民政府可以根据国家大气环境质量标准和大气污染物排放标准，结合本省大气环境质量目标及经济、技术条件，制定严于国家标准的地方标准。
许可条件与依据
-/
def check_22c0a992b1de_52 : Rule := ⟨.may, none, some "省人民政府", .basis "根据国家大气环境质量标准和大气污染物排放标准", "结合本省大气环境质量目标及经济、技术条件，制定严于国家标准的地方标准"⟩
theorem rule_22c0a992b1de_52 (e : Evidence) :
    review check_22c0a992b1de_52 e = .allowed ↔ established check_22c0a992b1de_52 e :=
  established_iff check_22c0a992b1de_52 e
example : tests check_22c0a992b1de_52 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第七条（节选）　根据工作需要，各级安全生产委员会可以设立专业委员会，对特定重点行业、领域安全生产工作统筹协调指导。
许可条件与完整事项
-/
def check_3dc590c7f321_7 : Rule := ⟨.may, some "根据工作需要", some "各级安全生产委员会", .none, "设立专业委员会，对特定重点行业、领域安全生产工作统筹协调指导"⟩
theorem rule_3dc590c7f321_7 (e : Evidence) :
    review check_3dc590c7f321_7 e = .allowed ↔ established check_3dc590c7f321_7 e :=
  established_iff check_3dc590c7f321_7 e
example : tests check_3dc590c7f321_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第十三条（节选）　人民代表大会闭会期间，县级以上的地方各级人民代表大会代表可以应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议、原选举单位的人民代表大会会议及常务委员会会议，参加本级人民代表大会常务委员会、受委托的原选举单位的人民代表大会常务委员会组织的执法检查和其他活动。
许可条件与完整事项
-/
def check_edbfb52739d6_13 : Rule := ⟨.may, some "人民代表大会闭会期间", some "县级以上的地方各级人民代表大会代表", .none, "应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议、原选举单位的人民代表大会会议及常务委员会会议，参加本级人民代表大会常务委员会、受委托的原选举单位的人民代表大会常务委员会组织的执法检查和其他活动"⟩
theorem rule_edbfb52739d6_13 (e : Evidence) :
    review check_edbfb52739d6_13 e = .allowed ↔ established check_edbfb52739d6_13 e :=
  established_iff check_edbfb52739d6_13 e
example : tests check_edbfb52739d6_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第六条（节选）　县级以上人民代表大会常务委员会可以通过听取专项工作报告、开展执法检查、督促办理人大代表建议等方式，加强对台湾同胞投资合法权益保护工作情况的监督。
许可条件与方式
-/
def check_287fae14f6aa_6 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", .method "通过听取专项工作报告、开展执法检查、督促办理人大代表建议等方式", "加强对台湾同胞投资合法权益保护工作情况的监督"⟩
theorem rule_287fae14f6aa_6 (e : Evidence) :
    review check_287fae14f6aa_6 e = .allowed ↔ established check_287fae14f6aa_6 e :=
  established_iff check_287fae14f6aa_6 e
example : tests check_287fae14f6aa_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第十二条（节选）　台湾同胞投资企业可以公平参与政府采购，按照规定参与政府购买公共服务活动。
许可条件与完整事项
-/
def check_287fae14f6aa_12 : Rule := ⟨.may, none, some "台湾同胞投资企业", .none, "公平参与政府采购，按照规定参与政府购买公共服务活动"⟩
theorem rule_287fae14f6aa_12 (e : Evidence) :
    review check_287fae14f6aa_12 e = .allowed ↔ established check_287fae14f6aa_12 e :=
  established_iff check_287fae14f6aa_12 e
example : tests check_287fae14f6aa_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第十四条（节选）　经有关金融监管部门批准，台湾地区金融机构可以在本省设立银行、保险、证券、基金和期货公司等金融机构。
许可条件与完整事项
-/
def check_287fae14f6aa_14 : Rule := ⟨.may, some "经有关金融监管部门批准", some "台湾地区金融机构", .none, "在本省设立银行、保险、证券、基金和期货公司等金融机构"⟩
theorem rule_287fae14f6aa_14 (e : Evidence) :
    review check_287fae14f6aa_14 e = .allowed ↔ established check_287fae14f6aa_14 e :=
  established_iff check_287fae14f6aa_14 e
example : tests check_287fae14f6aa_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第十八条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以决定将报告交有关专门委员会审议。
许可条件与完整事项
-/
def check_269aa5382a83_18 : Rule := ⟨.may, some "常务委员会听取和审议专项工作报告前", some "主任会议", .none, "决定将报告交有关专门委员会审议"⟩
theorem rule_269aa5382a83_18 (e : Evidence) :
    review check_269aa5382a83_18 e = .allowed ↔ established check_269aa5382a83_18 e :=
  established_iff check_269aa5382a83_18 e
example : tests check_269aa5382a83_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第二十八条（节选）　根据工作需要，人民代表大会财政经济委员会可以听取本级人民政府有关部门关于国民经济运行情况的汇报，对经济形势进行分析。
许可条件与完整事项
-/
def check_269aa5382a83_28 : Rule := ⟨.may, some "根据工作需要", some "人民代表大会财政经济委员会", .none, "听取本级人民政府有关部门关于国民经济运行情况的汇报，对经济形势进行分析"⟩
theorem rule_269aa5382a83_28 (e : Evidence) :
    review check_269aa5382a83_28 e = .allowed ↔ established check_269aa5382a83_28 e :=
  established_iff check_269aa5382a83_28 e
example : tests check_269aa5382a83_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第四十条（节选）　执法检查时，可以邀请有关专家参与，提供相关咨询和专业意见。
许可条件与完整事项
-/
def check_269aa5382a83_40 : Rule := ⟨.may, some "执法检查时", none, .none, "邀请有关专家参与，提供相关咨询和专业意见"⟩
theorem rule_269aa5382a83_40 (e : Evidence) :
    review check_269aa5382a83_40 e = .allowed ↔ established check_269aa5382a83_40 e :=
  established_iff check_269aa5382a83_40 e
example : tests check_269aa5382a83_40 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第十九条（节选）　居民委员会可以分设若干居民小组，居民小组的划分由居民委员会根据居民居住状况确定。
许可条件与完整事项
-/
def check_cd1eb8dfc463_19 : Rule := ⟨.may, none, some "居民委员会", .none, "分设若干居民小组，居民小组的划分由居民委员会根据居民居住状况确定"⟩
theorem rule_cd1eb8dfc463_19 (e : Evidence) :
    review check_cd1eb8dfc463_19 e = .allowed ↔ established check_cd1eb8dfc463_19 e :=
  established_iff check_cd1eb8dfc463_19 e
example : tests check_cd1eb8dfc463_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第二十一条（节选）　经居民会议同意，可以从居民委员会的经济收入中给予适当补助。
许可条件与完整事项
-/
def check_cd1eb8dfc463_21 : Rule := ⟨.may, some "经居民会议同意", none, .none, "从居民委员会的经济收入中给予适当补助"⟩
theorem rule_cd1eb8dfc463_21 (e : Evidence) :
    review check_cd1eb8dfc463_21 e = .allowed ↔ established check_cd1eb8dfc463_21 e :=
  established_iff check_cd1eb8dfc463_21 e
example : tests check_cd1eb8dfc463_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第二十二条（节选）　经居民会议同意，可以从居民委员会的经济收入中给予适当补助。
许可条件与完整事项
-/
def check_cd1eb8dfc463_22 : Rule := ⟨.may, some "经居民会议同意", none, .none, "从居民委员会的经济收入中给予适当补助"⟩
theorem rule_cd1eb8dfc463_22 (e : Evidence) :
    review check_cd1eb8dfc463_22 e = .allowed ↔ established check_cd1eb8dfc463_22 e :=
  established_iff check_cd1eb8dfc463_22 e
example : tests check_cd1eb8dfc463_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第四十七条（节选）　用人单位侵害妇女劳动和社会保障权益的，人力资源和社会保障部门可以联合工会、妇女联合会约谈用人单位，依法进行监督并要求其限期纠正。
许可条件与完整事项
-/
def check_59500a935225_47 : Rule := ⟨.may, some "用人单位侵害妇女劳动和社会保障权益的", some "人力资源和社会保障部门", .none, "联合工会、妇女联合会约谈用人单位，依法进行监督并要求其限期纠正"⟩
theorem rule_59500a935225_47 (e : Evidence) :
    review check_59500a935225_47 e = .allowed ↔ established check_59500a935225_47 e :=
  established_iff check_59500a935225_47 e
example : tests check_59500a935225_47 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第十七条（节选）　县级以上各级总工会可以设立法律援助机构，为所属工会和职工提供无偿法律服务。
许可条件与完整事项
-/
def check_3d0fd4af6e80_17 : Rule := ⟨.may, none, some "县级以上各级总工会", .none, "设立法律援助机构，为所属工会和职工提供无偿法律服务"⟩
theorem rule_3d0fd4af6e80_17 (e : Evidence) :
    review check_3d0fd4af6e80_17 e = .allowed ↔ established check_3d0fd4af6e80_17 e :=
  established_iff check_3d0fd4af6e80_17 e
example : tests check_3d0fd4af6e80_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第五十五条（节选）　慈善组织可以根据其发展目标、现实需求、现有人员结构比例等因素明确人才引进类别，制定慈善专业人才引进机制，设置社会工作岗位。
许可条件与完整事项
-/
def check_b7594f51f245_55 : Rule := ⟨.may, none, some "慈善组织", .none, "根据其发展目标、现实需求、现有人员结构比例等因素明确人才引进类别，制定慈善专业人才引进机制，设置社会工作岗位"⟩
theorem rule_b7594f51f245_55 (e : Evidence) :
    review check_b7594f51f245_55 e = .allowed ↔ established check_b7594f51f245_55 e :=
  established_iff check_b7594f51f245_55 e
example : tests check_b7594f51f245_55 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第五十九条（节选）　招标人可以在资格审查、评标、定标等招标投标活动中，区别对待信用状况不同的投标人。
许可条件与完整事项
-/
def check_db8c38cd5f79_59 : Rule := ⟨.may, none, some "招标人", .none, "在资格审查、评标、定标等招标投标活动中，区别对待信用状况不同的投标人"⟩
theorem rule_db8c38cd5f79_59 (e : Evidence) :
    review check_db8c38cd5f79_59 e = .allowed ↔ established check_db8c38cd5f79_59 e :=
  established_iff check_db8c38cd5f79_59 e
example : tests check_db8c38cd5f79_59 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第二十三条（节选）　发现有危及职工安全的情况，有权要求限期改正；
行使条件与完整事项
-/
def check_ff68e9000a86_23 : Rule := ⟨.right, some "发现有危及职工安全的情况", none, .none, "要求限期改正"⟩
theorem rule_ff68e9000a86_23 (e : Evidence) :
    review check_ff68e9000a86_23 e = .entitled ↔ established check_ff68e9000a86_23 e :=
  established_iff check_ff68e9000a86_23 e
example : tests check_ff68e9000a86_23 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第五十七条（节选）　县级以上人民政府可以根据城市中心区域的道路交通情况，对摩托车等车辆采取限制通行的措施。
许可条件与依据
-/
def check_618dfc6ecd17_57 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据城市中心区域的道路交通情况", "对摩托车等车辆采取限制通行的措施"⟩
theorem rule_618dfc6ecd17_57 (e : Evidence) :
    review check_618dfc6ecd17_57 e = .allowed ↔ established check_618dfc6ecd17_57 e :=
  established_iff check_618dfc6ecd17_57 e
example : tests check_618dfc6ecd17_57 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第十九条（节选）　人民警察现场负责人根据集会、游行、示威过程中出现或可能出现交通秩序混乱的情况，可以决定对个别路段实行交通管制。
许可条件与完整事项
-/
def check_406dceff1c4c_19 : Rule := ⟨.may, some "人民警察现场负责人根据集会、游行、示威过程中出现或可能出现交通秩序混乱的情况", none, .none, "决定对个别路段实行交通管制"⟩
theorem rule_406dceff1c4c_19 (e : Evidence) :
    review check_406dceff1c4c_19 e = .allowed ↔ established check_406dceff1c4c_19 e :=
  established_iff check_406dceff1c4c_19 e
example : tests check_406dceff1c4c_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第二十八条（节选）　县级以上人民政府有关部门可以通过购买公共服务方式，向符合条件的企业事业单位、社会组织购买家庭教育指导服务。
许可条件与方式
-/
def check_54b4d3be4eb1_28 : Rule := ⟨.may, none, some "县级以上人民政府有关部门", .method "通过购买公共服务方式", "向符合条件的企业事业单位、社会组织购买家庭教育指导服务"⟩
theorem rule_54b4d3be4eb1_28 (e : Evidence) :
    review check_54b4d3be4eb1_28 e = .allowed ↔ established check_54b4d3be4eb1_28 e :=
  established_iff check_54b4d3be4eb1_28 e
example : tests check_54b4d3be4eb1_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第五十一条（节选）　就业困难人员可以向街道、乡镇、社区公共就业服务机构申请就业援助，经街道、乡镇、社区公共就业服务机构确认属实的，纳入就业援助范围。
许可条件与完整事项
-/
def check_57e3d3b5b0ff_51 : Rule := ⟨.may, none, some "就业困难人员", .none, "向街道、乡镇、社区公共就业服务机构申请就业援助，经街道、乡镇、社区公共就业服务机构确认属实的，纳入就业援助范围"⟩
theorem rule_57e3d3b5b0ff_51 (e : Evidence) :
    review check_57e3d3b5b0ff_51 e = .allowed ↔ established check_57e3d3b5b0ff_51 e :=
  established_iff check_57e3d3b5b0ff_51 e
example : tests check_57e3d3b5b0ff_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第五十六条（节选）　各级人民政府可以通过购买服务的方式，依法将适合由社会组织承担的矛盾纠纷调解、特殊人群服务管理、预防未成年人违法犯罪、社会心理服务等事项交由符合条件的社会组织承担。
许可条件与方式
-/
def check_27be0a16f300_56 : Rule := ⟨.may, none, some "各级人民政府", .method "通过购买服务的方式", "依法将适合由社会组织承担的矛盾纠纷调解、特殊人群服务管理、预防未成年人违法犯罪、社会心理服务等事项交由符合条件的社会组织承担"⟩
theorem rule_27be0a16f300_56 (e : Evidence) :
    review check_27be0a16f300_56 e = .allowed ↔ established check_27be0a16f300_56 e :=
  established_iff check_27be0a16f300_56 e
example : tests check_27be0a16f300_56 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第十三条（节选）　开发区管理机构可以依法设立具备独立法人资格的投融资平台，在债务可控的前提下探索多样化的融资模式。
许可条件与完整事项
-/
def check_6acfc96cd556_13 : Rule := ⟨.may, none, some "开发区管理机构", .none, "依法设立具备独立法人资格的投融资平台，在债务可控的前提下探索多样化的融资模式"⟩
theorem rule_6acfc96cd556_13 (e : Evidence) :
    review check_6acfc96cd556_13 e = .allowed ↔ established check_6acfc96cd556_13 e :=
  established_iff check_6acfc96cd556_13 e
example : tests check_6acfc96cd556_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第二十八条（节选）　县级以上人民政府根据履行相关行政管理职责的需要，可以依法批准有关部门向开发区派驻工作机构。
许可条件与完整事项
-/
def check_6acfc96cd556_28 : Rule := ⟨.may, some "县级以上人民政府根据履行相关行政管理职责的需要", none, .none, "依法批准有关部门向开发区派驻工作机构"⟩
theorem rule_6acfc96cd556_28 (e : Evidence) :
    review check_6acfc96cd556_28 e = .allowed ↔ established check_6acfc96cd556_28 e :=
  established_iff check_6acfc96cd556_28 e
example : tests check_6acfc96cd556_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第三十二条（节选）　各级人民政府及其有关部门可以依法通过购买服务等方式，支持志愿服务运营管理，并依照国家有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况。
许可条件与完整事项
-/
def check_d543a621503f_32 : Rule := ⟨.may, none, some "各级人民政府及其有关部门", .none, "依法通过购买服务等方式，支持志愿服务运营管理，并依照国家有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况"⟩
theorem rule_d543a621503f_32 (e : Evidence) :
    review check_d543a621503f_32 e = .allowed ↔ established check_d543a621503f_32 e :=
  established_iff check_d543a621503f_32 e
example : tests check_d543a621503f_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第十三条（节选）　技术贸易机构可以实行专业技术职务聘任制，专业技术职务按照专业技术职务系列配置。
许可条件与完整事项
-/
def check_36dcc2842532_13 : Rule := ⟨.may, none, some "技术贸易机构", .none, "实行专业技术职务聘任制，专业技术职务按照专业技术职务系列配置"⟩
theorem rule_36dcc2842532_13 (e : Evidence) :
    review check_36dcc2842532_13 e = .allowed ↔ established check_36dcc2842532_13 e :=
  established_iff check_36dcc2842532_13 e
example : tests check_36dcc2842532_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第六条（节选）　乡（镇）人民政府可以根据抗旱工作需要设立抗旱指挥机构，负责本行政区域内的抗旱工作，并安排具有一定水利专业知识的人员承担抗旱指挥机构的具体工作。
许可条件与完整事项
-/
def check_71cb889bf1d7_6 : Rule := ⟨.may, none, some "乡（镇）人民政府", .none, "根据抗旱工作需要设立抗旱指挥机构，负责本行政区域内的抗旱工作，并安排具有一定水利专业知识的人员承担抗旱指挥机构的具体工作"⟩
theorem rule_71cb889bf1d7_6 (e : Evidence) :
    review check_71cb889bf1d7_6 e = .allowed ↔ established check_71cb889bf1d7_6 e :=
  established_iff check_71cb889bf1d7_6 e
example : tests check_71cb889bf1d7_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第二十一条（节选）　县级以上人民政府根据旅游业发展需要，可以设立旅游发展专项资金。
许可条件与完整事项
-/
def check_d2e73a7c2a80_21 : Rule := ⟨.may, some "县级以上人民政府根据旅游业发展需要", none, .none, "设立旅游发展专项资金"⟩
theorem rule_d2e73a7c2a80_21 (e : Evidence) :
    review check_d2e73a7c2a80_21 e = .allowed ↔ established check_d2e73a7c2a80_21 e :=
  established_iff check_d2e73a7c2a80_21 e
example : tests check_d2e73a7c2a80_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第十四条（节选）　设区的市人民政府可以根据本行政区域大气环境质量状况和机动车排气污染程度，对排放黑烟等可视污染物的机动车划定限制行驶的区域、时段和车型，并设置限行标志。
许可条件与完整事项
-/
def check_3ba297b75882_14 : Rule := ⟨.may, none, some "设区的市人民政府", .none, "根据本行政区域大气环境质量状况和机动车排气污染程度，对排放黑烟等可视污染物的机动车划定限制行驶的区域、时段和车型，并设置限行标志"⟩
theorem rule_3ba297b75882_14 (e : Evidence) :
    review check_3ba297b75882_14 e = .allowed ↔ established check_3ba297b75882_14 e :=
  established_iff check_3ba297b75882_14 e
example : tests check_3ba297b75882_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第三十条（节选）　县级以上人民政府可以采取经济鼓励、限制行驶等措施，逐步淘汰高排放机动车。
许可条件与方式
-/
def check_3ba297b75882_30 : Rule := ⟨.may, none, some "县级以上人民政府", .method "采取经济鼓励、限制行驶等措施", "逐步淘汰高排放机动车"⟩
theorem rule_3ba297b75882_30 (e : Evidence) :
    review check_3ba297b75882_30 e = .allowed ↔ established check_3ba297b75882_30 e :=
  established_iff check_3ba297b75882_30 e
example : tests check_3ba297b75882_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第二十四条（节选）　采用分次投票方式进行选举的，可以先选举主任，再选举副主任和委员；
许可条件与完整事项
-/
def check_996a48c15d98_24 : Rule := ⟨.may, some "采用分次投票方式进行选举的", none, .none, "先选举主任，再选举副主任和委员"⟩
theorem rule_996a48c15d98_24 (e : Evidence) :
    review check_996a48c15d98_24 e = .allowed ↔ established check_996a48c15d98_24 e :=
  established_iff check_996a48c15d98_24 e
example : tests check_996a48c15d98_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第四条（节选）　设区的市人民政府可以根据实际工作需要，建立标准化协调机制，统筹协调解决本行政区域内标准化工作中的重大事项。
许可条件与依据
-/
def check_21da0d8f9015_4 : Rule := ⟨.may, none, some "设区的市人民政府", .basis "根据实际工作需要", "建立标准化协调机制，统筹协调解决本行政区域内标准化工作中的重大事项"⟩
theorem rule_21da0d8f9015_4 (e : Evidence) :
    review check_21da0d8f9015_4 e = .allowed ↔ established check_21da0d8f9015_4 e :=
  established_iff check_21da0d8f9015_4 e
example : tests check_21da0d8f9015_4 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第十条（节选）　为满足本行政区域自然条件、风俗习惯、地理标志产品和生态文明建设等特殊技术要求，省人民政府标准化主管部门可以制定地方标准。
许可条件与完整事项
-/
def check_21da0d8f9015_10 : Rule := ⟨.may, some "为满足本行政区域自然条件、风俗习惯、地理标志产品和生态文明建设等特殊技术要求", some "省人民政府标准化主管部门", .none, "制定地方标准"⟩
theorem rule_21da0d8f9015_10 (e : Evidence) :
    review check_21da0d8f9015_10 e = .allowed ↔ established check_21da0d8f9015_10 e :=
  established_iff check_21da0d8f9015_10 e
example : tests check_21da0d8f9015_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第三十三条（节选）　森林公园管理机构可以森林资源为依托，开展生态旅游活动。
许可条件与完整事项
-/
def check_afc61c98027f_33 : Rule := ⟨.may, none, some "森林公园管理机构", .none, "森林资源为依托，开展生态旅游活动"⟩
theorem rule_afc61c98027f_33 (e : Evidence) :
    review check_afc61c98027f_33 e = .allowed ↔ established check_afc61c98027f_33 e :=
  established_iff check_afc61c98027f_33 e
example : tests check_afc61c98027f_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第五十六条（节选）　武夷山国家公园所在地县级以上人民代表大会常务委员会可以与福建省武夷山国家公园所在地县级以上人民代表大会常务委员会，通过协同组织代表调研、视察、执法检查等方式，加强对武夷山国家公园保护、建设和管理工作的监督。
许可条件与完整事项
-/
def check_48e7f3ed55fa_56 : Rule := ⟨.may, none, some "武夷山国家公园所在地县级以上人民代表大会常务委员会", .none, "与福建省武夷山国家公园所在地县级以上人民代表大会常务委员会，通过协同组织代表调研、视察、执法检查等方式，加强对武夷山国家公园保护、建设和管理工作的监督"⟩
theorem rule_48e7f3ed55fa_56 (e : Evidence) :
    review check_48e7f3ed55fa_56 e = .allowed ↔ established check_48e7f3ed55fa_56 e :=
  established_iff check_48e7f3ed55fa_56 e
example : tests check_48e7f3ed55fa_56 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第三十二条（节选）　县级以上人民政府可以设立民办教育发展专项资金，用于资助民办学校的发展，奖励和表彰有突出贡献的集体和个人。
许可条件与完整事项
-/
def check_f367c1328ca0_32 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "设立民办教育发展专项资金，用于资助民办学校的发展，奖励和表彰有突出贡献的集体和个人"⟩
theorem rule_f367c1328ca0_32 (e : Evidence) :
    review check_f367c1328ca0_32 e = .allowed ↔ established check_f367c1328ca0_32 e :=
  established_iff check_f367c1328ca0_32 e
example : tests check_f367c1328ca0_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第十九条（节选）　县级以上人民政府可以决定对本行政区域内的河道砂石资源实行统一经营管理，具体办法由设区的市人民政府规定。
许可条件与完整事项
-/
def check_7414f8ad09ff_19 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "决定对本行政区域内的河道砂石资源实行统一经营管理，具体办法由设区的市人民政府规定"⟩
theorem rule_7414f8ad09ff_19 (e : Evidence) :
    review check_7414f8ad09ff_19 e = .allowed ↔ established check_7414f8ad09ff_19 e :=
  established_iff check_7414f8ad09ff_19 e
example : tests check_7414f8ad09ff_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第三十条（节选）　县级以上人民政府可以根据国家和省有关规定，采取依法划定禁钓区、规定禁钓期等方式保护渔业资源。
许可条件与依据
-/
def check_1aa3b7c3a431_30 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据国家和省有关规定", "采取依法划定禁钓区、规定禁钓期等方式保护渔业资源"⟩
theorem rule_1aa3b7c3a431_30 (e : Evidence) :
    review check_1aa3b7c3a431_30 e = .allowed ↔ established check_1aa3b7c3a431_30 e :=
  established_iff check_1aa3b7c3a431_30 e
example : tests check_1aa3b7c3a431_30 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第五十三条（节选）　设区的市、县（市、区）人民政府可以采取选聘社会监督员等方式，支持公众参与生活垃圾管理工作的监督。
许可条件与方式
-/
def check_65e1f07e5d9b_53 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", .method "采取选聘社会监督员等方式", "支持公众参与生活垃圾管理工作的监督"⟩
theorem rule_65e1f07e5d9b_53 (e : Evidence) :
    review check_65e1f07e5d9b_53 e = .allowed ↔ established check_65e1f07e5d9b_53 e :=
  established_iff check_65e1f07e5d9b_53 e
example : tests check_65e1f07e5d9b_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第三十二条（节选）　地质矿产主管部门可以将探矿权、采矿权招标、拍卖、挂牌的具体工作，委托矿产资源交易机构实施。
许可条件与完整事项
-/
def check_bf45389dc0e3_32 : Rule := ⟨.may, none, some "地质矿产主管部门", .none, "将探矿权、采矿权招标、拍卖、挂牌的具体工作，委托矿产资源交易机构实施"⟩
theorem rule_bf45389dc0e3_32 (e : Evidence) :
    review check_bf45389dc0e3_32 e = .allowed ↔ established check_bf45389dc0e3_32 e :=
  established_iff check_bf45389dc0e3_32 e
example : tests check_bf45389dc0e3_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第十一条（节选）　村（居）民委员会可以利用文化活动室、社区（村民）广场、农家（职工）书屋等公共文化设施，通过设立科普橱窗和宣传栏、流动宣讲、道德讲堂、特色讲堂（坛）、文艺演出等形式，开展社会科学普及活动，重点普及法治文化、环境保护、文明健康、睦邻友善、家庭美德、移风易俗和反对封建迷信、邪教等内容的社会科学知识。
许可条件与完整事项
-/
def check_3812f88f3c4d_11 : Rule := ⟨.may, none, some "村（居）民委员会", .none, "利用文化活动室、社区（村民）广场、农家（职工）书屋等公共文化设施，通过设立科普橱窗和宣传栏、流动宣讲、道德讲堂、特色讲堂（坛）、文艺演出等形式，开展社会科学普及活动，重点普及法治文化、环境保护、文明健康、睦邻友善、家庭美德、移风易俗和反对封建迷信、邪教等内容的社会科学知识"⟩
theorem rule_3812f88f3c4d_11 (e : Evidence) :
    review check_3812f88f3c4d_11 e = .allowed ↔ established check_3812f88f3c4d_11 e :=
  established_iff check_3812f88f3c4d_11 e
example : tests check_3812f88f3c4d_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第二十五条（节选）　有条件的企业可以利用自身的产品、技术、服务和设施优势，面向公众开展形式多样的科普活动。
许可条件与完整事项
-/
def check_3e9b7ef3c1a1_25 : Rule := ⟨.may, none, some "有条件的企业", .none, "利用自身的产品、技术、服务和设施优势，面向公众开展形式多样的科普活动"⟩
theorem rule_3e9b7ef3c1a1_25 (e : Evidence) :
    review check_3e9b7ef3c1a1_25 e = .allowed ↔ established check_3e9b7ef3c1a1_25 e :=
  established_iff check_3e9b7ef3c1a1_25 e
example : tests check_3e9b7ef3c1a1_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第二十五条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_797d3d25c0f4_25 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_797d3d25c0f4_25 (e : Evidence) :
    review check_797d3d25c0f4_25 e = .allowed ↔ established check_797d3d25c0f4_25 e :=
  established_iff check_797d3d25c0f4_25 e
example : tests check_797d3d25c0f4_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第七十七条（节选）　省人民代表大会及其常务委员会可以与有关省级人民代表大会及其常务委员会建立协同立法工作机制，联合开展协同立法项目立项论证、调研起草、法规草案修改和法规通过后的新闻发布、执法检查、立法后评估等工作，提高协同立法的针对性、实效性，推动协同制定的地方性法规全面有效实施和及时修改完善。
许可条件与完整事项
-/
def check_797d3d25c0f4_77 : Rule := ⟨.may, none, some "省人民代表大会及其常务委员会", .none, "与有关省级人民代表大会及其常务委员会建立协同立法工作机制，联合开展协同立法项目立项论证、调研起草、法规草案修改和法规通过后的新闻发布、执法检查、立法后评估等工作，提高协同立法的针对性、实效性，推动协同制定的地方性法规全面有效实施和及时修改完善"⟩
theorem rule_797d3d25c0f4_77 (e : Evidence) :
    review check_797d3d25c0f4_77 e = .allowed ↔ established check_797d3d25c0f4_77 e :=
  established_iff check_797d3d25c0f4_77 e
example : tests check_797d3d25c0f4_77 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第二十一条（节选）　行政执法监督机构根据工作需要，可以组建行政执法监督咨询专家库，为行政执法监督工作中的重大事项和共性问题研究等提供咨询意见。
许可条件与完整事项
-/
def check_a6f93a69e05a_21 : Rule := ⟨.may, some "行政执法监督机构根据工作需要", none, .none, "组建行政执法监督咨询专家库，为行政执法监督工作中的重大事项和共性问题研究等提供咨询意见"⟩
theorem rule_a6f93a69e05a_21 (e : Evidence) :
    review check_a6f93a69e05a_21 e = .allowed ↔ established check_a6f93a69e05a_21 e :=
  established_iff check_a6f93a69e05a_21 e
example : tests check_a6f93a69e05a_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第十条（节选）　登记机构可以通过邮寄、网络传输、上门服务等方式，为捐献人办理登记手续提供便利。
许可条件与方式
-/
def check_81daaf1c6ef2_10 : Rule := ⟨.may, none, some "登记机构", .method "通过邮寄、网络传输、上门服务等方式", "为捐献人办理登记手续提供便利"⟩
theorem rule_81daaf1c6ef2_10 (e : Evidence) :
    review check_81daaf1c6ef2_10 e = .allowed ↔ established check_81daaf1c6ef2_10 e :=
  established_iff check_81daaf1c6ef2_10 e
example : tests check_81daaf1c6ef2_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第二十八条（节选）　船舶污染防治主管部门可以根据船舶污染事故应急处置的需要，依法采取清除、打捞、拖航、引航、过驳等必要措施。
许可条件与依据
-/
def check_9105903affcf_28 : Rule := ⟨.may, none, some "船舶污染防治主管部门", .basis "根据船舶污染事故应急处置的需要", "依法采取清除、打捞、拖航、引航、过驳等必要措施"⟩
theorem rule_9105903affcf_28 (e : Evidence) :
    review check_9105903affcf_28 e = .allowed ↔ established check_9105903affcf_28 e :=
  established_iff check_9105903affcf_28 e
example : tests check_9105903affcf_28 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
