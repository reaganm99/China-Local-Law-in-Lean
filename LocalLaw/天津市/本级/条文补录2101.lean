import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第十五条（节选）　管委会可以探索委托具备相应条件的机构行使出资人权利，将财政性资金通过阶段性持有股权方式，支持企业开展技术、管理以及商业模式等创新。
许可条件与完整事项
-/
def check_3a3560ea55e1_15 : Rule := ⟨.may, none, some "管委会", .none, "探索委托具备相应条件的机构行使出资人权利，将财政性资金通过阶段性持有股权方式，支持企业开展技术、管理以及商业模式等创新"⟩
theorem rule_3a3560ea55e1_15 (e : Evidence) :
    review check_3a3560ea55e1_15 e = .allowed ↔ established check_3a3560ea55e1_15 e :=
  established_iff check_3a3560ea55e1_15 e
example : tests check_3a3560ea55e1_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第三十二条（节选）　根据产业发展需要，符合条件的高等学校、研究开发机构、医院、大型企业等单位可以申请开展职称自主评审。
许可条件与完整事项
-/
def check_3a3560ea55e1_32 : Rule := ⟨.may, some "根据产业发展需要", some "符合条件的高等学校、研究开发机构、医院、大型企业等单位", .none, "申请开展职称自主评审"⟩
theorem rule_3a3560ea55e1_32 (e : Evidence) :
    review check_3a3560ea55e1_32 e = .allowed ↔ established check_3a3560ea55e1_32 e :=
  established_iff check_3a3560ea55e1_32 e
example : tests check_3a3560ea55e1_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第十八条（节选）　企业、事业单位可以根据需要，同在国内连续脱产接受继续教育学习半年以上、半脱产学习一年以上，以及被派出国、出境进修、培训的专业技术人员和管理人员，就接受继续教育后为本单位服务的年限和违约责任等事项签订书面协议。
许可条件与完整事项
-/
def check_3045d1dfb912_18 : Rule := ⟨.may, none, some "企业、事业单位", .none, "根据需要，同在国内连续脱产接受继续教育学习半年以上、半脱产学习一年以上，以及被派出国、出境进修、培训的专业技术人员和管理人员，就接受继续教育后为本单位服务的年限和违约责任等事项签订书面协议"⟩
theorem rule_3045d1dfb912_18 (e : Evidence) :
    review check_3045d1dfb912_18 e = .allowed ↔ established check_3045d1dfb912_18 e :=
  established_iff check_3045d1dfb912_18 e
example : tests check_3045d1dfb912_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文节选
第九条（节选）　乡、民族乡、镇人民代表大会根据需要，可以设立计划和预算审查委员会、议案审查委员会，在主席团领导下进行工作，任期同本届人民代表大会任期相同。
许可条件与完整事项
-/
def check_97138df545c7_9 : Rule := ⟨.may, some "乡、民族乡、镇人民代表大会根据需要", none, .none, "设立计划和预算审查委员会、议案审查委员会，在主席团领导下进行工作，任期同本届人民代表大会任期相同"⟩
theorem rule_97138df545c7_9 (e : Evidence) :
    review check_97138df545c7_9 e = .allowed ↔ established check_97138df545c7_9 e :=
  established_iff check_97138df545c7_9 e
example : tests check_97138df545c7_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文节选
第十二条（节选）　没有上述标准的，可以依据企业标准、合同约定的技术指标，以及以产品包装、说明、广告、实物样品标明的指标。
许可条件与完整事项
-/
def check_c412e2e5f2d1_12 : Rule := ⟨.may, some "没有上述标准的", none, .none, "依据企业标准、合同约定的技术指标，以及以产品包装、说明、广告、实物样品标明的指标"⟩
theorem rule_c412e2e5f2d1_12 (e : Evidence) :
    review check_c412e2e5f2d1_12 e = .allowed ↔ established check_c412e2e5f2d1_12 e :=
  established_iff check_c412e2e5f2d1_12 e
example : tests check_c412e2e5f2d1_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第四十九条（节选）　区人民政府可以结合实际实行特色化区域人才服务，吸引高层次人才在本行政区域内工作生活。
许可条件与完整事项
-/
def check_78f151ec4977_49 : Rule := ⟨.may, none, some "区人民政府", .none, "结合实际实行特色化区域人才服务，吸引高层次人才在本行政区域内工作生活"⟩
theorem rule_78f151ec4977_49 (e : Evidence) :
    review check_78f151ec4977_49 e = .allowed ↔ established check_78f151ec4977_49 e :=
  established_iff check_78f151ec4977_49 e
example : tests check_78f151ec4977_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第五十条（节选）　区人民政府可以结合实际建设人才社区，丰富居住、商务、消费、休闲、教育、医疗等功能。
许可条件与完整事项
-/
def check_78f151ec4977_50 : Rule := ⟨.may, none, some "区人民政府", .none, "结合实际建设人才社区，丰富居住、商务、消费、休闲、教育、医疗等功能"⟩
theorem rule_78f151ec4977_50 (e : Evidence) :
    review check_78f151ec4977_50 e = .allowed ↔ established check_78f151ec4977_50 e :=
  established_iff check_78f151ec4977_50 e
example : tests check_78f151ec4977_50 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第六条（节选）　代表可以通过参加视察、专题调研、代表组活动、联系原选举单位和人民群众等方式，深入调查研究，对本市国家权力机关、行政机关、监察机关、审判机关、检察机关和有关组织的工作提出建议、批评和意见。
许可条件与方式
-/
def check_6d1388a5ca37_6 : Rule := ⟨.may, none, some "代表", .method "通过参加视察、专题调研、代表组活动、联系原选举单位和人民群众等方式", "深入调查研究，对本市国家权力机关、行政机关、监察机关、审判机关、检察机关和有关组织的工作提出建议、批评和意见"⟩
theorem rule_6d1388a5ca37_6 (e : Evidence) :
    review check_6d1388a5ca37_6 e = .allowed ↔ established check_6d1388a5ca37_6 e :=
  established_iff check_6d1388a5ca37_6 e
example : tests check_6d1388a5ca37_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第十二条（节选）　主任会议可以决定将报告交有关专门委员会审议。
许可条件与完整事项
-/
def check_cbb8d993db2b_12 : Rule := ⟨.may, none, some "主任会议", .none, "决定将报告交有关专门委员会审议"⟩
theorem rule_cbb8d993db2b_12 (e : Evidence) :
    review check_cbb8d993db2b_12 e = .allowed ↔ established check_cbb8d993db2b_12 e :=
  established_iff check_cbb8d993db2b_12 e
example : tests check_cbb8d993db2b_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第二十条（节选）　区人大常委会可以根据本办法，制定具体工作程序。
许可条件与完整事项
-/
def check_cbb8d993db2b_20 : Rule := ⟨.may, none, some "区人大常委会", .none, "根据本办法，制定具体工作程序"⟩
theorem rule_cbb8d993db2b_20 (e : Evidence) :
    review check_cbb8d993db2b_20 e = .allowed ↔ established check_cbb8d993db2b_20 e :=
  established_iff check_cbb8d993db2b_20 e
example : tests check_cbb8d993db2b_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第五十一条（节选）　监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的，可以向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人大常委会。
许可条件与完整事项
-/
def check_0c36f6d1d318_51 : Rule := ⟨.may, some "监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的", none, .none, "向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人大常委会"⟩
theorem rule_0c36f6d1d318_51 (e : Evidence) :
    review check_0c36f6d1d318_51 e = .allowed ↔ established check_0c36f6d1d318_51 e :=
  established_iff check_0c36f6d1d318_51 e
example : tests check_0c36f6d1d318_51 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第十二条（节选）　人数较多的代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_afc2181346ad_12 : Rule := ⟨.may, none, some "人数较多的代表团", .none, "分设若干代表小组"⟩
theorem rule_afc2181346ad_12 (e : Evidence) :
    review check_afc2181346ad_12 e = .allowed ↔ established check_afc2181346ad_12 e :=
  established_iff check_afc2181346ad_12 e
example : tests check_afc2181346ad_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第十九条（节选）　主席团根据需要，可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_afc2181346ad_19 : Rule := ⟨.may, some "主席团根据需要", none, .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_afc2181346ad_19 (e : Evidence) :
    review check_afc2181346ad_19 e = .allowed ↔ established check_afc2181346ad_19 e :=
  established_iff check_afc2181346ad_19 e
example : tests check_afc2181346ad_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第二十三条（节选）　大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_afc2181346ad_23 : Rule := ⟨.may, none, some "大会全体会议", .none, "设旁听席"⟩
theorem rule_afc2181346ad_23 (e : Evidence) :
    review check_afc2181346ad_23 e = .allowed ↔ established check_afc2181346ad_23 e :=
  established_iff check_afc2181346ad_23 e
example : tests check_afc2181346ad_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第二十四条（节选）　大会全体会议可以通过报刊、广播、电视、网络等媒体进行公开报道。
许可条件与完整事项
-/
def check_afc2181346ad_24 : Rule := ⟨.may, none, some "大会全体会议", .none, "通过报刊、广播、电视、网络等媒体进行公开报道"⟩
theorem rule_afc2181346ad_24 (e : Evidence) :
    review check_afc2181346ad_24 e = .allowed ↔ established check_afc2181346ad_24 e :=
  established_iff check_afc2181346ad_24 e
example : tests check_afc2181346ad_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第四十四条（节选）　单位和职工不提供证明材料的，可以按照本市统计部门公布的上年职工平均工资确定。
许可条件与完整事项
-/
def check_545467a8a381_44 : Rule := ⟨.may, some "单位和职工不提供证明材料的", none, .none, "按照本市统计部门公布的上年职工平均工资确定"⟩
theorem rule_545467a8a381_44 (e : Evidence) :
    review check_545467a8a381_44 e = .allowed ↔ established check_545467a8a381_44 e :=
  established_iff check_545467a8a381_44 e
example : tests check_545467a8a381_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第九条（节选）　区人民政府可以建设本级政务数据共享平台和开放平台，并分别接入市共享平台和开放平台。
许可条件与完整事项
-/
def check_2523c83fab3b_9 : Rule := ⟨.may, none, some "区人民政府", .none, "建设本级政务数据共享平台和开放平台，并分别接入市共享平台和开放平台"⟩
theorem rule_2523c83fab3b_9 (e : Evidence) :
    review check_2523c83fab3b_9 e = .allowed ↔ established check_2523c83fab3b_9 e :=
  established_iff check_2523c83fab3b_9 e
example : tests check_2523c83fab3b_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第四十四条（节选）　市和区人民政府可以通过发放体育惠民卡等消费补贴方式，促进健身消费和服务，引导公众积极参与全民健身活动。
许可条件与方式
-/
def check_ccea61a72eec_44 : Rule := ⟨.may, none, some "市和区人民政府", .method "通过发放体育惠民卡等消费补贴方式", "促进健身消费和服务，引导公众积极参与全民健身活动"⟩
theorem rule_ccea61a72eec_44 (e : Evidence) :
    review check_ccea61a72eec_44 e = .allowed ↔ established check_ccea61a72eec_44 e :=
  established_iff check_ccea61a72eec_44 e
example : tests check_ccea61a72eec_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第十四条（节选）　市人民政府可以根据实际情况，对重点管理区养犬管理服务费的收取标准进行调整，报市人民代表大会常务委员会备案。
许可条件与依据
-/
def check_47538edad17c_14 : Rule := ⟨.may, none, some "市人民政府", .basis "根据实际情况", "对重点管理区养犬管理服务费的收取标准进行调整，报市人民代表大会常务委员会备案"⟩
theorem rule_47538edad17c_14 (e : Evidence) :
    review check_47538edad17c_14 e = .allowed ↔ established check_47538edad17c_14 e :=
  established_iff check_47538edad17c_14 e
example : tests check_47538edad17c_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第三十二条（节选）　市和有农业的区人民政府可以根据实际情况，建立农业机械化示范基地。
许可条件与依据
-/
def check_140d55b85f46_32 : Rule := ⟨.may, none, some "市和有农业的区人民政府", .basis "根据实际情况", "建立农业机械化示范基地"⟩
theorem rule_140d55b85f46_32 (e : Evidence) :
    review check_140d55b85f46_32 e = .allowed ↔ established check_140d55b85f46_32 e :=
  established_iff check_140d55b85f46_32 e
example : tests check_140d55b85f46_32 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第七条（节选）　劳动保障行政部门可以在工会、共青团、妇联、行业主管部门等单位聘请劳动保障法律监督员，协助专职、兼职监察员开展工作。
许可条件与完整事项
-/
def check_fdd56c4e47df_7 : Rule := ⟨.may, none, some "劳动保障行政部门", .none, "在工会、共青团、妇联、行业主管部门等单位聘请劳动保障法律监督员，协助专职、兼职监察员开展工作"⟩
theorem rule_fdd56c4e47df_7 (e : Evidence) :
    review check_fdd56c4e47df_7 e = .allowed ↔ established check_fdd56c4e47df_7 e :=
  established_iff check_fdd56c4e47df_7 e
example : tests check_fdd56c4e47df_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第十四条（节选）　劳动保障监察根据需要，可以采取日常巡视检查、专项检查、年度检查、举报检查以及劳动管理制度备案审查等方式；
许可条件与完整事项
-/
def check_fdd56c4e47df_14 : Rule := ⟨.may, some "劳动保障监察根据需要", none, .none, "采取日常巡视检查、专项检查、年度检查、举报检查以及劳动管理制度备案审查等方式"⟩
theorem rule_fdd56c4e47df_14 (e : Evidence) :
    review check_fdd56c4e47df_14 e = .allowed ↔ established check_fdd56c4e47df_14 e :=
  established_iff check_fdd56c4e47df_14 e
example : tests check_fdd56c4e47df_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第二十四条（节选）　离休、退休人员可以凭选民资格证明列入现居住地选民名单，参加选举。
许可条件与完整事项
-/
def check_6c08b68ed8d9_24 : Rule := ⟨.may, none, some "离休、退休人员", .none, "凭选民资格证明列入现居住地选民名单，参加选举"⟩
theorem rule_6c08b68ed8d9_24 (e : Evidence) :
    review check_6c08b68ed8d9_24 e = .allowed ↔ established check_6c08b68ed8d9_24 e :=
  established_iff check_6c08b68ed8d9_24 e
example : tests check_6c08b68ed8d9_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第四十六条（节选）　选民可以在秘密写票处填写选票。
许可条件与完整事项
-/
def check_6c08b68ed8d9_46 : Rule := ⟨.may, none, some "选民", .none, "在秘密写票处填写选票"⟩
theorem rule_6c08b68ed8d9_46 (e : Evidence) :
    review check_6c08b68ed8d9_46 e = .allowed ↔ established check_6c08b68ed8d9_46 e :=
  established_iff check_6c08b68ed8d9_46 e
example : tests check_6c08b68ed8d9_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第三十五条（节选）　司法行政部门根据需要，可以委托第三方对司法鉴定机构进行质量评估、对司法鉴定人进行执业能力测试。
许可条件与完整事项
-/
def check_ee98dc9bc782_35 : Rule := ⟨.may, some "司法行政部门根据需要", none, .none, "委托第三方对司法鉴定机构进行质量评估、对司法鉴定人进行执业能力测试"⟩
theorem rule_ee98dc9bc782_35 (e : Evidence) :
    review check_ee98dc9bc782_35 e = .allowed ↔ established check_ee98dc9bc782_35 e :=
  established_iff check_ee98dc9bc782_35 e
example : tests check_ee98dc9bc782_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第三十条（节选）　实施风险管控、修复活动前，市和区人民政府有关部门可以根据实际情况，要求土壤污染责任人、土地使用权人采取移除污染源、防止污染扩散等措施。
许可条件与依据
-/
def check_3edf90c2581f_30 : Rule := ⟨.may, some "实施风险管控、修复活动前", some "市和区人民政府有关部门", .basis "根据实际情况", "要求土壤污染责任人、土地使用权人采取移除污染源、防止污染扩散等措施"⟩
theorem rule_3edf90c2581f_30 (e : Evidence) :
    review check_3edf90c2581f_30 e = .allowed ↔ established check_3edf90c2581f_30 e :=
  established_iff check_3edf90c2581f_30 e
example : tests check_3edf90c2581f_30 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第六十二条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_2f5eb3d9452c_62 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_2f5eb3d9452c_62 (e : Evidence) :
    review check_2f5eb3d9452c_62 e = .allowed ↔ established check_2f5eb3d9452c_62 e :=
  established_iff check_2f5eb3d9452c_62 e
example : tests check_2f5eb3d9452c_62 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第五十七条（节选）　因国家和本市重点项目的建设需要，城乡规划主管部门可以对重点项目的特定部位核发建设工程规划许可证。
许可条件与完整事项
-/
def check_c2f1437f4504_57 : Rule := ⟨.may, some "因国家和本市重点项目的建设需要", some "城乡规划主管部门", .none, "对重点项目的特定部位核发建设工程规划许可证"⟩
theorem rule_c2f1437f4504_57 (e : Evidence) :
    review check_c2f1437f4504_57 e = .allowed ↔ established check_c2f1437f4504_57 e :=
  established_iff check_c2f1437f4504_57 e
example : tests check_c2f1437f4504_57 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第十七条（节选）　物业权利人可以向区住房建设部门申报城市更新项目，经评估后按照规定纳入项目库。
许可条件与完整事项
-/
def check_b8083ba54a43_17 : Rule := ⟨.may, none, some "物业权利人", .none, "向区住房建设部门申报城市更新项目，经评估后按照规定纳入项目库"⟩
theorem rule_b8083ba54a43_17 (e : Evidence) :
    review check_b8083ba54a43_17 e = .allowed ↔ established check_b8083ba54a43_17 e :=
  established_iff check_b8083ba54a43_17 e
example : tests check_b8083ba54a43_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第二十三条（节选）　本市人民政府可以根据上年度职工工资增长率的一定比例，每年相应调整基本养老金。
许可条件与完整事项
-/
def check_8f06f2d45a09_23 : Rule := ⟨.may, none, some "本市人民政府", .none, "根据上年度职工工资增长率的一定比例，每年相应调整基本养老金"⟩
theorem rule_8f06f2d45a09_23 (e : Evidence) :
    review check_8f06f2d45a09_23 e = .allowed ↔ established check_8f06f2d45a09_23 e :=
  established_iff check_8f06f2d45a09_23 e
example : tests check_8f06f2d45a09_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第四十一条（节选）　市人民政府可以根据国务院有关规定，调整企业职工基本养老保险的缴费基数、缴费比例和计发办法，报市人民代表大会常务委员会备案。
许可条件与依据
-/
def check_8f06f2d45a09_41 : Rule := ⟨.may, none, some "市人民政府", .basis "根据国务院有关规定", "调整企业职工基本养老保险的缴费基数、缴费比例和计发办法，报市人民代表大会常务委员会备案"⟩
theorem rule_8f06f2d45a09_41 (e : Evidence) :
    review check_8f06f2d45a09_41 e = .allowed ↔ established check_8f06f2d45a09_41 e :=
  established_iff check_8f06f2d45a09_41 e
example : tests check_8f06f2d45a09_41 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第二十四条（节选）　人民防空主管部门根据防空警报发送需要，可以设置车载防空警报器。
许可条件与完整事项
-/
def check_c64f659481e4_24 : Rule := ⟨.may, some "人民防空主管部门根据防空警报发送需要", none, .none, "设置车载防空警报器"⟩
theorem rule_c64f659481e4_24 (e : Evidence) :
    review check_c64f659481e4_24 e = .allowed ↔ established check_c64f659481e4_24 e :=
  established_iff check_c64f659481e4_24 e
example : tests check_c64f659481e4_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第十二条（节选）　乡、民族乡、镇的人民代表大会代表根据实际需要，可以组成代表团。
许可条件与完整事项
-/
def check_05ecc0f8c64e_12 : Rule := ⟨.may, some "乡、民族乡、镇的人民代表大会代表根据实际需要", none, .none, "组成代表团"⟩
theorem rule_05ecc0f8c64e_12 (e : Evidence) :
    review check_05ecc0f8c64e_12 e = .allowed ↔ established check_05ecc0f8c64e_12 e :=
  established_iff check_05ecc0f8c64e_12 e
example : tests check_05ecc0f8c64e_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第四十二条（节选）　市和区人民代表大会常务委员会可以运用现代信息技术，建立健全代表履职网络平台，为代表依法履职、加强履职学习培训等提供便利和服务。
许可条件与完整事项
-/
def check_05ecc0f8c64e_42 : Rule := ⟨.may, none, some "市和区人民代表大会常务委员会", .none, "运用现代信息技术，建立健全代表履职网络平台，为代表依法履职、加强履职学习培训等提供便利和服务"⟩
theorem rule_05ecc0f8c64e_42 (e : Evidence) :
    review check_05ecc0f8c64e_42 e = .allowed ↔ established check_05ecc0f8c64e_42 e :=
  established_iff check_05ecc0f8c64e_42 e
example : tests check_05ecc0f8c64e_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第四十九条（节选）　市和区人民代表大会常务委员会主任会议可以围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，确定重点督促办理的代表建议、批评和意见。
许可条件与完整事项
-/
def check_05ecc0f8c64e_49 : Rule := ⟨.may, none, some "市和区人民代表大会常务委员会主任会议", .none, "围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，确定重点督促办理的代表建议、批评和意见"⟩
theorem rule_05ecc0f8c64e_49 (e : Evidence) :
    review check_05ecc0f8c64e_49 e = .allowed ↔ established check_05ecc0f8c64e_49 e :=
  established_iff check_05ecc0f8c64e_49 e
example : tests check_05ecc0f8c64e_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第十一条（节选）　经海关批准，台湾同胞投资企业可以设立保税仓库。
许可条件与完整事项
-/
def check_4b8fd15e81d3_11 : Rule := ⟨.may, some "经海关批准", some "台湾同胞投资企业", .none, "设立保税仓库"⟩
theorem rule_4b8fd15e81d3_11 (e : Evidence) :
    review check_4b8fd15e81d3_11 e = .allowed ↔ established check_4b8fd15e81d3_11 e :=
  established_iff check_4b8fd15e81d3_11 e
example : tests check_4b8fd15e81d3_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第十六条（节选）　台湾同胞投资企业的职工可以依法建立工会组织，维护自己的合法权利。
许可条件与完整事项
-/
def check_4b8fd15e81d3_16 : Rule := ⟨.may, none, some "台湾同胞投资企业的职工", .none, "依法建立工会组织，维护自己的合法权利"⟩
theorem rule_4b8fd15e81d3_16 (e : Evidence) :
    review check_4b8fd15e81d3_16 e = .allowed ↔ established check_4b8fd15e81d3_16 e :=
  established_iff check_4b8fd15e81d3_16 e
example : tests check_4b8fd15e81d3_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第十八条（节选）　居民会议在必要情况下，可以邀请本居住地区的单位参加。
许可条件与完整事项
-/
def check_20c636b1e497_18 : Rule := ⟨.may, some "居民会议在必要情况下", none, .none, "邀请本居住地区的单位参加"⟩
theorem rule_20c636b1e497_18 (e : Evidence) :
    review check_20c636b1e497_18 e = .allowed ↔ established check_20c636b1e497_18 e :=
  established_iff check_20c636b1e497_18 e
example : tests check_20c636b1e497_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第二十九条（节选）　工会可以通过购买社会服务等方式，为职工提供疗休养、托育托管、婚恋交友、心理咨询等服务，提升职工生活品质。
许可条件与方式
-/
def check_e3ecc4fc9aeb_29 : Rule := ⟨.may, none, some "工会", .method "通过购买社会服务等方式", "为职工提供疗休养、托育托管、婚恋交友、心理咨询等服务，提升职工生活品质"⟩
theorem rule_e3ecc4fc9aeb_29 (e : Evidence) :
    review check_e3ecc4fc9aeb_29 e = .allowed ↔ established check_e3ecc4fc9aeb_29 e :=
  established_iff check_e3ecc4fc9aeb_29 e
example : tests check_e3ecc4fc9aeb_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第十二条（节选）　当事人对人民政府的处理决定不服的，可以在接到通知之日起一个月内，向人民法院起诉。
许可条件与完整事项
-/
def check_2e2c415bb730_12 : Rule := ⟨.may, some "当事人对人民政府的处理决定不服的", none, .none, "在接到通知之日起一个月内，向人民法院起诉"⟩
theorem rule_2e2c415bb730_12 (e : Evidence) :
    review check_2e2c415bb730_12 e = .allowed ↔ established check_2e2c415bb730_12 e :=
  established_iff check_2e2c415bb730_12 e
example : tests check_2e2c415bb730_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第十一条（节选）　审计机关有权对属于审计监督对象的单位的内部审计工作，依法进行业务指导和监督。
行使条件与完整事项
-/
def check_6a4c89ac941f_11 : Rule := ⟨.right, none, some "审计机关", .none, "对属于审计监督对象的单位的内部审计工作，依法进行业务指导和监督"⟩
theorem rule_6a4c89ac941f_11 (e : Evidence) :
    review check_6a4c89ac941f_11 e = .entitled ↔ established check_6a4c89ac941f_11 e :=
  established_iff check_6a4c89ac941f_11 e
example : tests check_6a4c89ac941f_11 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第九条（节选）　市和区总工会可以聘请兼职劳动法律监督员。
许可条件与完整事项
-/
def check_6583d99f1c45_9 : Rule := ⟨.may, none, some "市和区总工会", .none, "聘请兼职劳动法律监督员"⟩
theorem rule_6583d99f1c45_9 (e : Evidence) :
    review check_6583d99f1c45_9 e = .allowed ↔ established check_6583d99f1c45_9 e :=
  established_iff check_6583d99f1c45_9 e
example : tests check_6583d99f1c45_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第十七条（节选）　劳动者和用人单位对本单位执行相关劳动法律法规情况意见不一致的，工会劳动法律监督委员会可以依法进行必要的调查，向有关人员了解情况，查阅、复制相关资料。
许可条件与完整事项
-/
def check_6583d99f1c45_17 : Rule := ⟨.may, some "劳动者和用人单位对本单位执行相关劳动法律法规情况意见不一致的", some "工会劳动法律监督委员会", .none, "依法进行必要的调查，向有关人员了解情况，查阅、复制相关资料"⟩
theorem rule_6583d99f1c45_17 (e : Evidence) :
    review check_6583d99f1c45_17 e = .allowed ↔ established check_6583d99f1c45_17 e :=
  established_iff check_6583d99f1c45_17 e
example : tests check_6583d99f1c45_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第二十四条（节选）　市和区总工会可以通过设立法律顾问、聘请律师、购买服务等方式为工会劳动法律监督委员会提供法律服务。
许可条件与完整事项
-/
def check_6583d99f1c45_24 : Rule := ⟨.may, none, some "市和区总工会", .none, "通过设立法律顾问、聘请律师、购买服务等方式为工会劳动法律监督委员会提供法律服务"⟩
theorem rule_6583d99f1c45_24 (e : Evidence) :
    review check_6583d99f1c45_24 e = .allowed ↔ established check_6583d99f1c45_24 e :=
  established_iff check_6583d99f1c45_24 e
example : tests check_6583d99f1c45_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第七条（节选）　市建设行政主管部门根据本市实际情况，可以制定严于国家要求的工艺、设备、材料等淘汰目录，并向社会发布。
许可条件与完整事项
-/
def check_a0e88c5e36be_7 : Rule := ⟨.may, some "市建设行政主管部门根据本市实际情况", none, .none, "制定严于国家要求的工艺、设备、材料等淘汰目录，并向社会发布"⟩
theorem rule_a0e88c5e36be_7 (e : Evidence) :
    review check_a0e88c5e36be_7 e = .allowed ↔ established check_a0e88c5e36be_7 e :=
  established_iff check_a0e88c5e36be_7 e
example : tests check_a0e88c5e36be_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第十七条（节选）　志愿服务组织可以根据志愿服务实际需要和自身条件，为志愿者办理相应的保险。
许可条件与依据
-/
def check_b53dc4842997_17 : Rule := ⟨.may, none, some "志愿服务组织", .basis "根据志愿服务实际需要和自身条件", "为志愿者办理相应的保险"⟩
theorem rule_b53dc4842997_17 (e : Evidence) :
    review check_b53dc4842997_17 e = .allowed ↔ established check_b53dc4842997_17 e :=
  established_iff check_b53dc4842997_17 e
example : tests check_b53dc4842997_17 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第三十七条（节选）　区人民政府可以设立公益岗位，招聘社会工作者，从事志愿服务运营管理工作。
许可条件与完整事项
-/
def check_b53dc4842997_37 : Rule := ⟨.may, none, some "区人民政府", .none, "设立公益岗位，招聘社会工作者，从事志愿服务运营管理工作"⟩
theorem rule_b53dc4842997_37 (e : Evidence) :
    review check_b53dc4842997_37 e = .allowed ↔ established check_b53dc4842997_37 e :=
  established_iff check_b53dc4842997_37 e
example : tests check_b53dc4842997_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第二十九条（节选）　市房地产交易行政主管部门可以制定房地产中介服务合同示范文本，向社会推广使用。
许可条件与完整事项
-/
def check_fd2c5a07b0f7_29 : Rule := ⟨.may, none, some "市房地产交易行政主管部门", .none, "制定房地产中介服务合同示范文本，向社会推广使用"⟩
theorem rule_fd2c5a07b0f7_29 (e : Evidence) :
    review check_fd2c5a07b0f7_29 e = .allowed ↔ established check_fd2c5a07b0f7_29 e :=
  established_iff check_fd2c5a07b0f7_29 e
example : tests check_fd2c5a07b0f7_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第九条（节选）　文物鉴定委员会可以依法接受司法机关的委托，对涉案文物进行鉴定。
许可条件与完整事项
-/
def check_1168d93fa383_9 : Rule := ⟨.may, none, some "文物鉴定委员会", .none, "依法接受司法机关的委托，对涉案文物进行鉴定"⟩
theorem rule_1168d93fa383_9 (e : Evidence) :
    review check_1168d93fa383_9 e = .allowed ↔ established check_1168d93fa383_9 e :=
  established_iff check_1168d93fa383_9 e
example : tests check_1168d93fa383_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第二十一条（节选）　民办学校根据教育教学的客观需要，可以与所聘任的教师、职员在聘任合同中约定辞职和解聘的具体条件。
许可条件与完整事项
-/
def check_34d0618c519f_21 : Rule := ⟨.may, some "民办学校根据教育教学的客观需要", none, .none, "与所聘任的教师、职员在聘任合同中约定辞职和解聘的具体条件"⟩
theorem rule_34d0618c519f_21 (e : Evidence) :
    review check_34d0618c519f_21 e = .allowed ↔ established check_34d0618c519f_21 e :=
  established_iff check_34d0618c519f_21 e
example : tests check_34d0618c519f_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第四十五条（节选）　符合条件的民办高等学校可以依法申请相应的学位授予权和职称评定权，申请国家和本市设立的科研项目，享受引进高层次人才的优惠政策，依法获得学术刊物编辑出版的资格与权利。
许可条件与完整事项
-/
def check_34d0618c519f_45 : Rule := ⟨.may, none, some "符合条件的民办高等学校", .none, "依法申请相应的学位授予权和职称评定权，申请国家和本市设立的科研项目，享受引进高层次人才的优惠政策，依法获得学术刊物编辑出版的资格与权利"⟩
theorem rule_34d0618c519f_45 (e : Evidence) :
    review check_34d0618c519f_45 e = .allowed ↔ established check_34d0618c519f_45 e :=
  established_iff check_34d0618c519f_45 e
example : tests check_34d0618c519f_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第三十八条（节选）　消费者协会可以参与有关行政管理部门、行业组织对商品和服务的质量、价格、计量、卫生、安全进行的监督检查，对制定有关涉及消费者权益的规定、行业规范和标准提出意见。
许可条件与完整事项
-/
def check_25aa9dd86caf_38 : Rule := ⟨.may, none, some "消费者协会", .none, "参与有关行政管理部门、行业组织对商品和服务的质量、价格、计量、卫生、安全进行的监督检查，对制定有关涉及消费者权益的规定、行业规范和标准提出意见"⟩
theorem rule_25aa9dd86caf_38 (e : Evidence) :
    review check_25aa9dd86caf_38 e = .allowed ↔ established check_25aa9dd86caf_38 e :=
  established_iff check_25aa9dd86caf_38 e
example : tests check_25aa9dd86caf_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第三十七条（节选）　根据扑救火灾的需要，可以调动指挥专职消防队参加火灾扑救工作。
许可条件与完整事项
-/
def check_cc42897975d9_37 : Rule := ⟨.may, some "根据扑救火灾的需要", none, .none, "调动指挥专职消防队参加火灾扑救工作"⟩
theorem rule_cc42897975d9_37 (e : Evidence) :
    review check_cc42897975d9_37 e = .allowed ↔ established check_cc42897975d9_37 e :=
  established_iff check_cc42897975d9_37 e
example : tests check_cc42897975d9_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第十六条（节选）　市特种设备安全监督管理部门根据需要，可以委托特种设备施工所在地的区特种设备安全监督管理部门接受书面告知。
许可条件与完整事项
-/
def check_d171608ee244_16 : Rule := ⟨.may, some "市特种设备安全监督管理部门根据需要", none, .none, "委托特种设备施工所在地的区特种设备安全监督管理部门接受书面告知"⟩
theorem rule_d171608ee244_16 (e : Evidence) :
    review check_d171608ee244_16 e = .allowed ↔ established check_d171608ee244_16 e :=
  established_iff check_d171608ee244_16 e
example : tests check_d171608ee244_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第五十二条（节选）　特种设备安全监督管理部门可以聘任特种设备兼职安全监察员，协助开展安全监督管理工作。
许可条件与完整事项
-/
def check_d171608ee244_52 : Rule := ⟨.may, none, some "特种设备安全监督管理部门", .none, "聘任特种设备兼职安全监察员，协助开展安全监督管理工作"⟩
theorem rule_d171608ee244_52 (e : Evidence) :
    review check_d171608ee244_52 e = .allowed ↔ established check_d171608ee244_52 e :=
  established_iff check_d171608ee244_52 e
example : tests check_d171608ee244_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第十三条（节选）　献血者有工作单位的，可以享受两日休假，休假期间享受原规定的工资、奖金和福利待遇。
许可条件与完整事项
-/
def check_56e5d664e1ad_13 : Rule := ⟨.may, some "献血者有工作单位的", none, .none, "享受两日休假，休假期间享受原规定的工资、奖金和福利待遇"⟩
theorem rule_56e5d664e1ad_13 (e : Evidence) :
    review check_56e5d664e1ad_13 e = .allowed ↔ established check_56e5d664e1ad_13 e :=
  established_iff check_56e5d664e1ad_13 e
example : tests check_56e5d664e1ad_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第十九条（节选）　市人民政府可以根据本市环境质量状况和污染防治工作的需要，对重点污染物之外的其他污染物排放实行总量控制。
许可条件与依据
-/
def check_bff3b40f8659_19 : Rule := ⟨.may, none, some "市人民政府", .basis "根据本市环境质量状况和污染防治工作的需要", "对重点污染物之外的其他污染物排放实行总量控制"⟩
theorem rule_bff3b40f8659_19 (e : Evidence) :
    review check_bff3b40f8659_19 e = .allowed ↔ established check_bff3b40f8659_19 e :=
  established_iff check_bff3b40f8659_19 e
example : tests check_bff3b40f8659_19 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第十二条（节选）　市畜牧兽医行政主管部门可以根据我市畜牧业发展实际情况，对养殖场、养殖小区规模标准予以调整，报市人民政府批准后公布。
许可条件与依据
-/
def check_51f6bbf57ecc_12 : Rule := ⟨.may, none, some "市畜牧兽医行政主管部门", .basis "根据我市畜牧业发展实际情况", "对养殖场、养殖小区规模标准予以调整，报市人民政府批准后公布"⟩
theorem rule_51f6bbf57ecc_12 (e : Evidence) :
    review check_51f6bbf57ecc_12 e = .allowed ↔ established check_51f6bbf57ecc_12 e :=
  established_iff check_51f6bbf57ecc_12 e
example : tests check_51f6bbf57ecc_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第二十三条（节选）　自然人、法人和非法人组织可以向有关部门投诉、举报知识产权违法行为，提供相关线索。
许可条件与完整事项
-/
def check_9845eba9a994_23 : Rule := ⟨.may, none, some "自然人、法人和非法人组织", .none, "向有关部门投诉、举报知识产权违法行为，提供相关线索"⟩
theorem rule_9845eba9a994_23 (e : Evidence) :
    review check_9845eba9a994_23 e = .allowed ↔ established check_9845eba9a994_23 e :=
  established_iff check_9845eba9a994_23 e
example : tests check_9845eba9a994_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第三十条（节选）　市人民政府有关部门可以根据履行社会治理、市场监管和公共服务等职责的需要，按照国家规定，组织制定守信联合激励和失信联合惩戒对象名单认定标准，报请国家有关部门和市人民政府审定实施。
许可条件与依据
-/
def check_3f085cebdfae_30 : Rule := ⟨.may, none, some "市人民政府有关部门", .basis "根据履行社会治理、市场监管和公共服务等职责的需要", "按照国家规定，组织制定守信联合激励和失信联合惩戒对象名单认定标准，报请国家有关部门和市人民政府审定实施"⟩
theorem rule_3f085cebdfae_30 (e : Evidence) :
    review check_3f085cebdfae_30 e = .allowed ↔ established check_3f085cebdfae_30 e :=
  established_iff check_3f085cebdfae_30 e
example : tests check_3f085cebdfae_30 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第三十二条（节选）　高等职业学校按照国家有关规定，可以采取文化素质与职业技能相结合的考核方式招收学生；
许可条件与完整事项
-/
def check_8b2b9d4ca953_32 : Rule := ⟨.may, some "高等职业学校按照国家有关规定", none, .none, "采取文化素质与职业技能相结合的考核方式招收学生"⟩
theorem rule_8b2b9d4ca953_32 (e : Evidence) :
    review check_8b2b9d4ca953_32 e = .allowed ↔ established check_8b2b9d4ca953_32 e :=
  established_iff check_8b2b9d4ca953_32 e
example : tests check_8b2b9d4ca953_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第二十三条（节选）　市、区人大常委会财经预算工作机构经本级人大常委会主任会议批准，可以对各部门、各预算单位、重大建设项目的预算资金使用情况和专项资金的使用情况进行调查，调查结果向主任会议报告。
许可条件与完整事项
-/
def check_83d7a4b95db2_23 : Rule := ⟨.may, some "市、区人大常委会财经预算工作机构经本级人大常委会主任会议批准", none, .none, "对各部门、各预算单位、重大建设项目的预算资金使用情况和专项资金的使用情况进行调查，调查结果向主任会议报告"⟩
theorem rule_83d7a4b95db2_23 (e : Evidence) :
    review check_83d7a4b95db2_23 e = .allowed ↔ established check_83d7a4b95db2_23 e :=
  established_iff check_83d7a4b95db2_23 e
example : tests check_83d7a4b95db2_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第二十四条（节选）　在预算执行过程中，市、区人大常委会可以要求本级人民政府进行专项审计，审计结果向本级人大常委会报告。
许可条件与完整事项
-/
def check_83d7a4b95db2_24 : Rule := ⟨.may, some "在预算执行过程中", some "市、区人大常委会", .none, "要求本级人民政府进行专项审计，审计结果向本级人大常委会报告"⟩
theorem rule_83d7a4b95db2_24 (e : Evidence) :
    review check_83d7a4b95db2_24 e = .allowed ↔ established check_83d7a4b95db2_24 e :=
  established_iff check_83d7a4b95db2_24 e
example : tests check_83d7a4b95db2_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第八条（节选）　园区内企业的职工有权依法成立工会组织，开展工会活动。
行使条件与完整事项
-/
def check_680d457bf860_8 : Rule := ⟨.right, none, some "园区内企业的职工", .none, "依法成立工会组织，开展工会活动"⟩
theorem rule_680d457bf860_8 (e : Evidence) :
    review check_680d457bf860_8 e = .entitled ↔ established check_680d457bf860_8 e :=
  established_iff check_680d457bf860_8 e
example : tests check_680d457bf860_8 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第三十六条（节选）　园区内的高新技术企业可以依据《企业财务通则》和《企业会计准则》的有关规定，对用于高新技术开发和高新技术产品生产的仪器、设备实行快速折旧。
许可条件与依据
-/
def check_680d457bf860_36 : Rule := ⟨.may, none, some "园区内的高新技术企业", .basis "依据《企业财务通则》和《企业会计准则》的有关规定", "对用于高新技术开发和高新技术产品生产的仪器、设备实行快速折旧"⟩
theorem rule_680d457bf860_36 (e : Evidence) :
    review check_680d457bf860_36 e = .allowed ↔ established check_680d457bf860_36 e :=
  established_iff check_680d457bf860_36 e
example : tests check_680d457bf860_36 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
