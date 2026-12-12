import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第三十二条（节选）　经海事管理机构调解，当事人未达成协议或者调解书生效后不履行的，当事人可以向人民法院提起民事诉讼。
条件授权分支核对
-/
def check_2916068213cd_32 : Rule := ⟨"经海事管理机构调解，当事人未达成协议或者调解书生效后不履行的", .caseFact, "当事人", .permission, "向人民法院提起民事诉讼"⟩
theorem rule_2916068213cd_32 (e : Evidence) :
    favorable (review check_2916068213cd_32 e) ↔ supported check_2916068213cd_32 e :=
  review_iff check_2916068213cd_32 e
example : tests check_2916068213cd_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第十四条（节选）　乡镇人民代表大会会议审查和批准本级财政预算、预算执行情况的报告、本级财政预算的调整方案和本级决算时，应当对预算安排的合法性、完整性、可行性，以及政府债务、国有资产管理、上级财政转移支付资金的使用、支出政策实施情况和重点支出、重大投资项目安排等进行重点审查。
当时履责分支核对
-/
def check_42ec4a660a56_14 : Rule := ⟨"乡镇人民代表大会会议审查和批准本级财政预算、预算执行情况的报告、本级财政预算的调整方案和本级决算时", .atEvent, "", .duty, "对预算安排的合法性、完整性、可行性，以及政府债务、国有资产管理、上级财政转移支付资金的使用、支出政策实施情况和重点支出、重大投资项目安排等进行重点审查"⟩
theorem rule_42ec4a660a56_14 (e : Evidence) :
    favorable (review check_42ec4a660a56_14 e) ↔ supported check_42ec4a660a56_14 e :=
  review_iff check_42ec4a660a56_14 e
example : tests check_42ec4a660a56_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第九条（节选）　乡镇人民代表大会举行会议前，应当将预算草案、决算草案分送代表，并采用多种形式，组织代表听取选民和社会各界的意见。
事前履责分支核对
-/
def check_a3165bd450e6_9 : Rule := ⟨"乡镇人民代表大会举行会议前", .before, "", .duty, "将预算草案、决算草案分送代表，并采用多种形式，组织代表听取选民和社会各界的意见"⟩
theorem rule_a3165bd450e6_9 (e : Evidence) :
    favorable (review check_a3165bd450e6_9 e) ↔ supported check_a3165bd450e6_9 e :=
  review_iff check_a3165bd450e6_9 e
example : tests check_a3165bd450e6_9 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第三十条（节选）　乡镇人民代表大会举行会议时，代表就预算草案、决算草案和有关财政管理问题依法提出询问或者质询的，乡镇人民政府或者财政机构应当作出答复。
条件履责分支核对
-/
def check_a3165bd450e6_30 : Rule := ⟨"乡镇人民代表大会举行会议时，代表就预算草案、决算草案和有关财政管理问题依法提出询问或者质询的", .caseFact, "乡镇人民政府或者财政机构", .duty, "作出答复"⟩
theorem rule_a3165bd450e6_30 (e : Evidence) :
    favorable (review check_a3165bd450e6_30 e) ↔ supported check_a3165bd450e6_30 e :=
  review_iff check_a3165bd450e6_30 e
example : tests check_a3165bd450e6_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第二十一条（节选）　常务委员会会议审议省人民政府、省监察委员会、省高级人民法院、省人民检察院有关议题时，相关单位应当安排单位负责人到会听取意见，回答常务委员会组成人员的询问。
当时履责分支核对
-/
def check_6c4c3da238b9_21 : Rule := ⟨"常务委员会会议审议省人民政府、省监察委员会、省高级人民法院、省人民检察院有关议题时", .atEvent, "相关单位", .duty, "安排单位负责人到会听取意见，回答常务委员会组成人员的询问"⟩
theorem rule_6c4c3da238b9_21 (e : Evidence) :
    favorable (review check_6c4c3da238b9_21 e) ↔ supported check_6c4c3da238b9_21 e :=
  review_iff check_6c4c3da238b9_21 e
example : tests check_6c4c3da238b9_21 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第四十三条（节选）　行政执法人员在进入企业开展执法检查前，应当扫描湖南营商码进行检查登记，并将行政执法检查的过程、结果等信息进行记录，主动接受被检查对象的评价和监督。
事前履责分支核对
-/
def check_383ee5cc2574_43 : Rule := ⟨"行政执法人员在进入企业开展执法检查前", .before, "", .duty, "扫描湖南营商码进行检查登记，并将行政执法检查的过程、结果等信息进行记录，主动接受被检查对象的评价和监督"⟩
theorem rule_383ee5cc2574_43 (e : Evidence) :
    favorable (review check_383ee5cc2574_43 e) ↔ supported check_383ee5cc2574_43 e :=
  review_iff check_383ee5cc2574_43 e
example : tests check_383ee5cc2574_43 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第十二条（节选）　学生存在严重心理问题，符合休学规定申请休学的，学生休学期间，学校应当与学生父母或者其他监护人沟通学生相关情况，做好心理健康工作衔接；
期间履责分支核对
-/
def check_f33475c3527e_12 : Rule := ⟨"学生存在严重心理问题，符合休学规定申请休学的，学生休学期间", .during, "学校", .duty, "与学生父母或者其他监护人沟通学生相关情况，做好心理健康工作衔接"⟩
theorem rule_f33475c3527e_12 (e : Evidence) :
    favorable (review check_f33475c3527e_12 e) ↔ supported check_f33475c3527e_12 e :=
  review_iff check_f33475c3527e_12 e
example : tests check_f33475c3527e_12 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第十四条（节选）　建设项目竣工验收时，达不到农业环境保护方案要求的，不得通过验收。
条件禁令分支核对
-/
def check_0da9261f43f9_14 : Rule := ⟨"建设项目竣工验收时，达不到农业环境保护方案要求的", .caseFact, "", .ban, "通过验收"⟩
theorem rule_0da9261f43f9_14 (e : Evidence) :
    favorable (review check_0da9261f43f9_14 e) ↔ supported check_0da9261f43f9_14 e :=
  review_iff check_0da9261f43f9_14 e
example : tests check_0da9261f43f9_14 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第二十一条（节选）　国民经济和社会发展计划、预算经人民代表大会批准后，在执行过程中需要作部分调整的，县级以上人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件履责分支核对
-/
def check_937e2cef25da_21 : Rule := ⟨"国民经济和社会发展计划、预算经人民代表大会批准后，在执行过程中需要作部分调整的", .caseFact, "县级以上人民政府", .duty, "将调整方案提请本级人民代表大会常务委员会审查和批准"⟩
theorem rule_937e2cef25da_21 (e : Evidence) :
    favorable (review check_937e2cef25da_21 e) ↔ supported check_937e2cef25da_21 e :=
  review_iff check_937e2cef25da_21 e
example : tests check_937e2cef25da_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第四十五条（节选）　县级以上人民代表大会常务委员会审议议案和有关报告时，本级人民政府或者有关部门、监察委员会、人民法院、人民检察院应当派有关负责人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_937e2cef25da_45 : Rule := ⟨"县级以上人民代表大会常务委员会审议议案和有关报告时", .atEvent, "本级人民政府或者有关部门、监察委员会、人民法院、人民检察院", .duty, "派有关负责人到会，听取意见，回答询问"⟩
theorem rule_937e2cef25da_45 (e : Evidence) :
    favorable (review check_937e2cef25da_45 e) ↔ supported check_937e2cef25da_45 e :=
  review_iff check_937e2cef25da_45 e
example : tests check_937e2cef25da_45 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第二十条（节选）　建设项目需要用地的，在可行性研究论证时，必须由土地行政主管部门依据土地利用总体规划、土地利用年度计划和建设用地标准对建设用地有关事项进行审查并提出意见。
当时履责分支核对
-/
def check_7d17c1adf523_20 : Rule := ⟨"建设项目需要用地的，在可行性研究论证时", .atEvent, "", .duty, "由土地行政主管部门依据土地利用总体规划、土地利用年度计划和建设用地标准对建设用地有关事项进行审查并提出意见"⟩
theorem rule_7d17c1adf523_20 (e : Evidence) :
    favorable (review check_7d17c1adf523_20 e) ↔ supported check_7d17c1adf523_20 e :=
  review_iff check_7d17c1adf523_20 e
example : tests check_7d17c1adf523_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第十四条（节选）　承包经营基本农田的单位或者个人连续两年弃耕抛荒的，原发包单位应当终止承包合同，收回发包的基本农田，并组织恢复耕种。
条件履责分支核对
-/
def check_4dcc74973216_14 : Rule := ⟨"承包经营基本农田的单位或者个人连续两年弃耕抛荒的", .caseFact, "原发包单位", .duty, "终止承包合同，收回发包的基本农田，并组织恢复耕种"⟩
theorem rule_4dcc74973216_14 (e : Evidence) :
    favorable (review check_4dcc74973216_14 e) ↔ supported check_4dcc74973216_14 e :=
  review_iff check_4dcc74973216_14 e
example : tests check_4dcc74973216_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第二十六条（节选）　各级人民政府在安排用于移民后期扶持项目的资金时，应当优先考虑本条例实施以前已建成的大中型水库库区中的移民贫困地区。
当时履责分支核对
-/
def check_154248f7cd84_26 : Rule := ⟨"各级人民政府在安排用于移民后期扶持项目的资金时", .atEvent, "", .duty, "优先考虑本条例实施以前已建成的大中型水库库区中的移民贫困地区"⟩
theorem rule_154248f7cd84_26 (e : Evidence) :
    favorable (review check_154248f7cd84_26 e) ↔ supported check_154248f7cd84_26 e :=
  review_iff check_154248f7cd84_26 e
example : tests check_154248f7cd84_26 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第八条（节选）　未成年学生父母或者其他监护人因外出务工或者其他原因不能履行监护职责的，应当依法委托有监护能力的其他成年人代为监护，将委托情况告知学校，并保持与受托监护人、学生、学校的联系。
条件履责分支核对
-/
def check_9d2f422ff47c_8 : Rule := ⟨"未成年学生父母或者其他监护人因外出务工或者其他原因不能履行监护职责的", .caseFact, "", .duty, "依法委托有监护能力的其他成年人代为监护，将委托情况告知学校，并保持与受托监护人、学生、学校的联系"⟩
theorem rule_9d2f422ff47c_8 (e : Evidence) :
    favorable (review check_9d2f422ff47c_8 e) ↔ supported check_9d2f422ff47c_8 e :=
  review_iff check_9d2f422ff47c_8 e
example : tests check_9d2f422ff47c_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第九条（节选）　宗教团体开展宗教文化学术研究和交流时，应当深入挖掘教义教规中有利于社会和谐、时代进步、健康文明的内容，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释。
当时履责分支核对
-/
def check_39a4b2aab65b_9 : Rule := ⟨"宗教团体开展宗教文化学术研究和交流时", .atEvent, "", .duty, "深入挖掘教义教规中有利于社会和谐、时代进步、健康文明的内容，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释"⟩
theorem rule_39a4b2aab65b_9 (e : Evidence) :
    favorable (review check_39a4b2aab65b_9 e) ↔ supported check_39a4b2aab65b_9 e :=
  review_iff check_39a4b2aab65b_9 e
example : tests check_39a4b2aab65b_9 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第十一条（节选）　利用财政资金设立应用类科技项目和其他相关科技项目的，有关行政部门、管理机构应当完善科研组织管理方式，以相关行业、企业需求为主导制定相关科技规划、计划和项目指南。
条件履责分支核对
-/
def check_47414119b925_11 : Rule := ⟨"利用财政资金设立应用类科技项目和其他相关科技项目的", .caseFact, "有关行政部门、管理机构", .duty, "完善科研组织管理方式，以相关行业、企业需求为主导制定相关科技规划、计划和项目指南"⟩
theorem rule_47414119b925_11 (e : Evidence) :
    favorable (review check_47414119b925_11 e) ↔ supported check_47414119b925_11 e :=
  review_iff check_47414119b925_11 e
example : tests check_47414119b925_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第十七条（节选）　推介、承接科技成果转化项目成功的，县级以上人民政府可以按照认定登记的技术合同确定的实际成交额或者科技成果作价投资的一定比例，对有关单位给予支持。
条件授权分支核对
-/
def check_47414119b925_17 : Rule := ⟨"推介、承接科技成果转化项目成功的", .caseFact, "县级以上人民政府", .permission, "按照认定登记的技术合同确定的实际成交额或者科技成果作价投资的一定比例，对有关单位给予支持"⟩
theorem rule_47414119b925_17 (e : Evidence) :
    favorable (review check_47414119b925_17 e) ↔ supported check_47414119b925_17 e :=
  review_iff check_47414119b925_17 e
example : tests check_47414119b925_17 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第十条（节选）　机关、学校和其他企业事业单位在确保正常工作、教学、生产秩序的前提下，向社会免费或者优惠开放所属文化、体育、科普设施的，有关人民政府应当给予适当补助。
条件履责分支核对
-/
def check_09ac27ab7732_10 : Rule := ⟨"机关、学校和其他企业事业单位在确保正常工作、教学、生产秩序的前提下，向社会免费或者优惠开放所属文化、体育、科普设施的", .caseFact, "有关人民政府", .duty, "给予适当补助"⟩
theorem rule_09ac27ab7732_10 (e : Evidence) :
    favorable (review check_09ac27ab7732_10 e) ↔ supported check_09ac27ab7732_10 e :=
  review_iff check_09ac27ab7732_10 e
example : tests check_09ac27ab7732_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第三十一条（节选）　公路监督检查人员执行公务时，应当佩戴标志，出示行政执法证件，文明执法。
当时履责分支核对
-/
def check_34628f8b2e6d_31 : Rule := ⟨"公路监督检查人员执行公务时", .atEvent, "", .duty, "佩戴标志，出示行政执法证件，文明执法"⟩
theorem rule_34628f8b2e6d_31 (e : Evidence) :
    favorable (review check_34628f8b2e6d_31 e) ↔ supported check_34628f8b2e6d_31 e :=
  review_iff check_34628f8b2e6d_31 e
example : tests check_34628f8b2e6d_31 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第二条（节选）　台湾同胞以其设在其他国家或者地区的公司、企业或者其他经济组织作为投资者来本省投资的，可以比照适用本办法。
条件授权分支核对
-/
def check_48b801e6f720_2 : Rule := ⟨"台湾同胞以其设在其他国家或者地区的公司、企业或者其他经济组织作为投资者来本省投资的", .caseFact, "", .permission, "比照适用本办法"⟩
theorem rule_48b801e6f720_2 (e : Evidence) :
    favorable (review check_48b801e6f720_2 e) ↔ supported check_48b801e6f720_2 e :=
  review_iff check_48b801e6f720_2 e
example : tests check_48b801e6f720_2 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第十一条（节选）　对暂时不利用或者不能利用的，应当按照国家有关标准建设贮存设施、场所，安全分类存放，或者及时进行无害化处置。
条件履责分支核对
-/
def check_fc4674586c53_11 : Rule := ⟨"对暂时不利用或者不能利用的", .caseFact, "", .duty, "按照国家有关标准建设贮存设施、场所，安全分类存放，或者及时进行无害化处置"⟩
theorem rule_fc4674586c53_11 (e : Evidence) :
    favorable (review check_fc4674586c53_11 e) ↔ supported check_fc4674586c53_11 e :=
  review_iff check_fc4674586c53_11 e
example : tests check_fc4674586c53_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第二十条（节选）　情节严重的，工会应当提请有关部门依法处理或者支持职工依法向人民法院提起诉讼。
条件履责分支核对
-/
def check_5b42be4ab311_20 : Rule := ⟨"情节严重的", .caseFact, "工会", .duty, "提请有关部门依法处理或者支持职工依法向人民法院提起诉讼"⟩
theorem rule_5b42be4ab311_20 (e : Evidence) :
    favorable (review check_5b42be4ab311_20 e) ↔ supported check_5b42be4ab311_20 e :=
  review_iff check_5b42be4ab311_20 e
example : tests check_5b42be4ab311_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第二十一条（节选）　归侨、侨眷申请自费出境学习、讲学的，所在单位和有关部门应当提供便利，并按照国家规定的期限保留其公职或者学籍。
条件履责分支核对
-/
def check_b1fc0502039e_21 : Rule := ⟨"归侨、侨眷申请自费出境学习、讲学的", .caseFact, "所在单位和有关部门", .duty, "提供便利，并按照国家规定的期限保留其公职或者学籍"⟩
theorem rule_b1fc0502039e_21 (e : Evidence) :
    favorable (review check_b1fc0502039e_21 e) ↔ supported check_b1fc0502039e_21 e :=
  review_iff check_b1fc0502039e_21 e
example : tests check_b1fc0502039e_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第三十七条（节选）　中标人确定后，招标人应当向中标人发出中标通知书，同时通知未中标人，并与中标人在三十日内按照招标文件和中标人的投标文件签订合同。
事后履责分支核对
-/
def check_4067b4996b07_37 : Rule := ⟨"中标人确定后", .after, "招标人", .duty, "向中标人发出中标通知书，同时通知未中标人，并与中标人在三十日内按照招标文件和中标人的投标文件签订合同"⟩
theorem rule_4067b4996b07_37 (e : Evidence) :
    favorable (review check_4067b4996b07_37 e) ↔ supported check_4067b4996b07_37 e :=
  review_iff check_4067b4996b07_37 e
example : tests check_4067b4996b07_37 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第八条（节选）　在气象探测环境保护范围内，农民使用农村集体土地修建住宅及其他建（构）筑物的，县（市、区）人民政府在办理有关审批手续时，应当事先征求所在地县（市、区）气象主管机构的意见，以免影响气象探测。
当时履责分支核对
-/
def check_33a8cb61dc35_8 : Rule := ⟨"在气象探测环境保护范围内，农民使用农村集体土地修建住宅及其他建（构）筑物的，县（市、区）人民政府在办理有关审批手续时", .atEvent, "", .duty, "事先征求所在地县（市、区）气象主管机构的意见，以免影响气象探测"⟩
theorem rule_33a8cb61dc35_8 (e : Evidence) :
    favorable (review check_33a8cb61dc35_8 e) ↔ supported check_33a8cb61dc35_8 e :=
  review_iff check_33a8cb61dc35_8 e
example : tests check_33a8cb61dc35_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第七条（节选）　对赡养人不履行赡养义务，或者赡养人之间相互推诿以及家庭成员侵害老年人合法权益的，村民委员会、居民委员会、老年人组织以及志愿者组织可以进行调解，或者支持、协助老年人向人民法院起诉。
条件授权分支核对
-/
def check_7771e2965c12_7 : Rule := ⟨"对赡养人不履行赡养义务，或者赡养人之间相互推诿以及家庭成员侵害老年人合法权益的", .caseFact, "村民委员会、居民委员会、老年人组织以及志愿者组织", .permission, "进行调解，或者支持、协助老年人向人民法院起诉"⟩
theorem rule_7771e2965c12_7 (e : Evidence) :
    favorable (review check_7771e2965c12_7 e) ↔ supported check_7771e2965c12_7 e :=
  review_iff check_7771e2965c12_7 e
example : tests check_7771e2965c12_7 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第二十一条（节选）　刑罚执行完毕的未成年人无家可归，或者无法查明其父母或者其他监护人的，原执行机关应当及时与未成年人住所地的民政、司法行政部门或者城市居民委员会、农村村民委员会、未成年人父母所在单位取得联系，对未成年人进行妥善安排。
条件履责分支核对
-/
def check_edab4d55ca21_21 : Rule := ⟨"刑罚执行完毕的未成年人无家可归，或者无法查明其父母或者其他监护人的", .caseFact, "原执行机关", .duty, "及时与未成年人住所地的民政、司法行政部门或者城市居民委员会、农村村民委员会、未成年人父母所在单位取得联系，对未成年人进行妥善安排"⟩
theorem rule_edab4d55ca21_21 (e : Evidence) :
    favorable (review check_edab4d55ca21_21 e) ↔ supported check_edab4d55ca21_21 e :=
  review_iff check_edab4d55ca21_21 e
example : tests check_edab4d55ca21_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第八条（节选）　审计机关依法作出的审计结论能够满足其他监督检查部门履行职责需要的，其他监督检查部门应当加以利用，避免重复检查。
条件履责分支核对
-/
def check_eea4adf1c38c_8 : Rule := ⟨"审计机关依法作出的审计结论能够满足其他监督检查部门履行职责需要的", .caseFact, "其他监督检查部门", .duty, "加以利用，避免重复检查"⟩
theorem rule_eea4adf1c38c_8 (e : Evidence) :
    favorable (review check_eea4adf1c38c_8 e) ↔ supported check_eea4adf1c38c_8 e :=
  review_iff check_eea4adf1c38c_8 e
example : tests check_eea4adf1c38c_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第二十八条（节选）　制止无效的，可以通知对被审计单位资金拨付负有管理职责或者对其资金使用负有监督职责的部门，暂停拨付与违反国家规定的财政、财务收支行为直接有关的款项；
条件授权分支核对
-/
def check_eea4adf1c38c_28 : Rule := ⟨"制止无效的", .caseFact, "", .permission, "通知对被审计单位资金拨付负有管理职责或者对其资金使用负有监督职责的部门，暂停拨付与违反国家规定的财政、财务收支行为直接有关的款项"⟩
theorem rule_eea4adf1c38c_28 (e : Evidence) :
    favorable (review check_eea4adf1c38c_28 e) ↔ supported check_eea4adf1c38c_28 e :=
  review_iff check_eea4adf1c38c_28 e
example : tests check_eea4adf1c38c_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文节选
第二十条（节选）　从事小型农田水利以外的其他工程建设，确实无法避免占用原有灌溉水源、灌排工程设施，或者影响原有灌溉水源、危害渠道及河道稳定和行洪的，建设单位或者个人应当采取相应补救措施；
条件履责分支核对
-/
def check_1dfa1eef3b32_20 : Rule := ⟨"从事小型农田水利以外的其他工程建设，确实无法避免占用原有灌溉水源、灌排工程设施，或者影响原有灌溉水源、危害渠道及河道稳定和行洪的", .caseFact, "建设单位或者个人", .duty, "采取相应补救措施"⟩
theorem rule_1dfa1eef3b32_20 (e : Evidence) :
    favorable (review check_1dfa1eef3b32_20 e) ↔ supported check_1dfa1eef3b32_20 e :=
  review_iff check_1dfa1eef3b32_20 e
example : tests check_1dfa1eef3b32_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文节选
第十七条（节选）　劳动者申请劳动争议仲裁、提起诉讼时，需要使用工会实施劳动法律监督获取的有关资料的，工会应当依法提供。
条件履责分支核对
-/
def check_e849a244c811_17 : Rule := ⟨"劳动者申请劳动争议仲裁、提起诉讼时，需要使用工会实施劳动法律监督获取的有关资料的", .caseFact, "工会", .duty, "依法提供"⟩
theorem rule_e849a244c811_17 (e : Evidence) :
    favorable (review check_e849a244c811_17 e) ↔ supported check_e849a244c811_17 e :=
  review_iff check_e849a244c811_17 e
example : tests check_e849a244c811_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第十一条（节选）　取得工程建设资质等级证书的单位或者个人，符合国家和省规定的资质升级条件的，可以向住房和城乡建设行政管理部门申请晋升资质等级；
条件授权分支核对
-/
def check_67368b9b6757_11 : Rule := ⟨"取得工程建设资质等级证书的单位或者个人，符合国家和省规定的资质升级条件的", .caseFact, "", .permission, "向住房和城乡建设行政管理部门申请晋升资质等级"⟩
theorem rule_67368b9b6757_11 (e : Evidence) :
    favorable (review check_67368b9b6757_11 e) ↔ supported check_67368b9b6757_11 e :=
  review_iff check_67368b9b6757_11 e
example : tests check_67368b9b6757_11 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第二十四条（节选）　建设单位将工程项目管理工作委托监理单位代理的，应当与监理单位签订委托监理合同，明确监理的权限和责任。
条件履责分支核对
-/
def check_67368b9b6757_24 : Rule := ⟨"建设单位将工程项目管理工作委托监理单位代理的", .caseFact, "", .duty, "与监理单位签订委托监理合同，明确监理的权限和责任"⟩
theorem rule_67368b9b6757_24 (e : Evidence) :
    favorable (review check_67368b9b6757_24 e) ↔ supported check_67368b9b6757_24 e :=
  review_iff check_67368b9b6757_24 e
example : tests check_67368b9b6757_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第二十五条（节选）　不愿通过协商、调解解决或者协商、调解不成的，可以依据合同中的仲裁条款或者事后达成的书面仲裁协议，向仲裁机构申请仲裁。
条件授权分支核对
-/
def check_67368b9b6757_25 : Rule := ⟨"不愿通过协商、调解解决或者协商、调解不成的", .caseFact, "", .permission, "依据合同中的仲裁条款或者事后达成的书面仲裁协议，向仲裁机构申请仲裁"⟩
theorem rule_67368b9b6757_25 (e : Evidence) :
    favorable (review check_67368b9b6757_25 e) ↔ supported check_67368b9b6757_25 e :=
  review_iff check_67368b9b6757_25 e
example : tests check_67368b9b6757_25 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第二十条（节选）　建设项目业主将整个建设项目的勘察设计业务分别发包给几个勘察设计单位时，必须选定其中一个单位作为主体勘察设计单位，负责对整个建设项目勘察设计的总体协调。
当时履责分支核对
-/
def check_3a45e4edce13_20 : Rule := ⟨"建设项目业主将整个建设项目的勘察设计业务分别发包给几个勘察设计单位时", .atEvent, "", .duty, "选定其中一个单位作为主体勘察设计单位，负责对整个建设项目勘察设计的总体协调"⟩
theorem rule_3a45e4edce13_20 (e : Evidence) :
    favorable (review check_3a45e4edce13_20 e) ↔ supported check_3a45e4edce13_20 e :=
  review_iff check_3a45e4edce13_20 e
example : tests check_3a45e4edce13_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第四十条（节选）　大型复杂的工程或者建设项目业主有要求的，设计单位应当与建设项目业主签订技术服务合同，派驻施工现场设计代表，提供相应服务。
条件履责分支核对
-/
def check_3a45e4edce13_40 : Rule := ⟨"大型复杂的工程或者建设项目业主有要求的", .caseFact, "设计单位", .duty, "与建设项目业主签订技术服务合同，派驻施工现场设计代表，提供相应服务"⟩
theorem rule_3a45e4edce13_40 (e : Evidence) :
    favorable (review check_3a45e4edce13_40 e) ↔ supported check_3a45e4edce13_40 e :=
  review_iff check_3a45e4edce13_40 e
example : tests check_3a45e4edce13_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第二十七条（节选）　施工总承包单位或者施工专业承包单位按照国家和省规定实行建筑劳务分包的，应当分包给具有相应资质的建筑劳务分包单位，签订分包合同，明确双方的建设工程质量和安全生产责任。
条件履责分支核对
-/
def check_c7d028f60503_27 : Rule := ⟨"施工总承包单位或者施工专业承包单位按照国家和省规定实行建筑劳务分包的", .caseFact, "", .duty, "分包给具有相应资质的建筑劳务分包单位，签订分包合同，明确双方的建设工程质量和安全生产责任"⟩
theorem rule_c7d028f60503_27 (e : Evidence) :
    favorable (review check_c7d028f60503_27 e) ↔ supported check_c7d028f60503_27 e :=
  review_iff check_c7d028f60503_27 e
example : tests check_c7d028f60503_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第三十四条（节选）　义务兵家属享受优待金后，生活仍确有困难的，县（市、区）人民政府应当给予补助。
条件履责分支核对
-/
def check_aee67845f267_34 : Rule := ⟨"义务兵家属享受优待金后，生活仍确有困难的", .caseFact, "县（市、区）人民政府", .duty, "给予补助"⟩
theorem rule_aee67845f267_34 (e : Evidence) :
    favorable (review check_aee67845f267_34 e) ↔ supported check_aee67845f267_34 e :=
  review_iff check_aee67845f267_34 e
example : tests check_aee67845f267_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第九条（节选）　县级以上人民政府在编制预算时，应当安排一定数量的专项资金，扶持散居少数民族发展经济社会事业。
当时履责分支核对
-/
def check_1f3a8252a692_9 : Rule := ⟨"县级以上人民政府在编制预算时", .atEvent, "", .duty, "安排一定数量的专项资金，扶持散居少数民族发展经济社会事业"⟩
theorem rule_1f3a8252a692_9 (e : Evidence) :
    favorable (review check_1f3a8252a692_9 e) ↔ supported check_1f3a8252a692_9 e :=
  review_iff check_1f3a8252a692_9 e
example : tests check_1f3a8252a692_9 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第十九条（节选）　架设输电线路、通讯线路、旅游索道和铺设管道等，确需采伐林木的，应当事先依法申请林木采伐许可证；
条件履责分支核对
-/
def check_fd04f3864540_19 : Rule := ⟨"架设输电线路、通讯线路、旅游索道和铺设管道等，确需采伐林木的", .caseFact, "", .duty, "事先依法申请林木采伐许可证"⟩
theorem rule_fd04f3864540_19 (e : Evidence) :
    favorable (review check_fd04f3864540_19 e) ↔ supported check_fd04f3864540_19 e :=
  review_iff check_fd04f3864540_19 e
example : tests check_fd04f3864540_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第十八条（节选）　确需占用和征收林地的，应当避免或者减少对森林风景、生态环境以及旅游活动的影响，并依法办理林地使用审批手续。
条件履责分支核对
-/
def check_38973eedc423_18 : Rule := ⟨"确需占用和征收林地的", .caseFact, "", .duty, "避免或者减少对森林风景、生态环境以及旅游活动的影响，并依法办理林地使用审批手续"⟩
theorem rule_38973eedc423_18 (e : Evidence) :
    favorable (review check_38973eedc423_18 e) ↔ supported check_38973eedc423_18 e :=
  review_iff check_38973eedc423_18 e
example : tests check_38973eedc423_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第三十条（节选）　按照国家规定和本条例的要求，需要对规划进行修订或者局部调整的，市人民政府在按照有关规定办理审批手续前，应当提请同级人民代表大会常务委员会审议。
事前履责分支核对
-/
def check_74947b0dd3d5_30 : Rule := ⟨"按照国家规定和本条例的要求，需要对规划进行修订或者局部调整的，市人民政府在按照有关规定办理审批手续前", .before, "", .duty, "提请同级人民代表大会常务委员会审议"⟩
theorem rule_74947b0dd3d5_30 (e : Evidence) :
    favorable (review check_74947b0dd3d5_30 e) ↔ supported check_74947b0dd3d5_30 e :=
  review_iff check_74947b0dd3d5_30 e
example : tests check_74947b0dd3d5_30 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第十八条（节选）　航班发生延误时，机场运营机构、航空运输企业以及其他有关驻场单位应当共同为旅客和货主提供服务，及时通告相关信息；
当时履责分支核对
-/
def check_98fe292538e0_18 : Rule := ⟨"航班发生延误时", .atEvent, "机场运营机构、航空运输企业以及其他有关驻场单位", .duty, "共同为旅客和货主提供服务，及时通告相关信息"⟩
theorem rule_98fe292538e0_18 (e : Evidence) :
    favorable (review check_98fe292538e0_18 e) ↔ supported check_98fe292538e0_18 e :=
  review_iff check_98fe292538e0_18 e
example : tests check_98fe292538e0_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第十一条（节选）　水能资源开发利用项目需要移民、占用农村集体经济组织土地的，应当编报移民安置、土地补偿规划，严格执行国家有关安置补偿规定。
条件履责分支核对
-/
def check_f565fc4ebdf5_11 : Rule := ⟨"水能资源开发利用项目需要移民、占用农村集体经济组织土地的", .caseFact, "", .duty, "编报移民安置、土地补偿规划，严格执行国家有关安置补偿规定"⟩
theorem rule_f565fc4ebdf5_11 (e : Evidence) :
    favorable (review check_f565fc4ebdf5_11 e) ↔ supported check_f565fc4ebdf5_11 e :=
  review_iff check_f565fc4ebdf5_11 e
example : tests check_f565fc4ebdf5_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第六十一条（节选）　经营者违反本条例规定，侵害消费者合法权益的，应当依法承担民事责任。
条件履责分支核对
-/
def check_9719d3949c56_61 : Rule := ⟨"经营者违反本条例规定，侵害消费者合法权益的", .caseFact, "", .duty, "依法承担民事责任"⟩
theorem rule_9719d3949c56_61 (e : Evidence) :
    favorable (review check_9719d3949c56_61 e) ↔ supported check_9719d3949c56_61 e :=
  review_iff check_9719d3949c56_61 e
example : tests check_9719d3949c56_61 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第十四条（节选）　不具备本条例第十二条、第十三条规定条件的，不得从事燃气生产经营活动。
条件禁令分支核对
-/
def check_f34796336f02_14 : Rule := ⟨"不具备本条例第十二条、第十三条规定条件的", .caseFact, "", .ban, "从事燃气生产经营活动"⟩
theorem rule_f34796336f02_14 (e : Evidence) :
    favorable (review check_f34796336f02_14 e) ↔ supported check_f34796336f02_14 e :=
  review_iff check_f34796336f02_14 e
example : tests check_f34796336f02_14 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第十七条（节选）　电力行政主管部门按照《电力设施保护条例》的规定，批准在电力设施保护区实施作业的事项时，应当征求相关电力设施所有人或者管理人的意见。
当时履责分支核对
-/
def check_bde946273f03_17 : Rule := ⟨"电力行政主管部门按照《电力设施保护条例》的规定，批准在电力设施保护区实施作业的事项时", .atEvent, "", .duty, "征求相关电力设施所有人或者管理人的意见"⟩
theorem rule_bde946273f03_17 (e : Evidence) :
    favorable (review check_bde946273f03_17 e) ↔ supported check_bde946273f03_17 e :=
  review_iff check_bde946273f03_17 e
example : tests check_bde946273f03_17 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第十一条（节选）　行政事业性收费单位需要增加收费项目或者提高收费标准的，应当按本条例第八条、第九条、第十条的规定重新报批。
条件履责分支核对
-/
def check_0e36a742b807_11 : Rule := ⟨"行政事业性收费单位需要增加收费项目或者提高收费标准的", .caseFact, "", .duty, "按本条例第八条、第九条、第十条的规定重新报批"⟩
theorem rule_0e36a742b807_11 (e : Evidence) :
    favorable (review check_0e36a742b807_11 e) ↔ supported check_0e36a742b807_11 e :=
  review_iff check_0e36a742b807_11 e
example : tests check_0e36a742b807_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第十七条（节选）　因见义勇为死亡人员，符合烈士条件的，应当追认为烈士。
条件履责分支核对
-/
def check_8e02ce192b2c_17 : Rule := ⟨"因见义勇为死亡人员，符合烈士条件的", .caseFact, "", .duty, "追认为烈士"⟩
theorem rule_8e02ce192b2c_17 (e : Evidence) :
    favorable (review check_8e02ce192b2c_17 e) ↔ supported check_8e02ce192b2c_17 e :=
  review_iff check_8e02ce192b2c_17 e
example : tests check_8e02ce192b2c_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第二十二条（节选）　见义勇为人员主张因见义勇为行为产生的民事权益，需要法律援助的，当地法律援助机构应当提供法律援助。
条件履责分支核对
-/
def check_8e02ce192b2c_22 : Rule := ⟨"见义勇为人员主张因见义勇为行为产生的民事权益，需要法律援助的", .caseFact, "当地法律援助机构", .duty, "提供法律援助"⟩
theorem rule_8e02ce192b2c_22 (e : Evidence) :
    favorable (review check_8e02ce192b2c_22 e) ↔ supported check_8e02ce192b2c_22 e :=
  review_iff check_8e02ce192b2c_22 e
example : tests check_8e02ce192b2c_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第八条（节选）　对规范性文件进行审查，发现存在与党中央重大决策部署不相符或者与国家重大改革方向不一致的，应当提出意见。
条件履责分支核对
-/
def check_2c926628545b_8 : Rule := ⟨"对规范性文件进行审查，发现存在与党中央重大决策部署不相符或者与国家重大改革方向不一致的", .caseFact, "", .duty, "提出意见"⟩
theorem rule_2c926628545b_8 (e : Evidence) :
    favorable (review check_2c926628545b_8 e) ↔ supported check_2c926628545b_8 e :=
  review_iff check_2c926628545b_8 e
example : tests check_2c926628545b_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101928dea7d131cf1
原文节选
第十一条（节选）　从事危险货物运输的，应当具备国家规定的许可条件，配备专职安全管理人员，遵守国家和省有关危险货物运输的安全管理规定。
条件履责分支核对
-/
def check_64b038802951_11 : Rule := ⟨"从事危险货物运输的", .caseFact, "", .duty, "具备国家规定的许可条件，配备专职安全管理人员，遵守国家和省有关危险货物运输的安全管理规定"⟩
theorem rule_64b038802951_11 (e : Evidence) :
    favorable (review check_64b038802951_11 e) ↔ supported check_64b038802951_11 e :=
  review_iff check_64b038802951_11 e
example : tests check_64b038802951_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第十一条（节选）　因经济和社会发展或者长株潭城市群区域内行政区划发生重大调整，需要对长株潭城市群区域规划修编的，省人民政府应当按照本条例第十条规定的程序组织修编。
条件履责分支核对
-/
def check_e14b7212c4f1_11 : Rule := ⟨"因经济和社会发展或者长株潭城市群区域内行政区划发生重大调整，需要对长株潭城市群区域规划修编的", .caseFact, "省人民政府", .duty, "按照本条例第十条规定的程序组织修编"⟩
theorem rule_e14b7212c4f1_11 (e : Evidence) :
    favorable (review check_e14b7212c4f1_11 e) ↔ supported check_e14b7212c4f1_11 e :=
  review_iff check_e14b7212c4f1_11 e
example : tests check_e14b7212c4f1_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
