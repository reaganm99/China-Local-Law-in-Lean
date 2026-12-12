import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第二十二条（节选）　市（州）、县（市、区）人民政府人力资源和社会保障部门及有关行业主管部门可以结合实际，建设区域性、行业性专业技术人员继续教育基地。
许可条件与完整事项
-/
def check_01d800fe30f9_22 : Rule := ⟨.may, none, some "市（州）、县（市、区）人民政府人力资源和社会保障部门及有关行业主管部门", .none, "结合实际，建设区域性、行业性专业技术人员继续教育基地"⟩
theorem rule_01d800fe30f9_22 (e : Evidence) :
    review check_01d800fe30f9_22 e = .allowed ↔ established check_01d800fe30f9_22 e :=
  established_iff check_01d800fe30f9_22 e
example : tests check_01d800fe30f9_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第四十八条（节选）　县级人民政府教育、司法行政部门可以根据需要会同有关部门，按照国家有关规定，设立学校安全事故人民调解委员会，依法开展学校安全事故纠纷调解工作。
许可条件与完整事项
-/
def check_a5c6ea98f137_48 : Rule := ⟨.may, none, some "县级人民政府教育、司法行政部门", .none, "根据需要会同有关部门，按照国家有关规定，设立学校安全事故人民调解委员会，依法开展学校安全事故纠纷调解工作"⟩
theorem rule_a5c6ea98f137_48 (e : Evidence) :
    review check_a5c6ea98f137_48 e = .allowed ↔ established check_a5c6ea98f137_48 e :=
  established_iff check_a5c6ea98f137_48 e
example : tests check_a5c6ea98f137_48 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第二十六条（节选）　在乡镇人民代表大会会议举行前，主席团可以组织代表通过走访、座谈、听证、问卷调查等形式，征集重大民生事项、重大建设项目等的建议。
许可条件与完整事项
-/
def check_1c91a4cc3275_26 : Rule := ⟨.may, some "在乡镇人民代表大会会议举行前", some "主席团", .none, "组织代表通过走访、座谈、听证、问卷调查等形式，征集重大民生事项、重大建设项目等的建议"⟩
theorem rule_1c91a4cc3275_26 (e : Evidence) :
    review check_1c91a4cc3275_26 e = .allowed ↔ established check_1c91a4cc3275_26 e :=
  established_iff check_1c91a4cc3275_26 e
example : tests check_1c91a4cc3275_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第十七条（节选）　听证陈述人发言结束后，可以相互提问，进行辩论。
许可条件与完整事项
-/
def check_a407cbedce81_17 : Rule := ⟨.may, some "听证陈述人发言结束后", none, .none, "相互提问，进行辩论"⟩
theorem rule_a407cbedce81_17 (e : Evidence) :
    review check_a407cbedce81_17 e = .allowed ↔ established check_a407cbedce81_17 e :=
  established_iff check_a407cbedce81_17 e
example : tests check_a407cbedce81_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第二十二条（节选）　主任会议根据工作需要，可以委托常务委员会工作机构起草议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_98e040e8498d_22 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会工作机构起草议案草案，并向常务委员会会议作说明"⟩
theorem rule_98e040e8498d_22 (e : Evidence) :
    review check_98e040e8498d_22 e = .allowed ↔ established check_98e040e8498d_22 e :=
  established_iff check_98e040e8498d_22 e
example : tests check_98e040e8498d_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第四十三条（节选）　质询案在有关专门委员会会议上答复的，提质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_98e040e8498d_43 : Rule := ⟨.right, some "质询案在有关专门委员会会议上答复的", some "提质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_98e040e8498d_43 (e : Evidence) :
    review check_98e040e8498d_43 e = .entitled ↔ established check_98e040e8498d_43 e :=
  established_iff check_98e040e8498d_43 e
example : tests check_98e040e8498d_43 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第九条（节选）　代表团可以分设代表小组，代表小组会议推选小组召集人。
许可条件与完整事项
-/
def check_12b985e4e692_9 : Rule := ⟨.may, none, some "代表团", .none, "分设代表小组，代表小组会议推选小组召集人"⟩
theorem rule_12b985e4e692_9 (e : Evidence) :
    review check_12b985e4e692_9 e = .allowed ↔ established check_12b985e4e692_9 e :=
  established_iff check_12b985e4e692_9 e
example : tests check_12b985e4e692_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第二十条（节选）　省人民代表大会会议可以举行新闻发布会。
许可条件与完整事项
-/
def check_12b985e4e692_20 : Rule := ⟨.may, none, some "省人民代表大会会议", .none, "举行新闻发布会"⟩
theorem rule_12b985e4e692_20 (e : Evidence) :
    review check_12b985e4e692_20 e = .allowed ↔ established check_12b985e4e692_20 e :=
  established_iff check_12b985e4e692_20 e
example : tests check_12b985e4e692_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第十四条（节选）　县级以上人民政府交通运输主管部门及其所属机构可以通过政府购买服务等方式，按照规定委托专业机构为公路建设监督管理提供技术服务。
许可条件与方式
-/
def check_85b302223cfa_14 : Rule := ⟨.may, none, some "县级以上人民政府交通运输主管部门及其所属机构", .method "通过政府购买服务等方式", "按照规定委托专业机构为公路建设监督管理提供技术服务"⟩
theorem rule_85b302223cfa_14 (e : Evidence) :
    review check_85b302223cfa_14 e = .allowed ↔ established check_85b302223cfa_14 e :=
  established_iff check_85b302223cfa_14 e
example : tests check_85b302223cfa_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第三十三条（节选）　兰州市、白银市人民政府和兰州、白银高新区管委会可以通过政府购买服务等方式，引入高端智库、咨询机构参与创新发展决策咨询。
许可条件与方式
-/
def check_32685eeb93e6_33 : Rule := ⟨.may, none, some "兰州市、白银市人民政府和兰州、白银高新区管委会", .method "通过政府购买服务等方式", "引入高端智库、咨询机构参与创新发展决策咨询"⟩
theorem rule_32685eeb93e6_33 (e : Evidence) :
    review check_32685eeb93e6_33 e = .allowed ↔ established check_32685eeb93e6_33 e :=
  established_iff check_32685eeb93e6_33 e
example : tests check_32685eeb93e6_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第十九条（节选）　县级以上人民政府可以根据实际情况，在不同的农业区域建立农业机械化示范基地，并鼓励农业机械生产者、经营者等建立农业机械示范点，引导农民和农业生产经营组织使用先进适用的农业机械。
许可条件与依据
-/
def check_34baffc9cf3a_19 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据实际情况", "在不同的农业区域建立农业机械化示范基地，并鼓励农业机械生产者、经营者等建立农业机械示范点，引导农民和农业生产经营组织使用先进适用的农业机械"⟩
theorem rule_34baffc9cf3a_19 (e : Evidence) :
    review check_34baffc9cf3a_19 e = .allowed ↔ established check_34baffc9cf3a_19 e :=
  established_iff check_34baffc9cf3a_19 e
example : tests check_34baffc9cf3a_19 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第八条（节选）　因特殊业务需要，可以按照规定开设专用结算账户，用于专项资金的管理。
许可条件与完整事项
-/
def check_2af2d57af4c8_8 : Rule := ⟨.may, some "因特殊业务需要", none, .none, "按照规定开设专用结算账户，用于专项资金的管理"⟩
theorem rule_2af2d57af4c8_8 (e : Evidence) :
    review check_2af2d57af4c8_8 e = .allowed ↔ established check_2af2d57af4c8_8 e :=
  established_iff check_2af2d57af4c8_8 e
example : tests check_2af2d57af4c8_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第十九条（节选）　对价值不清的，可以由移交方委托具有资质的资产评估机构进行评估后按照相关规定移交。
许可条件与完整事项
-/
def check_2af2d57af4c8_19 : Rule := ⟨.may, some "对价值不清的", none, .none, "由移交方委托具有资质的资产评估机构进行评估后按照相关规定移交"⟩
theorem rule_2af2d57af4c8_19 (e : Evidence) :
    review check_2af2d57af4c8_19 e = .allowed ↔ established check_2af2d57af4c8_19 e :=
  established_iff check_2af2d57af4c8_19 e
example : tests check_2af2d57af4c8_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第二十二条（节选）　农村集体经济组织可以探索多样化途径发展新型农村集体经济，通过发包、合作开发等方式依法合理开发利用集体所有的资源，建设农业生产加工、经营服务等设施，发展现代高效农业；
许可条件与完整事项
-/
def check_2af2d57af4c8_22 : Rule := ⟨.may, none, some "农村集体经济组织", .none, "探索多样化途径发展新型农村集体经济，通过发包、合作开发等方式依法合理开发利用集体所有的资源，建设农业生产加工、经营服务等设施，发展现代高效农业"⟩
theorem rule_2af2d57af4c8_22 (e : Evidence) :
    review check_2af2d57af4c8_22 e = .allowed ↔ established check_2af2d57af4c8_22 e :=
  established_iff check_2af2d57af4c8_22 e
example : tests check_2af2d57af4c8_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第三十六条（节选）　未设立农村集体经济组织的，村民委员会、村民小组可以依法代行农村集体经济组织的职能。
许可条件与完整事项
-/
def check_2af2d57af4c8_36 : Rule := ⟨.may, some "未设立农村集体经济组织的", some "村民委员会、村民小组", .none, "依法代行农村集体经济组织的职能"⟩
theorem rule_2af2d57af4c8_36 (e : Evidence) :
    review check_2af2d57af4c8_36 e = .allowed ↔ established check_2af2d57af4c8_36 e :=
  established_iff check_2af2d57af4c8_36 e
example : tests check_2af2d57af4c8_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第二十三条（节选）　县级以上人民政府及其有关部门可以通过网络信息平台，采用现代数字化教育培训手段，开展农民教育培训和农村信息服务。
许可条件与完整事项
-/
def check_5eb2087f7e16_23 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门", .none, "通过网络信息平台，采用现代数字化教育培训手段，开展农民教育培训和农村信息服务"⟩
theorem rule_5eb2087f7e16_23 (e : Evidence) :
    review check_5eb2087f7e16_23 e = .allowed ↔ established check_5eb2087f7e16_23 e :=
  established_iff check_5eb2087f7e16_23 e
example : tests check_5eb2087f7e16_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第十四条（节选）　县级以上人民政府可以通过购买社会化服务等形式，对散养的动物实施强制免疫。
许可条件与方式
-/
def check_d2738782f38e_14 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过购买社会化服务等形式", "对散养的动物实施强制免疫"⟩
theorem rule_d2738782f38e_14 (e : Evidence) :
    review check_d2738782f38e_14 e = .allowed ↔ established check_d2738782f38e_14 e :=
  established_iff check_d2738782f38e_14 e
example : tests check_d2738782f38e_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第十五条（节选）　单用途预付消费卡行业主管部门可以通过政府购买服务的方式，委托专业技术机构等为单用途预付消费卡经营活动监督管理提供技术和专业服务支持。
许可条件与方式
-/
def check_15dd48d27e6a_15 : Rule := ⟨.may, none, some "单用途预付消费卡行业主管部门", .method "通过政府购买服务的方式", "委托专业技术机构等为单用途预付消费卡经营活动监督管理提供技术和专业服务支持"⟩
theorem rule_15dd48d27e6a_15 (e : Evidence) :
    review check_15dd48d27e6a_15 e = .allowed ↔ established check_15dd48d27e6a_15 e :=
  established_iff check_15dd48d27e6a_15 e
example : tests check_15dd48d27e6a_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第三十三条（节选）　有条件的居民委员会、村民委员会可以为家庭暴力受害人提供临时庇护救助服务。
许可条件与完整事项
-/
def check_861fa29a8974_33 : Rule := ⟨.may, none, some "有条件的居民委员会、村民委员会", .none, "为家庭暴力受害人提供临时庇护救助服务"⟩
theorem rule_861fa29a8974_33 (e : Evidence) :
    review check_861fa29a8974_33 e = .allowed ↔ established check_861fa29a8974_33 e :=
  established_iff check_861fa29a8974_33 e
example : tests check_861fa29a8974_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第二十条（节选）　根据区域协调发展的需要，人民代表大会常务委员会可以建立备案审查协同工作机制，对跨行政区域的规范性文件开展联动监督。
许可条件与完整事项
-/
def check_d8449a05defa_20 : Rule := ⟨.may, some "根据区域协调发展的需要", some "人民代表大会常务委员会", .none, "建立备案审查协同工作机制，对跨行政区域的规范性文件开展联动监督"⟩
theorem rule_d8449a05defa_20 (e : Evidence) :
    review check_d8449a05defa_20 e = .allowed ↔ established check_d8449a05defa_20 e :=
  established_iff check_d8449a05defa_20 e
example : tests check_d8449a05defa_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第五十一条（节选）　人民代表大会常务委员会可以采取成立备案审查专家组、开展规范性文件巡回指导审查、召开备案审查工作会议、举办备案审查工作培训、开展备案审查案例交流和理论研究等形式，研究部署备案审查工作，加强工作联系和指导。
许可条件与方式
-/
def check_d8449a05defa_51 : Rule := ⟨.may, none, some "人民代表大会常务委员会", .method "采取成立备案审查专家组、开展规范性文件巡回指导审查、召开备案审查工作会议、举办备案审查工作培训、开展备案审查案例交流和理论研究等形式", "研究部署备案审查工作，加强工作联系和指导"⟩
theorem rule_d8449a05defa_51 (e : Evidence) :
    review check_d8449a05defa_51 e = .allowed ↔ established check_d8449a05defa_51 e :=
  established_iff check_d8449a05defa_51 e
example : tests check_d8449a05defa_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第十九条（节选）　公民、法人和其他组织可以依法设立合同管理社会团体，为会员提供指导和服务。
许可条件与完整事项
-/
def check_997b5354c23e_19 : Rule := ⟨.may, none, some "公民、法人和其他组织", .none, "依法设立合同管理社会团体，为会员提供指导和服务"⟩
theorem rule_997b5354c23e_19 (e : Evidence) :
    review check_997b5354c23e_19 e = .allowed ↔ established check_997b5354c23e_19 e :=
  established_iff check_997b5354c23e_19 e
example : tests check_997b5354c23e_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第三十八条（节选）　省人民代表大会有关专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_32091514bb1a_38 : Rule := ⟨.may, some "省人民代表大会有关专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_32091514bb1a_38 (e : Evidence) :
    review check_32091514bb1a_38 e = .allowed ↔ established check_32091514bb1a_38 e :=
  established_iff check_32091514bb1a_38 e
example : tests check_32091514bb1a_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第四十一条（节选）　省人民代表大会有关专门委员会审议时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_32091514bb1a_41 : Rule := ⟨.may, some "省人民代表大会有关专门委员会审议时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_32091514bb1a_41 (e : Evidence) :
    review check_32091514bb1a_41 e = .allowed ↔ established check_32091514bb1a_41 e :=
  established_iff check_32091514bb1a_41 e
example : tests check_32091514bb1a_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第四十四条（节选）　根据需要，可以经三次会议审议再表决。
许可条件与完整事项
-/
def check_32091514bb1a_44 : Rule := ⟨.may, some "根据需要", none, .none, "经三次会议审议再表决"⟩
theorem rule_32091514bb1a_44 (e : Evidence) :
    review check_32091514bb1a_44 e = .allowed ↔ established check_32091514bb1a_44 e :=
  established_iff check_32091514bb1a_44 e
example : tests check_32091514bb1a_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第四十七条（节选）　省人民代表大会法制委员会对法规案进行统一审议时，可以邀请代表大会有关专门委员会、常务委员会有关工作机构、政府司法行政部门、法规草案起草单位的负责人列席会议，听取意见，并根据要求回答询问、介绍情况。
许可条件与完整事项
-/
def check_32091514bb1a_47 : Rule := ⟨.may, some "省人民代表大会法制委员会对法规案进行统一审议时", none, .none, "邀请代表大会有关专门委员会、常务委员会有关工作机构、政府司法行政部门、法规草案起草单位的负责人列席会议，听取意见，并根据要求回答询问、介绍情况"⟩
theorem rule_32091514bb1a_47 (e : Evidence) :
    review check_32091514bb1a_47 e = .allowed ↔ established check_32091514bb1a_47 e :=
  established_iff check_32091514bb1a_47 e
example : tests check_32091514bb1a_47 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第四十七条（节选）　民族自治地方的人民代表大会可以根据本办法结合本地实际制定补充或变通规定，报省人大常委会批准实施。
许可条件与依据
-/
def check_8ea3a0226edc_47 : Rule := ⟨.may, none, some "民族自治地方的人民代表大会", .basis "根据本办法结合本地实际制定补充或变通规定", "报省人大常委会批准实施"⟩
theorem rule_8ea3a0226edc_47 (e : Evidence) :
    review check_8ea3a0226edc_47 e = .allowed ↔ established check_8ea3a0226edc_47 e :=
  established_iff check_8ea3a0226edc_47 e
example : tests check_8ea3a0226edc_47 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第二十五条（节选）　县级以上人民代表大会常务委员会根据工作需要，可以组织各级代表围绕中心工作、重大项目、民生热点、法律法规实施等开展联合视察、专题调研。
许可条件与完整事项
-/
def check_261e897a005c_25 : Rule := ⟨.may, some "县级以上人民代表大会常务委员会根据工作需要", none, .none, "组织各级代表围绕中心工作、重大项目、民生热点、法律法规实施等开展联合视察、专题调研"⟩
theorem rule_261e897a005c_25 (e : Evidence) :
    review check_261e897a005c_25 e = .allowed ↔ established check_261e897a005c_25 e :=
  established_iff check_261e897a005c_25 e
example : tests check_261e897a005c_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第十六条（节选）　主任会议可以决定将报告交有关专门委员会审议。
许可条件与完整事项
-/
def check_e774851a4655_16 : Rule := ⟨.may, none, some "主任会议", .none, "决定将报告交有关专门委员会审议"⟩
theorem rule_e774851a4655_16 (e : Evidence) :
    review check_e774851a4655_16 e = .allowed ↔ established check_e774851a4655_16 e :=
  established_iff check_e774851a4655_16 e
example : tests check_e774851a4655_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第四十六条（节选）　省、市（州）人民代表大会常务委员会根据需要，可以与下级人民代表大会常务委员会联动开展执法检查。
许可条件与完整事项
-/
def check_e774851a4655_46 : Rule := ⟨.may, some "省、市（州）人民代表大会常务委员会根据需要", none, .none, "与下级人民代表大会常务委员会联动开展执法检查"⟩
theorem rule_e774851a4655_46 (e : Evidence) :
    review check_e774851a4655_46 e = .allowed ↔ established check_e774851a4655_46 e :=
  established_iff check_e774851a4655_46 e
example : tests check_e774851a4655_46 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第七十二条（节选）　主任会议可以向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议。
许可条件与完整事项
-/
def check_e774851a4655_72 : Rule := ⟨.may, none, some "主任会议", .none, "向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议"⟩
theorem rule_e774851a4655_72 (e : Evidence) :
    review check_e774851a4655_72 e = .allowed ↔ established check_e774851a4655_72 e :=
  established_iff check_e774851a4655_72 e
example : tests check_e774851a4655_72 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第二十二条（节选）　企业以及实行企业化管理的事业单位、社会组织可以设立劳动争议调解委员会，其办事机构设在工会，主任由同级工会代表担任，依法主持本单位劳动争议调解委员会的日常工作。
许可条件与完整事项
-/
def check_78619d819541_22 : Rule := ⟨.may, none, some "企业以及实行企业化管理的事业单位、社会组织", .none, "设立劳动争议调解委员会，其办事机构设在工会，主任由同级工会代表担任，依法主持本单位劳动争议调解委员会的日常工作"⟩
theorem rule_78619d819541_22 (e : Evidence) :
    review check_78619d819541_22 e = .allowed ↔ established check_78619d819541_22 e :=
  established_iff check_78619d819541_22 e
example : tests check_78619d819541_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第二十三条（节选）　地方工会、产业工会可以设立法律咨询服务和法律援助机构，在同级司法行政部门的指导下开展工作。
许可条件与完整事项
-/
def check_78619d819541_23 : Rule := ⟨.may, none, some "地方工会、产业工会", .none, "设立法律咨询服务和法律援助机构，在同级司法行政部门的指导下开展工作"⟩
theorem rule_78619d819541_23 (e : Evidence) :
    review check_78619d819541_23 e = .allowed ↔ established check_78619d819541_23 e :=
  established_iff check_78619d819541_23 e
example : tests check_78619d819541_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第二十六条（节选）　归侨、侨眷在其合法权益受到侵犯时，有权要求侵犯者的主管部门依法处理，或依法向人民法院提起诉讼。
行使条件与完整事项
-/
def check_0bada2df6129_26 : Rule := ⟨.right, some "归侨、侨眷在其合法权益受到侵犯时", none, .none, "要求侵犯者的主管部门依法处理，或依法向人民法院提起诉讼"⟩
theorem rule_0bada2df6129_26 (e : Evidence) :
    review check_0bada2df6129_26 e = .entitled ↔ established check_0bada2df6129_26 e :=
  established_iff check_0bada2df6129_26 e
example : tests check_0bada2df6129_26 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第六十条（节选）　各级人民政府可以通过购买服务等方式，鼓励和支持符合条件的社会组织参与网格化服务管理和基层社会治理，协助开展纠纷化解、社区戒毒、社区康复、社区矫正、社会帮教、心理疏导、应急处置等平安建设工作。
许可条件与方式
-/
def check_977271dc10d2_60 : Rule := ⟨.may, none, some "各级人民政府", .method "通过购买服务等方式", "鼓励和支持符合条件的社会组织参与网格化服务管理和基层社会治理，协助开展纠纷化解、社区戒毒、社区康复、社区矫正、社会帮教、心理疏导、应急处置等平安建设工作"⟩
theorem rule_977271dc10d2_60 (e : Evidence) :
    review check_977271dc10d2_60 e = .allowed ↔ established check_977271dc10d2_60 e :=
  established_iff check_977271dc10d2_60 e
example : tests check_977271dc10d2_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第六十九条（节选）　对机关、团体、企业事业单位以及其他组织未依法履行平安建设职责的，可以由同级承担平安建设协调职责的机构予以约谈、通报、挂牌督办，并责令限期整改；
许可条件与完整事项
-/
def check_977271dc10d2_69 : Rule := ⟨.may, some "对机关、团体、企业事业单位以及其他组织未依法履行平安建设职责的", none, .none, "由同级承担平安建设协调职责的机构予以约谈、通报、挂牌督办，并责令限期整改"⟩
theorem rule_977271dc10d2_69 (e : Evidence) :
    review check_977271dc10d2_69 e = .allowed ↔ established check_977271dc10d2_69 e :=
  established_iff check_977271dc10d2_69 e
example : tests check_977271dc10d2_69 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第二十条（节选）　开发区管理机构可以通过政府采购方式委托具备相应资质和能力的专业机构，开展环境污染治理、环境基础设施运营、环境风险隐患排查和突发环境事件应急处置等服务。
许可条件与完整事项
-/
def check_a2f21c192f35_20 : Rule := ⟨.may, none, some "开发区管理机构", .none, "通过政府采购方式委托具备相应资质和能力的专业机构，开展环境污染治理、环境基础设施运营、环境风险隐患排查和突发环境事件应急处置等服务"⟩
theorem rule_a2f21c192f35_20 (e : Evidence) :
    review check_a2f21c192f35_20 e = .allowed ↔ established check_a2f21c192f35_20 e :=
  established_iff check_a2f21c192f35_20 e
example : tests check_a2f21c192f35_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第十九条（节选）　村民可以自荐村民委员会成员候选人，并在选举日的十日前向村民选举委员会提交自荐材料。
许可条件与完整事项
-/
def check_6171613955d9_19 : Rule := ⟨.may, none, some "村民", .none, "自荐村民委员会成员候选人，并在选举日的十日前向村民选举委员会提交自荐材料"⟩
theorem rule_6171613955d9_19 (e : Evidence) :
    review check_6171613955d9_19 e = .allowed ↔ established check_6171613955d9_19 e :=
  established_iff check_6171613955d9_19 e
example : tests check_6171613955d9_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第五条（节选）　任何单位和个人有权对生产、销售假冒伪劣商品行为，向市场监督管理部门和其他有关部门投诉、举报。
行使条件与完整事项
-/
def check_bcf33b333e4e_5 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对生产、销售假冒伪劣商品行为，向市场监督管理部门和其他有关部门投诉、举报"⟩
theorem rule_bcf33b333e4e_5 (e : Evidence) :
    review check_bcf33b333e4e_5 e = .entitled ↔ established check_bcf33b333e4e_5 e :=
  established_iff check_bcf33b333e4e_5 e
example : tests check_bcf33b333e4e_5 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第二十七条（节选）　社会团体可以通过自律公约等方式，推动团体标准的应用与推广。
许可条件与方式
-/
def check_b3cc62ac21d0_27 : Rule := ⟨.may, none, some "社会团体", .method "通过自律公约等方式", "推动团体标准的应用与推广"⟩
theorem rule_b3cc62ac21d0_27 (e : Evidence) :
    review check_b3cc62ac21d0_27 e = .allowed ↔ established check_b3cc62ac21d0_27 e :=
  established_iff check_b3cc62ac21d0_27 e
example : tests check_b3cc62ac21d0_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第十五条（节选）　消费者有权对实施政府定价和政府指导价格的公用事业、公益服务、自然垄断经营商品的价格调整，依法定程序提出意见和建议。
行使条件与完整事项
-/
def check_f0d85173c229_15 : Rule := ⟨.right, none, some "消费者", .none, "对实施政府定价和政府指导价格的公用事业、公益服务、自然垄断经营商品的价格调整，依法定程序提出意见和建议"⟩
theorem rule_f0d85173c229_15 (e : Evidence) :
    review check_f0d85173c229_15 e = .entitled ↔ established check_f0d85173c229_15 e :=
  established_iff check_f0d85173c229_15 e
example : tests check_f0d85173c229_15 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第四十五条（节选）　县级以上人民代表大会常务委员会可以通过听取和审议专项工作报告、开展执法检查、询问、专题询问等方式，对同级人民政府、人民法院、人民检察院履行矛盾纠纷预防化解职责情况进行监督。
许可条件与方式
-/
def check_0a64da2d4846_45 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", .method "通过听取和审议专项工作报告、开展执法检查、询问、专题询问等方式", "对同级人民政府、人民法院、人民检察院履行矛盾纠纷预防化解职责情况进行监督"⟩
theorem rule_0a64da2d4846_45 (e : Evidence) :
    review check_0a64da2d4846_45 e = .allowed ↔ established check_0a64da2d4846_45 e :=
  established_iff check_0a64da2d4846_45 e
example : tests check_0a64da2d4846_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第三十六条（节选）　政府投资项目、政府采购和招标投标等活动涉及知识产权的，有关部门可以要求参加活动的单位和个人提交未侵犯他人知识产权的书面承诺，强化信用监督。
许可条件与完整事项
-/
def check_564b468649c5_36 : Rule := ⟨.may, some "政府投资项目、政府采购和招标投标等活动涉及知识产权的", some "有关部门", .none, "要求参加活动的单位和个人提交未侵犯他人知识产权的书面承诺，强化信用监督"⟩
theorem rule_564b468649c5_36 (e : Evidence) :
    review check_564b468649c5_36 e = .allowed ↔ established check_564b468649c5_36 e :=
  established_iff check_564b468649c5_36 e
example : tests check_564b468649c5_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第三十三条（节选）　县级以上人民政府可以根据经济社会发展情况和本地实际，增加教育救助的具体措施。
许可条件与依据
-/
def check_341d47226214_33 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据经济社会发展情况和本地实际", "增加教育救助的具体措施"⟩
theorem rule_341d47226214_33 (e : Evidence) :
    review check_341d47226214_33 e = .allowed ↔ established check_341d47226214_33 e :=
  established_iff check_341d47226214_33 e
example : tests check_341d47226214_33 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第六十一条（节选）　县级以上人民政府社会救助管理部门、乡镇人民政府、街道办事处在履行社会救助职责过程中，可以查阅、记录、复制与社会救助事项有关的资料，询问与社会救助事项有关的单位、个人，要求其对相关状况作出说明，提供相关证明材料。
许可条件与完整事项
-/
def check_341d47226214_61 : Rule := ⟨.may, some "县级以上人民政府社会救助管理部门、乡镇人民政府、街道办事处在履行社会救助职责过程中", none, .none, "查阅、记录、复制与社会救助事项有关的资料，询问与社会救助事项有关的单位、个人，要求其对相关状况作出说明，提供相关证明材料"⟩
theorem rule_341d47226214_61 (e : Evidence) :
    review check_341d47226214_61 e = .allowed ↔ established check_341d47226214_61 e :=
  established_iff check_341d47226214_61 e
example : tests check_341d47226214_61 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第四十七条（节选）　县级以上人民政府可以通过购买服务等方式，引导、培育、扶持社会组织和社会工作者参与禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等社会服务。
许可条件与方式
-/
def check_1856cfe5cbc9_47 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过购买服务等方式", "引导、培育、扶持社会组织和社会工作者参与禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等社会服务"⟩
theorem rule_1856cfe5cbc9_47 (e : Evidence) :
    review check_1856cfe5cbc9_47 e = .allowed ↔ established check_1856cfe5cbc9_47 e :=
  established_iff check_1856cfe5cbc9_47 e
example : tests check_1856cfe5cbc9_47 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第七条（节选）　自然保护区所在地人民政府可以会同自然保护区管理机构和有关村民委员会、单位组成保护协调组织，开展宣传教育，订立保护公约，共同保护自然保护区的生态环境和自然资源。
许可条件与完整事项
-/
def check_a20a495ffee9_7 : Rule := ⟨.may, none, some "自然保护区所在地人民政府", .none, "会同自然保护区管理机构和有关村民委员会、单位组成保护协调组织，开展宣传教育，订立保护公约，共同保护自然保护区的生态环境和自然资源"⟩
theorem rule_a20a495ffee9_7 (e : Evidence) :
    review check_a20a495ffee9_7 e = .allowed ↔ established check_a20a495ffee9_7 e :=
  established_iff check_a20a495ffee9_7 e
example : tests check_a20a495ffee9_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第八条（节选）　县级以上人民政府草原行政主管部门可以会同有关部门依法编制本行政区域的草原保护、修复、利用规划，报本级人民政府批准后实施。
许可条件与完整事项
-/
def check_5b8b8f54d7cc_8 : Rule := ⟨.may, none, some "县级以上人民政府草原行政主管部门", .none, "会同有关部门依法编制本行政区域的草原保护、修复、利用规划，报本级人民政府批准后实施"⟩
theorem rule_5b8b8f54d7cc_8 (e : Evidence) :
    review check_5b8b8f54d7cc_8 e = .allowed ↔ established check_5b8b8f54d7cc_8 e :=
  established_iff check_5b8b8f54d7cc_8 e
example : tests check_5b8b8f54d7cc_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第七条（节选）　省、市（州）人民政府可以根据行政执法监督工作的需要，从社会各界聘请行政执法监督员，对行政执法机关及其行政执法人员的行政执法活动进行监督。
许可条件与依据
-/
def check_36cd3de60d74_7 : Rule := ⟨.may, none, some "省、市（州）人民政府", .basis "根据行政执法监督工作的需要", "从社会各界聘请行政执法监督员，对行政执法机关及其行政执法人员的行政执法活动进行监督"⟩
theorem rule_36cd3de60d74_7 (e : Evidence) :
    review check_36cd3de60d74_7 e = .allowed ↔ established check_36cd3de60d74_7 e :=
  established_iff check_36cd3de60d74_7 e
example : tests check_36cd3de60d74_7 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文节选
第十三条（节选）　不具备称重条件的，可以采取国家标准规定的公式方法计量，并完整地明示物料量值的计算要素。
许可条件与完整事项
-/
def check_93924bd2c634_13 : Rule := ⟨.may, some "不具备称重条件的", none, .none, "采取国家标准规定的公式方法计量，并完整地明示物料量值的计算要素"⟩
theorem rule_93924bd2c634_13 (e : Evidence) :
    review check_93924bd2c634_13 e = .allowed ↔ established check_93924bd2c634_13 e :=
  established_iff check_93924bd2c634_13 e
example : tests check_93924bd2c634_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第四十条（节选）　职工一方与用人单位可以根据需要，就劳动工资、劳动安全卫生、女职工权益保护以及保险福利等内容订立专项集体合同。
许可条件与完整事项
-/
def check_b260650b176f_40 : Rule := ⟨.may, none, some "职工一方与用人单位", .none, "根据需要，就劳动工资、劳动安全卫生、女职工权益保护以及保险福利等内容订立专项集体合同"⟩
theorem rule_b260650b176f_40 (e : Evidence) :
    review check_b260650b176f_40 e = .allowed ↔ established check_b260650b176f_40 e :=
  established_iff check_b260650b176f_40 e
example : tests check_b260650b176f_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第十五条（节选）　县级以上人民政府可以从本级非物质文化遗产代表性项目名录中，向上一级人民政府文化和旅游主管部门推荐列入上一级非物质文化遗产代表性项目名录的项目。
许可条件与完整事项
-/
def check_3ff8b573fae6_15 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "从本级非物质文化遗产代表性项目名录中，向上一级人民政府文化和旅游主管部门推荐列入上一级非物质文化遗产代表性项目名录的项目"⟩
theorem rule_3ff8b573fae6_15 (e : Evidence) :
    review check_3ff8b573fae6_15 e = .allowed ↔ established check_3ff8b573fae6_15 e :=
  established_iff check_3ff8b573fae6_15 e
example : tests check_3ff8b573fae6_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第十三条（节选）　县级以上人大财政经济委员会每年对预算草案初步方案进行初步审查时，可以结合本级人大常委会年度监督工作重点、人大代表和人民群众关心的热点难点问题、审计查出的突出问题等，对有关支出预算和政策开展专题审议。
许可条件与完整事项
-/
def check_82d8b8c1f167_13 : Rule := ⟨.may, some "县级以上人大财政经济委员会每年对预算草案初步方案进行初步审查时", none, .none, "结合本级人大常委会年度监督工作重点、人大代表和人民群众关心的热点难点问题、审计查出的突出问题等，对有关支出预算和政策开展专题审议"⟩
theorem rule_82d8b8c1f167_13 (e : Evidence) :
    review check_82d8b8c1f167_13 e = .allowed ↔ established check_82d8b8c1f167_13 e :=
  established_iff check_82d8b8c1f167_13 e
example : tests check_82d8b8c1f167_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
