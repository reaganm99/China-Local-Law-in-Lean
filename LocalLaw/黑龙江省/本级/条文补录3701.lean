import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第二十四条（节选）　专利管理部门在处理专利侵权纠纷时，根据请求人申请，并提供相应担保后，可以封存或者暂扣与案件有关的物品。
事后授权分支核对
-/
def check_5798946539f6_24 : Rule := ⟨"专利管理部门在处理专利侵权纠纷时，根据请求人申请，并提供相应担保后", .after, "", .permission, "封存或者暂扣与案件有关的物品"⟩
theorem rule_5798946539f6_24 (e : Evidence) :
    favorable (review check_5798946539f6_24 e) ↔ supported check_5798946539f6_24 e :=
  review_iff check_5798946539f6_24 e
example : tests check_5798946539f6_24 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第六十七条（节选）　拟提请常务委员会会议审议表决的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_56ec4f7d4708_67 : Rule := ⟨"拟提请常务委员会会议审议表决的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_56ec4f7d4708_67 (e : Evidence) :
    favorable (review check_56ec4f7d4708_67 e) ↔ supported check_56ec4f7d4708_67 e :=
  review_iff check_56ec4f7d4708_67 e
example : tests check_56ec4f7d4708_67 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第八十三条（节选）　常务委员会只审查其合法性，认为同宪法、法律、行政法规和本省的地方性法规不抵触的，应当在四个月内予以批准。
条件履责分支核对
-/
def check_56ec4f7d4708_83 : Rule := ⟨"常务委员会只审查其合法性，认为同宪法、法律、行政法规和本省的地方性法规不抵触的", .caseFact, "", .duty, "在四个月内予以批准"⟩
theorem rule_56ec4f7d4708_83 (e : Evidence) :
    favorable (review check_56ec4f7d4708_83 e) ↔ supported check_56ec4f7d4708_83 e :=
  review_iff check_56ec4f7d4708_83 e
example : tests check_56ec4f7d4708_83 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第二十五条（节选）　向省人民代表大会提出的法规案，在省人民代表大会闭会期间，可以先向常务委员会提出；
期间授权分支核对
-/
def check_7e6495edd671_25 : Rule := ⟨"向省人民代表大会提出的法规案，在省人民代表大会闭会期间", .during, "", .permission, "先向常务委员会提出"⟩
theorem rule_7e6495edd671_25 (e : Evidence) :
    favorable (review check_7e6495edd671_25 e) ↔ supported check_7e6495edd671_25 e :=
  review_iff check_7e6495edd671_25 e
example : tests check_7e6495edd671_25 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第六十七条（节选）　市、县级人民政府实施老旧小区改造时，应当完善配套基础设施和公共服务设施，改善小区居住环境，建立健全物业管理长效机制。
当时履责分支核对
-/
def check_e2ed5c52b1e0_67 : Rule := ⟨"市、县级人民政府实施老旧小区改造时", .atEvent, "", .duty, "完善配套基础设施和公共服务设施，改善小区居住环境，建立健全物业管理长效机制"⟩
theorem rule_e2ed5c52b1e0_67 (e : Evidence) :
    favorable (review check_e2ed5c52b1e0_67 e) ↔ supported check_e2ed5c52b1e0_67 e :=
  review_iff check_e2ed5c52b1e0_67 e
example : tests check_e2ed5c52b1e0_67 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第二十条（节选）　审计项目确定后，单位应当选派内部审计人员组成审计组，实施审计。
事后履责分支核对
-/
def check_b8a8b0246b34_20 : Rule := ⟨"审计项目确定后", .after, "单位", .duty, "选派内部审计人员组成审计组，实施审计"⟩
theorem rule_b8a8b0246b34_20 (e : Evidence) :
    favorable (review check_b8a8b0246b34_20 e) ↔ supported check_b8a8b0246b34_20 e :=
  review_iff check_b8a8b0246b34_20 e
example : tests check_b8a8b0246b34_20 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第三十条（节选）　暂无计量设施，不能实行计量收费的，可以按照实际受益面积收费。
条件授权分支核对
-/
def check_342de8a767b8_30 : Rule := ⟨"暂无计量设施，不能实行计量收费的", .caseFact, "", .permission, "按照实际受益面积收费"⟩
theorem rule_342de8a767b8_30 (e : Evidence) :
    favorable (review check_342de8a767b8_30 e) ↔ supported check_342de8a767b8_30 e :=
  review_iff check_342de8a767b8_30 e
example : tests check_342de8a767b8_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第三十四条（节选）　用水户未按合同约定缴纳水费，或者隐瞒受益面积、用水量的，应当承担违约责任。
条件履责分支核对
-/
def check_342de8a767b8_34 : Rule := ⟨"用水户未按合同约定缴纳水费，或者隐瞒受益面积、用水量的", .caseFact, "", .duty, "承担违约责任"⟩
theorem rule_342de8a767b8_34 (e : Evidence) :
    favorable (review check_342de8a767b8_34 e) ↔ supported check_342de8a767b8_34 e :=
  review_iff check_342de8a767b8_34 e
example : tests check_342de8a767b8_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第三十一条（节选）　被申请人因违反人身安全保护令，被人民法院列入失信被执行人名单的，有关部门或者机构应当依法将其失信信息纳入公共信用信息平台，实施失信惩戒。
条件履责分支核对
-/
def check_b1f945b5241f_31 : Rule := ⟨"被申请人因违反人身安全保护令，被人民法院列入失信被执行人名单的", .caseFact, "有关部门或者机构", .duty, "依法将其失信信息纳入公共信用信息平台，实施失信惩戒"⟩
theorem rule_b1f945b5241f_31 (e : Evidence) :
    favorable (review check_b1f945b5241f_31 e) ↔ supported check_b1f945b5241f_31 e :=
  review_iff check_b1f945b5241f_31 e
example : tests check_b1f945b5241f_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第二十一条（节选）　为认定窃电行为，需要对用电计量装置进行鉴定的，应当委托法定计量检定机构出具鉴定结论。
条件履责分支核对
-/
def check_ad98c66443ab_21 : Rule := ⟨"为认定窃电行为，需要对用电计量装置进行鉴定的", .caseFact, "", .duty, "委托法定计量检定机构出具鉴定结论"⟩
theorem rule_ad98c66443ab_21 (e : Evidence) :
    favorable (review check_ad98c66443ab_21 e) ↔ supported check_ad98c66443ab_21 e :=
  review_iff check_ad98c66443ab_21 e
example : tests check_ad98c66443ab_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第三十八条（节选）　备案审查工作机构发现规范性文件存在规定事项不明确，可能造成理解歧义、执行不当等影响规范性文件适用的情形，或者存在文字错误、表述不规范等问题的，可以提醒制定机关在实施和修改规范性文件时予以注意。
条件授权分支核对
-/
def check_f488c3c61add_38 : Rule := ⟨"备案审查工作机构发现规范性文件存在规定事项不明确，可能造成理解歧义、执行不当等影响规范性文件适用的情形，或者存在文字错误、表述不规范等问题的", .caseFact, "", .permission, "提醒制定机关在实施和修改规范性文件时予以注意"⟩
theorem rule_f488c3c61add_38 (e : Evidence) :
    favorable (review check_f488c3c61add_38 e) ↔ supported check_f488c3c61add_38 e :=
  review_iff check_f488c3c61add_38 e
example : tests check_f488c3c61add_38 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第二十二条（节选）　人民政府、监察委员会、人民法院、人民检察院在执行人大常委会重大事项的决定决议过程中，认为需要变更决定决议中的有关事项的，应当提请人大常委会审议决定。
条件履责分支核对
-/
def check_bfd7338bf585_22 : Rule := ⟨"人民政府、监察委员会、人民法院、人民检察院在执行人大常委会重大事项的决定决议过程中，认为需要变更决定决议中的有关事项的", .caseFact, "", .duty, "提请人大常委会审议决定"⟩
theorem rule_bfd7338bf585_22 (e : Evidence) :
    favorable (review check_bfd7338bf585_22 e) ↔ supported check_bfd7338bf585_22 e :=
  review_iff check_bfd7338bf585_22 e
example : tests check_bfd7338bf585_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文节选
第十条（节选）　消费者认为格式条款损害其合法权益的，可以向消费者协会投诉，向工商行政管理部门申诉，向仲裁机构申请仲裁或者向人民法院提起诉讼。
条件授权分支核对
-/
def check_89e90b813dbc_10 : Rule := ⟨"消费者认为格式条款损害其合法权益的", .caseFact, "", .permission, "向消费者协会投诉，向工商行政管理部门申诉，向仲裁机构申请仲裁或者向人民法院提起诉讼"⟩
theorem rule_89e90b813dbc_10 (e : Evidence) :
    favorable (review check_89e90b813dbc_10 e) ↔ supported check_89e90b813dbc_10 e :=
  review_iff check_89e90b813dbc_10 e
example : tests check_89e90b813dbc_10 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文节选
第十六条（节选）　经营者对工商行政管理部门要求修改的格式条款在规定期限内拒不修改的，工商行政管理部门可以将该格式条款违反法律、法规和本条例的有关情况，通过报纸、电台、电视台等新闻媒体向社会公告。
条件授权分支核对
-/
def check_89e90b813dbc_16 : Rule := ⟨"经营者对工商行政管理部门要求修改的格式条款在规定期限内拒不修改的", .caseFact, "工商行政管理部门", .permission, "将该格式条款违反法律、法规和本条例的有关情况，通过报纸、电台、电视台等新闻媒体向社会公告"⟩
theorem rule_89e90b813dbc_16 (e : Evidence) :
    favorable (review check_89e90b813dbc_16 e) ↔ supported check_89e90b813dbc_16 e :=
  review_iff check_89e90b813dbc_16 e
example : tests check_89e90b813dbc_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第二十条（节选）　没有条件复垦或者复垦不符合要求的，应当缴纳土地复垦费，专项用于土地复垦。
条件履责分支核对
-/
def check_c35184502caf_20 : Rule := ⟨"没有条件复垦或者复垦不符合要求的", .caseFact, "", .duty, "缴纳土地复垦费，专项用于土地复垦"⟩
theorem rule_c35184502caf_20 (e : Evidence) :
    favorable (review check_c35184502caf_20 e) ↔ supported check_c35184502caf_20 e :=
  review_iff check_c35184502caf_20 e
example : tests check_c35184502caf_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第二十八条（节选）　农村集体经济组织使用乡（镇）国土空间规划确定的建设用地兴办企业或者与其他单位、个人以土地使用权入股、联营等形式共同举办企业的，以及乡村公共设施、公益事业建设需要使用土地的，应当按照国家和省有关规定报批。
条件履责分支核对
-/
def check_c35184502caf_28 : Rule := ⟨"农村集体经济组织使用乡（镇）国土空间规划确定的建设用地兴办企业或者与其他单位、个人以土地使用权入股、联营等形式共同举办企业的，以及乡村公共设施、公益事业建设需要使用土地的", .caseFact, "", .duty, "按照国家和省有关规定报批"⟩
theorem rule_c35184502caf_28 (e : Evidence) :
    favorable (review check_c35184502caf_28 e) ↔ supported check_c35184502caf_28 e :=
  review_iff check_c35184502caf_28 e
example : tests check_c35184502caf_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第三十条（节选）　建设占用土地，涉及农用地转为建设用地的，应当办理农用地转用审批手续。
条件履责分支核对
-/
def check_c35184502caf_30 : Rule := ⟨"建设占用土地，涉及农用地转为建设用地的", .caseFact, "", .duty, "办理农用地转用审批手续"⟩
theorem rule_c35184502caf_30 (e : Evidence) :
    favorable (review check_c35184502caf_30 e) ↔ supported check_c35184502caf_30 e :=
  review_iff check_c35184502caf_30 e
example : tests check_c35184502caf_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第十条（节选）　省人民政府组织编制的省域城镇体系规划，城市、县人民政府组织编制的总体规划，在报上一级人民政府审批前，应当先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理。
事前履责分支核对
-/
def check_2f5df1a2147b_10 : Rule := ⟨"省人民政府组织编制的省域城镇体系规划，城市、县人民政府组织编制的总体规划，在报上一级人民政府审批前", .before, "", .duty, "先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理"⟩
theorem rule_2f5df1a2147b_10 (e : Evidence) :
    favorable (review check_2f5df1a2147b_10 e) ↔ supported check_2f5df1a2147b_10 e :=
  review_iff check_2f5df1a2147b_10 e
example : tests check_2f5df1a2147b_10 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第五十三条（节选）　供热单位的工作人员在上门服务时，应当佩带统一标志，文明服务。
当时履责分支核对
-/
def check_4e963ceef32e_53 : Rule := ⟨"供热单位的工作人员在上门服务时", .atEvent, "", .duty, "佩带统一标志，文明服务"⟩
theorem rule_4e963ceef32e_53 (e : Evidence) :
    favorable (review check_4e963ceef32e_53 e) ↔ supported check_4e963ceef32e_53 e :=
  review_iff check_4e963ceef32e_53 e
example : tests check_4e963ceef32e_53 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第九条（节选）　建设项目在投入生产或者使用前，建设单位应当按照国家规定，对配套建设的污染防治设施进行验收。
事前履责分支核对
-/
def check_97badc8bd6e7_9 : Rule := ⟨"建设项目在投入生产或者使用前", .before, "建设单位", .duty, "按照国家规定，对配套建设的污染防治设施进行验收"⟩
theorem rule_97badc8bd6e7_9 (e : Evidence) :
    favorable (review check_97badc8bd6e7_9 e) ↔ supported check_97badc8bd6e7_9 e :=
  review_iff check_97badc8bd6e7_9 e
example : tests check_97badc8bd6e7_9 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第四十九条（节选）　常务委员会会议审议议案和有关报告时，本级人民政府或者有关部门、监察委员会、人民法院或者人民检察院应当派有关负责人员到会，听取意见，回答询问。
当时履责分支核对
-/
def check_4c1bc09cc0a7_49 : Rule := ⟨"常务委员会会议审议议案和有关报告时", .atEvent, "本级人民政府或者有关部门、监察委员会、人民法院或者人民检察院", .duty, "派有关负责人员到会，听取意见，回答询问"⟩
theorem rule_4c1bc09cc0a7_49 (e : Evidence) :
    favorable (review check_4c1bc09cc0a7_49 e) ↔ supported check_4c1bc09cc0a7_49 e :=
  review_iff check_4c1bc09cc0a7_49 e
example : tests check_4c1bc09cc0a7_49 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第三十三条（节选）　人民法院审理离婚案件，对女方离婚后无居所，租房居住经济上确有困难的，应当裁决有条件的男方给予女方一次性经济帮助。
条件履责分支核对
-/
def check_2e9ac0e0265f_33 : Rule := ⟨"人民法院审理离婚案件，对女方离婚后无居所，租房居住经济上确有困难的", .caseFact, "", .duty, "裁决有条件的男方给予女方一次性经济帮助"⟩
theorem rule_2e9ac0e0265f_33 (e : Evidence) :
    favorable (review check_2e9ac0e0265f_33 e) ↔ supported check_2e9ac0e0265f_33 e :=
  review_iff check_2e9ac0e0265f_33 e
example : tests check_2e9ac0e0265f_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第二十二条（节选）　获准出境定居的归侨、侨眷职工符合离休、退休、退职条件的，其离休金、退休金、退职金照发，不符合离休、退休、退职条件的，可以按照国家规定发给一次性离职费，并允许兑换成外币汇出或者携带出境。
条件授权分支核对
-/
def check_4a7fc570db0b_22 : Rule := ⟨"获准出境定居的归侨、侨眷职工符合离休、退休、退职条件的，其离休金、退休金、退职金照发，不符合离休、退休、退职条件的", .caseFact, "", .permission, "按照国家规定发给一次性离职费，并允许兑换成外币汇出或者携带出境"⟩
theorem rule_4a7fc570db0b_22 (e : Evidence) :
    favorable (review check_4a7fc570db0b_22 e) ↔ supported check_4a7fc570db0b_22 e :=
  review_iff check_4a7fc570db0b_22 e
example : tests check_4a7fc570db0b_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第十四条（节选）　对影响河道、湖泊和水库防洪安全的建筑物，经县级以上人民政府水行政主管部门认定后，必须限期改建或者拆除。
事后履责分支核对
-/
def check_d2e42380659c_14 : Rule := ⟨"对影响河道、湖泊和水库防洪安全的建筑物，经县级以上人民政府水行政主管部门认定后", .after, "", .duty, "限期改建或者拆除"⟩
theorem rule_d2e42380659c_14 (e : Evidence) :
    favorable (review check_d2e42380659c_14 e) ↔ supported check_d2e42380659c_14 e :=
  review_iff check_d2e42380659c_14 e
example : tests check_d2e42380659c_14 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第四十六条（节选）　建设单位未依法提供工程款支付担保或者政府投资项目拖欠工程款，导致拖欠农民工工资的，县级以上人民政府应当限制其新建项目，并记入信用记录，纳入国家信用信息系统进行公示。
条件履责分支核对
-/
def check_ad3088d52116_46 : Rule := ⟨"建设单位未依法提供工程款支付担保或者政府投资项目拖欠工程款，导致拖欠农民工工资的", .caseFact, "县级以上人民政府", .duty, "限制其新建项目，并记入信用记录，纳入国家信用信息系统进行公示"⟩
theorem rule_ad3088d52116_46 (e : Evidence) :
    favorable (review check_ad3088d52116_46 e) ↔ supported check_ad3088d52116_46 e :=
  review_iff check_ad3088d52116_46 e
example : tests check_ad3088d52116_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第三十六条（节选）　工程质量监督机构在受理投诉之后，应当对投诉事项进行调查，在十五个工作日内作出处理决定，并书面送达当事人。
事后履责分支核对
-/
def check_751d72f078e2_36 : Rule := ⟨"工程质量监督机构在受理投诉之后", .after, "", .duty, "对投诉事项进行调查，在十五个工作日内作出处理决定，并书面送达当事人"⟩
theorem rule_751d72f078e2_36 (e : Evidence) :
    favorable (review check_751d72f078e2_36 e) ↔ supported check_751d72f078e2_36 e :=
  review_iff check_751d72f078e2_36 e
example : tests check_751d72f078e2_36 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第九条（节选）　在志愿服务周期间，应当开展志愿服务公益宣传活动，营造志愿服务的良好社会氛围。
期间履责分支核对
-/
def check_73d48fc7b4ed_9 : Rule := ⟨"在志愿服务周期间", .during, "", .duty, "开展志愿服务公益宣传活动，营造志愿服务的良好社会氛围"⟩
theorem rule_73d48fc7b4ed_9 (e : Evidence) :
    favorable (review check_73d48fc7b4ed_9 e) ↔ supported check_73d48fc7b4ed_9 e :=
  review_iff check_73d48fc7b4ed_9 e
example : tests check_73d48fc7b4ed_9 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第十七条（节选）　没有订立仲裁条款，或者事后未能达成仲裁协议的，可以直接向人民法院起诉。
条件授权分支核对
-/
def check_67b1e7f64844_17 : Rule := ⟨"没有订立仲裁条款，或者事后未能达成仲裁协议的", .caseFact, "", .permission, "直接向人民法院起诉"⟩
theorem rule_67b1e7f64844_17 (e : Evidence) :
    favorable (review check_67b1e7f64844_17 e) ↔ supported check_67b1e7f64844_17 e :=
  review_iff check_67b1e7f64844_17 e
example : tests check_67b1e7f64844_17 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第三十三条（节选）　任何单位和个人违反本条例情节严重的，有关行政部门应当将其信息记入信用记录。
条件履责分支核对
-/
def check_c6a58f4084db_33 : Rule := ⟨"任何单位和个人违反本条例情节严重的", .caseFact, "有关行政部门", .duty, "将其信息记入信用记录"⟩
theorem rule_c6a58f4084db_33 (e : Evidence) :
    favorable (review check_c6a58f4084db_33 e) ↔ supported check_c6a58f4084db_33 e :=
  review_iff check_c6a58f4084db_33 e
example : tests check_c6a58f4084db_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第十九条（节选）　文明单位在建设工作中满三年，并符合条件的，可以申报同级文明单位标兵。
条件授权分支核对
-/
def check_199f3cada03f_19 : Rule := ⟨"文明单位在建设工作中满三年，并符合条件的", .caseFact, "", .permission, "申报同级文明单位标兵"⟩
theorem rule_199f3cada03f_19 (e : Evidence) :
    favorable (review check_199f3cada03f_19 e) ↔ supported check_199f3cada03f_19 e :=
  review_iff check_199f3cada03f_19 e
example : tests check_199f3cada03f_19 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第三十二条（节选）　文明单位被撤销荣誉称号的，经过三年以上的建设，符合条件的，可以重新申报原档次的文明单位荣誉称号。
条件授权分支核对
-/
def check_199f3cada03f_32 : Rule := ⟨"文明单位被撤销荣誉称号的，经过三年以上的建设，符合条件的", .caseFact, "", .permission, "重新申报原档次的文明单位荣誉称号"⟩
theorem rule_199f3cada03f_32 (e : Evidence) :
    favorable (review check_199f3cada03f_32 e) ↔ supported check_199f3cada03f_32 e :=
  review_iff check_199f3cada03f_32 e
example : tests check_199f3cada03f_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省森林植物园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce
原文节选
第三条（节选）　任何单位和个人从事与植物园有关活动的，应当遵守本条例。
条件履责分支核对
-/
def check_8ee4c4ac4371_3 : Rule := ⟨"任何单位和个人从事与植物园有关活动的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_8ee4c4ac4371_3 (e : Evidence) :
    favorable (review check_8ee4c4ac4371_3 e) ↔ supported check_8ee4c4ac4371_3 e :=
  review_iff check_8ee4c4ac4371_3 e
example : tests check_8ee4c4ac4371_3 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第二十六条（节选）　残疾人职工较多的用人单位，在进行集体协商时，应当有残疾人职工代表参加。
当时履责分支核对
-/
def check_0c10d98d54c1_26 : Rule := ⟨"残疾人职工较多的用人单位，在进行集体协商时", .atEvent, "", .duty, "有残疾人职工代表参加"⟩
theorem rule_0c10d98d54c1_26 (e : Evidence) :
    favorable (review check_0c10d98d54c1_26 e) ↔ supported check_0c10d98d54c1_26 e :=
  review_iff check_0c10d98d54c1_26 e
example : tests check_0c10d98d54c1_26 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第十四条（节选）　妇女妊娠3个月内，在城市的，应当到当地妇幼保健机构；
条件履责分支核对
-/
def check_2faecfb8e650_14 : Rule := ⟨"妇女妊娠3个月内，在城市的", .caseFact, "", .duty, "到当地妇幼保健机构"⟩
theorem rule_2faecfb8e650_14 (e : Evidence) :
    favorable (review check_2faecfb8e650_14 e) ↔ supported check_2faecfb8e650_14 e :=
  review_iff check_2faecfb8e650_14 e
example : tests check_2faecfb8e650_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第二十九条（节选）　民办高等学校的教职工，与学校发生人事争议时，当事人可以到学校所在地的人事争议仲裁委员会申请仲裁。
当时授权分支核对
-/
def check_22f965fc617c_29 : Rule := ⟨"民办高等学校的教职工，与学校发生人事争议时", .atEvent, "当事人", .permission, "到学校所在地的人事争议仲裁委员会申请仲裁"⟩
theorem rule_22f965fc617c_29 (e : Evidence) :
    favorable (review check_22f965fc617c_29 e) ↔ supported check_22f965fc617c_29 e :=
  review_iff check_22f965fc617c_29 e
example : tests check_22f965fc617c_29 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第十二条（节选）　各级人民政府及其有关部门依照法定权限，在制定、实施政府资金安排、各类规划和产业政策、土地供应和征收、分配能耗指标、污染物排放标准、分配主要污染物排污指标、公共数据开放、资质许可、标准制定、项目申报、职称评定、评优评先、人力资源等方面的政策措施时，应当平等对待民营经济组织。
当时履责分支核对
-/
def check_ed5cd00fb3b2_12 : Rule := ⟨"各级人民政府及其有关部门依照法定权限，在制定、实施政府资金安排、各类规划和产业政策、土地供应和征收、分配能耗指标、污染物排放标准、分配主要污染物排污指标、公共数据开放、资质许可、标准制定、项目申报、职称评定、评优评先、人力资源等方面的政策措施时", .atEvent, "", .duty, "平等对待民营经济组织"⟩
theorem rule_ed5cd00fb3b2_12 (e : Evidence) :
    favorable (review check_ed5cd00fb3b2_12 e) ↔ supported check_ed5cd00fb3b2_12 e :=
  review_iff check_ed5cd00fb3b2_12 e
example : tests check_ed5cd00fb3b2_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文节选
第二条（节选）　在本省行政区域内从事涉及气候资源探测和保护活动的，应当遵守本条例。
条件履责分支核对
-/
def check_3fdf289c8f88_2 : Rule := ⟨"在本省行政区域内从事涉及气候资源探测和保护活动的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_3fdf289c8f88_2 (e : Evidence) :
    favorable (review check_3fdf289c8f88_2 e) ↔ supported check_3fdf289c8f88_2 e :=
  review_iff check_3fdf289c8f88_2 e
example : tests check_3fdf289c8f88_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第十五条（节选）　船舶、浮动设施、民用航空器在水上发生险情时，船舶、浮动设施、民用航空器上的人员应当迅速将遇险的时间、地点、状况以及原因、救助要求等信息，向遇险地水上搜救指挥中心报告。
当时履责分支核对
-/
def check_918676760e8d_15 : Rule := ⟨"船舶、浮动设施、民用航空器在水上发生险情时", .atEvent, "船舶、浮动设施、民用航空器上的人员", .duty, "迅速将遇险的时间、地点、状况以及原因、救助要求等信息，向遇险地水上搜救指挥中心报告"⟩
theorem rule_918676760e8d_15 (e : Evidence) :
    favorable (review check_918676760e8d_15 e) ↔ supported check_918676760e8d_15 e :=
  review_iff check_918676760e8d_15 e
example : tests check_918676760e8d_15 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第二十六条（节选）　参加水上搜寻救助行动的单位和人员，需要退出的，应当经水上搜救指挥中心同意。
条件履责分支核对
-/
def check_918676760e8d_26 : Rule := ⟨"参加水上搜寻救助行动的单位和人员，需要退出的", .caseFact, "", .duty, "经水上搜救指挥中心同意"⟩
theorem rule_918676760e8d_26 (e : Evidence) :
    favorable (review check_918676760e8d_26 e) ↔ supported check_918676760e8d_26 e :=
  review_iff check_918676760e8d_26 e
example : tests check_918676760e8d_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第二十二条（节选）　水库保护范围内的坡耕地，有水土流失危害的，必须采取等高种植、营造水土保持林等水土保持措施。
条件履责分支核对
-/
def check_8db6c6f9919e_22 : Rule := ⟨"水库保护范围内的坡耕地，有水土流失危害的", .caseFact, "", .duty, "采取等高种植、营造水土保持林等水土保持措施"⟩
theorem rule_8db6c6f9919e_22 (e : Evidence) :
    favorable (review check_8db6c6f9919e_22 e) ↔ supported check_8db6c6f9919e_22 e :=
  review_iff check_8db6c6f9919e_22 e
example : tests check_8db6c6f9919e_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第十八条（节选）　旅游景区服务区、高速公路服务区、机场等相对独立区域未接入城镇污水管网的，应当建设污水处理设施，或者将产生的污水转运至污水集中处理设施。
条件履责分支核对
-/
def check_2c25f6946a96_18 : Rule := ⟨"旅游景区服务区、高速公路服务区、机场等相对独立区域未接入城镇污水管网的", .caseFact, "", .duty, "建设污水处理设施，或者将产生的污水转运至污水集中处理设施"⟩
theorem rule_2c25f6946a96_18 (e : Evidence) :
    favorable (review check_2c25f6946a96_18 e) ↔ supported check_2c25f6946a96_18 e :=
  review_iff check_2c25f6946a96_18 e
example : tests check_2c25f6946a96_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第三十一条（节选）　经营者采用网络、电视、电话、邮购等方式提供商品或者服务的，应当保证商品或者服务的质量、性能等与宣传相一致，并按照承诺的时限提供商品或者服务。
条件履责分支核对
-/
def check_5f56872ff003_31 : Rule := ⟨"经营者采用网络、电视、电话、邮购等方式提供商品或者服务的", .caseFact, "", .duty, "保证商品或者服务的质量、性能等与宣传相一致，并按照承诺的时限提供商品或者服务"⟩
theorem rule_5f56872ff003_31 (e : Evidence) :
    favorable (review check_5f56872ff003_31 e) ↔ supported check_5f56872ff003_31 e :=
  review_iff check_5f56872ff003_31 e
example : tests check_5f56872ff003_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第四十二条（节选）　经营者以消费者购买商品或者接受服务为条件，向消费者提供奖励或赠予的，应当符合法律、法规和标准要求，并对奖品、赠品或者奖励、赠与的服务承担修理、更换以及造成损害的赔偿等责任。
条件履责分支核对
-/
def check_5f56872ff003_42 : Rule := ⟨"经营者以消费者购买商品或者接受服务为条件，向消费者提供奖励或赠予的", .caseFact, "", .duty, "符合法律、法规和标准要求，并对奖品、赠品或者奖励、赠与的服务承担修理、更换以及造成损害的赔偿等责任"⟩
theorem rule_5f56872ff003_42 (e : Evidence) :
    favorable (review check_5f56872ff003_42 e) ↔ supported check_5f56872ff003_42 e :=
  review_iff check_5f56872ff003_42 e
example : tests check_5f56872ff003_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第十八条（节选）　电信设施建设单位在对居民小区管线等电信设施进行改造时，应当严格按照国家强制性标准进行施工，保证工程质量安全，并采用美观化建设方案。
当时履责分支核对
-/
def check_dd381af9db56_18 : Rule := ⟨"电信设施建设单位在对居民小区管线等电信设施进行改造时", .atEvent, "", .duty, "严格按照国家强制性标准进行施工，保证工程质量安全，并采用美观化建设方案"⟩
theorem rule_dd381af9db56_18 (e : Evidence) :
    favorable (review check_dd381af9db56_18 e) ↔ supported check_dd381af9db56_18 e :=
  review_iff check_dd381af9db56_18 e
example : tests check_dd381af9db56_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第二十二条（节选）　电信设施建设单位在公共机构所属建筑物以外的民用建筑物上附挂电信线路或者设置小型天线、移动通信基站等电信设施的，应当事先通知建筑物产权人或者使用人，并按照省人民政府规定的标准向该建筑物的产权人或者其他权利人支付使用费。
条件履责分支核对
-/
def check_dd381af9db56_22 : Rule := ⟨"电信设施建设单位在公共机构所属建筑物以外的民用建筑物上附挂电信线路或者设置小型天线、移动通信基站等电信设施的", .caseFact, "", .duty, "事先通知建筑物产权人或者使用人，并按照省人民政府规定的标准向该建筑物的产权人或者其他权利人支付使用费"⟩
theorem rule_dd381af9db56_22 (e : Evidence) :
    favorable (review check_dd381af9db56_22 e) ↔ supported check_dd381af9db56_22 e :=
  review_iff check_dd381af9db56_22 e
example : tests check_dd381af9db56_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第十六条（节选）　油气勘探开发单位进行地震勘探作业的，应当在开始作业前十五日内向所在地环保部门报告，并且采取有效的防护措施，减少对环境的损害或者影响。
条件履责分支核对
-/
def check_e1b3c5ba3ab0_16 : Rule := ⟨"油气勘探开发单位进行地震勘探作业的", .caseFact, "", .duty, "在开始作业前十五日内向所在地环保部门报告，并且采取有效的防护措施，减少对环境的损害或者影响"⟩
theorem rule_e1b3c5ba3ab0_16 (e : Evidence) :
    favorable (review check_e1b3c5ba3ab0_16 e) ↔ supported check_e1b3c5ba3ab0_16 e :=
  review_iff check_e1b3c5ba3ab0_16 e
example : tests check_e1b3c5ba3ab0_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第三十三条（节选）　市场主体被列入严重失信主体名单的，应当依法对其法定代表人或者主要负责人、实际控制人、影响债务履行的直接责任人实施惩戒措施，并将相应失信行为记入自然人公共信用信息。
条件履责分支核对
-/
def check_2d20dc786b57_33 : Rule := ⟨"市场主体被列入严重失信主体名单的", .caseFact, "", .duty, "依法对其法定代表人或者主要负责人、实际控制人、影响债务履行的直接责任人实施惩戒措施，并将相应失信行为记入自然人公共信用信息"⟩
theorem rule_2d20dc786b57_33 (e : Evidence) :
    favorable (review check_2d20dc786b57_33 e) ↔ supported check_2d20dc786b57_33 e :=
  review_iff check_2d20dc786b57_33 e
example : tests check_2d20dc786b57_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第二十八条（节选）　社区戒毒人员中有女性的，社区戒毒、社区康复工作小组应当有女性工作人员参加。
条件履责分支核对
-/
def check_f2c9fc2b78f2_28 : Rule := ⟨"社区戒毒人员中有女性的", .caseFact, "社区戒毒、社区康复工作小组", .duty, "有女性工作人员参加"⟩
theorem rule_f2c9fc2b78f2_28 (e : Evidence) :
    favorable (review check_f2c9fc2b78f2_28 e) ↔ supported check_f2c9fc2b78f2_28 e :=
  review_iff check_f2c9fc2b78f2_28 e
example : tests check_f2c9fc2b78f2_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第四十五条（节选）　国家机关、事业单位、国有企业所属的文化体育设施或者场地，具备条件的，可以在固定时段对老年人免费开放。
条件授权分支核对
-/
def check_73a0691bbe17_45 : Rule := ⟨"国家机关、事业单位、国有企业所属的文化体育设施或者场地，具备条件的", .caseFact, "", .permission, "在固定时段对老年人免费开放"⟩
theorem rule_73a0691bbe17_45 (e : Evidence) :
    favorable (review check_73a0691bbe17_45 e) ↔ supported check_73a0691bbe17_45 e :=
  review_iff check_73a0691bbe17_45 e
example : tests check_73a0691bbe17_45 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第四十六条（节选）　经批准占用耕地的非农业建设项目施工时，施工单位应当减少地表扰动范围，避免损坏周边耕地的耕作层。
当时履责分支核对
-/
def check_cb770fcd9e39_46 : Rule := ⟨"经批准占用耕地的非农业建设项目施工时", .atEvent, "施工单位", .duty, "减少地表扰动范围，避免损坏周边耕地的耕作层"⟩
theorem rule_cb770fcd9e39_46 (e : Evidence) :
    favorable (review check_cb770fcd9e39_46 e) ↔ supported check_cb770fcd9e39_46 e :=
  review_iff check_cb770fcd9e39_46 e
example : tests check_cb770fcd9e39_46 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第三十一条（节选）　对于适宜调解的行政争议，行政复议机关在立案前，可以按照自愿、合法的原则先行调解。
事前授权分支核对
-/
def check_018ffe94b876_31 : Rule := ⟨"对于适宜调解的行政争议，行政复议机关在立案前", .before, "", .permission, "按照自愿、合法的原则先行调解"⟩
theorem rule_018ffe94b876_31 (e : Evidence) :
    favorable (review check_018ffe94b876_31 e) ↔ supported check_018ffe94b876_31 e :=
  review_iff check_018ffe94b876_31 e
example : tests check_018ffe94b876_31 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第四十四条（节选）　校车发生故障不能行驶时，校车驾驶人、随车照管人员应当设置警示标志，将学生、幼儿撤离到安全区域，并及时与校车服务提供者联系转运。
当时履责分支核对
-/
def check_d3f68cd1e21b_44 : Rule := ⟨"校车发生故障不能行驶时", .atEvent, "校车驾驶人、随车照管人员", .duty, "设置警示标志，将学生、幼儿撤离到安全区域，并及时与校车服务提供者联系转运"⟩
theorem rule_d3f68cd1e21b_44 (e : Evidence) :
    favorable (review check_d3f68cd1e21b_44 e) ↔ supported check_d3f68cd1e21b_44 e :=
  review_iff check_d3f68cd1e21b_44 e
example : tests check_d3f68cd1e21b_44 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第五十三条（节选）　严格限制占用人行道，因城市建设、改造等需要经有关部门批准临时占用人行道的，应当预留宽度一米以上的人行通道。
条件履责分支核对
-/
def check_d3f68cd1e21b_53 : Rule := ⟨"严格限制占用人行道，因城市建设、改造等需要经有关部门批准临时占用人行道的", .caseFact, "", .duty, "预留宽度一米以上的人行通道"⟩
theorem rule_d3f68cd1e21b_53 (e : Evidence) :
    favorable (review check_d3f68cd1e21b_53 e) ↔ supported check_d3f68cd1e21b_53 e :=
  review_iff check_d3f68cd1e21b_53 e
example : tests check_d3f68cd1e21b_53 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第七十六条（节选）　机动车行经交通事故现场，有通行条件的，应当依次缓慢通行；
条件履责分支核对
-/
def check_d3f68cd1e21b_76 : Rule := ⟨"机动车行经交通事故现场，有通行条件的", .caseFact, "", .duty, "依次缓慢通行"⟩
theorem rule_d3f68cd1e21b_76 (e : Evidence) :
    favorable (review check_d3f68cd1e21b_76 e) ↔ supported check_d3f68cd1e21b_76 e :=
  review_iff check_d3f68cd1e21b_76 e
example : tests check_d3f68cd1e21b_76 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第八十一条（节选）　机动车通过有交通信号控制的交叉路口，遇有停止信号时，因冰雪覆盖、道路损坏致使停止线不清的，应当停在路口以外。
条件履责分支核对
-/
def check_d3f68cd1e21b_81 : Rule := ⟨"机动车通过有交通信号控制的交叉路口，遇有停止信号时，因冰雪覆盖、道路损坏致使停止线不清的", .caseFact, "", .duty, "停在路口以外"⟩
theorem rule_d3f68cd1e21b_81 (e : Evidence) :
    favorable (review check_d3f68cd1e21b_81 e) ↔ supported check_d3f68cd1e21b_81 e :=
  review_iff check_d3f68cd1e21b_81 e
example : tests check_d3f68cd1e21b_81 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第十二条（节选）　城市改造道路时，道路宽度符合《城市公共交通站、场、厂设计规范》要求的，应当建设港湾式停靠站。
条件履责分支核对
-/
def check_12453068b92d_12 : Rule := ⟨"城市改造道路时，道路宽度符合《城市公共交通站、场、厂设计规范》要求的", .caseFact, "", .duty, "建设港湾式停靠站"⟩
theorem rule_12453068b92d_12 (e : Evidence) :
    favorable (review check_12453068b92d_12 e) ↔ supported check_12453068b92d_12 e :=
  review_iff check_12453068b92d_12 e
example : tests check_12453068b92d_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第三十五条（节选）　从事国际道路运输的，应当持有有效的国际道路运输许可证和相关单证，车辆须标明国际道路运输国籍识别标志。
条件履责分支核对
-/
def check_12453068b92d_35 : Rule := ⟨"从事国际道路运输的", .caseFact, "", .duty, "持有有效的国际道路运输许可证和相关单证，车辆须标明国际道路运输国籍识别标志"⟩
theorem rule_12453068b92d_35 (e : Evidence) :
    favorable (review check_12453068b92d_35 e) ↔ supported check_12453068b92d_35 e :=
  review_iff check_12453068b92d_35 e
example : tests check_12453068b92d_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第四十六条（节选）　特别重大地震灾害发生后，省人民政府应当配合国务院有关部门，编制地震灾后恢复重建规划。
事后履责分支核对
-/
def check_8120980145dc_46 : Rule := ⟨"特别重大地震灾害发生后", .after, "省人民政府", .duty, "配合国务院有关部门，编制地震灾后恢复重建规划"⟩
theorem rule_8120980145dc_46 (e : Evidence) :
    favorable (review check_8120980145dc_46 e) ↔ supported check_8120980145dc_46 e :=
  review_iff check_8120980145dc_46 e
example : tests check_8120980145dc_46 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第四十七条（节选）　职工一方未履行集体合同规定的义务，给用人单位造成损失的，应当按集体合同的约定承担责任。
条件履责分支核对
-/
def check_13379cd1c1cf_47 : Rule := ⟨"职工一方未履行集体合同规定的义务，给用人单位造成损失的", .caseFact, "", .duty, "按集体合同的约定承担责任"⟩
theorem rule_13379cd1c1cf_47 (e : Evidence) :
    favorable (review check_13379cd1c1cf_47 e) ↔ supported check_13379cd1c1cf_47 e :=
  review_iff check_13379cd1c1cf_47 e
example : tests check_13379cd1c1cf_47 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
