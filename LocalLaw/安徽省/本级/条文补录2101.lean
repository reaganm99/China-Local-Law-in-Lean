import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第十四条（节选）　片区管理机构根据发展需要，可以提出行使省级、市级管理权限的事项；
许可条件与完整事项
-/
def check_9698b9dfea35_14 : Rule := ⟨.may, some "片区管理机构根据发展需要", none, .none, "提出行使省级、市级管理权限的事项"⟩
theorem rule_9698b9dfea35_14 (e : Evidence) :
    review check_9698b9dfea35_14 e = .allowed ↔ established check_9698b9dfea35_14 e :=
  established_iff check_9698b9dfea35_14 e
example : tests check_9698b9dfea35_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第五条（节选）　乡镇人民代表大会有权罢免由它选出的主席、副主席，乡长、副乡长，镇长、副镇长。
行使条件与完整事项
-/
def check_c2c6ff74b783_5 : Rule := ⟨.right, none, some "乡镇人民代表大会", .none, "罢免由它选出的主席、副主席，乡长、副乡长，镇长、副镇长"⟩
theorem rule_c2c6ff74b783_5 (e : Evidence) :
    review check_c2c6ff74b783_5 e = .entitled ↔ established check_c2c6ff74b783_5 e :=
  established_iff check_c2c6ff74b783_5 e
example : tests check_c2c6ff74b783_5 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第十条（节选）　乡镇人民代表大会举行会议时，可以设立计划和预算审查、议案审查等委员会，在主席团的领导下进行工作。
许可条件与完整事项
-/
def check_c2c6ff74b783_10 : Rule := ⟨.may, some "乡镇人民代表大会举行会议时", none, .none, "设立计划和预算审查、议案审查等委员会，在主席团的领导下进行工作"⟩
theorem rule_c2c6ff74b783_10 (e : Evidence) :
    review check_c2c6ff74b783_10 e = .allowed ↔ established check_c2c6ff74b783_10 e :=
  established_iff check_c2c6ff74b783_10 e
example : tests check_c2c6ff74b783_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第八条（节选）　各专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_f6f074ff7291_8 : Rule := ⟨.may, some "各专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_f6f074ff7291_8 (e : Evidence) :
    review check_f6f074ff7291_8 e = .allowed ↔ established check_f6f074ff7291_8 e :=
  established_iff check_f6f074ff7291_8 e
example : tests check_f6f074ff7291_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第二十八条（节选）　常务委员会会议审议法规案时，可以召开联组会议，就意见分歧较大的条款进行辩论。
许可条件与完整事项
-/
def check_f6f074ff7291_28 : Rule := ⟨.may, some "常务委员会会议审议法规案时", none, .none, "召开联组会议，就意见分歧较大的条款进行辩论"⟩
theorem rule_f6f074ff7291_28 (e : Evidence) :
    review check_f6f074ff7291_28 e = .allowed ↔ established check_f6f074ff7291_28 e :=
  established_iff check_f6f074ff7291_28 e
example : tests check_f6f074ff7291_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第七十二条（节选）　省人民代表大会及其常务委员会根据贯彻实施长江经济带发展、中部地区崛起等国家战略以及协同治理的需要，可以与有关的省级人民代表大会及其常务委员会协同制定地方性法规。
许可条件与完整事项
-/
def check_f6f074ff7291_72 : Rule := ⟨.may, some "省人民代表大会及其常务委员会根据贯彻实施长江经济带发展、中部地区崛起等国家战略以及协同治理的需要", none, .none, "与有关的省级人民代表大会及其常务委员会协同制定地方性法规"⟩
theorem rule_f6f074ff7291_72 (e : Evidence) :
    review check_f6f074ff7291_72 e = .allowed ↔ established check_f6f074ff7291_72 e :=
  established_iff check_f6f074ff7291_72 e
example : tests check_f6f074ff7291_72 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第七十四条（节选）　主任会议可以根据实际情况对立法规划和立法计划作出部分调整。
许可条件与完整事项
-/
def check_f6f074ff7291_74 : Rule := ⟨.may, none, some "主任会议", .none, "根据实际情况对立法规划和立法计划作出部分调整"⟩
theorem rule_f6f074ff7291_74 (e : Evidence) :
    review check_f6f074ff7291_74 e = .allowed ↔ established check_f6f074ff7291_74 e :=
  established_iff check_f6f074ff7291_74 e
example : tests check_f6f074ff7291_74 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第八十四条（节选）　法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_f6f074ff7291_84 : Rule := ⟨.may, some "法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_f6f074ff7291_84 (e : Evidence) :
    review check_f6f074ff7291_84 e = .allowed ↔ established check_f6f074ff7291_84 e :=
  established_iff check_f6f074ff7291_84 e
example : tests check_f6f074ff7291_84 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文节选
第十二条（节选）　法规案提请省人大常委会会议表决前，省人大常委会法制工作委员会可以组织有关方面对法规草案内容的可行性、法规出台时机以及实施后的社会效果、可能出现的问题等进行评估，形成评估报告，为立法决策提供参考。
许可条件与完整事项
-/
def check_b4219dd11694_12 : Rule := ⟨.may, some "法规案提请省人大常委会会议表决前", some "省人大常委会法制工作委员会", .none, "组织有关方面对法规草案内容的可行性、法规出台时机以及实施后的社会效果、可能出现的问题等进行评估，形成评估报告，为立法决策提供参考"⟩
theorem rule_b4219dd11694_12 (e : Evidence) :
    review check_b4219dd11694_12 e = .allowed ↔ established check_b4219dd11694_12 e :=
  established_iff check_b4219dd11694_12 e
example : tests check_b4219dd11694_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dce578ea3239
原文节选
第十五条（节选）　常务委员会组成人员可以通过提出询问、质询，提议组织特定问题的调查委员会等方式，反映人民群众的意见和要求，回应社会关切。
许可条件与完整事项
-/
def check_31e115af7719_15 : Rule := ⟨.may, none, some "常务委员会组成人员", .none, "通过提出询问、质询，提议组织特定问题的调查委员会等方式，反映人民群众的意见和要求，回应社会关切"⟩
theorem rule_31e115af7719_15 (e : Evidence) :
    review check_31e115af7719_15 e = .allowed ↔ established check_31e115af7719_15 e :=
  established_iff check_31e115af7719_15 e
example : tests check_31e115af7719_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第十九条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_718df954bca4_19 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_718df954bca4_19 (e : Evidence) :
    review check_718df954bca4_19 e = .allowed ↔ established check_718df954bca4_19 e :=
  established_iff check_718df954bca4_19 e
example : tests check_718df954bca4_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第二十一条（节选）　省人民代表大会根据需要，可以设立若干专门委员会。
许可条件与完整事项
-/
def check_718df954bca4_21 : Rule := ⟨.may, some "省人民代表大会根据需要", none, .none, "设立若干专门委员会"⟩
theorem rule_718df954bca4_21 (e : Evidence) :
    review check_718df954bca4_21 e = .allowed ↔ established check_718df954bca4_21 e :=
  established_iff check_718df954bca4_21 e
example : tests check_718df954bca4_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第十条（节选）　村（居）民委员会的人民调解委员会根据需要，可以以自然村、小区（楼院）等为单位，设立调解小组。
许可条件与完整事项
-/
def check_d4b4f63cb8ab_10 : Rule := ⟨.may, some "村（居）民委员会的人民调解委员会根据需要", none, .none, "以自然村、小区（楼院）等为单位，设立调解小组"⟩
theorem rule_d4b4f63cb8ab_10 (e : Evidence) :
    review check_d4b4f63cb8ab_10 e = .allowed ↔ established check_d4b4f63cb8ab_10 e :=
  established_iff check_d4b4f63cb8ab_10 e
example : tests check_d4b4f63cb8ab_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第十一条（节选）　根据需要，可以设副主任。
许可条件与完整事项
-/
def check_d4b4f63cb8ab_11 : Rule := ⟨.may, some "根据需要", none, .none, "设副主任"⟩
theorem rule_d4b4f63cb8ab_11 (e : Evidence) :
    review check_d4b4f63cb8ab_11 e = .allowed ↔ established check_d4b4f63cb8ab_11 e :=
  established_iff check_d4b4f63cb8ab_11 e
example : tests check_d4b4f63cb8ab_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第三十七条（节选）　各级人民政府可以根据当地经济社会发展水平和财力状况，安排人民调解委员会补助经费和人民调解员的补贴经费。
许可条件与依据
-/
def check_d4b4f63cb8ab_37 : Rule := ⟨.may, none, some "各级人民政府", .basis "根据当地经济社会发展水平和财力状况", "安排人民调解委员会补助经费和人民调解员的补贴经费"⟩
theorem rule_d4b4f63cb8ab_37 (e : Evidence) :
    review check_d4b4f63cb8ab_37 e = .allowed ↔ established check_d4b4f63cb8ab_37 e :=
  established_iff check_d4b4f63cb8ab_37 e
example : tests check_d4b4f63cb8ab_37 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第二十七条（节选）　县级以上人民政府可以建立粮食、食用油、肉类以及主要农业生产资料等重要商品储备制度，保障重要商品的供应，调控价格，稳定市场。
许可条件与完整事项
-/
def check_a3d6ad48f021_27 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "建立粮食、食用油、肉类以及主要农业生产资料等重要商品储备制度，保障重要商品的供应，调控价格，稳定市场"⟩
theorem rule_a3d6ad48f021_27 (e : Evidence) :
    review check_a3d6ad48f021_27 e = .allowed ↔ established check_a3d6ad48f021_27 e :=
  established_iff check_a3d6ad48f021_27 e
example : tests check_a3d6ad48f021_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第十二条（节选）　企业在出口贸易中遭遇国外不公正待遇时，可以向省人民政府有关行政主管部门反映，并配合国家有关行政主管部门对外开展贸易壁垒调查交涉工作。
许可条件与完整事项
-/
def check_7a3bfb0c86f2_12 : Rule := ⟨.may, some "企业在出口贸易中遭遇国外不公正待遇时", none, .none, "向省人民政府有关行政主管部门反映，并配合国家有关行政主管部门对外开展贸易壁垒调查交涉工作"⟩
theorem rule_7a3bfb0c86f2_12 (e : Evidence) :
    review check_7a3bfb0c86f2_12 e = .allowed ↔ established check_7a3bfb0c86f2_12 e :=
  established_iff check_7a3bfb0c86f2_12 e
example : tests check_7a3bfb0c86f2_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第四十八条（节选）　企业工会可以提请职工代表大会依法罢免其职务。
许可条件与完整事项
-/
def check_a57eea822575_48 : Rule := ⟨.may, none, some "企业工会", .none, "提请职工代表大会依法罢免其职务"⟩
theorem rule_a57eea822575_48 (e : Evidence) :
    review check_a57eea822575_48 e = .allowed ↔ established check_a57eea822575_48 e :=
  established_iff check_a57eea822575_48 e
example : tests check_a57eea822575_48 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第二十六条（节选）　县级以上人民政府可以通过设立种子投资基金、风险投资基金、产业发展基金等方式，引导和支持投资机构投资初创期中小企业和高投入、高风险、高产出的科技成果转化项目，加速重大科技成果的产业化。
许可条件与方式
-/
def check_b856d81d772a_26 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过设立种子投资基金、风险投资基金、产业发展基金等方式", "引导和支持投资机构投资初创期中小企业和高投入、高风险、高产出的科技成果转化项目，加速重大科技成果的产业化"⟩
theorem rule_b856d81d772a_26 (e : Evidence) :
    review check_b856d81d772a_26 e = .allowed ↔ established check_b856d81d772a_26 e :=
  established_iff check_b856d81d772a_26 e
example : tests check_b856d81d772a_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第二十八条（节选）　县级以上人民政府可以建立融资担保风险补偿机制，鼓励融资担保机构为金融机构开展面向中小企业的信用贷款、知识产权质押融资等业务提供融资担保服务。
许可条件与完整事项
-/
def check_b856d81d772a_28 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "建立融资担保风险补偿机制，鼓励融资担保机构为金融机构开展面向中小企业的信用贷款、知识产权质押融资等业务提供融资担保服务"⟩
theorem rule_b856d81d772a_28 (e : Evidence) :
    review check_b856d81d772a_28 e = .allowed ↔ established check_b856d81d772a_28 e :=
  established_iff check_b856d81d772a_28 e
example : tests check_b856d81d772a_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第二十九条（节选）　县级以上人民政府可以通过保险费补助等方式，鼓励和支持保险机构开发符合科技成果转化特点的保险品种，为科技成果转化提供保险服务。
许可条件与方式
-/
def check_b856d81d772a_29 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过保险费补助等方式", "鼓励和支持保险机构开发符合科技成果转化特点的保险品种，为科技成果转化提供保险服务"⟩
theorem rule_b856d81d772a_29 (e : Evidence) :
    review check_b856d81d772a_29 e = .allowed ↔ established check_b856d81d772a_29 e :=
  established_iff check_b856d81d772a_29 e
example : tests check_b856d81d772a_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第十五条（节选）　台湾同胞投资企业协会可以依法设立台湾同胞投资企业信贷风险补偿基金，引导金融机构扩大对台湾同胞投资企业信贷投放。
许可条件与完整事项
-/
def check_e4eaec802e44_15 : Rule := ⟨.may, none, some "台湾同胞投资企业协会", .none, "依法设立台湾同胞投资企业信贷风险补偿基金，引导金融机构扩大对台湾同胞投资企业信贷投放"⟩
theorem rule_e4eaec802e44_15 (e : Evidence) :
    review check_e4eaec802e44_15 e = .allowed ↔ established check_e4eaec802e44_15 e :=
  established_iff check_e4eaec802e44_15 e
example : tests check_e4eaec802e44_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第十条（节选）　公证机构可以根据公证业务需要聘用公证员助理，协助公证员办理公证业务。
许可条件与完整事项
-/
def check_76c26e2caae5_10 : Rule := ⟨.may, none, some "公证机构", .none, "根据公证业务需要聘用公证员助理，协助公证员办理公证业务"⟩
theorem rule_76c26e2caae5_10 (e : Evidence) :
    review check_76c26e2caae5_10 e = .allowed ↔ established check_76c26e2caae5_10 e :=
  established_iff check_76c26e2caae5_10 e
example : tests check_76c26e2caae5_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第五十一条（节选）　符合条件的养老机构和其他从事养老服务的组织可以按照规定享受税收优惠、行政事业性收费减免，以及建设补助、运营补贴等优惠政策。
许可条件与完整事项
-/
def check_11ce53b2c413_51 : Rule := ⟨.may, none, some "符合条件的养老机构和其他从事养老服务的组织", .none, "按照规定享受税收优惠、行政事业性收费减免，以及建设补助、运营补贴等优惠政策"⟩
theorem rule_11ce53b2c413_51 (e : Evidence) :
    review check_11ce53b2c413_51 e = .allowed ↔ established check_11ce53b2c413_51 e :=
  established_iff check_11ce53b2c413_51 e
example : tests check_11ce53b2c413_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第二十四条（节选）　审计机关可以通过内部审计协会，加强对内部审计工作的业务指导和监督。
许可条件与完整事项
-/
def check_403083af73ea_24 : Rule := ⟨.may, none, some "审计机关", .none, "通过内部审计协会，加强对内部审计工作的业务指导和监督"⟩
theorem rule_403083af73ea_24 (e : Evidence) :
    review check_403083af73ea_24 e = .allowed ↔ established check_403083af73ea_24 e :=
  established_iff check_403083af73ea_24 e
example : tests check_403083af73ea_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第五条（节选）　市、县人民政府可以根据需要，设立专项资金。
许可条件与完整事项
-/
def check_13d312b14424_5 : Rule := ⟨.may, none, some "市、县人民政府", .none, "根据需要，设立专项资金"⟩
theorem rule_13d312b14424_5 (e : Evidence) :
    review check_13d312b14424_5 e = .allowed ↔ established check_13d312b14424_5 e :=
  established_iff check_13d312b14424_5 e
example : tests check_13d312b14424_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第二十三条（节选）　仲裁委员会可以根据案件处理实际需要，通过派驻仲裁、巡回仲裁、流动仲裁的方式，就近就地处理争议案件。
许可条件与依据
-/
def check_5546a2343297_23 : Rule := ⟨.may, none, some "仲裁委员会", .basis "根据案件处理实际需要", "通过派驻仲裁、巡回仲裁、流动仲裁的方式，就近就地处理争议案件"⟩
theorem rule_5546a2343297_23 (e : Evidence) :
    review check_5546a2343297_23 e = .allowed ↔ established check_5546a2343297_23 e :=
  established_iff check_5546a2343297_23 e
example : tests check_5546a2343297_23 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第二十五条（节选）　无法推举代表人的，工会可以指导和协助劳动者推举代表人。
许可条件与完整事项
-/
def check_5546a2343297_25 : Rule := ⟨.may, some "无法推举代表人的", some "工会", .none, "指导和协助劳动者推举代表人"⟩
theorem rule_5546a2343297_25 (e : Evidence) :
    review check_5546a2343297_25 e = .allowed ↔ established check_5546a2343297_25 e :=
  established_iff check_5546a2343297_25 e
example : tests check_5546a2343297_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第三十五条（节选）　仲裁委员会可以邀请工会、用人单位代表组织和行业主管部门等有关方面人员参加调解仲裁活动，协助解决争议。
许可条件与完整事项
-/
def check_5546a2343297_35 : Rule := ⟨.may, none, some "仲裁委员会", .none, "邀请工会、用人单位代表组织和行业主管部门等有关方面人员参加调解仲裁活动，协助解决争议"⟩
theorem rule_5546a2343297_35 (e : Evidence) :
    review check_5546a2343297_35 e = .allowed ↔ established check_5546a2343297_35 e :=
  established_iff check_5546a2343297_35 e
example : tests check_5546a2343297_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第五条（节选）　根据需要，主任会议可以对执法检查项目进行部分调整。
许可条件与完整事项
-/
def check_f14b4dd1680f_5 : Rule := ⟨.may, some "根据需要", some "主任会议", .none, "对执法检查项目进行部分调整"⟩
theorem rule_f14b4dd1680f_5 (e : Evidence) :
    review check_f14b4dd1680f_5 e = .allowed ↔ established check_f14b4dd1680f_5 e :=
  established_iff check_f14b4dd1680f_5 e
example : tests check_f14b4dd1680f_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第七条（节选）　上级人民代表大会常务委员会根据需要，可以与下级人民代表大会常务委员会联动开展执法检查。
许可条件与完整事项
-/
def check_f14b4dd1680f_7 : Rule := ⟨.may, some "上级人民代表大会常务委员会根据需要", none, .none, "与下级人民代表大会常务委员会联动开展执法检查"⟩
theorem rule_f14b4dd1680f_7 (e : Evidence) :
    review check_f14b4dd1680f_7 e = .allowed ↔ established check_f14b4dd1680f_7 e :=
  established_iff check_f14b4dd1680f_7 e
example : tests check_f14b4dd1680f_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第二十条（节选）　常务委员会可以就执法检查和在执法检查中发现的重大违法事件及其处理结果，以新闻发布会等形式向社会公布。
许可条件与完整事项
-/
def check_f14b4dd1680f_20 : Rule := ⟨.may, none, some "常务委员会", .none, "就执法检查和在执法检查中发现的重大违法事件及其处理结果，以新闻发布会等形式向社会公布"⟩
theorem rule_f14b4dd1680f_20 (e : Evidence) :
    review check_f14b4dd1680f_20 e = .allowed ↔ established check_f14b4dd1680f_20 e :=
  established_iff check_f14b4dd1680f_20 e
example : tests check_f14b4dd1680f_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第十一条（节选）　常务委员会根据具体情况和实际需要，可以运用符合宪法、法律规定精神的其他监督方式。
许可条件与完整事项
-/
def check_4c700194e7f5_11 : Rule := ⟨.may, some "常务委员会根据具体情况和实际需要", none, .none, "运用符合宪法、法律规定精神的其他监督方式"⟩
theorem rule_4c700194e7f5_11 (e : Evidence) :
    review check_4c700194e7f5_11 e = .allowed ↔ established check_4c700194e7f5_11 e :=
  established_iff check_4c700194e7f5_11 e
example : tests check_4c700194e7f5_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第十五条（节选）　常务委员会开展相关监督工作前，可以组织开展专题调查研究，通过座谈、走访、电话、网络等方式，广泛听取各级人民代表大会代表和人民群众对相关监督议题的意见建议，为提出审议意见做好准备。
许可条件与完整事项
-/
def check_4c700194e7f5_15 : Rule := ⟨.may, some "常务委员会开展相关监督工作前", none, .none, "组织开展专题调查研究，通过座谈、走访、电话、网络等方式，广泛听取各级人民代表大会代表和人民群众对相关监督议题的意见建议，为提出审议意见做好准备"⟩
theorem rule_4c700194e7f5_15 (e : Evidence) :
    review check_4c700194e7f5_15 e = .allowed ↔ established check_4c700194e7f5_15 e :=
  established_iff check_4c700194e7f5_15 e
example : tests check_4c700194e7f5_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第二十条（节选）　常务委员会可以组织常务委员会组成人员、本级和上级人民代表大会代表，在本行政区域内开展视察。
许可条件与完整事项
-/
def check_4c700194e7f5_20 : Rule := ⟨.may, none, some "常务委员会", .none, "组织常务委员会组成人员、本级和上级人民代表大会代表，在本行政区域内开展视察"⟩
theorem rule_4c700194e7f5_20 (e : Evidence) :
    review check_4c700194e7f5_20 e = .allowed ↔ established check_4c700194e7f5_20 e :=
  established_iff check_4c700194e7f5_20 e
example : tests check_4c700194e7f5_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第三十四条（节选）　根据需要，专门委员会、常务委员会工作机构可以开展执法情况调查研究。
许可条件与完整事项
-/
def check_4c700194e7f5_34 : Rule := ⟨.may, some "根据需要", some "专门委员会、常务委员会工作机构", .none, "开展执法情况调查研究"⟩
theorem rule_4c700194e7f5_34 (e : Evidence) :
    review check_4c700194e7f5_34 e = .allowed ↔ established check_4c700194e7f5_34 e :=
  established_iff check_4c700194e7f5_34 e
example : tests check_4c700194e7f5_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第四十六条（节选）　主任会议可以向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议。
许可条件与完整事项
-/
def check_4c700194e7f5_46 : Rule := ⟨.may, none, some "主任会议", .none, "向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议"⟩
theorem rule_4c700194e7f5_46 (e : Evidence) :
    review check_4c700194e7f5_46 e = .allowed ↔ established check_4c700194e7f5_46 e :=
  established_iff check_4c700194e7f5_46 e
example : tests check_4c700194e7f5_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第四条（节选）　设区的市和县级人民代表大会常务委员会可以结合实际，确定备案审查工作机构和备案审查工作分工。
许可条件与完整事项
-/
def check_b59bc37483d7_4 : Rule := ⟨.may, none, some "设区的市和县级人民代表大会常务委员会", .none, "结合实际，确定备案审查工作机构和备案审查工作分工"⟩
theorem rule_b59bc37483d7_4 (e : Evidence) :
    review check_b59bc37483d7_4 e = .allowed ↔ established check_b59bc37483d7_4 e :=
  established_iff check_b59bc37483d7_4 e
example : tests check_b59bc37483d7_4 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第四十五条（节选）　各级监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的，可以向制定机关提出建议，并抄送接受规范性文件备案的人民代表大会常务委员会。
许可条件与完整事项
-/
def check_b59bc37483d7_45 : Rule := ⟨.may, some "各级监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的", none, .none, "向制定机关提出建议，并抄送接受规范性文件备案的人民代表大会常务委员会"⟩
theorem rule_b59bc37483d7_45 (e : Evidence) :
    review check_b59bc37483d7_45 e = .allowed ↔ established check_b59bc37483d7_45 e :=
  established_iff check_b59bc37483d7_45 e
example : tests check_b59bc37483d7_45 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第二十二条（节选）　国家、省、设区的市所属机关、团体和企业事业组织以及外省、本省其他市、县所属组织的职工可以只参加驻地的不设区的市、市辖区、县的人民代表大会代表的选举，不参加驻地的乡、民族乡、镇的人民代表大会代表的选举。
许可条件与完整事项
-/
def check_8238333422ae_22 : Rule := ⟨.may, none, some "国家、省、设区的市所属机关、团体和企业事业组织以及外省、本省其他市、县所属组织的职工", .none, "只参加驻地的不设区的市、市辖区、县的人民代表大会代表的选举，不参加驻地的乡、民族乡、镇的人民代表大会代表的选举"⟩
theorem rule_8238333422ae_22 (e : Evidence) :
    review check_8238333422ae_22 e = .allowed ↔ established check_8238333422ae_22 e :=
  established_iff check_8238333422ae_22 e
example : tests check_8238333422ae_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第五十五条（节选）　县级以上的地方各级人民代表大会闭会期间，可以由本级人民代表大会常务委员会补选上一级人民代表大会代表。
许可条件与完整事项
-/
def check_8238333422ae_55 : Rule := ⟨.may, some "县级以上的地方各级人民代表大会闭会期间", none, .none, "由本级人民代表大会常务委员会补选上一级人民代表大会代表"⟩
theorem rule_8238333422ae_55 (e : Evidence) :
    review check_8238333422ae_55 e = .allowed ↔ established check_8238333422ae_55 e :=
  established_iff check_8238333422ae_55 e
example : tests check_8238333422ae_55 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第二十四条（节选）　地方金融监督管理部门根据履行职责的需要，可以与地方金融组织法定代表人、实际控制人、控股股东、董事、监事、高级管理人员等进行监督管理谈话，要求其对业务活动和风险管理的重大事项作出说明。
许可条件与完整事项
-/
def check_1397b993d278_24 : Rule := ⟨.may, some "地方金融监督管理部门根据履行职责的需要", none, .none, "与地方金融组织法定代表人、实际控制人、控股股东、董事、监事、高级管理人员等进行监督管理谈话，要求其对业务活动和风险管理的重大事项作出说明"⟩
theorem rule_1397b993d278_24 (e : Evidence) :
    review check_1397b993d278_24 e = .allowed ↔ established check_1397b993d278_24 e :=
  established_iff check_1397b993d278_24 e
example : tests check_1397b993d278_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第三十四条（节选）　承租人在征得出租人同意的情况下，可以转租租用的房屋。
许可条件与完整事项
-/
def check_3134aba95732_34 : Rule := ⟨.may, some "承租人在征得出租人同意的情况下", none, .none, "转租租用的房屋"⟩
theorem rule_3134aba95732_34 (e : Evidence) :
    review check_3134aba95732_34 e = .allowed ↔ established check_3134aba95732_34 e :=
  established_iff check_3134aba95732_34 e
example : tests check_3134aba95732_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第二十三条（节选）　县级以上人民政府人民防空主管部门可以委托工程质量监督机构具体实施，并接受同级建设行政主管部门的指导。
许可条件与完整事项
-/
def check_13a30ea78c84_23 : Rule := ⟨.may, none, some "县级以上人民政府人民防空主管部门", .none, "委托工程质量监督机构具体实施，并接受同级建设行政主管部门的指导"⟩
theorem rule_13a30ea78c84_23 (e : Evidence) :
    review check_13a30ea78c84_23 e = .allowed ↔ established check_13a30ea78c84_23 e :=
  established_iff check_13a30ea78c84_23 e
example : tests check_13a30ea78c84_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第二十一条（节选）　县级以上的各级人民代表大会代表可以应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议，参加本级人民代表大会常务委员会组织的执法检查和其他活动。
许可条件与完整事项
-/
def check_18ed021294cb_21 : Rule := ⟨.may, none, some "县级以上的各级人民代表大会代表", .none, "应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议，参加本级人民代表大会常务委员会组织的执法检查和其他活动"⟩
theorem rule_18ed021294cb_21 (e : Evidence) :
    review check_18ed021294cb_21 e = .allowed ↔ established check_18ed021294cb_21 e :=
  established_iff check_18ed021294cb_21 e
example : tests check_18ed021294cb_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第二十三条（节选）　本省各级人民代表大会代表依照法律规定，可以提议临时召集本级人民代表大会会议。
许可条件与完整事项
-/
def check_18ed021294cb_23 : Rule := ⟨.may, some "本省各级人民代表大会代表依照法律规定", none, .none, "提议临时召集本级人民代表大会会议"⟩
theorem rule_18ed021294cb_23 (e : Evidence) :
    review check_18ed021294cb_23 e = .allowed ↔ established check_18ed021294cb_23 e :=
  established_iff check_18ed021294cb_23 e
example : tests check_18ed021294cb_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第十四条（节选）　农民专业合作社成员按照章程规定，可以转让其账户内记载的出资额和公积金份额。
许可条件与完整事项
-/
def check_df2309c455d7_14 : Rule := ⟨.may, some "农民专业合作社成员按照章程规定", none, .none, "转让其账户内记载的出资额和公积金份额"⟩
theorem rule_df2309c455d7_14 (e : Evidence) :
    review check_df2309c455d7_14 e = .allowed ↔ established check_df2309c455d7_14 e :=
  established_iff check_df2309c455d7_14 e
example : tests check_df2309c455d7_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第二十三条（节选）　乡镇人民政府、街道办事处可以为辖区内家庭暴力受害人提供应急庇护救助服务。
许可条件与完整事项
-/
def check_d3fa09ece13e_23 : Rule := ⟨.may, none, some "乡镇人民政府、街道办事处", .none, "为辖区内家庭暴力受害人提供应急庇护救助服务"⟩
theorem rule_d3fa09ece13e_23 (e : Evidence) :
    review check_d3fa09ece13e_23 e = .allowed ↔ established check_d3fa09ece13e_23 e :=
  established_iff check_d3fa09ece13e_23 e
example : tests check_d3fa09ece13e_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第十一条（节选）　省、设区的市人民政府可以根据土壤污染状况普查和其他实际情况组织开展土壤污染状况详查，查明土壤污染区域、地块分布、面积、主要污染物及其对土壤、地下水、农产品的影响。
许可条件与完整事项
-/
def check_f81f171ae96c_11 : Rule := ⟨.may, none, some "省、设区的市人民政府", .none, "根据土壤污染状况普查和其他实际情况组织开展土壤污染状况详查，查明土壤污染区域、地块分布、面积、主要污染物及其对土壤、地下水、农产品的影响"⟩
theorem rule_f81f171ae96c_11 (e : Evidence) :
    review check_f81f171ae96c_11 e = .allowed ↔ established check_f81f171ae96c_11 e :=
  established_iff check_f81f171ae96c_11 e
example : tests check_f81f171ae96c_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第十七条（节选）　居民委员会可以根据居民居住情况分设若干居民小组，小组长由居民小组推选。
许可条件与完整事项
-/
def check_207c37535c43_17 : Rule := ⟨.may, none, some "居民委员会", .none, "根据居民居住情况分设若干居民小组，小组长由居民小组推选"⟩
theorem rule_207c37535c43_17 (e : Evidence) :
    review check_207c37535c43_17 e = .allowed ↔ established check_207c37535c43_17 e :=
  established_iff check_207c37535c43_17 e
example : tests check_207c37535c43_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第十九条（节选）　经居民会议同意，可以从居民委员会的经济收入中给予适当补助。
许可条件与完整事项
-/
def check_207c37535c43_19 : Rule := ⟨.may, some "经居民会议同意", none, .none, "从居民委员会的经济收入中给予适当补助"⟩
theorem rule_207c37535c43_19 (e : Evidence) :
    review check_207c37535c43_19 e = .allowed ↔ established check_207c37535c43_19 e :=
  established_iff check_207c37535c43_19 e
example : tests check_207c37535c43_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第二十三条（节选）　企业、事业单位发生非法扣留职工合法证件、强迫职工交纳风险抵押金、保证金以及对职工非法搜身、侮辱、虐待、体罚等侵害职工人身权的情况时，工会有权予以制止，要求纠正；
行使条件与完整事项
-/
def check_62a0a78be093_23 : Rule := ⟨.right, some "企业、事业单位发生非法扣留职工合法证件、强迫职工交纳风险抵押金、保证金以及对职工非法搜身、侮辱、虐待、体罚等侵害职工人身权的情况时", some "工会", .none, "予以制止，要求纠正"⟩
theorem rule_62a0a78be093_23 (e : Evidence) :
    review check_62a0a78be093_23 e = .entitled ↔ established check_62a0a78be093_23 e :=
  established_iff check_62a0a78be093_23 e
example : tests check_62a0a78be093_23 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第三十条（节选）　归侨、侨眷在其合法权益受到侵犯时，有权要求有关部门依法处理，或依法向人民法院提起诉讼。
行使条件与完整事项
-/
def check_e5efa481b26e_30 : Rule := ⟨.right, some "归侨、侨眷在其合法权益受到侵犯时", none, .none, "要求有关部门依法处理，或依法向人民法院提起诉讼"⟩
theorem rule_e5efa481b26e_30 (e : Evidence) :
    review check_e5efa481b26e_30 e = .entitled ↔ established check_e5efa481b26e_30 e :=
  established_iff check_e5efa481b26e_30 e
example : tests check_e5efa481b26e_30 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第十八条（节选）　省人民政府文物行政部门会同有关部门可以将地下埋藏、水下遗存的文物分布较为集中，需要整体保护的区域划定为地下文物埋藏区、水下文物保护区，制定具体保护措施，报省人民政府批准并公告施行。
许可条件与完整事项
-/
def check_13b2d9a92c3e_18 : Rule := ⟨.may, none, some "省人民政府文物行政部门会同有关部门", .none, "将地下埋藏、水下遗存的文物分布较为集中，需要整体保护的区域划定为地下文物埋藏区、水下文物保护区，制定具体保护措施，报省人民政府批准并公告施行"⟩
theorem rule_13b2d9a92c3e_18 (e : Evidence) :
    review check_13b2d9a92c3e_18 e = .allowed ↔ established check_13b2d9a92c3e_18 e :=
  established_iff check_13b2d9a92c3e_18 e
example : tests check_13b2d9a92c3e_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第十八条（节选）　县级以上人民政府统计机构和有关部门根据统计工作需要，可以通过政府购买服务的方式，委托依法成立的社会统计服务机构实施数据的采集、核实、处理、分析和统计业务培训等活动。
许可条件与方式
-/
def check_dcaaf31cb32e_18 : Rule := ⟨.may, some "县级以上人民政府统计机构和有关部门根据统计工作需要", none, .method "通过政府购买服务的方式", "委托依法成立的社会统计服务机构实施数据的采集、核实、处理、分析和统计业务培训等活动"⟩
theorem rule_dcaaf31cb32e_18 (e : Evidence) :
    review check_dcaaf31cb32e_18 e = .allowed ↔ established check_dcaaf31cb32e_18 e :=
  established_iff check_dcaaf31cb32e_18 e
example : tests check_dcaaf31cb32e_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第二十七条（节选）　设区的市、县级人民政府可以根据本地区经济社会发展水平，扩大殡葬基本公共服务免费对象和项目范围。
许可条件与依据
-/
def check_c7d8836680aa_27 : Rule := ⟨.may, none, some "设区的市、县级人民政府", .basis "根据本地区经济社会发展水平", "扩大殡葬基本公共服务免费对象和项目范围"⟩
theorem rule_c7d8836680aa_27 (e : Evidence) :
    review check_c7d8836680aa_27 e = .allowed ↔ established check_c7d8836680aa_27 e :=
  established_iff check_c7d8836680aa_27 e
example : tests check_c7d8836680aa_27 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第三十七条（节选）　各级人民政府和有关部门可以通过减免行政事业性收费、发放床位建设补贴和床位运营补贴、购买服务、提供贷款贴息等方式，支持社会资本兴办老年公寓、老年康复中心、日间照料中心、老年护理院等养老服务机构。
许可条件与方式
-/
def check_c7d8836680aa_37 : Rule := ⟨.may, none, some "各级人民政府和有关部门", .method "通过减免行政事业性收费、发放床位建设补贴和床位运营补贴、购买服务、提供贷款贴息等方式", "支持社会资本兴办老年公寓、老年康复中心、日间照料中心、老年护理院等养老服务机构"⟩
theorem rule_c7d8836680aa_37 (e : Evidence) :
    review check_c7d8836680aa_37 e = .allowed ↔ established check_c7d8836680aa_37 e :=
  established_iff check_c7d8836680aa_37 e
example : tests check_c7d8836680aa_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第二十一条（节选）　符合条件的中等职业学校经省人民政府教育行政部门批准，可以设置专业学院，实施专科层次的职业教育。
许可条件与完整事项
-/
def check_43547675e9f6_21 : Rule := ⟨.may, some "符合条件的中等职业学校经省人民政府教育行政部门批准", none, .none, "设置专业学院，实施专科层次的职业教育"⟩
theorem rule_43547675e9f6_21 (e : Evidence) :
    review check_43547675e9f6_21 e = .allowed ↔ established check_43547675e9f6_21 e :=
  established_iff check_43547675e9f6_21 e
example : tests check_43547675e9f6_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第五条（节选）　设区的市、县级人民政府交通运输主管部门可以协商确定辖区界航道、跨辖区河流上下游航道的管理范围，报本级人民政府和上一级交通运输主管部门备案；
许可条件与完整事项
-/
def check_b3248b2e4633_5 : Rule := ⟨.may, none, some "设区的市、县级人民政府交通运输主管部门", .none, "协商确定辖区界航道、跨辖区河流上下游航道的管理范围，报本级人民政府和上一级交通运输主管部门备案"⟩
theorem rule_b3248b2e4633_5 (e : Evidence) :
    review check_b3248b2e4633_5 e = .allowed ↔ established check_b3248b2e4633_5 e :=
  established_iff check_b3248b2e4633_5 e
example : tests check_b3248b2e4633_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第十五条（节选）　审计机关根据审计工作需要，可以对与国家财政收支有关的特定事项和专项资金、基金的征集、管理、使用情况，向有关地方、部门、单位进行专项审计调查。
许可条件与完整事项
-/
def check_21f3867fc71d_15 : Rule := ⟨.may, some "审计机关根据审计工作需要", none, .none, "对与国家财政收支有关的特定事项和专项资金、基金的征集、管理、使用情况，向有关地方、部门、单位进行专项审计调查"⟩
theorem rule_21f3867fc71d_15 (e : Evidence) :
    review check_21f3867fc71d_15 e = .allowed ↔ established check_21f3867fc71d_15 e :=
  established_iff check_21f3867fc71d_15 e
example : tests check_21f3867fc71d_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第二十八条（节选）　县级以上人民政府可以利用基金、贴息等方式，引导各类金融机构加大对企业技术进步的支持力度。
许可条件与完整事项
-/
def check_0eb8de38e23c_28 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "利用基金、贴息等方式，引导各类金融机构加大对企业技术进步的支持力度"⟩
theorem rule_0eb8de38e23c_28 (e : Evidence) :
    review check_0eb8de38e23c_28 e = .allowed ↔ established check_0eb8de38e23c_28 e :=
  established_iff check_0eb8de38e23c_28 e
example : tests check_0eb8de38e23c_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第二十一条（节选）　非公有资本依照国家有关规定，可以投资广播电台、电视台的科技、音乐、体育、娱乐等节目的制作。
许可条件与完整事项
-/
def check_a6fb4b4326b4_21 : Rule := ⟨.may, some "非公有资本依照国家有关规定", none, .none, "投资广播电台、电视台的科技、音乐、体育、娱乐等节目的制作"⟩
theorem rule_a6fb4b4326b4_21 (e : Evidence) :
    review check_a6fb4b4326b4_21 e = .allowed ↔ established check_a6fb4b4326b4_21 e :=
  established_iff check_a6fb4b4326b4_21 e
example : tests check_a6fb4b4326b4_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第十二条（节选）　开发区管理机构可以依法实施综合执法，提高行政执法效率和水平。
许可条件与完整事项
-/
def check_f9a55d8ca21e_12 : Rule := ⟨.may, none, some "开发区管理机构", .none, "依法实施综合执法，提高行政执法效率和水平"⟩
theorem rule_f9a55d8ca21e_12 (e : Evidence) :
    review check_f9a55d8ca21e_12 e = .allowed ↔ established check_f9a55d8ca21e_12 e :=
  established_iff check_f9a55d8ca21e_12 e
example : tests check_f9a55d8ca21e_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第三十五条（节选）　志愿者需要帮助时，可以按照本人志愿服务累计时间和服务质量予以优待。
许可条件与完整事项
-/
def check_66b8747fe55b_35 : Rule := ⟨.may, some "志愿者需要帮助时", none, .none, "按照本人志愿服务累计时间和服务质量予以优待"⟩
theorem rule_66b8747fe55b_35 (e : Evidence) :
    review check_66b8747fe55b_35 e = .allowed ↔ established check_66b8747fe55b_35 e :=
  established_iff check_66b8747fe55b_35 e
example : tests check_66b8747fe55b_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第三十九条（节选）　退役军人自主就业、创业的，可以按照规定免费参加政府组织的职业教育、就业技能培训和创业培训，依法享受创业担保贷款、税收减免等扶持和优待。
许可条件与完整事项
-/
def check_95cb8e645411_39 : Rule := ⟨.may, some "退役军人自主就业、创业的", none, .none, "按照规定免费参加政府组织的职业教育、就业技能培训和创业培训，依法享受创业担保贷款、税收减免等扶持和优待"⟩
theorem rule_95cb8e645411_39 (e : Evidence) :
    review check_95cb8e645411_39 e = .allowed ↔ established check_95cb8e645411_39 e :=
  established_iff check_95cb8e645411_39 e
example : tests check_95cb8e645411_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第三十八条（节选）　因国家安全和公共利益的需要，省人民政府可以依法发布无线电管制命令，实施无线电管制。
许可条件与完整事项
-/
def check_679c8df46a00_38 : Rule := ⟨.may, some "因国家安全和公共利益的需要", some "省人民政府", .none, "依法发布无线电管制命令，实施无线电管制"⟩
theorem rule_679c8df46a00_38 (e : Evidence) :
    review check_679c8df46a00_38 e = .allowed ↔ established check_679c8df46a00_38 e :=
  established_iff check_679c8df46a00_38 e
example : tests check_679c8df46a00_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第十四条（节选）　设区的市人民政府可以根据本行政区域的经济发展水平，放宽公民获得法律援助的经济困难标准。
许可条件与依据
-/
def check_fedb2f4f837a_14 : Rule := ⟨.may, none, some "设区的市人民政府", .basis "根据本行政区域的经济发展水平", "放宽公民获得法律援助的经济困难标准"⟩
theorem rule_fedb2f4f837a_14 (e : Evidence) :
    review check_fedb2f4f837a_14 e = .allowed ↔ established check_fedb2f4f837a_14 e :=
  established_iff check_fedb2f4f837a_14 e
example : tests check_fedb2f4f837a_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第十五条（节选）　司法机关、行政执法机关可以通过法律咨询、典型案例解析等形式向社会进行法治宣传，依照有关规定开展公民旁听司法活动、观摩行政执法活动。
许可条件与完整事项
-/
def check_2c3c4f340eb3_15 : Rule := ⟨.may, none, some "司法机关、行政执法机关", .none, "通过法律咨询、典型案例解析等形式向社会进行法治宣传，依照有关规定开展公民旁听司法活动、观摩行政执法活动"⟩
theorem rule_2c3c4f340eb3_15 (e : Evidence) :
    review check_2c3c4f340eb3_15 e = .allowed ↔ established check_2c3c4f340eb3_15 e :=
  established_iff check_2c3c4f340eb3_15 e
example : tests check_2c3c4f340eb3_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第六条（节选）　消费者有权要求经营者提供的商品和服务，符合保障人身、财产安全的要求。
行使条件与完整事项
-/
def check_eb3019d1c5c5_6 : Rule := ⟨.right, none, some "消费者", .none, "要求经营者提供的商品和服务，符合保障人身、财产安全的要求"⟩
theorem rule_eb3019d1c5c5_6 (e : Evidence) :
    review check_eb3019d1c5c5_6 e = .entitled ↔ established check_eb3019d1c5c5_6 e :=
  established_iff check_eb3019d1c5c5_6 e
example : tests check_eb3019d1c5c5_6 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第四十八条（节选）　省消费者权益保护委员会可以委托有资格的机构依照国家有关规定对商品和服务进行比较试验，并公布结果。
许可条件与完整事项
-/
def check_eb3019d1c5c5_48 : Rule := ⟨.may, none, some "省消费者权益保护委员会", .none, "委托有资格的机构依照国家有关规定对商品和服务进行比较试验，并公布结果"⟩
theorem rule_eb3019d1c5c5_48 (e : Evidence) :
    review check_eb3019d1c5c5_48 e = .allowed ↔ established check_eb3019d1c5c5_48 e :=
  established_iff check_eb3019d1c5c5_48 e
example : tests check_eb3019d1c5c5_48 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第六十条（节选）　消防救援机构有权根据需要封闭火灾现场，负责调查火灾原因，统计火灾损失。
行使条件与完整事项
-/
def check_797aea3f5e44_60 : Rule := ⟨.right, none, some "消防救援机构", .none, "根据需要封闭火灾现场，负责调查火灾原因，统计火灾损失"⟩
theorem rule_797aea3f5e44_60 (e : Evidence) :
    review check_797aea3f5e44_60 e = .entitled ↔ established check_797aea3f5e44_60 e :=
  established_iff check_797aea3f5e44_60 e
example : tests check_797aea3f5e44_60 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第四十八条（节选）　戒毒人员可以按照国家和省有关规定参加社会保险，获得社会救助。
许可条件与完整事项
-/
def check_5438c35b5889_48 : Rule := ⟨.may, none, some "戒毒人员", .none, "按照国家和省有关规定参加社会保险，获得社会救助"⟩
theorem rule_5438c35b5889_48 (e : Evidence) :
    review check_5438c35b5889_48 e = .allowed ↔ established check_5438c35b5889_48 e :=
  established_iff check_5438c35b5889_48 e
example : tests check_5438c35b5889_48 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第十一条（节选）　见义勇为没有申报人、举荐人的，行为发生地的县（市、区）平安建设工作机构可以在调查核实后，组织评审委员会评审确认。
许可条件与完整事项
-/
def check_24a5bc6495e9_11 : Rule := ⟨.may, some "见义勇为没有申报人、举荐人的", some "行为发生地的县（市、区）平安建设工作机构", .none, "在调查核实后，组织评审委员会评审确认"⟩
theorem rule_24a5bc6495e9_11 (e : Evidence) :
    review check_24a5bc6495e9_11 e = .allowed ↔ established check_24a5bc6495e9_11 e :=
  established_iff check_24a5bc6495e9_11 e
example : tests check_24a5bc6495e9_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第十三条（节选）　上级财政部门可以将其管辖范围内的财政监督事项，委托下级财政部门实施监督检查；
许可条件与完整事项
-/
def check_76ddd516d4d6_13 : Rule := ⟨.may, none, some "上级财政部门", .none, "将其管辖范围内的财政监督事项，委托下级财政部门实施监督检查"⟩
theorem rule_76ddd516d4d6_13 (e : Evidence) :
    review check_76ddd516d4d6_13 e = .allowed ↔ established check_76ddd516d4d6_13 e :=
  established_iff check_76ddd516d4d6_13 e
example : tests check_76ddd516d4d6_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第四十四条（节选）　海事管理机构因船舶污染事故应急处置的需要，可以依法采取组织清除、打捞、拖航、引航、卸载等必要措施。
许可条件与完整事项
-/
def check_a0207cd7bf41_44 : Rule := ⟨.may, some "海事管理机构因船舶污染事故应急处置的需要", none, .none, "依法采取组织清除、打捞、拖航、引航、卸载等必要措施"⟩
theorem rule_a0207cd7bf41_44 (e : Evidence) :
    review check_a0207cd7bf41_44 e = .allowed ↔ established check_a0207cd7bf41_44 e :=
  established_iff check_a0207cd7bf41_44 e
example : tests check_a0207cd7bf41_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第二十三条（节选）　县级以上人民政府可以结合节庆、当地民间习俗等文化活动，组织开展代表性项目的展示、表演等活动。
许可条件与完整事项
-/
def check_68013b865e6c_23 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "结合节庆、当地民间习俗等文化活动，组织开展代表性项目的展示、表演等活动"⟩
theorem rule_68013b865e6c_23 (e : Evidence) :
    review check_68013b865e6c_23 e = .allowed ↔ established check_68013b865e6c_23 e :=
  established_iff check_68013b865e6c_23 e
example : tests check_68013b865e6c_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
