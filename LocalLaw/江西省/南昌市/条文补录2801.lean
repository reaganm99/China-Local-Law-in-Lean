import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第十七条（节选）　市、县（区）人民政府应当鼓励和支持农贸市场开办者、场内经营者依法利用大数据、物联网、云计算、人工智能等现代信息技术，
鼓励支持职责核对
-/
def check_738bdd90df0a_17 : Rule := ⟨"市、县（区）人民政府", .combined, "鼓励和支持", "农贸市场开办者、场内经营者依法利用大数据、物联网、云计算、人工智能等现代信息技术"⟩
theorem rule_738bdd90df0a_17 (e : Evidence) :
    review check_738bdd90df0a_17 e = .met ↔ fulfilled check_738bdd90df0a_17 e :=
  met_iff check_738bdd90df0a_17 e
example : tests check_738bdd90df0a_17 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第十七条（节选）　军山湖保护范围内水产养殖实行生态养殖，进贤县农业行政主管部门应当指导养殖户科学确定水产养殖的品种、密度。
指导职责核对
-/
def check_ec0337586ab5_17 : Rule := ⟨"军山湖保护范围内水产养殖实行生态养殖，进贤县农业行政主管部门", .assistance, "指导", "养殖户科学确定水产养殖的品种、密度"⟩
theorem rule_ec0337586ab5_17 (e : Evidence) :
    review check_ec0337586ab5_17 e = .met ↔ fulfilled check_ec0337586ab5_17 e :=
  met_iff check_ec0337586ab5_17 e
example : tests check_ec0337586ab5_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第二十三条（节选）　进贤县水行政主管部门和有关部门以及沿湖乡、镇人民政府，应当加强对军山湖水资源、水产资源、国土资源、森林资源、野生动物资源等的保护，
加强工作力度核对
-/
def check_ec0337586ab5_23 : Rule := ⟨"进贤县水行政主管部门和有关部门以及沿湖乡、镇人民政府，", .strengthen, "加强", "对军山湖水资源、水产资源、国土资源、森林资源、野生动物资源等的保护"⟩
theorem rule_ec0337586ab5_23 (e : Evidence) :
    review check_ec0337586ab5_23 e = .met ↔ fulfilled check_ec0337586ab5_23 e :=
  met_iff check_ec0337586ab5_23 e
example : tests check_ec0337586ab5_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第四十一条（节选）　列入常务委员会会议议程的法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见。
听取职责核对
-/
def check_3147a4f1ca12_41 : Rule := ⟨"列入常务委员会会议议程的法规案，法制委员会、有关的专门委员会和常务委员会工作机构", .procedure, "听取", "各方面的意见"⟩
theorem rule_3147a4f1ca12_41 (e : Evidence) :
    review check_3147a4f1ca12_41 e = .met ↔ fulfilled check_3147a4f1ca12_41 e :=
  met_iff check_3147a4f1ca12_41 e
example : tests check_3147a4f1ca12_41 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第七条（节选）　市人民政府发展改革部门在计划编制过程中，应当邀请市人民代表大会财政经济委员会参加计划编制的工作会议，
邀请职责核对
-/
def check_16199372f0d1_7 : Rule := ⟨"市人民政府发展改革部门在计划编制过程中，", .procedure, "邀请", "市人民代表大会财政经济委员会参加计划编制的工作会议"⟩
theorem rule_16199372f0d1_7 (e : Evidence) :
    review check_16199372f0d1_7 e = .met ↔ fulfilled check_16199372f0d1_7 e :=
  met_iff check_16199372f0d1_7 e
example : tests check_16199372f0d1_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第九条（节选）　市人民代表大会财政经济委员会进行初步审查时，应当听取市人民政府有关部门、单位的情况介绍，
听取职责核对
-/
def check_16199372f0d1_9 : Rule := ⟨"市人民代表大会财政经济委员会进行初步审查时，", .procedure, "听取", "市人民政府有关部门、单位的情况介绍"⟩
theorem rule_16199372f0d1_9 (e : Evidence) :
    review check_16199372f0d1_9 e = .met ↔ fulfilled check_16199372f0d1_9 e :=
  met_iff check_16199372f0d1_9 e
example : tests check_16199372f0d1_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第二十五条（节选）　与主体工程同步建设的地下管线工程，主体工程建设单位应当统筹主体工程和地下管线工程建设，
统筹职责核对
-/
def check_34d68d0bc6cb_25 : Rule := ⟨"与主体工程同步建设的地下管线工程，主体工程建设单位", .coordination, "统筹", "主体工程和地下管线工程建设"⟩
theorem rule_34d68d0bc6cb_25 (e : Evidence) :
    review check_34d68d0bc6cb_25 e = .met ↔ fulfilled check_34d68d0bc6cb_25 e :=
  met_iff check_34d68d0bc6cb_25 e
example : tests check_34d68d0bc6cb_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第四十五条（节选）　相关部门和单位应当配合做好地下管线的普查工作。
配合职责核对
-/
def check_34d68d0bc6cb_45 : Rule := ⟨"相关部门和单位", .assistance, "配合", "做好地下管线的普查工作"⟩
theorem rule_34d68d0bc6cb_45 (e : Evidence) :
    review check_34d68d0bc6cb_45 e = .met ↔ fulfilled check_34d68d0bc6cb_45 e :=
  met_iff check_34d68d0bc6cb_45 e
example : tests check_34d68d0bc6cb_45 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第三十一条（节选）　市人民政府市容环境卫生主管部门应当参加环境卫生设施建设项目的选址、设计审查和竣工验收。
参加职责核对
-/
def check_839286ba6fc9_31 : Rule := ⟨"市人民政府市容环境卫生主管部门", .procedure, "参加", "环境卫生设施建设项目的选址、设计审查和竣工验收"⟩
theorem rule_839286ba6fc9_31 (e : Evidence) :
    review check_839286ba6fc9_31 e = .met ↔ fulfilled check_839286ba6fc9_31 e :=
  met_iff check_839286ba6fc9_31 e
example : tests check_839286ba6fc9_31 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第四十八条（节选）　市城市管理主管部门应当组织划定网格区域，
组织职责核对
-/
def check_9618c25b6bd6_48 : Rule := ⟨"市城市管理主管部门", .coordination, "组织", "划定网格区域"⟩
theorem rule_9618c25b6bd6_48 (e : Evidence) :
    review check_9618c25b6bd6_48 e = .met ↔ fulfilled check_9618c25b6bd6_48 e :=
  met_iff check_9618c25b6bd6_48 e
example : tests check_9618c25b6bd6_48 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第九条（节选）　民政、教育等部门以及新闻媒体应当加强居家养老服务宣传，
加强工作力度核对
-/
def check_4883b5fc2504_9 : Rule := ⟨"民政、教育等部门以及新闻媒体", .strengthen, "加强", "居家养老服务宣传"⟩
theorem rule_4883b5fc2504_9 (e : Evidence) :
    review check_4883b5fc2504_9 e = .met ↔ fulfilled check_4883b5fc2504_9 e :=
  met_iff check_4883b5fc2504_9 e
example : tests check_4883b5fc2504_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第三十七条（节选）　市、县（区）人民政府民政主管部门应当会同自然资源、建设、财政等部门定期对居家养老服务设施用房的配置及建设情况进行专项督查，
会同职责核对
-/
def check_4883b5fc2504_37 : Rule := ⟨"市、县（区）人民政府民政主管部门", .coordination, "会同", "自然资源、建设、财政等部门定期对居家养老服务设施用房的配置及建设情况进行专项督查"⟩
theorem rule_4883b5fc2504_37 (e : Evidence) :
    review check_4883b5fc2504_37 e = .met ↔ fulfilled check_4883b5fc2504_37 e :=
  met_iff check_4883b5fc2504_37 e
example : tests check_4883b5fc2504_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第二十二条（节选）　工业园区管理机构和企业应当配合生态环境主管部门的执法检查。
配合职责核对
-/
def check_6c695ef1562d_22 : Rule := ⟨"工业园区管理机构和企业", .assistance, "配合", "生态环境主管部门的执法检查"⟩
theorem rule_6c695ef1562d_22 (e : Evidence) :
    review check_6c695ef1562d_22 e = .met ↔ fulfilled check_6c695ef1562d_22 e :=
  met_iff check_6c695ef1562d_22 e
example : tests check_6c695ef1562d_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第三十三条（节选）　市、区（县）人民政府应当组织有关部门制定房屋安全事故应急抢险预案，
组织职责核对
-/
def check_b95c3b1f5bf4_33 : Rule := ⟨"市、区（县）人民政府", .coordination, "组织", "有关部门制定房屋安全事故应急抢险预案"⟩
theorem rule_b95c3b1f5bf4_33 (e : Evidence) :
    review check_b95c3b1f5bf4_33 e = .met ↔ fulfilled check_b95c3b1f5bf4_33 e :=
  met_iff check_b95c3b1f5bf4_33 e
example : tests check_b95c3b1f5bf4_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第三十四条（节选）　市、区（县）人民政府应当组织房产主管部门和其他有关部门以及街道办事处、镇（乡）人民政府定期开展房屋安全隐患排查工作。
组织职责核对
-/
def check_b95c3b1f5bf4_34 : Rule := ⟨"市、区（县）人民政府", .coordination, "组织", "房产主管部门和其他有关部门以及街道办事处、镇（乡）人民政府定期开展房屋安全隐患排查工作"⟩
theorem rule_b95c3b1f5bf4_34 (e : Evidence) :
    review check_b95c3b1f5bf4_34 e = .met ↔ fulfilled check_b95c3b1f5bf4_34 e :=
  met_iff check_b95c3b1f5bf4_34 e
example : tests check_b95c3b1f5bf4_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第三十九条（节选）　用于教育、卫生、文化、体育、商贸、旅游、交通、民政等用途的房屋，相关行业主管部门应当督促房屋使用安全责任人履行相关安全责任，
督促职责核对
-/
def check_b95c3b1f5bf4_39 : Rule := ⟨"用于教育、卫生、文化、体育、商贸、旅游、交通、民政等用途的房屋，相关行业主管部门", .procedure, "督促", "房屋使用安全责任人履行相关安全责任"⟩
theorem rule_b95c3b1f5bf4_39 (e : Evidence) :
    review check_b95c3b1f5bf4_39 e = .met ↔ fulfilled check_b95c3b1f5bf4_39 e :=
  met_iff check_b95c3b1f5bf4_39 e
example : tests check_b95c3b1f5bf4_39 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第十一条（节选）　散装水泥、预拌混凝土和预拌砂浆生产、运输企业，应当加强散装水泥、预拌混凝土和预拌砂浆的发放、运输计量管理，
加强工作力度核对
-/
def check_1f655f44a267_11 : Rule := ⟨"散装水泥、预拌混凝土和预拌砂浆生产、运输企业，", .strengthen, "加强", "散装水泥、预拌混凝土和预拌砂浆的发放、运输计量管理"⟩
theorem rule_1f655f44a267_11 (e : Evidence) :
    review check_1f655f44a267_11 e = .met ↔ fulfilled check_1f655f44a267_11 e :=
  met_iff check_1f655f44a267_11 e
example : tests check_1f655f44a267_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第十七条（节选）　散装水泥主管部门、散装水泥管理机构，应当加强对散装水泥、预拌混凝土和预拌砂浆生产企业以及建设单位的监督检查。
加强工作力度核对
-/
def check_1f655f44a267_17 : Rule := ⟨"散装水泥主管部门、散装水泥管理机构，", .strengthen, "加强", "对散装水泥、预拌混凝土和预拌砂浆生产企业以及建设单位的监督检查"⟩
theorem rule_1f655f44a267_17 (e : Evidence) :
    review check_1f655f44a267_17 e = .met ↔ fulfilled check_1f655f44a267_17 e :=
  met_iff check_1f655f44a267_17 e
example : tests check_1f655f44a267_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第十一条（节选）　市人民政府工业和信息化、住房和城乡建设、城市管理等部门应当推动通信网络设施与铁路、城市轨道、道路、桥梁、隧道、地下管廊（地下管网）、枢纽站场、智慧杆塔等基础设施以及相关配套设施共建共享。
推动职责核对
-/
def check_807617607413_11 : Rule := ⟨"市人民政府工业和信息化、住房和城乡建设、城市管理等部门", .promotion, "推动", "通信网络设施与铁路、城市轨道、道路、桥梁、隧道、地下管廊（地下管网）、枢纽站场、智慧杆塔等基础设施以及相关配套设施共建共享"⟩
theorem rule_807617607413_11 (e : Evidence) :
    review check_807617607413_11 e = .met ↔ fulfilled check_807617607413_11 e :=
  met_iff check_807617607413_11 e
example : tests check_807617607413_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第十七条（节选）　市人民政府工业和信息化、科技等部门应当支持VR产业发展，
支持职责核对
-/
def check_807617607413_17 : Rule := ⟨"市人民政府工业和信息化、科技等部门", .assistance, "支持", "VR产业发展"⟩
theorem rule_807617607413_17 (e : Evidence) :
    review check_807617607413_17 e = .met ↔ fulfilled check_807617607413_17 e :=
  met_iff check_807617607413_17 e
example : tests check_807617607413_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第二十七条（节选）　市人民政府农业农村、商务、发展改革等部门应当鼓励智能控制技术和数字化农机具的示范应用，
鼓励职责核对
-/
def check_807617607413_27 : Rule := ⟨"市人民政府农业农村、商务、发展改革等部门", .promotion, "鼓励", "智能控制技术和数字化农机具的示范应用"⟩
theorem rule_807617607413_27 (e : Evidence) :
    review check_807617607413_27 e = .met ↔ fulfilled check_807617607413_27 e :=
  met_iff check_807617607413_27 e
example : tests check_807617607413_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第三十八条（节选）　市、县（区）人民政府教育主管部门应当推动智慧教育发展。
推动职责核对
-/
def check_807617607413_38 : Rule := ⟨"市、县（区）人民政府教育主管部门", .promotion, "推动", "智慧教育发展"⟩
theorem rule_807617607413_38 (e : Evidence) :
    review check_807617607413_38 e = .met ↔ fulfilled check_807617607413_38 e :=
  met_iff check_807617607413_38 e
example : tests check_807617607413_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第五十二条（节选）　市、县（区）人民政府国有资产监督管理机构应当统筹推动国有企业单位参与数字经济领域技术创新、基础设施建设、产业发展等数字经济发展活动。
统筹职责核对
-/
def check_807617607413_52 : Rule := ⟨"市、县（区）人民政府国有资产监督管理机构", .coordination, "统筹", "推动国有企业单位参与数字经济领域技术创新、基础设施建设、产业发展等数字经济发展活动"⟩
theorem rule_807617607413_52 (e : Evidence) :
    review check_807617607413_52 e = .met ↔ fulfilled check_807617607413_52 e :=
  met_iff check_807617607413_52 e
example : tests check_807617607413_52 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第二十七条（节选）　市、县（区）人民政府应当加强城镇污水集中处理设施的建设，
加强工作力度核对
-/
def check_05eb593f5e0d_27 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加强", "城镇污水集中处理设施的建设"⟩
theorem rule_05eb593f5e0d_27 (e : Evidence) :
    review check_05eb593f5e0d_27 e = .met ↔ fulfilled check_05eb593f5e0d_27 e :=
  met_iff check_05eb593f5e0d_27 e
example : tests check_05eb593f5e0d_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第四十二条（节选）　市、县（区）人民政府应当组织有关部门和单位储备应急救援装备和物资，
组织职责核对
-/
def check_41fd782ea5b0_42 : Rule := ⟨"市、县（区）人民政府", .coordination, "组织", "有关部门和单位储备应急救援装备和物资"⟩
theorem rule_41fd782ea5b0_42 (e : Evidence) :
    review check_41fd782ea5b0_42 e = .met ↔ fulfilled check_41fd782ea5b0_42 e :=
  met_iff check_41fd782ea5b0_42 e
example : tests check_41fd782ea5b0_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第四十三条（节选）　市、县（区）人民政府应当组织有关部门针对本行政区域内的火灾特点制定应急救援预案，
组织职责核对
-/
def check_41fd782ea5b0_43 : Rule := ⟨"市、县（区）人民政府", .coordination, "组织", "有关部门针对本行政区域内的火灾特点制定应急救援预案"⟩
theorem rule_41fd782ea5b0_43 (e : Evidence) :
    review check_41fd782ea5b0_43 e = .met ↔ fulfilled check_41fd782ea5b0_43 e :=
  met_iff check_41fd782ea5b0_43 e
example : tests check_41fd782ea5b0_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第十四条（节选）　协调区建设项目的规划选址和设计方案，市规划部门应当征求市滕王阁管理部门的意见。
征求职责核对
-/
def check_93f65d7999e0_14 : Rule := ⟨"协调区建设项目的规划选址和设计方案，市规划部门", .procedure, "征求", "市滕王阁管理部门的意见"⟩
theorem rule_93f65d7999e0_14 (e : Evidence) :
    review check_93f65d7999e0_14 e = .met ↔ fulfilled check_93f65d7999e0_14 e :=
  met_iff check_93f65d7999e0_14 e
example : tests check_93f65d7999e0_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第十条（节选）　市以及县、区人民政府应当加大财政性科学技术资金投入力度，
加强工作力度核对
-/
def check_6314b74d9d4b_10 : Rule := ⟨"市以及县、区人民政府", .strengthen, "加大", "财政性科学技术资金投入力度"⟩
theorem rule_6314b74d9d4b_10 (e : Evidence) :
    review check_6314b74d9d4b_10 e = .met ↔ fulfilled check_6314b74d9d4b_10 e :=
  met_iff check_6314b74d9d4b_10 e
example : tests check_6314b74d9d4b_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第十条（节选）　市、县（区）人民政府及其有关部门、新闻媒体应当加强饮用水水源保护、饮用水资源节约的宣传教育，
加强工作力度核对
-/
def check_acf80030145a_10 : Rule := ⟨"市、县（区）人民政府及其有关部门、新闻媒体", .strengthen, "加强", "饮用水水源保护、饮用水资源节约的宣传教育"⟩
theorem rule_acf80030145a_10 (e : Evidence) :
    review check_acf80030145a_10 e = .met ↔ fulfilled check_acf80030145a_10 e :=
  met_iff check_acf80030145a_10 e
example : tests check_acf80030145a_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
