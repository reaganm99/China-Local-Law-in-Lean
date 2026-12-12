import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第七十一条（节选）　确需采取行政强制措施的，应当限定在必需的范围内，尽可能减少对市场主体正常生产经营活动的影响。
条件履责分支核对
-/
def check_0b518ae15e59_71 : Rule := ⟨"确需采取行政强制措施的", .caseFact, "", .duty, "限定在必需的范围内，尽可能减少对市场主体正常生产经营活动的影响"⟩
theorem rule_0b518ae15e59_71 (e : Evidence) :
    favorable (review check_0b518ae15e59_71 e) ↔ supported check_0b518ae15e59_71 e :=
  review_iff check_0b518ae15e59_71 e
example : tests check_0b518ae15e59_71 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第四十七条（节选）　基础信息资源共享交换目录、技术规范和范围以及信息采集规范在实施过程中，相关行政管理部门有争议的，应当在市信息化主管部门主持下进行协调。
条件履责分支核对
-/
def check_ee33a9bef93f_47 : Rule := ⟨"基础信息资源共享交换目录、技术规范和范围以及信息采集规范在实施过程中，相关行政管理部门有争议的", .caseFact, "", .duty, "在市信息化主管部门主持下进行协调"⟩
theorem rule_ee33a9bef93f_47 (e : Evidence) :
    favorable (review check_ee33a9bef93f_47 e) ↔ supported check_ee33a9bef93f_47 e :=
  review_iff check_ee33a9bef93f_47 e
example : tests check_ee33a9bef93f_47 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第八条（节选）　利用财政资金新建、改建、扩建的广场、绿地，地下空间符合规划、消防安全要求的，市、区人民政府应当同步规划建设公共停车场。
条件履责分支核对
-/
def check_bf1f06d0e7b9_8 : Rule := ⟨"利用财政资金新建、改建、扩建的广场、绿地，地下空间符合规划、消防安全要求的", .caseFact, "市、区人民政府", .duty, "同步规划建设公共停车场"⟩
theorem rule_bf1f06d0e7b9_8 (e : Evidence) :
    favorable (review check_bf1f06d0e7b9_8 e) ↔ supported check_bf1f06d0e7b9_8 e :=
  review_iff check_bf1f06d0e7b9_8 e
example : tests check_bf1f06d0e7b9_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第十五条（节选）　公共图书馆（室）与其他文化设施合建的，应当满足图书馆（室）的使用功能和环境要求，自成一区，设置单独出入口。
条件履责分支核对
-/
def check_c0555304d246_15 : Rule := ⟨"公共图书馆（室）与其他文化设施合建的", .caseFact, "", .duty, "满足图书馆（室）的使用功能和环境要求，自成一区，设置单独出入口"⟩
theorem rule_c0555304d246_15 (e : Evidence) :
    favorable (review check_c0555304d246_15 e) ↔ supported check_c0555304d246_15 e :=
  review_iff check_c0555304d246_15 e
example : tests check_c0555304d246_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第六十条（节选）　园林行政主管部门在查处违反本条例规定行为时，可以暂时扣留涉嫌违反本条例规定行为所使用的物品和工具，在行为人接受处理后归还。
当时授权分支核对
-/
def check_7f49e8eb3eca_60 : Rule := ⟨"园林行政主管部门在查处违反本条例规定行为时", .atEvent, "", .permission, "暂时扣留涉嫌违反本条例规定行为所使用的物品和工具，在行为人接受处理后归还"⟩
theorem rule_7f49e8eb3eca_60 (e : Evidence) :
    favorable (review check_7f49e8eb3eca_60 e) ↔ supported check_7f49e8eb3eca_60 e :=
  review_iff check_7f49e8eb3eca_60 e
example : tests check_7f49e8eb3eca_60 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第十二条（节选）　因城乡建设确需拆除博物馆，或者改变其功能、用途的，应当依照有关法律、行政法规的规定重建或者迁建，并坚持先建设后拆除的原则。
条件履责分支核对
-/
def check_a7d4bffbd845_12 : Rule := ⟨"因城乡建设确需拆除博物馆，或者改变其功能、用途的", .caseFact, "", .duty, "依照有关法律、行政法规的规定重建或者迁建，并坚持先建设后拆除的原则"⟩
theorem rule_a7d4bffbd845_12 (e : Evidence) :
    favorable (review check_a7d4bffbd845_12 e) ↔ supported check_a7d4bffbd845_12 e :=
  review_iff check_a7d4bffbd845_12 e
example : tests check_a7d4bffbd845_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第五十七条（节选）　因依法修改并实施国土空间规划给被许可人合法权益造成损失，或者依法修改经审定的建设工程设计方案的总平面图给利害关系人合法权益造成损失的，应当依法予以补偿。
条件履责分支核对
-/
def check_394abda6a156_57 : Rule := ⟨"因依法修改并实施国土空间规划给被许可人合法权益造成损失，或者依法修改经审定的建设工程设计方案的总平面图给利害关系人合法权益造成损失的", .caseFact, "", .duty, "依法予以补偿"⟩
theorem rule_394abda6a156_57 (e : Evidence) :
    favorable (review check_394abda6a156_57 e) ↔ supported check_394abda6a156_57 e :=
  review_iff check_394abda6a156_57 e
example : tests check_394abda6a156_57 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第四十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，法制工作委员会可以对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_c864b564e634_45 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "法制工作委员会", .permission, "对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_c864b564e634_45 (e : Evidence) :
    favorable (review check_c864b564e634_45 e) ↔ supported check_c864b564e634_45 e :=
  review_iff check_c864b564e634_45 e
example : tests check_c864b564e634_45 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第二十八条（节选）　国有土地上房屋征收决定、集体土地征收决定、拒不交回集体土地使用权的处理决定生效后，区人民政府书面通知不动产登记机构办理原不动产权利注销登记之前，应当足额支付或者足额提存公证补偿费用。
事前履责分支核对
-/
def check_b0f3d1000090_28 : Rule := ⟨"国有土地上房屋征收决定、集体土地征收决定、拒不交回集体土地使用权的处理决定生效后，区人民政府书面通知不动产登记机构办理原不动产权利注销登记之前", .before, "", .duty, "足额支付或者足额提存公证补偿费用"⟩
theorem rule_b0f3d1000090_28 (e : Evidence) :
    favorable (review check_b0f3d1000090_28 e) ↔ supported check_b0f3d1000090_28 e :=
  review_iff check_b0f3d1000090_28 e
example : tests check_b0f3d1000090_28 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文节选
第十五条（节选）　快速路经营单位未履行养护、维修职责，造成通行车辆损坏、人员伤亡的，应当承担相应的民事责任。
条件履责分支核对
-/
def check_2697bb2360ec_15 : Rule := ⟨"快速路经营单位未履行养护、维修职责，造成通行车辆损坏、人员伤亡的", .caseFact, "", .duty, "承担相应的民事责任"⟩
theorem rule_2697bb2360ec_15 (e : Evidence) :
    favorable (review check_2697bb2360ec_15 e) ↔ supported check_2697bb2360ec_15 e :=
  review_iff check_2697bb2360ec_15 e
example : tests check_2697bb2360ec_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第二十九条（节选）　城市管理综合执法机关按照本条例的规定对易腐烂变质、鲜活产品和其他不易保存的食品实施先行登记保存、查封、扣押时，应当告知当事人在二十四小时内到指定地点接受调查和处理。
当时履责分支核对
-/
def check_cc21165aaf13_29 : Rule := ⟨"城市管理综合执法机关按照本条例的规定对易腐烂变质、鲜活产品和其他不易保存的食品实施先行登记保存、查封、扣押时", .atEvent, "", .duty, "告知当事人在二十四小时内到指定地点接受调查和处理"⟩
theorem rule_cc21165aaf13_29 (e : Evidence) :
    favorable (review check_cc21165aaf13_29 e) ↔ supported check_cc21165aaf13_29 e :=
  review_iff check_cc21165aaf13_29 e
example : tests check_cc21165aaf13_29 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第三十九条（节选）　国家机关及其工作人员未依照本规定履行保障和维护妇女合法权益的职责，经妇女儿童工作委员会督促其依法限期履责，在规定时限内仍不履行的，妇女儿童工作委员会可以建议任免机关或者监察机关依法处理。
条件授权分支核对
-/
def check_9b8b8c0ce158_39 : Rule := ⟨"国家机关及其工作人员未依照本规定履行保障和维护妇女合法权益的职责，经妇女儿童工作委员会督促其依法限期履责，在规定时限内仍不履行的", .caseFact, "妇女儿童工作委员会", .permission, "建议任免机关或者监察机关依法处理"⟩
theorem rule_9b8b8c0ce158_39 (e : Evidence) :
    favorable (review check_9b8b8c0ce158_39 e) ↔ supported check_9b8b8c0ce158_39 e :=
  review_iff check_9b8b8c0ce158_39 e
example : tests check_9b8b8c0ce158_39 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第十九条（节选）　符合法人条件的宗教活动场所，经宗教团体同意，并报区宗教事务部门审查后，可以向所在地的区民政部门申请法人登记，取得捐助法人资格。
事后授权分支核对
-/
def check_e73e734fcea9_19 : Rule := ⟨"符合法人条件的宗教活动场所，经宗教团体同意，并报区宗教事务部门审查后", .after, "", .permission, "向所在地的区民政部门申请法人登记，取得捐助法人资格"⟩
theorem rule_e73e734fcea9_19 (e : Evidence) :
    favorable (review check_e73e734fcea9_19 e) ↔ supported check_e73e734fcea9_19 e :=
  review_iff check_e73e734fcea9_19 e
example : tests check_e73e734fcea9_19 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第十六条（节选）　用人单位不予改正的，用人单位工会应当向上级工会报告，通过市、区总工会提请同级人民政府及其有关部门作出处理。
条件履责分支核对
-/
def check_74b8b6e1b7e0_16 : Rule := ⟨"用人单位不予改正的", .caseFact, "用人单位工会", .duty, "向上级工会报告，通过市、区总工会提请同级人民政府及其有关部门作出处理"⟩
theorem rule_74b8b6e1b7e0_16 (e : Evidence) :
    favorable (review check_74b8b6e1b7e0_16 e) ↔ supported check_74b8b6e1b7e0_16 e :=
  review_iff check_74b8b6e1b7e0_16 e
example : tests check_74b8b6e1b7e0_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第二十五条（节选）　破产企业在清算、处理破产财产时，企业工会或者上级工会可以对其欠缴的工会经费提出清偿要求。
当时授权分支核对
-/
def check_74b8b6e1b7e0_25 : Rule := ⟨"破产企业在清算、处理破产财产时", .atEvent, "企业工会或者上级工会", .permission, "对其欠缴的工会经费提出清偿要求"⟩
theorem rule_74b8b6e1b7e0_25 (e : Evidence) :
    favorable (review check_74b8b6e1b7e0_25 e) ↔ supported check_74b8b6e1b7e0_25 e :=
  review_iff check_74b8b6e1b7e0_25 e
example : tests check_74b8b6e1b7e0_25 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第三十二条（节选）　乘客要求前往偏远、冷僻地区或者夜间要求驶出城区的，驾驶员认为有安全隐患的，可以要求乘客出示身份证明文件、通过车载视频上传监管平台或者随同到就近的派出所办理验证登记手续等方式验证乘客身份。
条件授权分支核对
-/
def check_78c65d315673_32 : Rule := ⟨"乘客要求前往偏远、冷僻地区或者夜间要求驶出城区的，驾驶员认为有安全隐患的", .caseFact, "", .permission, "要求乘客出示身份证明文件、通过车载视频上传监管平台或者随同到就近的派出所办理验证登记手续等方式验证乘客身份"⟩
theorem rule_78c65d315673_32 (e : Evidence) :
    favorable (review check_78c65d315673_32 e) ↔ supported check_78c65d315673_32 e :=
  review_iff check_78c65d315673_32 e
example : tests check_78c65d315673_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第三条（节选）　在本市范围内从事房地产中介服务的，应当遵守本条例。
条件履责分支核对
-/
def check_b8ecd6139c28_3 : Rule := ⟨"在本市范围内从事房地产中介服务的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_b8ecd6139c28_3 (e : Evidence) :
    favorable (review check_b8ecd6139c28_3 e) ↔ supported check_b8ecd6139c28_3 e :=
  review_iff check_b8ecd6139c28_3 e
example : tests check_b8ecd6139c28_3 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第七条（节选）　在智能网联汽车创新发展工作中出现失误或者偏差，勤勉尽责、未牟取私利的，可以对有关单位和个人依法依规予以免责或者减轻责任。
条件授权分支核对
-/
def check_892ede9c75cb_7 : Rule := ⟨"在智能网联汽车创新发展工作中出现失误或者偏差，勤勉尽责、未牟取私利的", .caseFact, "", .permission, "对有关单位和个人依法依规予以免责或者减轻责任"⟩
theorem rule_892ede9c75cb_7 (e : Evidence) :
    favorable (review check_892ede9c75cb_7 e) ↔ supported check_892ede9c75cb_7 e :=
  review_iff check_892ede9c75cb_7 e
example : tests check_892ede9c75cb_7 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第二十四条（节选）　高度自动驾驶以上级别的智能网联汽车上道路行驶，经测试认定和检测合格后，可以按照规定由安全员进行远程应急处置。
事后授权分支核对
-/
def check_892ede9c75cb_24 : Rule := ⟨"高度自动驾驶以上级别的智能网联汽车上道路行驶，经测试认定和检测合格后", .after, "", .permission, "按照规定由安全员进行远程应急处置"⟩
theorem rule_892ede9c75cb_24 (e : Evidence) :
    favorable (review check_892ede9c75cb_24 e) ↔ supported check_892ede9c75cb_24 e :=
  review_iff check_892ede9c75cb_24 e
example : tests check_892ede9c75cb_24 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第十条（节选）　森林公园设立后，因特殊原因确需撤销、分立、合并，或者改变管理机构、隶属关系、经营范围以及界限的，应当按照设立程序报原审批机关批准。
条件履责分支核对
-/
def check_0b64f3448075_10 : Rule := ⟨"森林公园设立后，因特殊原因确需撤销、分立、合并，或者改变管理机构、隶属关系、经营范围以及界限的", .caseFact, "", .duty, "按照设立程序报原审批机关批准"⟩
theorem rule_0b64f3448075_10 (e : Evidence) :
    favorable (review check_0b64f3448075_10 e) ↔ supported check_0b64f3448075_10 e :=
  review_iff check_0b64f3448075_10 e
example : tests check_0b64f3448075_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第四十六条（节选）　在河道、河涌管理范围以及湖泊、山塘、水库、堤围等水工程管理范围内建设的码头、道路等建筑物、构筑物，涉及河道、河涌以及水工程防洪功能的，其所有人或者实际使用人应当加强养护和管理，并依法承担防汛抗洪义务，服从防洪、排涝、抢险的统一指挥。
条件履责分支核对
-/
def check_ec3525720597_46 : Rule := ⟨"在河道、河涌管理范围以及湖泊、山塘、水库、堤围等水工程管理范围内建设的码头、道路等建筑物、构筑物，涉及河道、河涌以及水工程防洪功能的", .caseFact, "其所有人或者实际使用人", .duty, "加强养护和管理，并依法承担防汛抗洪义务，服从防洪、排涝、抢险的统一指挥"⟩
theorem rule_ec3525720597_46 (e : Evidence) :
    favorable (review check_ec3525720597_46 e) ↔ supported check_ec3525720597_46 e :=
  review_iff check_ec3525720597_46 e
example : tests check_ec3525720597_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第十七条（节选）　福利院、老年人照料设施、婴幼儿活动场所、月子中心、未成年人校外培训及托管机构等经营服务场所，现行消防技术标准未明确要求设置火灾自动报警系统、自动灭火系统的，所有人、使用人或者管理人应当在服务对象居住和主要活动的场所安装独立式火灾探测报警器、声光报警装置，并保持装置完好有效。
条件履责分支核对
-/
def check_6ed59a425910_17 : Rule := ⟨"福利院、老年人照料设施、婴幼儿活动场所、月子中心、未成年人校外培训及托管机构等经营服务场所，现行消防技术标准未明确要求设置火灾自动报警系统、自动灭火系统的", .caseFact, "所有人、使用人或者管理人", .duty, "在服务对象居住和主要活动的场所安装独立式火灾探测报警器、声光报警装置，并保持装置完好有效"⟩
theorem rule_6ed59a425910_17 (e : Evidence) :
    favorable (review check_6ed59a425910_17 e) ↔ supported check_6ed59a425910_17 e :=
  review_iff check_6ed59a425910_17 e
example : tests check_6ed59a425910_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6
原文节选
第十条（节选）　在本规定第七条、第八条规定区域范围以外，举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当依法按照分级管理的规定，办理审批手续。
条件履责分支核对
-/
def check_f869bbc21598_10 : Rule := ⟨"在本规定第七条、第八条规定区域范围以外，举办焰火晚会以及其他大型焰火燃放活动的", .caseFact, "主办单位", .duty, "依法按照分级管理的规定，办理审批手续"⟩
theorem rule_f869bbc21598_10 (e : Evidence) :
    favorable (review check_f869bbc21598_10 e) ↔ supported check_f869bbc21598_10 e :=
  review_iff check_f869bbc21598_10 e
example : tests check_f869bbc21598_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第十条（节选）　建设单位、物业服务人、业主大会、业主委员会、物业管理委员会以及镇人民政府、街道办事处和居民委员会按照本条例规定需要向业主公开信息的，应当采取书面通知、在物业服务区域内显著位置公布或者按照管理规约、业主大会议事规则约定的其他方式公开信息。
条件履责分支核对
-/
def check_0297df22a88d_10 : Rule := ⟨"建设单位、物业服务人、业主大会、业主委员会、物业管理委员会以及镇人民政府、街道办事处和居民委员会按照本条例规定需要向业主公开信息的", .caseFact, "", .duty, "采取书面通知、在物业服务区域内显著位置公布或者按照管理规约、业主大会议事规则约定的其他方式公开信息"⟩
theorem rule_0297df22a88d_10 (e : Evidence) :
    favorable (review check_0297df22a88d_10 e) ↔ supported check_0297df22a88d_10 e :=
  review_iff check_0297df22a88d_10 e
example : tests check_0297df22a88d_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第九十条（节选）　因房屋建设质量问题出现渗水，房屋保修期限未届满的，建设单位应当及时维修。
条件履责分支核对
-/
def check_0297df22a88d_90 : Rule := ⟨"因房屋建设质量问题出现渗水，房屋保修期限未届满的", .caseFact, "建设单位", .duty, "及时维修"⟩
theorem rule_0297df22a88d_90 (e : Evidence) :
    favorable (review check_0297df22a88d_90 e) ↔ supported check_0297df22a88d_90 e :=
  review_iff check_0297df22a88d_90 e
example : tests check_0297df22a88d_90 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第十四条（节选）　市、区人民政府及其相关部门作出可能对生态环境产生较大影响的重大行政决策前，应当征求相关单位和社会公众意见并组织专家论证，分析、预测和评估对生态环境可能造成的影响，提出预防或者减轻不良环境影响的对策、措施和建议等内容。
事前履责分支核对
-/
def check_369481497de3_14 : Rule := ⟨"市、区人民政府及其相关部门作出可能对生态环境产生较大影响的重大行政决策前", .before, "", .duty, "征求相关单位和社会公众意见并组织专家论证，分析、预测和评估对生态环境可能造成的影响，提出预防或者减轻不良环境影响的对策、措施和建议等内容"⟩
theorem rule_369481497de3_14 (e : Evidence) :
    favorable (review check_369481497de3_14 e) ↔ supported check_369481497de3_14 e :=
  review_iff check_369481497de3_14 e
example : tests check_369481497de3_14 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第十九条（节选）　单位或者个人违反有关规定，造成生态环境损害的，应当依法及时进行治理和修复。
条件履责分支核对
-/
def check_369481497de3_19 : Rule := ⟨"单位或者个人违反有关规定，造成生态环境损害的", .caseFact, "", .duty, "依法及时进行治理和修复"⟩
theorem rule_369481497de3_19 (e : Evidence) :
    favorable (review check_369481497de3_19 e) ↔ supported check_369481497de3_19 e :=
  review_iff check_369481497de3_19 e
example : tests check_369481497de3_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第二十四条（节选）　社会工作服务机构在提供社会工作服务时，应当综合考虑服务对象意愿、偏好、习惯和能力等因素，安排具备相应业务能力的社会工作者提供社会工作服务。
当时履责分支核对
-/
def check_6b7cfa451e48_24 : Rule := ⟨"社会工作服务机构在提供社会工作服务时", .atEvent, "", .duty, "综合考虑服务对象意愿、偏好、习惯和能力等因素，安排具备相应业务能力的社会工作者提供社会工作服务"⟩
theorem rule_6b7cfa451e48_24 (e : Evidence) :
    favorable (review check_6b7cfa451e48_24 e) ↔ supported check_6b7cfa451e48_24 e :=
  review_iff check_6b7cfa451e48_24 e
example : tests check_6b7cfa451e48_24 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第二十五条（节选）　其他社会工作服务机构接受转介服务事项的，社会工作服务机构应当移交服务档案和相关资料，保证社会工作服务的连续性。
条件履责分支核对
-/
def check_6b7cfa451e48_25 : Rule := ⟨"其他社会工作服务机构接受转介服务事项的", .caseFact, "社会工作服务机构", .duty, "移交服务档案和相关资料，保证社会工作服务的连续性"⟩
theorem rule_6b7cfa451e48_25 (e : Evidence) :
    favorable (review check_6b7cfa451e48_25 e) ↔ supported check_6b7cfa451e48_25 e :=
  review_iff check_6b7cfa451e48_25 e
example : tests check_6b7cfa451e48_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第四十九条（节选）　项目承担者无正当理由未履行成果转化义务的，项目主管部门可以在技术市场信息网络平台上发布，并依照约定许可他人实施。
条件授权分支核对
-/
def check_ff3556877d73_49 : Rule := ⟨"项目承担者无正当理由未履行成果转化义务的", .caseFact, "项目主管部门", .permission, "在技术市场信息网络平台上发布，并依照约定许可他人实施"⟩
theorem rule_ff3556877d73_49 (e : Evidence) :
    favorable (review check_ff3556877d73_49 e) ↔ supported check_ff3556877d73_49 e :=
  review_iff check_ff3556877d73_49 e
example : tests check_ff3556877d73_49 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
