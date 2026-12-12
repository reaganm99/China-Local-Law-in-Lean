import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第三十六条（节选）　对于财政性资金资助的探索性强、风险性高的创新项目，原始记录证明承担项目的单位和科技人员已经履行勤勉尽责义务仍不能完成的，经项目主管部门组织专家论证后，可以允许该项目结题。
事后授权分支核对
-/
def check_409956503a72_36 : Rule := ⟨"对于财政性资金资助的探索性强、风险性高的创新项目，原始记录证明承担项目的单位和科技人员已经履行勤勉尽责义务仍不能完成的，经项目主管部门组织专家论证后", .after, "", .permission, "允许该项目结题"⟩
theorem rule_409956503a72_36 (e : Evidence) :
    favorable (review check_409956503a72_36 e) ↔ supported check_409956503a72_36 e :=
  review_iff check_409956503a72_36 e
example : tests check_409956503a72_36 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第十一条（节选）　被授予专利权的单位未规定、也未与科技人员约定奖励和报酬的方式和数额，将该项职务发明创造转让的，应当从转让净收入中提取不低于百分之五十的比例，对完成职务发明创造做出重要贡献的人员给予奖励和报酬。
条件履责分支核对
-/
def check_f5980266d9bc_11 : Rule := ⟨"被授予专利权的单位未规定、也未与科技人员约定奖励和报酬的方式和数额，将该项职务发明创造转让的", .caseFact, "", .duty, "从转让净收入中提取不低于百分之五十的比例，对完成职务发明创造做出重要贡献的人员给予奖励和报酬"⟩
theorem rule_f5980266d9bc_11 (e : Evidence) :
    favorable (review check_f5980266d9bc_11 e) ↔ supported check_f5980266d9bc_11 e :=
  review_iff check_f5980266d9bc_11 e
example : tests check_f5980266d9bc_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第四十三条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，有关工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_f6f074ff7291_43 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "有关工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_f6f074ff7291_43 (e : Evidence) :
    favorable (review check_f6f074ff7291_43 e) ↔ supported check_f6f074ff7291_43 e :=
  review_iff check_f6f074ff7291_43 e
example : tests check_f6f074ff7291_43 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第五十七条（节选）　省人民代表大会常务委员会对报请批准的法规进行审查时，发现其同省人民政府的规章相抵触的，可以先交法制委员会协调，提出意见，再由常务委员会作出处理决定。
条件授权分支核对
-/
def check_f6f074ff7291_57 : Rule := ⟨"省人民代表大会常务委员会对报请批准的法规进行审查时，发现其同省人民政府的规章相抵触的", .caseFact, "", .permission, "先交法制委员会协调，提出意见，再由常务委员会作出处理决定"⟩
theorem rule_f6f074ff7291_57 (e : Evidence) :
    favorable (review check_f6f074ff7291_57 e) ↔ supported check_f6f074ff7291_57 e :=
  review_iff check_f6f074ff7291_57 e
example : tests check_f6f074ff7291_57 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第八十六条（节选）　法规部分条文被修改或者废止的，应当公布修改或者废止的决定，并同时公布新的法规文本。
条件履责分支核对
-/
def check_f6f074ff7291_86 : Rule := ⟨"法规部分条文被修改或者废止的", .caseFact, "", .duty, "公布修改或者废止的决定，并同时公布新的法规文本"⟩
theorem rule_f6f074ff7291_86 (e : Evidence) :
    favorable (review check_f6f074ff7291_86 e) ↔ supported check_f6f074ff7291_86 e :=
  review_iff check_f6f074ff7291_86 e
example : tests check_f6f074ff7291_86 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文节选
第七条（节选）　对实名举报的，任免工作机构应当在收到调查处理情况后十日内，以适当方式向举报人反馈。
条件履责分支核对
-/
def check_696ac2433f5d_7 : Rule := ⟨"对实名举报的", .caseFact, "任免工作机构", .duty, "在收到调查处理情况后十日内，以适当方式向举报人反馈"⟩
theorem rule_696ac2433f5d_7 (e : Evidence) :
    favorable (review check_696ac2433f5d_7 e) ↔ supported check_696ac2433f5d_7 e :=
  review_iff check_696ac2433f5d_7 e
example : tests check_696ac2433f5d_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dce578ea3239
原文节选
第十七条（节选）　常务委员会组成人员外出从事其他工作或者社会活动，超过一个月的，应当将具体时间告知常务委员会办公厅。
条件履责分支核对
-/
def check_31e115af7719_17 : Rule := ⟨"常务委员会组成人员外出从事其他工作或者社会活动，超过一个月的", .caseFact, "", .duty, "将具体时间告知常务委员会办公厅"⟩
theorem rule_31e115af7719_17 (e : Evidence) :
    favorable (review check_31e115af7719_17 e) ↔ supported check_31e115af7719_17 e :=
  review_iff check_31e115af7719_17 e
example : tests check_31e115af7719_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第十四条（节选）　省人大常委会讨论、决定重大事项前，应当采取多种方式，广泛听取公民、省人大代表、省政协委员、民主党派、工商联、无党派人士、人民团体、社会组织、法律顾问、专家学者和社会各方面意见，或者通过媒体征求社会意见。
事前履责分支核对
-/
def check_5e3c62c7c5ba_14 : Rule := ⟨"省人大常委会讨论、决定重大事项前", .before, "", .duty, "采取多种方式，广泛听取公民、省人大代表、省政协委员、民主党派、工商联、无党派人士、人民团体、社会组织、法律顾问、专家学者和社会各方面意见，或者通过媒体征求社会意见"⟩
theorem rule_5e3c62c7c5ba_14 (e : Evidence) :
    favorable (review check_5e3c62c7c5ba_14 e) ↔ supported check_5e3c62c7c5ba_14 e :=
  review_iff check_5e3c62c7c5ba_14 e
example : tests check_5e3c62c7c5ba_14 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第九条（节选）　常务委员会会议举行前，常务委员会组成人员、有关专门委员会、常务委员会有关的工作机构及有关部门应当围绕议题开展调查研究。
事前履责分支核对
-/
def check_2ae63ddb6c9a_9 : Rule := ⟨"常务委员会会议举行前", .before, "常务委员会组成人员、有关专门委员会、常务委员会有关的工作机构及有关部门", .duty, "围绕议题开展调查研究"⟩
theorem rule_2ae63ddb6c9a_9 (e : Evidence) :
    favorable (review check_2ae63ddb6c9a_9 e) ↔ supported check_2ae63ddb6c9a_9 e :=
  review_iff check_2ae63ddb6c9a_9 e
example : tests check_2ae63ddb6c9a_9 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第二十三条（节选）　列入常务委员会会议的议案，在交付表决前，提案人要求撤回的，应当说明理由。
条件履责分支核对
-/
def check_2ae63ddb6c9a_23 : Rule := ⟨"列入常务委员会会议的议案，在交付表决前，提案人要求撤回的", .caseFact, "", .duty, "说明理由"⟩
theorem rule_2ae63ddb6c9a_23 (e : Evidence) :
    favorable (review check_2ae63ddb6c9a_23 e) ↔ supported check_2ae63ddb6c9a_23 e :=
  review_iff check_2ae63ddb6c9a_23 e
example : tests check_2ae63ddb6c9a_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第四十五条（节选）　省人民代表大会会议在审议工作报告时，主席团可以将工作报告交有关专门委员会审议、提出意见，并将专门委员会的审议意见印发会议。
当时授权分支核对
-/
def check_718df954bca4_45 : Rule := ⟨"省人民代表大会会议在审议工作报告时", .atEvent, "主席团", .permission, "将工作报告交有关专门委员会审议、提出意见，并将专门委员会的审议意见印发会议"⟩
theorem rule_718df954bca4_45 (e : Evidence) :
    favorable (review check_718df954bca4_45 e) ↔ supported check_718df954bca4_45 e :=
  review_iff check_718df954bca4_45 e
example : tests check_718df954bca4_45 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第二十八条（节选）　在突发公共事件、严重自然灾害等非常时期，当重要商品和服务价格显著上涨或者有可能显著上涨，影响经济发展和国民经济正常运行时，省发展改革等部门应当按照省人民政府的决定，及时向社会公告实施价格干预措施或者紧急措施的具体范围和有关政策。
当时履责分支核对
-/
def check_5ab207dc2548_28 : Rule := ⟨"在突发公共事件、严重自然灾害等非常时期，当重要商品和服务价格显著上涨或者有可能显著上涨，影响经济发展和国民经济正常运行时", .atEvent, "省发展改革等部门", .duty, "按照省人民政府的决定，及时向社会公告实施价格干预措施或者紧急措施的具体范围和有关政策"⟩
theorem rule_5ab207dc2548_28 (e : Evidence) :
    favorable (review check_5ab207dc2548_28 e) ↔ supported check_5ab207dc2548_28 e :=
  review_iff check_5ab207dc2548_28 e
example : tests check_5ab207dc2548_28 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第十五条（节选）　企业技术改造使用财政扶持资金的，应当执行项目法人责任制，按照规定进度组织实施，确保按时建成投产。
条件履责分支核对
-/
def check_df579f29d354_15 : Rule := ⟨"企业技术改造使用财政扶持资金的", .caseFact, "", .duty, "执行项目法人责任制，按照规定进度组织实施，确保按时建成投产"⟩
theorem rule_df579f29d354_15 (e : Evidence) :
    favorable (review check_df579f29d354_15 e) ↔ supported check_df579f29d354_15 e :=
  review_iff check_df579f29d354_15 e
example : tests check_df579f29d354_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第九条（节选）　对在优化营商环境工作中出现失误或者偏差，符合规定条件的，可以予以免责或者减轻责任。
条件授权分支核对
-/
def check_7582db11e014_9 : Rule := ⟨"对在优化营商环境工作中出现失误或者偏差，符合规定条件的", .caseFact, "", .permission, "予以免责或者减轻责任"⟩
theorem rule_7582db11e014_9 (e : Evidence) :
    favorable (review check_7582db11e014_9 e) ↔ supported check_7582db11e014_9 e :=
  review_iff check_7582db11e014_9 e
example : tests check_7582db11e014_9 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第三十条（节选）　携带具有自主知识产权科技成果的科技团队，在本省创办或者与省内企业共同设立战略性新兴产业企业，开展科技成果转化活动的，省人民政府可以按照规定以债权投入或者股权投资方式给予支持。
条件授权分支核对
-/
def check_7e7f5cd456b2_30 : Rule := ⟨"携带具有自主知识产权科技成果的科技团队，在本省创办或者与省内企业共同设立战略性新兴产业企业，开展科技成果转化活动的", .caseFact, "省人民政府", .permission, "按照规定以债权投入或者股权投资方式给予支持"⟩
theorem rule_7e7f5cd456b2_30 (e : Evidence) :
    favorable (review check_7e7f5cd456b2_30 e) ↔ supported check_7e7f5cd456b2_30 e :=
  review_iff check_7e7f5cd456b2_30 e
example : tests check_7e7f5cd456b2_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第十二条（节选）　因城乡建设确需拆除公共文化设施或者改变其功能、用途的，应当依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则。
条件履责分支核对
-/
def check_295adec6670b_12 : Rule := ⟨"因城乡建设确需拆除公共文化设施或者改变其功能、用途的", .caseFact, "", .duty, "依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则"⟩
theorem rule_295adec6670b_12 (e : Evidence) :
    favorable (review check_295adec6670b_12 e) ↔ supported check_295adec6670b_12 e :=
  review_iff check_295adec6670b_12 e
example : tests check_295adec6670b_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第二十二条（节选）　公共文化设施开放收取费用的，应当每月定期向中小学生免费开放，并按照国家有关规定对未成年人、老年人、现役军人、消防救援人员、残疾人、低收入居民等群体免费或者优惠开放。
条件履责分支核对
-/
def check_295adec6670b_22 : Rule := ⟨"公共文化设施开放收取费用的", .caseFact, "", .duty, "每月定期向中小学生免费开放，并按照国家有关规定对未成年人、老年人、现役军人、消防救援人员、残疾人、低收入居民等群体免费或者优惠开放"⟩
theorem rule_295adec6670b_22 (e : Evidence) :
    favorable (review check_295adec6670b_22 e) ↔ supported check_295adec6670b_22 e :=
  review_iff check_295adec6670b_22 e
example : tests check_295adec6670b_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第十七条（节选）　自然人、法人或者其他组织需要办理公证的，可以向公证机构提出申请，或者委托他人代为申请。
条件授权分支核对
-/
def check_76c26e2caae5_17 : Rule := ⟨"自然人、法人或者其他组织需要办理公证的", .caseFact, "", .permission, "向公证机构提出申请，或者委托他人代为申请"⟩
theorem rule_76c26e2caae5_17 (e : Evidence) :
    favorable (review check_76c26e2caae5_17 e) ↔ supported check_76c26e2caae5_17 e :=
  review_iff check_76c26e2caae5_17 e
example : tests check_76c26e2caae5_17 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第九条（节选）　新建、改建、扩建公路确需穿越集镇、村庄的，应当同步建设排水设施，防止环境污染和水土流失。
条件履责分支核对
-/
def check_1546c9175fe3_9 : Rule := ⟨"新建、改建、扩建公路确需穿越集镇、村庄的", .caseFact, "", .duty, "同步建设排水设施，防止环境污染和水土流失"⟩
theorem rule_1546c9175fe3_9 (e : Evidence) :
    favorable (review check_1546c9175fe3_9 e) ↔ supported check_1546c9175fe3_9 e :=
  review_iff check_1546c9175fe3_9 e
example : tests check_1546c9175fe3_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第二十三条（节选）　公路永久性停止使用，经规定程序核准作报废处理的，县级以上人民政府交通运输主管部门应当向社会公告，并设置必要的警示标志或者隔离设施。
条件履责分支核对
-/
def check_1546c9175fe3_23 : Rule := ⟨"公路永久性停止使用，经规定程序核准作报废处理的", .caseFact, "县级以上人民政府交通运输主管部门", .duty, "向社会公告，并设置必要的警示标志或者隔离设施"⟩
theorem rule_1546c9175fe3_23 (e : Evidence) :
    favorable (review check_1546c9175fe3_23 e) ↔ supported check_1546c9175fe3_23 e :=
  review_iff check_1546c9175fe3_23 e
example : tests check_1546c9175fe3_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第二十八条（节选）　按照规定建立老年人入住管理制度，明确入住条件和排序规则，床位有剩余的，可以向社会开放。
条件授权分支核对
-/
def check_11ce53b2c413_28 : Rule := ⟨"按照规定建立老年人入住管理制度，明确入住条件和排序规则，床位有剩余的", .caseFact, "", .permission, "向社会开放"⟩
theorem rule_11ce53b2c413_28 (e : Evidence) :
    favorable (review check_11ce53b2c413_28 e) ↔ supported check_11ce53b2c413_28 e :=
  review_iff check_11ce53b2c413_28 e
example : tests check_11ce53b2c413_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第二十六条（节选）　内部审计机构或者内部审计人员对被审计对象的违法、违规行为，经向单位主要负责人或者权力机构报告后，单位主要负责人或者权力机构不予处理或者处理明显不当的，可以向审计机关报告。
条件授权分支核对
-/
def check_403083af73ea_26 : Rule := ⟨"内部审计机构或者内部审计人员对被审计对象的违法、违规行为，经向单位主要负责人或者权力机构报告后，单位主要负责人或者权力机构不予处理或者处理明显不当的", .caseFact, "", .permission, "向审计机关报告"⟩
theorem rule_403083af73ea_26 (e : Evidence) :
    favorable (review check_403083af73ea_26 e) ↔ supported check_403083af73ea_26 e :=
  review_iff check_403083af73ea_26 e
example : tests check_403083af73ea_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第二十八条（节选）　执行公务时，应当佩带执法标志，出示执法证件，使用省人民政府农业行政主管部门监制的执法文书。
当时履责分支核对
-/
def check_13d312b14424_28 : Rule := ⟨"执行公务时", .atEvent, "", .duty, "佩带执法标志，出示执法证件，使用省人民政府农业行政主管部门监制的执法文书"⟩
theorem rule_13d312b14424_28 (e : Evidence) :
    favorable (review check_13d312b14424_28 e) ↔ supported check_13d312b14424_28 e :=
  review_iff check_13d312b14424_28 e
example : tests check_13d312b14424_28 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第十四条（节选）　当事人就劳动人事争议协商达成一致的，工会应当推动和解协议履行。
条件履责分支核对
-/
def check_5546a2343297_14 : Rule := ⟨"当事人就劳动人事争议协商达成一致的", .caseFact, "工会", .duty, "推动和解协议履行"⟩
theorem rule_5546a2343297_14 (e : Evidence) :
    favorable (review check_5546a2343297_14 e) ↔ supported check_5546a2343297_14 e :=
  review_iff check_5546a2343297_14 e
example : tests check_5546a2343297_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第三十条（节选）　备案审查工作机构、相关专门委员会或者常务委员会工作机构对规范性文件进行审查，存在较大意见分歧的，应当进行沟通研究；
条件履责分支核对
-/
def check_b59bc37483d7_30 : Rule := ⟨"备案审查工作机构、相关专门委员会或者常务委员会工作机构对规范性文件进行审查，存在较大意见分歧的", .caseFact, "", .duty, "进行沟通研究"⟩
theorem rule_b59bc37483d7_30 (e : Evidence) :
    favorable (review check_b59bc37483d7_30 e) ↔ supported check_b59bc37483d7_30 e :=
  review_iff check_b59bc37483d7_30 e
example : tests check_b59bc37483d7_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第二十二条（节选）　被督察的设区的市、县级人民政府违反土地管理法律、行政法规，或者落实国家有关土地管理重大决策不力的，省人民政府授权的机构可以下达督察意见书。
条件授权分支核对
-/
def check_6cdff15f2dab_22 : Rule := ⟨"被督察的设区的市、县级人民政府违反土地管理法律、行政法规，或者落实国家有关土地管理重大决策不力的", .caseFact, "省人民政府授权的机构", .permission, "下达督察意见书"⟩
theorem rule_6cdff15f2dab_22 (e : Evidence) :
    favorable (review check_6cdff15f2dab_22 e) ↔ supported check_6cdff15f2dab_22 e :=
  review_iff check_6cdff15f2dab_22 e
example : tests check_6cdff15f2dab_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第十五条（节选）　有批准权的人民政府准予转让的，应当由受让方办理土地使用权出让手续，并依照国家有关规定缴纳土地使用权出让金。
条件履责分支核对
-/
def check_3134aba95732_15 : Rule := ⟨"有批准权的人民政府准予转让的", .caseFact, "", .duty, "由受让方办理土地使用权出让手续，并依照国家有关规定缴纳土地使用权出让金"⟩
theorem rule_3134aba95732_15 (e : Evidence) :
    favorable (review check_3134aba95732_15 e) ↔ supported check_3134aba95732_15 e :=
  review_iff check_3134aba95732_15 e
example : tests check_3134aba95732_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第十一条（节选）　旧城区已建成的瓶组站、小区气化站，燃气经营许可期满后，应当停止使用。
事后履责分支核对
-/
def check_5a97323663a8_11 : Rule := ⟨"旧城区已建成的瓶组站、小区气化站，燃气经营许可期满后", .after, "", .duty, "停止使用"⟩
theorem rule_5a97323663a8_11 (e : Evidence) :
    favorable (review check_5a97323663a8_11 e) ↔ supported check_5a97323663a8_11 e :=
  review_iff check_5a97323663a8_11 e
example : tests check_5a97323663a8_11 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第三十三条（节选）　民事商事仲裁机构对纠纷作出裁决前，当事人自愿调解的，应当进行调解；
条件履责分支核对
-/
def check_45e59abc919f_33 : Rule := ⟨"民事商事仲裁机构对纠纷作出裁决前，当事人自愿调解的", .caseFact, "", .duty, "进行调解"⟩
theorem rule_45e59abc919f_33 (e : Evidence) :
    favorable (review check_45e59abc919f_33 e) ↔ supported check_45e59abc919f_33 e :=
  review_iff check_45e59abc919f_33 e
example : tests check_45e59abc919f_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第二十六条（节选）　依法获取的各类数据经过处理无法识别特定个人且不能复原的，或者经过特定数据提供者明确授权的，可以交易、交换或者以其他方式开发利用。
条件授权分支核对
-/
def check_c9e07fee6bf6_26 : Rule := ⟨"依法获取的各类数据经过处理无法识别特定个人且不能复原的，或者经过特定数据提供者明确授权的", .caseFact, "", .permission, "交易、交换或者以其他方式开发利用"⟩
theorem rule_c9e07fee6bf6_26 (e : Evidence) :
    favorable (review check_c9e07fee6bf6_26 e) ↔ supported check_c9e07fee6bf6_26 e :=
  review_iff check_c9e07fee6bf6_26 e
example : tests check_c9e07fee6bf6_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第二十八条（节选）　抛荒承包地已由集体经济组织委托他人耕作的，外出农户在收回承包地时，应当给予代耕方适当的经济补偿。
当时履责分支核对
-/
def check_f13257741bc5_28 : Rule := ⟨"抛荒承包地已由集体经济组织委托他人耕作的，外出农户在收回承包地时", .atEvent, "", .duty, "给予代耕方适当的经济补偿"⟩
theorem rule_f13257741bc5_28 (e : Evidence) :
    favorable (review check_f13257741bc5_28 e) ↔ supported check_f13257741bc5_28 e :=
  review_iff check_f13257741bc5_28 e
example : tests check_f13257741bc5_28 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第十四条（节选）　用人单位发现本单位人员有家庭暴力情况的，应当给予批评教育，及时做好家庭纠纷的调解、化解工作；
条件履责分支核对
-/
def check_d3fa09ece13e_14 : Rule := ⟨"用人单位发现本单位人员有家庭暴力情况的", .caseFact, "", .duty, "给予批评教育，及时做好家庭纠纷的调解、化解工作"⟩
theorem rule_d3fa09ece13e_14 (e : Evidence) :
    favorable (review check_d3fa09ece13e_14 e) ↔ supported check_d3fa09ece13e_14 e :=
  review_iff check_d3fa09ece13e_14 e
example : tests check_d3fa09ece13e_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第三十六条（节选）　处置建筑垃圾的单位在运输城市建筑垃圾时，应当随车携带建筑垃圾处置核准文件，按照核定的运输路线、时间，实行密闭化运输。
当时履责分支核对
-/
def check_0f9032ecef29_36 : Rule := ⟨"处置建筑垃圾的单位在运输城市建筑垃圾时", .atEvent, "", .duty, "随车携带建筑垃圾处置核准文件，按照核定的运输路线、时间，实行密闭化运输"⟩
theorem rule_0f9032ecef29_36 (e : Evidence) :
    favorable (review check_0f9032ecef29_36 e) ↔ supported check_0f9032ecef29_36 e :=
  review_iff check_0f9032ecef29_36 e
example : tests check_0f9032ecef29_36 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第三十六条（节选）　企业、事业单位无正当理由拖延或者拒不拨缴工会经费的，基层工会或者上级工会可以向当地人民法院申请支付令，或者直接向人民法院提起诉讼。
条件授权分支核对
-/
def check_62a0a78be093_36 : Rule := ⟨"企业、事业单位无正当理由拖延或者拒不拨缴工会经费的", .caseFact, "基层工会或者上级工会", .permission, "向当地人民法院申请支付令，或者直接向人民法院提起诉讼"⟩
theorem rule_62a0a78be093_36 (e : Evidence) :
    favorable (review check_62a0a78be093_36 e) ↔ supported check_62a0a78be093_36 e :=
  review_iff check_62a0a78be093_36 e
example : tests check_62a0a78be093_36 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第三十九条（节选）　工会主席任期届满或者在任期内离任的，工会应当按照规定对其进行经济责任审计。
条件履责分支核对
-/
def check_62a0a78be093_39 : Rule := ⟨"工会主席任期届满或者在任期内离任的", .caseFact, "工会", .duty, "按照规定对其进行经济责任审计"⟩
theorem rule_62a0a78be093_39 (e : Evidence) :
    favorable (review check_62a0a78be093_39 e) ↔ supported check_62a0a78be093_39 e :=
  review_iff check_62a0a78be093_39 e
example : tests check_62a0a78be093_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第二十条（节选）　在建设工程、农业生产等活动中，任何单位或者个人发现文物或者疑似文物的，应当保护现场，立即报告当地文物行政部门；
条件履责分支核对
-/
def check_13b2d9a92c3e_20 : Rule := ⟨"在建设工程、农业生产等活动中，任何单位或者个人发现文物或者疑似文物的", .caseFact, "", .duty, "保护现场，立即报告当地文物行政部门"⟩
theorem rule_13b2d9a92c3e_20 (e : Evidence) :
    favorable (review check_13b2d9a92c3e_20 e) ↔ supported check_13b2d9a92c3e_20 e :=
  review_iff check_13b2d9a92c3e_20 e
example : tests check_13b2d9a92c3e_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第十二条（节选）　有关基础设施建设、矿产资源开发、城乡建设、公共服务设施建设、产业园区建设等方面的规划，在实施过程中可能造成水土流失的，编制机关应当在规划中提出水土流失预防和治理的对策和措施，并在报请审批前征求本级人民政府水行政主管部门的意见；
条件履责分支核对
-/
def check_7613982e552a_12 : Rule := ⟨"有关基础设施建设、矿产资源开发、城乡建设、公共服务设施建设、产业园区建设等方面的规划，在实施过程中可能造成水土流失的", .caseFact, "编制机关", .duty, "在规划中提出水土流失预防和治理的对策和措施，并在报请审批前征求本级人民政府水行政主管部门的意见"⟩
theorem rule_7613982e552a_12 (e : Evidence) :
    favorable (review check_7613982e552a_12 e) ↔ supported check_7613982e552a_12 e :=
  review_iff check_7613982e552a_12 e
example : tests check_7613982e552a_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第二十七条（节选）　在鱼、虾、蟹洄游通道建闸、筑坝，对渔业资源有严重影响的，建设单位应当建造过鱼设施或者采取其他补救措施。
条件履责分支核对
-/
def check_8d566647e2ed_27 : Rule := ⟨"在鱼、虾、蟹洄游通道建闸、筑坝，对渔业资源有严重影响的", .caseFact, "建设单位", .duty, "建造过鱼设施或者采取其他补救措施"⟩
theorem rule_8d566647e2ed_27 (e : Evidence) :
    favorable (review check_8d566647e2ed_27 e) ↔ supported check_8d566647e2ed_27 e :=
  review_iff check_8d566647e2ed_27 e
example : tests check_8d566647e2ed_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第五十七条（节选）　依法获取的用户数据经过处理无法识别特定用户且不能复原的，或者经过特定用户明确授权的，可以交换或者以其他方式开发利用。
条件授权分支核对
-/
def check_b06286f3bb1d_57 : Rule := ⟨"依法获取的用户数据经过处理无法识别特定用户且不能复原的，或者经过特定用户明确授权的", .caseFact, "", .permission, "交换或者以其他方式开发利用"⟩
theorem rule_b06286f3bb1d_57 (e : Evidence) :
    favorable (review check_b06286f3bb1d_57 e) ↔ supported check_b06286f3bb1d_57 e :=
  review_iff check_b06286f3bb1d_57 e
example : tests check_b06286f3bb1d_57 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第十六条（节选）　因自然保护区、风景名胜区、饮用水水源保护区等需要特殊保护，无法实施航道养护，影响航道通航安全的，有管辖权的交通运输主管部门应当及时报告本级人民政府和有管辖权的主管部门。
条件履责分支核对
-/
def check_b3248b2e4633_16 : Rule := ⟨"因自然保护区、风景名胜区、饮用水水源保护区等需要特殊保护，无法实施航道养护，影响航道通航安全的", .caseFact, "有管辖权的交通运输主管部门", .duty, "及时报告本级人民政府和有管辖权的主管部门"⟩
theorem rule_b3248b2e4633_16 (e : Evidence) :
    favorable (review check_b3248b2e4633_16 e) ↔ supported check_b3248b2e4633_16 e :=
  review_iff check_b3248b2e4633_16 e
example : tests check_b3248b2e4633_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第十三条（节选）　县级以上人民政府及其有关部门在编制有关开发利用规划时，应当充分考虑野生动物及其栖息地、迁徙洄游通道保护的需要，分析、预测和评估规划实施可能对野生动物及其栖息地、迁徙洄游通道保护产生的整体影响，避免或者减少规划实施可能造成的不利后果。
当时履责分支核对
-/
def check_ef072dd92fd9_13 : Rule := ⟨"县级以上人民政府及其有关部门在编制有关开发利用规划时", .atEvent, "", .duty, "充分考虑野生动物及其栖息地、迁徙洄游通道保护的需要，分析、预测和评估规划实施可能对野生动物及其栖息地、迁徙洄游通道保护产生的整体影响，避免或者减少规划实施可能造成的不利后果"⟩
theorem rule_ef072dd92fd9_13 (e : Evidence) :
    favorable (review check_ef072dd92fd9_13 e) ↔ supported check_ef072dd92fd9_13 e :=
  review_iff check_ef072dd92fd9_13 e
example : tests check_ef072dd92fd9_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第四十条（节选）　县级以上人民政府防汛指挥机构需要使用省储备的防汛物资时，应当逐级书面申请，报省防汛指挥机构批准；
当时履责分支核对
-/
def check_e15fc4cfeab0_40 : Rule := ⟨"县级以上人民政府防汛指挥机构需要使用省储备的防汛物资时", .atEvent, "", .duty, "逐级书面申请，报省防汛指挥机构批准"⟩
theorem rule_e15fc4cfeab0_40 (e : Evidence) :
    favorable (review check_e15fc4cfeab0_40 e) ↔ supported check_e15fc4cfeab0_40 e :=
  review_iff check_e15fc4cfeab0_40 e
example : tests check_e15fc4cfeab0_40 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第四条（节选）　审计机关的审计结果能够满足其他部门履行监督检查职责需要的，其他部门应当利用，避免重复检查。
条件履责分支核对
-/
def check_21f3867fc71d_4 : Rule := ⟨"审计机关的审计结果能够满足其他部门履行监督检查职责需要的", .caseFact, "其他部门", .duty, "利用，避免重复检查"⟩
theorem rule_21f3867fc71d_4 (e : Evidence) :
    favorable (review check_21f3867fc71d_4 e) ↔ supported check_21f3867fc71d_4 e :=
  review_iff check_21f3867fc71d_4 e
example : tests check_21f3867fc71d_4 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第三十三条（节选）　审计机关在审计过程中，发现被审计单位报送的社会审计机构出具的审计证明文件有不实或者有违法问题的，应当依法对被审计单位和社会审计机构予以处理。
条件履责分支核对
-/
def check_21f3867fc71d_33 : Rule := ⟨"审计机关在审计过程中，发现被审计单位报送的社会审计机构出具的审计证明文件有不实或者有违法问题的", .caseFact, "", .duty, "依法对被审计单位和社会审计机构予以处理"⟩
theorem rule_21f3867fc71d_33 (e : Evidence) :
    favorable (review check_21f3867fc71d_33 e) ↔ supported check_21f3867fc71d_33 e :=
  review_iff check_21f3867fc71d_33 e
example : tests check_21f3867fc71d_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第二十七条（节选）　父母或者其他监护人带领未成年人外出时，应当注意并教育未成年人识别安全警示标志，预防和制止未成年人进入不安全区域，防止可能造成未成年人人身伤害情况的发生。
当时履责分支核对
-/
def check_129b2d25c469_27 : Rule := ⟨"父母或者其他监护人带领未成年人外出时", .atEvent, "", .duty, "注意并教育未成年人识别安全警示标志，预防和制止未成年人进入不安全区域，防止可能造成未成年人人身伤害情况的发生"⟩
theorem rule_129b2d25c469_27 (e : Evidence) :
    favorable (review check_129b2d25c469_27 e) ↔ supported check_129b2d25c469_27 e :=
  review_iff check_129b2d25c469_27 e
example : tests check_129b2d25c469_27 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第十条（节选）　企业的固定资产由于技术进步等原因，确需加速折旧的，可以缩短折旧年限或者采取加速折旧的方法。
条件授权分支核对
-/
def check_0eb8de38e23c_10 : Rule := ⟨"企业的固定资产由于技术进步等原因，确需加速折旧的", .caseFact, "", .permission, "缩短折旧年限或者采取加速折旧的方法"⟩
theorem rule_0eb8de38e23c_10 (e : Evidence) :
    favorable (review check_0eb8de38e23c_10 e) ↔ supported check_0eb8de38e23c_10 e :=
  review_iff check_0eb8de38e23c_10 e
example : tests check_0eb8de38e23c_10 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第二十一条（节选）　工会劳动法律监督委员会经过调查发现用人单位存在违反劳动法律法规、侵害职工合法权益行为的，可以根据用人单位和职工意愿，就有关劳动争议组织双方协商解决，做好化解纠纷工作。
条件授权分支核对
-/
def check_eb2a0b9854ef_21 : Rule := ⟨"工会劳动法律监督委员会经过调查发现用人单位存在违反劳动法律法规、侵害职工合法权益行为的", .caseFact, "", .permission, "根据用人单位和职工意愿，就有关劳动争议组织双方协商解决，做好化解纠纷工作"⟩
theorem rule_eb2a0b9854ef_21 (e : Evidence) :
    favorable (review check_eb2a0b9854ef_21 e) ↔ supported check_eb2a0b9854ef_21 e :=
  review_iff check_eb2a0b9854ef_21 e
example : tests check_eb2a0b9854ef_21 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第十九条（节选）　评标委员会对投标人的报价明显低于其他投标报价或者在设有标底时明显低于标底，使得投标报价可能低于其个别成本的，应当要求该投标人作出书面说明并提供相关证明材料。
条件履责分支核对
-/
def check_7e4076edc1b0_19 : Rule := ⟨"评标委员会对投标人的报价明显低于其他投标报价或者在设有标底时明显低于标底，使得投标报价可能低于其个别成本的", .caseFact, "", .duty, "要求该投标人作出书面说明并提供相关证明材料"⟩
theorem rule_7e4076edc1b0_19 (e : Evidence) :
    favorable (review check_7e4076edc1b0_19 e) ↔ supported check_7e4076edc1b0_19 e :=
  review_iff check_7e4076edc1b0_19 e
example : tests check_7e4076edc1b0_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第三十八条（节选）　达不到国家合格标准的，施工单位应当进行返修、返工或拆除，损失由责任方承担。
条件履责分支核对
-/
def check_7e4076edc1b0_38 : Rule := ⟨"达不到国家合格标准的", .caseFact, "施工单位", .duty, "进行返修、返工或拆除，损失由责任方承担"⟩
theorem rule_7e4076edc1b0_38 (e : Evidence) :
    favorable (review check_7e4076edc1b0_38 e) ↔ supported check_7e4076edc1b0_38 e :=
  review_iff check_7e4076edc1b0_38 e
example : tests check_7e4076edc1b0_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第四十六条（节选）　工程监理单位与承包单位串通，为承包单位谋取非法利益，给建设单位造成损失的，应当与承包单位承担连带赔偿责任。
条件履责分支核对
-/
def check_7e4076edc1b0_46 : Rule := ⟨"工程监理单位与承包单位串通，为承包单位谋取非法利益，给建设单位造成损失的", .caseFact, "", .duty, "与承包单位承担连带赔偿责任"⟩
theorem rule_7e4076edc1b0_46 (e : Evidence) :
    favorable (review check_7e4076edc1b0_46 e) ↔ supported check_7e4076edc1b0_46 e :=
  review_iff check_7e4076edc1b0_46 e
example : tests check_7e4076edc1b0_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第三十二条（节选）　新兵起运时，有关地方人民政府应当组织欢送，新兵所在单位根据需要开展相关活动。
当时履责分支核对
-/
def check_57076d6f3e8a_32 : Rule := ⟨"新兵起运时", .atEvent, "有关地方人民政府", .duty, "组织欢送，新兵所在单位根据需要开展相关活动"⟩
theorem rule_57076d6f3e8a_32 (e : Evidence) :
    favorable (review check_57076d6f3e8a_32 e) ↔ supported check_57076d6f3e8a_32 e :=
  review_iff check_57076d6f3e8a_32 e
example : tests check_57076d6f3e8a_32 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第十六条（节选）　从事生产、建设活动，对水工程或者水源有不利影响的，应当采取相应补救措施，并依法给予赔偿或者补偿。
条件履责分支核对
-/
def check_38276d6bed22_16 : Rule := ⟨"从事生产、建设活动，对水工程或者水源有不利影响的", .caseFact, "", .duty, "采取相应补救措施，并依法给予赔偿或者补偿"⟩
theorem rule_38276d6bed22_16 (e : Evidence) :
    favorable (review check_38276d6bed22_16 e) ↔ supported check_38276d6bed22_16 e :=
  review_iff check_38276d6bed22_16 e
example : tests check_38276d6bed22_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第二十五条（节选）　随军家属未就业的，可以到当地公共就业服务机构或者受其委托的乡镇、街道就业和社会保障机构进行就业失业登记，享受相应的就业扶持政策待遇；
条件授权分支核对
-/
def check_95cb8e645411_25 : Rule := ⟨"随军家属未就业的", .caseFact, "", .permission, "到当地公共就业服务机构或者受其委托的乡镇、街道就业和社会保障机构进行就业失业登记，享受相应的就业扶持政策待遇"⟩
theorem rule_95cb8e645411_25 (e : Evidence) :
    favorable (review check_95cb8e645411_25 e) ↔ supported check_95cb8e645411_25 e :=
  review_iff check_95cb8e645411_25 e
example : tests check_95cb8e645411_25 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第二十七条（节选）　教育督导机构在实施督导过程中发现被督导单位存在违法行为，需要移交相关部门调查处理的，应当依法移交。
条件履责分支核对
-/
def check_96c7bb66ac1e_27 : Rule := ⟨"教育督导机构在实施督导过程中发现被督导单位存在违法行为，需要移交相关部门调查处理的", .caseFact, "", .duty, "依法移交"⟩
theorem rule_96c7bb66ac1e_27 (e : Evidence) :
    favorable (review check_96c7bb66ac1e_27 e) ↔ supported check_96c7bb66ac1e_27 e :=
  review_iff check_96c7bb66ac1e_27 e
example : tests check_96c7bb66ac1e_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第七条（节选）　人民检察院在履职办案中，发现有关部门或者单位侵害新就业形态劳动者劳动权益的，可以依法通过向有关部门或者单位提出检察建议等方式开展法律监督。
条件授权分支核对
-/
def check_e09639a590d7_7 : Rule := ⟨"人民检察院在履职办案中，发现有关部门或者单位侵害新就业形态劳动者劳动权益的", .caseFact, "", .permission, "依法通过向有关部门或者单位提出检察建议等方式开展法律监督"⟩
theorem rule_e09639a590d7_7 (e : Evidence) :
    favorable (review check_e09639a590d7_7 e) ↔ supported check_e09639a590d7_7 e :=
  review_iff check_e09639a590d7_7 e
example : tests check_e09639a590d7_7 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第十五条（节选）　平台企业、平台用工合作企业以及算法推荐服务提供者，在制定平台订单分配、报酬构成及支付、工作时间、奖惩等相关算法时，应当听取工会或者新就业形态劳动者代表的意见建议，保障新就业形态劳动者合法权益。
当时履责分支核对
-/
def check_e09639a590d7_15 : Rule := ⟨"平台企业、平台用工合作企业以及算法推荐服务提供者，在制定平台订单分配、报酬构成及支付、工作时间、奖惩等相关算法时", .atEvent, "", .duty, "听取工会或者新就业形态劳动者代表的意见建议，保障新就业形态劳动者合法权益"⟩
theorem rule_e09639a590d7_15 (e : Evidence) :
    favorable (review check_e09639a590d7_15 e) ↔ supported check_e09639a590d7_15 e :=
  review_iff check_e09639a590d7_15 e
example : tests check_e09639a590d7_15 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第十五条（节选）　经批准设立的省级森林公园，需要撤销、合并、改变经营范围或者变更隶属关系的，应当报经原批准机关批准。
条件履责分支核对
-/
def check_e7ee7db05ead_15 : Rule := ⟨"经批准设立的省级森林公园，需要撤销、合并、改变经营范围或者变更隶属关系的", .caseFact, "", .duty, "报经原批准机关批准"⟩
theorem rule_e7ee7db05ead_15 (e : Evidence) :
    favorable (review check_e7ee7db05ead_15 e) ↔ supported check_e7ee7db05ead_15 e :=
  review_iff check_e7ee7db05ead_15 e
example : tests check_e7ee7db05ead_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第九条（节选）　水库、水电站、节制闸等管理单位进行调水作业前，应当在因调水作业导致水位急剧变化，可能影响水上交通安全的区域内，及时发布水情信息。
事前履责分支核对
-/
def check_43af8a84b3e8_9 : Rule := ⟨"水库、水电站、节制闸等管理单位进行调水作业前", .before, "", .duty, "在因调水作业导致水位急剧变化，可能影响水上交通安全的区域内，及时发布水情信息"⟩
theorem rule_43af8a84b3e8_9 (e : Evidence) :
    favorable (review check_43af8a84b3e8_9 e) ↔ supported check_43af8a84b3e8_9 e :=
  review_iff check_43af8a84b3e8_9 e
example : tests check_43af8a84b3e8_9 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第九条（节选）　建设单位在水工程竣工验收合格，正式移交水工程管理单位时，应当同时移交水工程土地使用权证书、水工程建设档案以及划定水工程管理和保护范围的文书。
当时履责分支核对
-/
def check_8c4a1da34f05_9 : Rule := ⟨"建设单位在水工程竣工验收合格，正式移交水工程管理单位时", .atEvent, "", .duty, "同时移交水工程土地使用权证书、水工程建设档案以及划定水工程管理和保护范围的文书"⟩
theorem rule_8c4a1da34f05_9 (e : Evidence) :
    favorable (review check_8c4a1da34f05_9 e) ↔ supported check_8c4a1da34f05_9 e :=
  review_iff check_8c4a1da34f05_9 e
example : tests check_8c4a1da34f05_9 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第十四条（节选）　其他单位和个人利用国有水工程管理范围内的水土资源开展经营活动的，应当经水工程管理单位同意，实行有偿使用。
条件履责分支核对
-/
def check_8c4a1da34f05_14 : Rule := ⟨"其他单位和个人利用国有水工程管理范围内的水土资源开展经营活动的", .caseFact, "", .duty, "经水工程管理单位同意，实行有偿使用"⟩
theorem rule_8c4a1da34f05_14 (e : Evidence) :
    favorable (review check_8c4a1da34f05_14 e) ↔ supported check_8c4a1da34f05_14 e :=
  review_iff check_8c4a1da34f05_14 e
example : tests check_8c4a1da34f05_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第十六条（节选）　水工程因丧失功能、严重影响环境，确需报废的，应当按照国家有关规定，组织安全鉴定和技术论证，报有批准权的水行政主管部门或者人民政府批准。
条件履责分支核对
-/
def check_8c4a1da34f05_16 : Rule := ⟨"水工程因丧失功能、严重影响环境，确需报废的", .caseFact, "", .duty, "按照国家有关规定，组织安全鉴定和技术论证，报有批准权的水行政主管部门或者人民政府批准"⟩
theorem rule_8c4a1da34f05_16 (e : Evidence) :
    favorable (review check_8c4a1da34f05_16 e) ↔ supported check_8c4a1da34f05_16 e :=
  review_iff check_8c4a1da34f05_16 e
example : tests check_8c4a1da34f05_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第二十四条（节选）　没有在规定的期限内补办手续、补齐材料，或者法律援助机构审查认为不符合法律援助条件的，应当终止先行提供的法律援助。
条件履责分支核对
-/
def check_fedb2f4f837a_24 : Rule := ⟨"没有在规定的期限内补办手续、补齐材料，或者法律援助机构审查认为不符合法律援助条件的", .caseFact, "", .duty, "终止先行提供的法律援助"⟩
theorem rule_fedb2f4f837a_24 (e : Evidence) :
    favorable (review check_fedb2f4f837a_24 e) ↔ supported check_fedb2f4f837a_24 e :=
  review_iff check_fedb2f4f837a_24 e
example : tests check_fedb2f4f837a_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第十条（节选）　设置永久性测量标志，需要使用国有或者集体所有的土地的，应当依法给予补偿。
条件履责分支核对
-/
def check_90df118e1e40_10 : Rule := ⟨"设置永久性测量标志，需要使用国有或者集体所有的土地的", .caseFact, "", .duty, "依法给予补偿"⟩
theorem rule_90df118e1e40_10 (e : Evidence) :
    favorable (review check_90df118e1e40_10 e) ↔ supported check_90df118e1e40_10 e :=
  review_iff check_90df118e1e40_10 e
example : tests check_90df118e1e40_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第五十七条（节选）　消费者向有关行政部门或者消费者权益保护委员会投诉的，应当提供真实姓名、联系方式和被投诉人名称、联系方式等信息，提出明确的投诉要求、理由，提供能够证明消费关系存在的购货凭证、服务单据或者商品实物等证据。
条件履责分支核对
-/
def check_eb3019d1c5c5_57 : Rule := ⟨"消费者向有关行政部门或者消费者权益保护委员会投诉的", .caseFact, "", .duty, "提供真实姓名、联系方式和被投诉人名称、联系方式等信息，提出明确的投诉要求、理由，提供能够证明消费关系存在的购货凭证、服务单据或者商品实物等证据"⟩
theorem rule_eb3019d1c5c5_57 (e : Evidence) :
    favorable (review check_eb3019d1c5c5_57 e) ↔ supported check_eb3019d1c5c5_57 e :=
  review_iff check_eb3019d1c5c5_57 e
example : tests check_eb3019d1c5c5_57 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第十六条（节选）　现有排水设施未实行雨水、污水分流的，应当编制规划，进行分流改造。
条件履责分支核对
-/
def check_4cf22a455649_16 : Rule := ⟨"现有排水设施未实行雨水、污水分流的", .caseFact, "", .duty, "编制规划，进行分流改造"⟩
theorem rule_4cf22a455649_16 (e : Evidence) :
    favorable (review check_4cf22a455649_16 e) ↔ supported check_4cf22a455649_16 e :=
  review_iff check_4cf22a455649_16 e
example : tests check_4cf22a455649_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第三十三条（节选）　在湖泊管理范围内开采砂石、取土等活动的，应当依法报经有关水行政主管部门或者法规授权的水工程管理单位审查批准，并按照批准的地点、范围、采砂能力、开采总量、作业方式和期限开采。
条件履责分支核对
-/
def check_859254ef0180_33 : Rule := ⟨"在湖泊管理范围内开采砂石、取土等活动的", .caseFact, "", .duty, "依法报经有关水行政主管部门或者法规授权的水工程管理单位审查批准，并按照批准的地点、范围、采砂能力、开采总量、作业方式和期限开采"⟩
theorem rule_859254ef0180_33 (e : Evidence) :
    favorable (review check_859254ef0180_33 e) ↔ supported check_859254ef0180_33 e :=
  review_iff check_859254ef0180_33 e
example : tests check_859254ef0180_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第十四条（节选）　新建物业建设单位在办理商品房预售许可证或者商品房现售备案前，应当按照本条例第十三条规定划分物业管理区域，向县级人民政府物业管理主管部门备案。
事前履责分支核对
-/
def check_4e5abe519af4_14 : Rule := ⟨"新建物业建设单位在办理商品房预售许可证或者商品房现售备案前", .before, "", .duty, "按照本条例第十三条规定划分物业管理区域，向县级人民政府物业管理主管部门备案"⟩
theorem rule_4e5abe519af4_14 (e : Evidence) :
    favorable (review check_4e5abe519af4_14 e) ↔ supported check_4e5abe519af4_14 e :=
  review_iff check_4e5abe519af4_14 e
example : tests check_4e5abe519af4_14 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第三十七条（节选）　在业主、业主大会选聘物业服务企业之前，建设单位选聘物业服务企业的，应当与选聘的物业服务企业签订书面的前期物业服务合同，依法约定前期物业管理事项。
条件履责分支核对
-/
def check_4e5abe519af4_37 : Rule := ⟨"在业主、业主大会选聘物业服务企业之前，建设单位选聘物业服务企业的", .caseFact, "", .duty, "与选聘的物业服务企业签订书面的前期物业服务合同，依法约定前期物业管理事项"⟩
theorem rule_4e5abe519af4_37 (e : Evidence) :
    favorable (review check_4e5abe519af4_37 e) ↔ supported check_4e5abe519af4_37 e :=
  review_iff check_4e5abe519af4_37 e
example : tests check_4e5abe519af4_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第八十四条（节选）　业主或者物业使用人封闭阳台以及安装空调外机、太阳能热水器、防盗网、遮阳罩、外置式晾衣架等设施的，应当遵守临时管理规约或者管理规约，保持物业的安全、整洁、美观。
条件履责分支核对
-/
def check_4e5abe519af4_84 : Rule := ⟨"业主或者物业使用人封闭阳台以及安装空调外机、太阳能热水器、防盗网、遮阳罩、外置式晾衣架等设施的", .caseFact, "", .duty, "遵守临时管理规约或者管理规约，保持物业的安全、整洁、美观"⟩
theorem rule_4e5abe519af4_84 (e : Evidence) :
    favorable (review check_4e5abe519af4_84 e) ↔ supported check_4e5abe519af4_84 e :=
  review_iff check_4e5abe519af4_84 e
example : tests check_4e5abe519af4_84 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第十六条（节选）　在电力设施以及规划中预留的电力建设用地周围，建设可能影响电力设施安全的项目，规划行政主管部门实施规划许可时，应当征求电力行政主管部门意见。
当时履责分支核对
-/
def check_d623e5a040e0_16 : Rule := ⟨"在电力设施以及规划中预留的电力建设用地周围，建设可能影响电力设施安全的项目，规划行政主管部门实施规划许可时", .atEvent, "", .duty, "征求电力行政主管部门意见"⟩
theorem rule_d623e5a040e0_16 (e : Evidence) :
    favorable (review check_d623e5a040e0_16 e) ↔ supported check_d623e5a040e0_16 e :=
  review_iff check_d623e5a040e0_16 e
example : tests check_d623e5a040e0_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第四十四条（节选）　电力行政主管部门对窃电行为认定错误的，应当及时纠正，并向当事人赔礼道歉，为其恢复名誉；
条件履责分支核对
-/
def check_d623e5a040e0_44 : Rule := ⟨"电力行政主管部门对窃电行为认定错误的", .caseFact, "", .duty, "及时纠正，并向当事人赔礼道歉，为其恢复名誉"⟩
theorem rule_d623e5a040e0_44 (e : Evidence) :
    favorable (review check_d623e5a040e0_44 e) ↔ supported check_d623e5a040e0_44 e :=
  review_iff check_d623e5a040e0_44 e
example : tests check_d623e5a040e0_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第三十八条（节选）　在勘查、开采矿产资源过程中，发现具有科研和利用价值的地质自然遗迹、景观以及文物古迹时，必须采取保护措施，并及时报告省人民政府地质矿产主管部门和有关部门。
当时履责分支核对
-/
def check_a5e857bb1b65_38 : Rule := ⟨"在勘查、开采矿产资源过程中，发现具有科研和利用价值的地质自然遗迹、景观以及文物古迹时", .atEvent, "", .duty, "采取保护措施，并及时报告省人民政府地质矿产主管部门和有关部门"⟩
theorem rule_a5e857bb1b65_38 (e : Evidence) :
    favorable (review check_a5e857bb1b65_38 e) ↔ supported check_a5e857bb1b65_38 e :=
  review_iff check_a5e857bb1b65_38 e
example : tests check_a5e857bb1b65_38 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第二十二条（节选）　生态修复项目验收合格后，县级以上人民政府及其有关部门应当确定后期管护责任主体，明确管护内容、管护措施、管护周期和资金来源等。
事后履责分支核对
-/
def check_113bc7058f59_22 : Rule := ⟨"生态修复项目验收合格后", .after, "县级以上人民政府及其有关部门", .duty, "确定后期管护责任主体，明确管护内容、管护措施、管护周期和资金来源等"⟩
theorem rule_113bc7058f59_22 (e : Evidence) :
    favorable (review check_113bc7058f59_22 e) ↔ supported check_113bc7058f59_22 e :=
  review_iff check_113bc7058f59_22 e
example : tests check_113bc7058f59_22 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第二十三条（节选）　非国有不可移动红色资源有损毁危险，保护责任人不具备修缮能力的，县级以上人民政府应当给予帮助。
条件履责分支核对
-/
def check_e62c607305a7_23 : Rule := ⟨"非国有不可移动红色资源有损毁危险，保护责任人不具备修缮能力的", .caseFact, "县级以上人民政府", .duty, "给予帮助"⟩
theorem rule_e62c607305a7_23 (e : Evidence) :
    favorable (review check_e62c607305a7_23 e) ↔ supported check_e62c607305a7_23 e :=
  review_iff check_e62c607305a7_23 e
example : tests check_e62c607305a7_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第十八条（节选）　房地产开发企业销售房屋时，应当在销售现场明示绿色建筑标准等级，在质量保证书和使用说明书中如实载明所销售房屋的绿色建筑标准等级、主要技术措施和相关设施设备的使用维护保养办法，并对其真实性、准确性负责。
当时履责分支核对
-/
def check_f0a440e9a47d_18 : Rule := ⟨"房地产开发企业销售房屋时", .atEvent, "", .duty, "在销售现场明示绿色建筑标准等级，在质量保证书和使用说明书中如实载明所销售房屋的绿色建筑标准等级、主要技术措施和相关设施设备的使用维护保养办法，并对其真实性、准确性负责"⟩
theorem rule_f0a440e9a47d_18 (e : Evidence) :
    favorable (review check_f0a440e9a47d_18 e) ↔ supported check_f0a440e9a47d_18 e :=
  review_iff check_f0a440e9a47d_18 e
example : tests check_f0a440e9a47d_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第十一条（节选）　经鉴定为危险房屋的，自建房屋安全责任人应当根据自建房屋安全性鉴定报告的处理建议，按照国家相关标准，采取维修、加固、停用、拆除等相应处置措施。
条件履责分支核对
-/
def check_79468768a60d_11 : Rule := ⟨"经鉴定为危险房屋的", .caseFact, "自建房屋安全责任人", .duty, "根据自建房屋安全性鉴定报告的处理建议，按照国家相关标准，采取维修、加固、停用、拆除等相应处置措施"⟩
theorem rule_79468768a60d_11 (e : Evidence) :
    favorable (review check_79468768a60d_11 e) ↔ supported check_79468768a60d_11 e :=
  review_iff check_79468768a60d_11 e
example : tests check_79468768a60d_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第十四条（节选）　新建、改建、扩建建设项目，法律、行政法规规定需要进行水资源论证的，建设单位应当提交水资源论证报告；
条件履责分支核对
-/
def check_bbd6fd231906_14 : Rule := ⟨"新建、改建、扩建建设项目，法律、行政法规规定需要进行水资源论证的", .caseFact, "建设单位", .duty, "提交水资源论证报告"⟩
theorem rule_bbd6fd231906_14 (e : Evidence) :
    favorable (review check_bbd6fd231906_14 e) ↔ supported check_bbd6fd231906_14 e :=
  review_iff check_bbd6fd231906_14 e
example : tests check_bbd6fd231906_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第十八条（节选）　取得相应资格证书的社会公用计量标准器具，停止使用时或者停止使用后需重新启用的，应当报原发证计量行政部门备案。
条件履责分支核对
-/
def check_e8ba5ef856ed_18 : Rule := ⟨"取得相应资格证书的社会公用计量标准器具，停止使用时或者停止使用后需重新启用的", .caseFact, "", .duty, "报原发证计量行政部门备案"⟩
theorem rule_e8ba5ef856ed_18 (e : Evidence) :
    favorable (review check_e8ba5ef856ed_18 e) ↔ supported check_e8ba5ef856ed_18 e :=
  review_iff check_e8ba5ef856ed_18 e
example : tests check_e8ba5ef856ed_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第二十四条（节选）　监察、审计等部门已经作出的调查、检查、审计结论能够满足财政部门履行职责需要的，应当加以利用，避免重复检查。
条件履责分支核对
-/
def check_76ddd516d4d6_24 : Rule := ⟨"监察、审计等部门已经作出的调查、检查、审计结论能够满足财政部门履行职责需要的", .caseFact, "", .duty, "加以利用，避免重复检查"⟩
theorem rule_76ddd516d4d6_24 (e : Evidence) :
    favorable (review check_76ddd516d4d6_24 e) ↔ supported check_76ddd516d4d6_24 e :=
  review_iff check_76ddd516d4d6_24 e
example : tests check_76ddd516d4d6_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第十一条（节选）　经营期限届满，需要延续客运班线经营许可的，应当重新提出申请。
条件履责分支核对
-/
def check_36842c2a0965_11 : Rule := ⟨"经营期限届满，需要延续客运班线经营许可的", .caseFact, "", .duty, "重新提出申请"⟩
theorem rule_36842c2a0965_11 (e : Evidence) :
    favorable (review check_36842c2a0965_11 e) ↔ supported check_36842c2a0965_11 e :=
  review_iff check_36842c2a0965_11 e
example : tests check_36842c2a0965_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第七条（节选）　城乡规划主管部门在组织审查修建性详细规划时，对未按照规划要求设置提供邮政普遍服务的邮政设施的，应当要求建设单位改正。
条件履责分支核对
-/
def check_38ca8aab94c8_7 : Rule := ⟨"城乡规划主管部门在组织审查修建性详细规划时，对未按照规划要求设置提供邮政普遍服务的邮政设施的", .caseFact, "", .duty, "要求建设单位改正"⟩
theorem rule_38ca8aab94c8_7 (e : Evidence) :
    favorable (review check_38ca8aab94c8_7 e) ↔ supported check_38ca8aab94c8_7 e :=
  review_iff check_38ca8aab94c8_7 e
example : tests check_38ca8aab94c8_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第二十九条（节选）　快递企业接受网络购物、电视购物和邮购等经营者委托提供快递服务，或者从事代收货款业务的，应当与委托方签订服务合作协议，明确双方的权利和义务。
条件履责分支核对
-/
def check_38ca8aab94c8_29 : Rule := ⟨"快递企业接受网络购物、电视购物和邮购等经营者委托提供快递服务，或者从事代收货款业务的", .caseFact, "", .duty, "与委托方签订服务合作协议，明确双方的权利和义务"⟩
theorem rule_38ca8aab94c8_29 (e : Evidence) :
    favorable (review check_38ca8aab94c8_29 e) ↔ supported check_38ca8aab94c8_29 e :=
  review_iff check_38ca8aab94c8_29 e
example : tests check_38ca8aab94c8_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第二十八条（节选）　因铁路建设需要，新建、改建、还建的道路、桥梁、涵洞、人行天桥、渡槽等上跨构筑物及其附属安全设施，经依法验收合格后，应当根据国家有关规定或者签订的协议依法移交有关单位管理维护。
事后履责分支核对
-/
def check_312269b9ddcc_28 : Rule := ⟨"因铁路建设需要，新建、改建、还建的道路、桥梁、涵洞、人行天桥、渡槽等上跨构筑物及其附属安全设施，经依法验收合格后", .after, "", .duty, "根据国家有关规定或者签订的协议依法移交有关单位管理维护"⟩
theorem rule_312269b9ddcc_28 (e : Evidence) :
    favorable (review check_312269b9ddcc_28 e) ↔ supported check_312269b9ddcc_28 e :=
  review_iff check_312269b9ddcc_28 e
example : tests check_312269b9ddcc_28 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第三十一条（节选）　特别重大地震灾害发生后，省人民政府应当配合国务院有关部门，及时编制地震灾后恢复重建规划。
事后履责分支核对
-/
def check_ef08af2fbc0a_31 : Rule := ⟨"特别重大地震灾害发生后", .after, "省人民政府", .duty, "配合国务院有关部门，及时编制地震灾后恢复重建规划"⟩
theorem rule_ef08af2fbc0a_31 (e : Evidence) :
    favorable (review check_ef08af2fbc0a_31 e) ↔ supported check_ef08af2fbc0a_31 e :=
  review_iff check_ef08af2fbc0a_31 e
example : tests check_ef08af2fbc0a_31 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第十九条（节选）　在县级以上人民代表大会每届第一次会议召开时，各代表团应当成立由三至七名人大代表组成的代表团预算审查小组，在人民代表大会财政经济委员会或者预算委员会指导下，协助代表团做好本届预算审查工作。
当时履责分支核对
-/
def check_b59635758246_19 : Rule := ⟨"在县级以上人民代表大会每届第一次会议召开时", .atEvent, "各代表团", .duty, "成立由三至七名人大代表组成的代表团预算审查小组，在人民代表大会财政经济委员会或者预算委员会指导下，协助代表团做好本届预算审查工作"⟩
theorem rule_b59635758246_19 (e : Evidence) :
    favorable (review check_b59635758246_19 e) ↔ supported check_b59635758246_19 e :=
  review_iff check_b59635758246_19 e
example : tests check_b59635758246_19 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第三十条（节选）　食用农产品集中交易市场开办者发现食用农产品不符合食品安全标准等违法行为的，应当要求销售者立即停止销售，依照集中交易市场管理规定或者与销售者签订的协议进行处理，并向所在地县级人民政府食品安全监督管理等部门报告。
条件履责分支核对
-/
def check_fc44524b33ec_30 : Rule := ⟨"食用农产品集中交易市场开办者发现食用农产品不符合食品安全标准等违法行为的", .caseFact, "", .duty, "要求销售者立即停止销售，依照集中交易市场管理规定或者与销售者签订的协议进行处理，并向所在地县级人民政府食品安全监督管理等部门报告"⟩
theorem rule_fc44524b33ec_30 (e : Evidence) :
    favorable (review check_fc44524b33ec_30 e) ↔ supported check_fc44524b33ec_30 e :=
  review_iff check_fc44524b33ec_30 e
example : tests check_fc44524b33ec_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第十八条（节选）　饮用水水源保护区的水质达不到要求的，应当在准保护区或者汇水区域采取水污染物容量总量控制措施，并限期达标。
条件履责分支核对
-/
def check_18b619e11c8a_18 : Rule := ⟨"饮用水水源保护区的水质达不到要求的", .caseFact, "", .duty, "在准保护区或者汇水区域采取水污染物容量总量控制措施，并限期达标"⟩
theorem rule_18b619e11c8a_18 (e : Evidence) :
    favorable (review check_18b619e11c8a_18 e) ↔ supported check_18b619e11c8a_18 e :=
  review_iff check_18b619e11c8a_18 e
example : tests check_18b619e11c8a_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第二十条（节选）　限制车辆驶入风景名胜区，确需进入的，应当经管委会批准，按指定路线行驶，在规定的地点停放。
条件履责分支核对
-/
def check_f60178427837_20 : Rule := ⟨"限制车辆驶入风景名胜区，确需进入的", .caseFact, "", .duty, "经管委会批准，按指定路线行驶，在规定的地点停放"⟩
theorem rule_f60178427837_20 (e : Evidence) :
    favorable (review check_f60178427837_20 e) ↔ supported check_f60178427837_20 e :=
  review_iff check_f60178427837_20 e
example : tests check_f60178427837_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
