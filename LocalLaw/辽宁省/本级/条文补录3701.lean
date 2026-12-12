import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第六十二条（节选）　发生本条例第六十一条规定的情况时，省人民政府和片区所在市人民政府及其主管部门应当启动快速反应机制，及时核查，澄清是非；
当时履责分支核对
-/
def check_717d784f77f3_62 : Rule := ⟨"发生本条例第六十一条规定的情况时", .atEvent, "省人民政府和片区所在市人民政府及其主管部门", .duty, "启动快速反应机制，及时核查，澄清是非"⟩
theorem rule_717d784f77f3_62 (e : Evidence) :
    favorable (review check_717d784f77f3_62 e) ↔ supported check_717d784f77f3_62 e :=
  review_iff check_717d784f77f3_62 e
example : tests check_717d784f77f3_62 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第十五条（节选）　省人民政府在制定省国民经济和社会发展总体规划、专项规划、区域规划，编制省统筹推进的重大项目计划、省财政预算内投资项目年度计划，以及申报借用国际金融组织和外国政府贷款项目国家规划、中央预算内（国债）投资项目年度计划时，应当对沿海经济带重点发展的产业项目和基础设施项目予以积极支持。
当时履责分支核对
-/
def check_0021bdbda01c_15 : Rule := ⟨"省人民政府在制定省国民经济和社会发展总体规划、专项规划、区域规划，编制省统筹推进的重大项目计划、省财政预算内投资项目年度计划，以及申报借用国际金融组织和外国政府贷款项目国家规划、中央预算内（国债）投资项目年度计划时", .atEvent, "", .duty, "对沿海经济带重点发展的产业项目和基础设施项目予以积极支持"⟩
theorem rule_0021bdbda01c_15 (e : Evidence) :
    favorable (review check_0021bdbda01c_15 e) ↔ supported check_0021bdbda01c_15 e :=
  review_iff check_0021bdbda01c_15 e
example : tests check_0021bdbda01c_15 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第二十七条（节选）　常务委员会收到提请审议的地方性法规案后，主任会议先交有关的专门委员会审议的，有关的专门委员会应当对地方性法规案的立法必要性、主要内容和体例的可行性以及是否列入会议议程等进行审议，提出意见，向主任会议报告。
条件履责分支核对
-/
def check_98337048664b_27 : Rule := ⟨"常务委员会收到提请审议的地方性法规案后，主任会议先交有关的专门委员会审议的", .caseFact, "有关的专门委员会", .duty, "对地方性法规案的立法必要性、主要内容和体例的可行性以及是否列入会议议程等进行审议，提出意见，向主任会议报告"⟩
theorem rule_98337048664b_27 (e : Evidence) :
    favorable (review check_98337048664b_27 e) ↔ supported check_98337048664b_27 e :=
  review_iff check_98337048664b_27 e
example : tests check_98337048664b_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第四十三条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_98337048664b_43 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_98337048664b_43 (e : Evidence) :
    favorable (review check_98337048664b_43 e) ↔ supported check_98337048664b_43 e :=
  review_iff check_98337048664b_43 e
example : tests check_98337048664b_43 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第十七条（节选）　由常务委员会任命的国家机关工作人员，任职机构更名的，应当提请常务委员会重新任命；
条件履责分支核对
-/
def check_8b1f4985a375_17 : Rule := ⟨"由常务委员会任命的国家机关工作人员，任职机构更名的", .caseFact, "", .duty, "提请常务委员会重新任命"⟩
theorem rule_8b1f4985a375_17 (e : Evidence) :
    favorable (review check_8b1f4985a375_17 e) ↔ supported check_8b1f4985a375_17 e :=
  review_iff check_8b1f4985a375_17 e
example : tests check_8b1f4985a375_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第三十四条（节选）　任免案中对同一职务进行任命事项和免职事项表决时，应当先表决免职事项，再表决任命事项。
当时履责分支核对
-/
def check_8b1f4985a375_34 : Rule := ⟨"任免案中对同一职务进行任命事项和免职事项表决时", .atEvent, "", .duty, "先表决免职事项，再表决任命事项"⟩
theorem rule_8b1f4985a375_34 (e : Evidence) :
    favorable (review check_8b1f4985a375_34 e) ↔ supported check_8b1f4985a375_34 e :=
  review_iff check_8b1f4985a375_34 e
example : tests check_8b1f4985a375_34 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第三十六条（节选）　常务委员会分组会议对议案或者有关的报告进行审议时，应当通知有关部门派人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_fce6857bffaa_36 : Rule := ⟨"常务委员会分组会议对议案或者有关的报告进行审议时", .atEvent, "", .duty, "通知有关部门派人到会，听取意见，回答询问"⟩
theorem rule_fce6857bffaa_36 (e : Evidence) :
    favorable (review check_fce6857bffaa_36 e) ↔ supported check_fce6857bffaa_36 e :=
  review_iff check_fce6857bffaa_36 e
example : tests check_fce6857bffaa_36 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第四十七条（节选）　人事任免案中对同一职务进行任命事项和免职事项表决时，应当先表决免职事项，再表决任命事项。
当时履责分支核对
-/
def check_fce6857bffaa_47 : Rule := ⟨"人事任免案中对同一职务进行任命事项和免职事项表决时", .atEvent, "", .duty, "先表决免职事项，再表决任命事项"⟩
theorem rule_fce6857bffaa_47 (e : Evidence) :
    favorable (review check_fce6857bffaa_47 e) ↔ supported check_fce6857bffaa_47 e :=
  review_iff check_fce6857bffaa_47 e
example : tests check_fce6857bffaa_47 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第二十四条（节选）　国有独资企业、国有独资公司、国有资本控股公司发生需要进行资产评估的事项时，应当委托依法设立的符合条件的资产评估机构进行评估，并按照国家有关规定对资产评估结果办理核准或者备案。
当时履责分支核对
-/
def check_67cfe99e8bb9_24 : Rule := ⟨"国有独资企业、国有独资公司、国有资本控股公司发生需要进行资产评估的事项时", .atEvent, "", .duty, "委托依法设立的符合条件的资产评估机构进行评估，并按照国家有关规定对资产评估结果办理核准或者备案"⟩
theorem rule_67cfe99e8bb9_24 (e : Evidence) :
    favorable (review check_67cfe99e8bb9_24 e) ↔ supported check_67cfe99e8bb9_24 e :=
  review_iff check_67cfe99e8bb9_24 e
example : tests check_67cfe99e8bb9_24 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第十九条（节选）　涉及国家秘密、国家安全技防系统的安装和报警运营服务，经有关部门依法履行程序后，应当由符合国家规定的单位承担。
事后履责分支核对
-/
def check_e126017d3aba_19 : Rule := ⟨"涉及国家秘密、国家安全技防系统的安装和报警运营服务，经有关部门依法履行程序后", .after, "", .duty, "由符合国家规定的单位承担"⟩
theorem rule_e126017d3aba_19 (e : Evidence) :
    favorable (review check_e126017d3aba_19 e) ↔ supported check_e126017d3aba_19 e :=
  review_iff check_e126017d3aba_19 e
example : tests check_e126017d3aba_19 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第六十六条（节选）　对老年人提出法律援助申请的，法律援助机构应当优化程序，优先受理，帮助符合条件的老年人及时获得法律援助。
条件履责分支核对
-/
def check_a83ad8cdf931_66 : Rule := ⟨"对老年人提出法律援助申请的", .caseFact, "法律援助机构", .duty, "优化程序，优先受理，帮助符合条件的老年人及时获得法律援助"⟩
theorem rule_a83ad8cdf931_66 (e : Evidence) :
    favorable (review check_a83ad8cdf931_66 e) ↔ supported check_a83ad8cdf931_66 e :=
  review_iff check_a83ad8cdf931_66 e
example : tests check_a83ad8cdf931_66 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文节选
第二十三条（节选）　用人单位违反本条例，情节严重的，劳动保障行政部门可以向社会发布警示公告。
条件授权分支核对
-/
def check_507fe8d4dca0_23 : Rule := ⟨"用人单位违反本条例，情节严重的", .caseFact, "劳动保障行政部门", .permission, "向社会发布警示公告"⟩
theorem rule_507fe8d4dca0_23 (e : Evidence) :
    favorable (review check_507fe8d4dca0_23 e) ↔ supported check_507fe8d4dca0_23 e :=
  review_iff check_507fe8d4dca0_23 e
example : tests check_507fe8d4dca0_23 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第十五条（节选）　有效期届满需要延续的，应当在有效期届满三十日前向市司法行政部门提出申请，按照本条例第十四条规定的程序执行。
条件履责分支核对
-/
def check_bd4bf52e716e_15 : Rule := ⟨"有效期届满需要延续的", .caseFact, "", .duty, "在有效期届满三十日前向市司法行政部门提出申请，按照本条例第十四条规定的程序执行"⟩
theorem rule_bd4bf52e716e_15 (e : Evidence) :
    favorable (review check_bd4bf52e716e_15 e) ↔ supported check_bd4bf52e716e_15 e :=
  review_iff check_bd4bf52e716e_15 e
example : tests check_bd4bf52e716e_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第十五条（节选）　省、市、县人民代表大会常务委员会发现规范性文件中存在涉及其他备案审查机关工作职责范围的共性问题的，可以与其他备案审查机关开展联合调研或者联合审查，共同研究提出审查意见。
条件授权分支核对
-/
def check_21c4442da8a2_15 : Rule := ⟨"省、市、县人民代表大会常务委员会发现规范性文件中存在涉及其他备案审查机关工作职责范围的共性问题的", .caseFact, "", .permission, "与其他备案审查机关开展联合调研或者联合审查，共同研究提出审查意见"⟩
theorem rule_21c4442da8a2_15 (e : Evidence) :
    favorable (review check_21c4442da8a2_15 e) ↔ supported check_21c4442da8a2_15 e :=
  review_iff check_21c4442da8a2_15 e
example : tests check_21c4442da8a2_15 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第二十条（节选）　逾期未反馈的，专门委员会、常务委员会工作机构或者法制工作机构可以向制定机关发函督促或者约谈制定机关有关负责人，要求制定机关限期报送处理意见。
条件授权分支核对
-/
def check_21c4442da8a2_20 : Rule := ⟨"逾期未反馈的", .caseFact, "专门委员会、常务委员会工作机构或者法制工作机构", .permission, "向制定机关发函督促或者约谈制定机关有关负责人，要求制定机关限期报送处理意见"⟩
theorem rule_21c4442da8a2_20 (e : Evidence) :
    favorable (review check_21c4442da8a2_20 e) ↔ supported check_21c4442da8a2_20 e :=
  review_iff check_21c4442da8a2_20 e
example : tests check_21c4442da8a2_20 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第二十一条（节选）　制定机关对规范性文件修改或者废止的，应当按照本条例规定重新报送备案。
条件履责分支核对
-/
def check_21c4442da8a2_21 : Rule := ⟨"制定机关对规范性文件修改或者废止的", .caseFact, "", .duty, "按照本条例规定重新报送备案"⟩
theorem rule_21c4442da8a2_21 (e : Evidence) :
    favorable (review check_21c4442da8a2_21 e) ↔ supported check_21c4442da8a2_21 e :=
  review_iff check_21c4442da8a2_21 e
example : tests check_21c4442da8a2_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第二十二条（节选）　对见义勇为死亡或者致残丧失劳动能力人员的家庭，无生活来源的，当地人力资源和社会保障、残联等部门应当优先帮扶其直系亲属或者与其具有抚（扶）养关系的亲属就业。
条件履责分支核对
-/
def check_d780a4c143d3_22 : Rule := ⟨"对见义勇为死亡或者致残丧失劳动能力人员的家庭，无生活来源的", .caseFact, "当地人力资源和社会保障、残联等部门", .duty, "优先帮扶其直系亲属或者与其具有抚（扶）养关系的亲属就业"⟩
theorem rule_d780a4c143d3_22 (e : Evidence) :
    favorable (review check_d780a4c143d3_22 e) ↔ supported check_d780a4c143d3_22 e :=
  review_iff check_d780a4c143d3_22 e
example : tests check_d780a4c143d3_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第十二条（节选）　报考宗教院校的，应当出于本人自愿，符合招生条件和国家有关规定，并经宗教团体、宗教院校或者宗教活动场所推荐。
条件履责分支核对
-/
def check_882c7199b59d_12 : Rule := ⟨"报考宗教院校的", .caseFact, "", .duty, "出于本人自愿，符合招生条件和国家有关规定，并经宗教团体、宗教院校或者宗教活动场所推荐"⟩
theorem rule_882c7199b59d_12 (e : Evidence) :
    favorable (review check_882c7199b59d_12 e) ↔ supported check_882c7199b59d_12 e :=
  review_iff check_882c7199b59d_12 e
example : tests check_882c7199b59d_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第二十五条（节选）　本省宗教教职人员到省外、省外宗教教职人员到本省从事宗教教务活动的，应当经离开地和前往地省宗教团体同意，报省宗教事务部门备案。
条件履责分支核对
-/
def check_882c7199b59d_25 : Rule := ⟨"本省宗教教职人员到省外、省外宗教教职人员到本省从事宗教教务活动的", .caseFact, "", .duty, "经离开地和前往地省宗教团体同意，报省宗教事务部门备案"⟩
theorem rule_882c7199b59d_25 (e : Evidence) :
    favorable (review check_882c7199b59d_25 e) ↔ supported check_882c7199b59d_25 e :=
  review_iff check_882c7199b59d_25 e
example : tests check_882c7199b59d_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第十五条（节选）　新技术、新成果在推广应用前，法律、行政法规规定需要进行试验、示范或者审定的，应当按照法律、行政法规规定执行。
条件履责分支核对
-/
def check_32defba479e6_15 : Rule := ⟨"新技术、新成果在推广应用前，法律、行政法规规定需要进行试验、示范或者审定的", .caseFact, "", .duty, "按照法律、行政法规规定执行"⟩
theorem rule_32defba479e6_15 (e : Evidence) :
    favorable (review check_32defba479e6_15 e) ↔ supported check_32defba479e6_15 e :=
  review_iff check_32defba479e6_15 e
example : tests check_32defba479e6_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第十三条（节选）　通过招标、拍卖、公开协商等方式承包农村土地，经依法登记取得权属证书的，可以依法采取出租、入股、抵押或者其他方式流转土地经营权。
条件授权分支核对
-/
def check_06a8b8388e5b_13 : Rule := ⟨"通过招标、拍卖、公开协商等方式承包农村土地，经依法登记取得权属证书的", .caseFact, "", .permission, "依法采取出租、入股、抵押或者其他方式流转土地经营权"⟩
theorem rule_06a8b8388e5b_13 (e : Evidence) :
    favorable (review check_06a8b8388e5b_13 e) ↔ supported check_06a8b8388e5b_13 e :=
  review_iff check_06a8b8388e5b_13 e
example : tests check_06a8b8388e5b_13 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第十四条（节选）　常务委员会听取和审议专项工作报告一个月前，有关专门委员会或者常务委员会有关工作机构应当将视察、专题调研中发现的问题以及人民代表大会代表和人民群众等各方面对该项工作的意见汇总，交由本级人民政府、监察委员会、人民法院或者人民检察院研究并在专项工作报告中作出回应。
事前履责分支核对
-/
def check_2f9819b82902_14 : Rule := ⟨"常务委员会听取和审议专项工作报告一个月前", .before, "有关专门委员会或者常务委员会有关工作机构", .duty, "将视察、专题调研中发现的问题以及人民代表大会代表和人民群众等各方面对该项工作的意见汇总，交由本级人民政府、监察委员会、人民法院或者人民检察院研究并在专项工作报告中作出回应"⟩
theorem rule_2f9819b82902_14 (e : Evidence) :
    favorable (review check_2f9819b82902_14 e) ↔ supported check_2f9819b82902_14 e :=
  review_iff check_2f9819b82902_14 e
example : tests check_2f9819b82902_14 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第三十七条（节选）　执法检查前，有关专门委员会或者常务委员会有关工作机构可以对重点问题开展专题调研，提出执法检查的重点。
事前授权分支核对
-/
def check_2f9819b82902_37 : Rule := ⟨"执法检查前", .before, "有关专门委员会或者常务委员会有关工作机构", .permission, "对重点问题开展专题调研，提出执法检查的重点"⟩
theorem rule_2f9819b82902_37 (e : Evidence) :
    favorable (review check_2f9819b82902_37 e) ↔ supported check_2f9819b82902_37 e :=
  review_iff check_2f9819b82902_37 e
example : tests check_2f9819b82902_37 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第十一条（节选）　将农村集体所有的荒山、荒沟、荒丘、荒滩发包给本集体经济组织以外的单位或者个人从事种植业、林业、畜牧业、渔业生产的，应当事先经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意，并按照有关法律、法规规定履行批准程序。
条件履责分支核对
-/
def check_95eea9813571_11 : Rule := ⟨"将农村集体所有的荒山、荒沟、荒丘、荒滩发包给本集体经济组织以外的单位或者个人从事种植业、林业、畜牧业、渔业生产的", .caseFact, "", .duty, "事先经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意，并按照有关法律、法规规定履行批准程序"⟩
theorem rule_95eea9813571_11 (e : Evidence) :
    favorable (review check_95eea9813571_11 e) ↔ supported check_95eea9813571_11 e :=
  review_iff check_95eea9813571_11 e
example : tests check_95eea9813571_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第十七条（节选）　农村妇女离婚或者丧偶，仍在原居住地生活或者不在原居住地生活但在新居住地未取得承包地的，不得收回其原承包地。
条件禁令分支核对
-/
def check_41c4ef9adeeb_17 : Rule := ⟨"农村妇女离婚或者丧偶，仍在原居住地生活或者不在原居住地生活但在新居住地未取得承包地的", .caseFact, "", .ban, "收回其原承包地"⟩
theorem rule_41c4ef9adeeb_17 (e : Evidence) :
    favorable (review check_41c4ef9adeeb_17 e) ↔ supported check_41c4ef9adeeb_17 e :=
  review_iff check_41c4ef9adeeb_17 e
example : tests check_41c4ef9adeeb_17 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第二十七条（节选）　工伤职工本人没有能力提出工伤待遇申请的，本单位工会或者上级工会可以代表工伤职工提出待遇申请。
条件授权分支核对
-/
def check_d70e081f13f4_27 : Rule := ⟨"工伤职工本人没有能力提出工伤待遇申请的", .caseFact, "本单位工会或者上级工会", .permission, "代表工伤职工提出待遇申请"⟩
theorem rule_d70e081f13f4_27 (e : Evidence) :
    favorable (review check_d70e081f13f4_27 e) ↔ supported check_d70e081f13f4_27 e :=
  review_iff check_d70e081f13f4_27 e
example : tests check_d70e081f13f4_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第八条（节选）　归侨、侨眷已办理出境定居手续出境后，再回我省定居，有就业要求并符合就业条件的，劳动就业服务机构应当优先向用人单位推荐。
条件履责分支核对
-/
def check_81124c499603_8 : Rule := ⟨"归侨、侨眷已办理出境定居手续出境后，再回我省定居，有就业要求并符合就业条件的", .caseFact, "劳动就业服务机构", .duty, "优先向用人单位推荐"⟩
theorem rule_81124c499603_8 (e : Evidence) :
    favorable (review check_81124c499603_8 e) ↔ supported check_81124c499603_8 e :=
  review_iff check_81124c499603_8 e
example : tests check_81124c499603_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第五条（节选）　省、市人民政府及其有关部门在制定国民经济和社会发展计划、规划时，应当照顾自治县的特点和需要，扶持自治县加快发展。
当时履责分支核对
-/
def check_4d8ffbd0de34_5 : Rule := ⟨"省、市人民政府及其有关部门在制定国民经济和社会发展计划、规划时", .atEvent, "", .duty, "照顾自治县的特点和需要，扶持自治县加快发展"⟩
theorem rule_4d8ffbd0de34_5 (e : Evidence) :
    favorable (review check_4d8ffbd0de34_5 e) ↔ supported check_4d8ffbd0de34_5 e :=
  review_iff check_4d8ffbd0de34_5 e
example : tests check_4d8ffbd0de34_5 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第二十五条（节选）　进出口（含交换、引种）省重点保护野生动物或者其产品的，必须经当地野生动物主管部门同意，报省野生动物主管部门批准。
条件履责分支核对
-/
def check_031e4642103b_25 : Rule := ⟨"进出口（含交换、引种）省重点保护野生动物或者其产品的", .caseFact, "", .duty, "经当地野生动物主管部门同意，报省野生动物主管部门批准"⟩
theorem rule_031e4642103b_25 (e : Evidence) :
    favorable (review check_031e4642103b_25 e) ↔ supported check_031e4642103b_25 e :=
  review_iff check_031e4642103b_25 e
example : tests check_031e4642103b_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第二十八条（节选）　经营、利用野生动物或者其产品的，应当缴纳野生动物资源保护管理费，收费标准和办法，按照国家和省有关规定执行。
条件履责分支核对
-/
def check_031e4642103b_28 : Rule := ⟨"经营、利用野生动物或者其产品的", .caseFact, "", .duty, "缴纳野生动物资源保护管理费，收费标准和办法，按照国家和省有关规定执行"⟩
theorem rule_031e4642103b_28 (e : Evidence) :
    favorable (review check_031e4642103b_28 e) ↔ supported check_031e4642103b_28 e :=
  review_iff check_031e4642103b_28 e
example : tests check_031e4642103b_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第十条（节选）　现有巡游车经营权未明确期限或者已经实行有偿使用的，市、县人民政府应当制定科学的过渡方案，合理确定经营期限，逐步取消有偿使用费。
条件履责分支核对
-/
def check_88b55be550a7_10 : Rule := ⟨"现有巡游车经营权未明确期限或者已经实行有偿使用的", .caseFact, "市、县人民政府", .duty, "制定科学的过渡方案，合理确定经营期限，逐步取消有偿使用费"⟩
theorem rule_88b55be550a7_10 (e : Evidence) :
    favorable (review check_88b55be550a7_10 e) ↔ supported check_88b55be550a7_10 e :=
  review_iff check_88b55be550a7_10 e
example : tests check_88b55be550a7_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第八条（节选）　在确保各项失业保险待遇足额发放的前提下，上年失业保险基金收支有结余并且备付一定年限的市、县，经省人民政府批准后，可以提高职业培训和职业介绍补贴的提取比例。
事后授权分支核对
-/
def check_baf4a6cf44c1_8 : Rule := ⟨"在确保各项失业保险待遇足额发放的前提下，上年失业保险基金收支有结余并且备付一定年限的市、县，经省人民政府批准后", .after, "", .permission, "提高职业培训和职业介绍补贴的提取比例"⟩
theorem rule_baf4a6cf44c1_8 (e : Evidence) :
    favorable (review check_baf4a6cf44c1_8 e) ↔ supported check_baf4a6cf44c1_8 e :=
  review_iff check_baf4a6cf44c1_8 e
example : tests check_baf4a6cf44c1_8 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第二十五条（节选）　法律、行政法规对开展志愿服务活动有职业资格要求的，志愿者应当依法取得相应的资格。
条件履责分支核对
-/
def check_64cbf5323ab4_25 : Rule := ⟨"法律、行政法规对开展志愿服务活动有职业资格要求的", .caseFact, "志愿者", .duty, "依法取得相应的资格"⟩
theorem rule_64cbf5323ab4_25 (e : Evidence) :
    favorable (review check_64cbf5323ab4_25 e) ↔ supported check_64cbf5323ab4_25 e :=
  review_iff check_64cbf5323ab4_25 e
example : tests check_64cbf5323ab4_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第八条（节选）　省、市、县人民政府制定国民经济和社会发展规划时，应当考虑散居少数民族的特点和需要，对有利于促进民族乡经济发展的项目，优先列入。
当时履责分支核对
-/
def check_9c78eff26d9c_8 : Rule := ⟨"省、市、县人民政府制定国民经济和社会发展规划时", .atEvent, "", .duty, "考虑散居少数民族的特点和需要，对有利于促进民族乡经济发展的项目，优先列入"⟩
theorem rule_9c78eff26d9c_8 (e : Evidence) :
    favorable (review check_9c78eff26d9c_8 e) ↔ supported check_9c78eff26d9c_8 e :=
  review_iff check_9c78eff26d9c_8 e
example : tests check_9c78eff26d9c_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第十四条（节选）　通过省级审定的主要林木良种，经省林业行政主管部门公告后，可以在我省适宜的生态区域推广。
事后授权分支核对
-/
def check_ad0f5e45c51b_14 : Rule := ⟨"通过省级审定的主要林木良种，经省林业行政主管部门公告后", .after, "", .permission, "在我省适宜的生态区域推广"⟩
theorem rule_ad0f5e45c51b_14 (e : Evidence) :
    favorable (review check_ad0f5e45c51b_14 e) ↔ supported check_ad0f5e45c51b_14 e :=
  review_iff check_ad0f5e45c51b_14 e
example : tests check_ad0f5e45c51b_14 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第十三条（节选）　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、土地开发整理等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中设置水土保持篇章，提出水土流失预防和治理的专项对策和措施，并在规划论证时征求同级水行政主管部门意见。
条件履责分支核对
-/
def check_f7223c0aa50d_13 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、土地开发整理等方面的规划，在实施过程中可能造成水土流失的", .caseFact, "规划的组织编制机关", .duty, "在规划中设置水土保持篇章，提出水土流失预防和治理的专项对策和措施，并在规划论证时征求同级水行政主管部门意见"⟩
theorem rule_f7223c0aa50d_13 (e : Evidence) :
    favorable (review check_f7223c0aa50d_13 e) ↔ supported check_f7223c0aa50d_13 e :=
  review_iff check_f7223c0aa50d_13 e
example : tests check_f7223c0aa50d_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第三十四条（节选）　进行地下勘探、采矿、工程降排水、地下空间开发利用等可能干扰地下水含水层的活动，或者从事地下热水资源开发利用、使用地源热泵技术的，应当采取有效防护性措施，防止造成地下水污染。
条件履责分支核对
-/
def check_759fe2726129_34 : Rule := ⟨"进行地下勘探、采矿、工程降排水、地下空间开发利用等可能干扰地下水含水层的活动，或者从事地下热水资源开发利用、使用地源热泵技术的", .caseFact, "", .duty, "采取有效防护性措施，防止造成地下水污染"⟩
theorem rule_759fe2726129_34 (e : Evidence) :
    favorable (review check_759fe2726129_34 e) ↔ supported check_759fe2726129_34 e :=
  review_iff check_759fe2726129_34 e
example : tests check_759fe2726129_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第二十七条（节选）　国家机关、社会团体、企业事业组织内部的清真食堂，从事对外商业活动的，应当按照本条例的规定办理相关许可手续；
条件履责分支核对
-/
def check_1fad915e71b0_27 : Rule := ⟨"国家机关、社会团体、企业事业组织内部的清真食堂，从事对外商业活动的", .caseFact, "", .duty, "按照本条例的规定办理相关许可手续"⟩
theorem rule_1fad915e71b0_27 (e : Evidence) :
    favorable (review check_1fad915e71b0_27 e) ↔ supported check_1fad915e71b0_27 e :=
  review_iff check_1fad915e71b0_27 e
example : tests check_1fad915e71b0_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第十六条（节选）　凡划拨和征用渔港水域、岸线、渔港后勤用地、设施，围垦渔港水域内的浅海、滩涂或者改变渔港性质的，按规定报批前，必须经市以上渔港监督机构审核同意。
事前履责分支核对
-/
def check_6749f98a0a72_16 : Rule := ⟨"凡划拨和征用渔港水域、岸线、渔港后勤用地、设施，围垦渔港水域内的浅海、滩涂或者改变渔港性质的，按规定报批前", .before, "", .duty, "经市以上渔港监督机构审核同意"⟩
theorem rule_6749f98a0a72_16 (e : Evidence) :
    favorable (review check_6749f98a0a72_16 e) ↔ supported check_6749f98a0a72_16 e :=
  review_iff check_6749f98a0a72_16 e
example : tests check_6749f98a0a72_16 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第二十九条（节选）　供水单位和涉水产品生产经营单位，在运营过程中存在卫生安全隐患未及时采取消除措施的，卫生计生行政主管部门应当对单位法定代表人或者主要负责人进行责任约谈。
条件履责分支核对
-/
def check_cbdfd8f27e8b_29 : Rule := ⟨"供水单位和涉水产品生产经营单位，在运营过程中存在卫生安全隐患未及时采取消除措施的", .caseFact, "卫生计生行政主管部门", .duty, "对单位法定代表人或者主要负责人进行责任约谈"⟩
theorem rule_cbdfd8f27e8b_29 (e : Evidence) :
    favorable (review check_cbdfd8f27e8b_29 e) ↔ supported check_cbdfd8f27e8b_29 e :=
  review_iff check_cbdfd8f27e8b_29 e
example : tests check_cbdfd8f27e8b_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第二十四条（节选）　属于全省性信息网络工程或者国家规定限额以下建设项目的公用电信网、专用电信网、广播电视传输网的建设，在按照国家基本建设项目审批程序报批前，应当征得省电信管理机构同意。
事前履责分支核对
-/
def check_d7c453eee350_24 : Rule := ⟨"属于全省性信息网络工程或者国家规定限额以下建设项目的公用电信网、专用电信网、广播电视传输网的建设，在按照国家基本建设项目审批程序报批前", .before, "", .duty, "征得省电信管理机构同意"⟩
theorem rule_d7c453eee350_24 (e : Evidence) :
    favorable (review check_d7c453eee350_24 e) ↔ supported check_d7c453eee350_24 e :=
  review_iff check_d7c453eee350_24 e
example : tests check_d7c453eee350_24 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第二十条（节选）　小型畜禽定点屠宰点屠宰的畜禽产品经肉品品质检验合格的，应当加盖小型畜禽定点屠宰点专用的肉品品质检验合格印章，出具小型畜禽定点屠宰点专用的肉品品质检验合格证。
条件履责分支核对
-/
def check_c7178334f4ab_20 : Rule := ⟨"小型畜禽定点屠宰点屠宰的畜禽产品经肉品品质检验合格的", .caseFact, "", .duty, "加盖小型畜禽定点屠宰点专用的肉品品质检验合格印章，出具小型畜禽定点屠宰点专用的肉品品质检验合格证"⟩
theorem rule_c7178334f4ab_20 (e : Evidence) :
    favorable (review check_c7178334f4ab_20 e) ↔ supported check_c7178334f4ab_20 e :=
  review_iff check_c7178334f4ab_20 e
example : tests check_c7178334f4ab_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第二条（节选）　本省行政区域内国家机关、人民团体、企业事业单位和其他社会组织以及公民开展矛盾纠纷多元预防化解及其相关活动的，应当遵守本条例。
条件履责分支核对
-/
def check_6eb7027b236e_2 : Rule := ⟨"本省行政区域内国家机关、人民团体、企业事业单位和其他社会组织以及公民开展矛盾纠纷多元预防化解及其相关活动的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_6eb7027b236e_2 (e : Evidence) :
    favorable (review check_6eb7027b236e_2 e) ↔ supported check_6eb7027b236e_2 e :=
  review_iff check_6eb7027b236e_2 e
example : tests check_6eb7027b236e_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第二十七条（节选）　发生重大自然灾害、事故灾难、公共卫生事件时，市、县、乡镇人民政府和街道办事处应当同步组织开展矛盾纠纷排查和调处。
当时履责分支核对
-/
def check_6eb7027b236e_27 : Rule := ⟨"发生重大自然灾害、事故灾难、公共卫生事件时", .atEvent, "市、县、乡镇人民政府和街道办事处", .duty, "同步组织开展矛盾纠纷排查和调处"⟩
theorem rule_6eb7027b236e_27 (e : Evidence) :
    favorable (review check_6eb7027b236e_27 e) ↔ supported check_6eb7027b236e_27 e :=
  review_iff check_6eb7027b236e_27 e
example : tests check_6eb7027b236e_27 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第十七条（节选）　在勘查许可证有效期内，探矿权人申请采矿权或撤销勘查项目的，应当到省自然资源主管部门办理注销手续。
条件履责分支核对
-/
def check_4d35f96b8c0c_17 : Rule := ⟨"在勘查许可证有效期内，探矿权人申请采矿权或撤销勘查项目的", .caseFact, "", .duty, "到省自然资源主管部门办理注销手续"⟩
theorem rule_4d35f96b8c0c_17 (e : Evidence) :
    favorable (review check_4d35f96b8c0c_17 e) ↔ supported check_4d35f96b8c0c_17 e :=
  review_iff check_4d35f96b8c0c_17 e
example : tests check_4d35f96b8c0c_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第七条（节选）　职工申请调解、申请仲裁、提起诉讼的，工会应当依法给予支持和帮助。
条件履责分支核对
-/
def check_8c9a21e0286c_7 : Rule := ⟨"职工申请调解、申请仲裁、提起诉讼的", .caseFact, "工会", .duty, "依法给予支持和帮助"⟩
theorem rule_8c9a21e0286c_7 (e : Evidence) :
    favorable (review check_8c9a21e0286c_7 e) ↔ supported check_8c9a21e0286c_7 e :=
  review_iff check_8c9a21e0286c_7 e
example : tests check_8c9a21e0286c_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第四十条（节选）　因订立集体合同发生争议，当事人协商解决不成的，当地人民政府人力资源社会保障行政部门可以组织有关各方协调处理。
条件授权分支核对
-/
def check_8c9a21e0286c_40 : Rule := ⟨"因订立集体合同发生争议，当事人协商解决不成的", .caseFact, "当地人民政府人力资源社会保障行政部门", .permission, "组织有关各方协调处理"⟩
theorem rule_8c9a21e0286c_40 (e : Evidence) :
    favorable (review check_8c9a21e0286c_40 e) ↔ supported check_8c9a21e0286c_40 e :=
  review_iff check_8c9a21e0286c_40 e
example : tests check_8c9a21e0286c_40 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文节选
第十五条（节选）　财政部门对审计等其他监督检查部门作出的调查、检查结论能够满足履行本部门职责需要的，应当加以利用，避免重复检查。
条件履责分支核对
-/
def check_3a5c9980dd4d_15 : Rule := ⟨"财政部门对审计等其他监督检查部门作出的调查、检查结论能够满足履行本部门职责需要的", .caseFact, "", .duty, "加以利用，避免重复检查"⟩
theorem rule_3a5c9980dd4d_15 (e : Evidence) :
    favorable (review check_3a5c9980dd4d_15 e) ↔ supported check_3a5c9980dd4d_15 e :=
  review_iff check_3a5c9980dd4d_15 e
example : tests check_3a5c9980dd4d_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第四十二条（节选）　承租人利用租赁车辆申请从事实行行政许可道路运输的，应当按照本条例规定，办理道路运输经营许可证。
条件履责分支核对
-/
def check_6d5bdf5144eb_42 : Rule := ⟨"承租人利用租赁车辆申请从事实行行政许可道路运输的", .caseFact, "", .duty, "按照本条例规定，办理道路运输经营许可证"⟩
theorem rule_6d5bdf5144eb_42 (e : Evidence) :
    favorable (review check_6d5bdf5144eb_42 e) ↔ supported check_6d5bdf5144eb_42 e :=
  review_iff check_6d5bdf5144eb_42 e
example : tests check_6d5bdf5144eb_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第三十二条（节选）　对征占治理后的土地或者因保护生态特殊要求将治理后的土地划为自然保护区和沙化土地封禁保护区的，以及将治理后的森林资源纳入生态公益林管理的，必须严格履行审批手续，并按照相关规定给予治理者合理的经济补偿。
条件履责分支核对
-/
def check_d260a09f575a_32 : Rule := ⟨"对征占治理后的土地或者因保护生态特殊要求将治理后的土地划为自然保护区和沙化土地封禁保护区的，以及将治理后的森林资源纳入生态公益林管理的", .caseFact, "", .duty, "严格履行审批手续，并按照相关规定给予治理者合理的经济补偿"⟩
theorem rule_d260a09f575a_32 (e : Evidence) :
    favorable (review check_d260a09f575a_32 e) ↔ supported check_d260a09f575a_32 e :=
  review_iff check_d260a09f575a_32 e
example : tests check_d260a09f575a_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第三十三条（节选）　地震灾害发生后，省、市、县人民政府应当根据地震灾害和应急响应级别，启动地震应急预案，开展抗震救灾工作。
事后履责分支核对
-/
def check_9b485d3d8e26_33 : Rule := ⟨"地震灾害发生后", .after, "省、市、县人民政府", .duty, "根据地震灾害和应急响应级别，启动地震应急预案，开展抗震救灾工作"⟩
theorem rule_9b485d3d8e26_33 (e : Evidence) :
    favorable (review check_9b485d3d8e26_33 e) ↔ supported check_9b485d3d8e26_33 e :=
  review_iff check_9b485d3d8e26_33 e
example : tests check_9b485d3d8e26_33 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第三十八条（节选）　特别重大地震灾害发生后，省人民政府应当配合国务院有关部门，编制地震灾后恢复重建规划；
事后履责分支核对
-/
def check_9b485d3d8e26_38 : Rule := ⟨"特别重大地震灾害发生后", .after, "省人民政府", .duty, "配合国务院有关部门，编制地震灾后恢复重建规划"⟩
theorem rule_9b485d3d8e26_38 (e : Evidence) :
    favorable (review check_9b485d3d8e26_38 e) ↔ supported check_9b485d3d8e26_38 e :=
  review_iff check_9b485d3d8e26_38 e
example : tests check_9b485d3d8e26_38 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第三十条（节选）　不同预算级次间的预算资金调剂、部门的预算资金与本部门以外预算资金间调剂的有关情况，根据国家有关规定需要财政部门向本级人民政府报告的，应当同时报送本级人民代表大会有关专门委员会或者常务委员会有关工作机构。
条件履责分支核对
-/
def check_1310e570443d_30 : Rule := ⟨"不同预算级次间的预算资金调剂、部门的预算资金与本部门以外预算资金间调剂的有关情况，根据国家有关规定需要财政部门向本级人民政府报告的", .caseFact, "", .duty, "同时报送本级人民代表大会有关专门委员会或者常务委员会有关工作机构"⟩
theorem rule_1310e570443d_30 (e : Evidence) :
    favorable (review check_1310e570443d_30 e) ↔ supported check_1310e570443d_30 e :=
  review_iff check_1310e570443d_30 e
example : tests check_1310e570443d_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第二十九条（节选）　市场监督管理部门和其他有关部门发现虚假标注绿色食品、有机农产品、农产品地理标志产品的认证标志，或者产品已不符合认证标准的，应当依法及时查处。
条件履责分支核对
-/
def check_7eb974fe22eb_29 : Rule := ⟨"市场监督管理部门和其他有关部门发现虚假标注绿色食品、有机农产品、农产品地理标志产品的认证标志，或者产品已不符合认证标准的", .caseFact, "", .duty, "依法及时查处"⟩
theorem rule_7eb974fe22eb_29 (e : Evidence) :
    favorable (review check_7eb974fe22eb_29 e) ↔ supported check_7eb974fe22eb_29 e :=
  review_iff check_7eb974fe22eb_29 e
example : tests check_7eb974fe22eb_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
