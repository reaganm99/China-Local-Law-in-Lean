import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第十四条（节选）　各级人民政府应当加强农业种质资源保护利用和种质资源库建设，
加强工作
-/
def check_445e192f3103_14 : Rule := ⟨"各级人民政府", .strengthen, "农业种质资源保护利用和种质资源库建设"⟩
theorem rule_445e192f3103_14 (e : Evidence) :
    review check_445e192f3103_14 e = .missing ↔ gap check_445e192f3103_14 e :=
  gap_iff check_445e192f3103_14 e
example : tests check_445e192f3103_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第五十七条（节选）　县级以上人民政府应当加强农村住房建设管理和服务，
加强工作
-/
def check_445e192f3103_57 : Rule := ⟨"县级以上人民政府", .strengthen, "农村住房建设管理和服务"⟩
theorem rule_445e192f3103_57 (e : Evidence) :
    review check_445e192f3103_57 e = .missing ↔ gap check_445e192f3103_57 e :=
  gap_iff check_445e192f3103_57 e
example : tests check_445e192f3103_57 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第三十八条（节选）　省人民政府和有关的市（州）、县（市、区）人民政府应当加强人参专业人才队伍建设，
加强工作
-/
def check_2e4d9cf7473b_38 : Rule := ⟨"省人民政府和有关的市（州）、县（市、区）人民政府", .strengthen, "人参专业人才队伍建设"⟩
theorem rule_2e4d9cf7473b_38 (e : Evidence) :
    review check_2e4d9cf7473b_38 e = .missing ↔ gap check_2e4d9cf7473b_38 e :=
  gap_iff check_2e4d9cf7473b_38 e
example : tests check_2e4d9cf7473b_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第四十三条（节选）　省人民政府和有关的市（州）、县（市、区）人民政府应当加强人参市场建设，
加强工作
-/
def check_2e4d9cf7473b_43 : Rule := ⟨"省人民政府和有关的市（州）、县（市、区）人民政府", .strengthen, "人参市场建设"⟩
theorem rule_2e4d9cf7473b_43 (e : Evidence) :
    review check_2e4d9cf7473b_43 e = .missing ↔ gap check_2e4d9cf7473b_43 e :=
  gap_iff check_2e4d9cf7473b_43 e
example : tests check_2e4d9cf7473b_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第二十一条（节选）　县级以上人民政府交通运输主管部门应当加强公路工程造价管理，
加强工作
-/
def check_7a7bb120f123_21 : Rule := ⟨"县级以上人民政府交通运输主管部门", .strengthen, "公路工程造价管理"⟩
theorem rule_7a7bb120f123_21 (e : Evidence) :
    review check_7a7bb120f123_21 e = .missing ↔ gap check_7a7bb120f123_21 e :=
  gap_iff check_7a7bb120f123_21 e
example : tests check_7a7bb120f123_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第十六条（节选）　县级以上人民政府应当组织实施农村扶贫开发规划；
组织实施事项
-/
def check_60469e0e59da_16 : Rule := ⟨"县级以上人民政府", .organizeImplement, "农村扶贫开发规划"⟩
theorem rule_60469e0e59da_16 (e : Evidence) :
    review check_60469e0e59da_16 e = .missing ↔ gap check_60469e0e59da_16 e :=
  gap_iff check_60469e0e59da_16 e
example : tests check_60469e0e59da_16 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第三十条（节选）　各级人民政府文物主管部门和博物馆行业组织应当加强对博物馆陈列展览的指导和监督。
加强工作
-/
def check_c585ace03d55_30 : Rule := ⟨"各级人民政府文物主管部门和博物馆行业组织", .strengthen, "对博物馆陈列展览的指导和监督"⟩
theorem rule_c585ace03d55_30 (e : Evidence) :
    review check_c585ace03d55_30 e = .missing ↔ gap check_c585ace03d55_30 e :=
  gap_iff check_c585ace03d55_30 e
example : tests check_c585ace03d55_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第三十四条（节选）　古树名木主管部门应当组织专家对移植的必要性和移植方案的可行性进行论证。
组织活动
-/
def check_0a1b5ce57a17_34 : Rule := ⟨"古树名木主管部门", .organize, "专家对移植的必要性和移植方案的可行性进行论证"⟩
theorem rule_0a1b5ce57a17_34 (e : Evidence) :
    review check_0a1b5ce57a17_34 e = .missing ↔ gap check_0a1b5ce57a17_34 e :=
  gap_iff check_0a1b5ce57a17_34 e
example : tests check_0a1b5ce57a17_34 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第七条（节选）　人大常委会应当加强备案审查工作联系。
加强工作
-/
def check_cb0b626188a9_7 : Rule := ⟨"人大常委会", .strengthen, "备案审查工作联系"⟩
theorem rule_cb0b626188a9_7 (e : Evidence) :
    review check_cb0b626188a9_7 e = .missing ↔ gap check_cb0b626188a9_7 e :=
  gap_iff check_cb0b626188a9_7 e
example : tests check_cb0b626188a9_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第十八条（节选）　人大常委会应当加强对备案登记的规范性文件的主动审查工作，
加强工作
-/
def check_cb0b626188a9_18 : Rule := ⟨"人大常委会", .strengthen, "对备案登记的规范性文件的主动审查工作"⟩
theorem rule_cb0b626188a9_18 (e : Evidence) :
    review check_cb0b626188a9_18 e = .missing ↔ gap check_cb0b626188a9_18 e :=
  gap_iff check_cb0b626188a9_18 e
example : tests check_cb0b626188a9_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第四十七条（节选）　人大常委会应当加强备案审查工作信息化建设。
加强工作
-/
def check_cb0b626188a9_47 : Rule := ⟨"人大常委会", .strengthen, "备案审查工作信息化建设"⟩
theorem rule_cb0b626188a9_47 (e : Evidence) :
    review check_cb0b626188a9_47 e = .missing ↔ gap check_cb0b626188a9_47 e :=
  gap_iff check_cb0b626188a9_47 e
example : tests check_cb0b626188a9_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第十四条（节选）　影视生产、发行和放映机构应当加强哲学社会科学普及影视作品的制作、发行和放映。
加强工作
-/
def check_1496b6826732_14 : Rule := ⟨"影视生产、发行和放映机构", .strengthen, "哲学社会科学普及影视作品的制作、发行和放映"⟩
theorem rule_1496b6826732_14 (e : Evidence) :
    review check_1496b6826732_14 e = .missing ↔ gap check_1496b6826732_14 e :=
  gap_iff check_1496b6826732_14 e
example : tests check_1496b6826732_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第五条（节选）　县级以上人民政府自然资源主管部门应当加强土地管理信息化建设，
加强工作
-/
def check_818527fe48c0_5 : Rule := ⟨"县级以上人民政府自然资源主管部门", .strengthen, "土地管理信息化建设"⟩
theorem rule_818527fe48c0_5 (e : Evidence) :
    review check_818527fe48c0_5 e = .missing ↔ gap check_818527fe48c0_5 e :=
  gap_iff check_818527fe48c0_5 e
example : tests check_818527fe48c0_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第二十八条（节选）　县级以上人民政府应当加强城镇饮用水水源保护区外调水沿线及湖库汇水区污染综合治理；
加强工作
-/
def check_38d11e89674b_28 : Rule := ⟨"县级以上人民政府", .strengthen, "城镇饮用水水源保护区外调水沿线及湖库汇水区污染综合治理"⟩
theorem rule_38d11e89674b_28 (e : Evidence) :
    review check_38d11e89674b_28 e = .missing ↔ gap check_38d11e89674b_28 e :=
  gap_iff check_38d11e89674b_28 e
example : tests check_38d11e89674b_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第四十六条（节选）　各级人民政府及有关部门应当加强人民调解、劳动人事争议调解仲裁、农村土地承包经营纠纷调解仲裁等纠纷化解组织建设，
加强工作
-/
def check_7e9aa5386f95_46 : Rule := ⟨"各级人民政府及有关部门", .strengthen, "人民调解、劳动人事争议调解仲裁、农村土地承包经营纠纷调解仲裁等纠纷化解组织建设"⟩
theorem rule_7e9aa5386f95_46 (e : Evidence) :
    review check_7e9aa5386f95_46 e = .missing ↔ gap check_7e9aa5386f95_46 e :=
  gap_iff check_7e9aa5386f95_46 e
example : tests check_7e9aa5386f95_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第三十九条（节选）　县级人民政府应当组织建立秸秆收集、贮存、运输和综合利用服务体系，
组织活动
-/
def check_0ca52f429a69_39 : Rule := ⟨"县级人民政府", .organize, "建立秸秆收集、贮存、运输和综合利用服务体系"⟩
theorem rule_0ca52f429a69_39 (e : Evidence) :
    review check_0ca52f429a69_39 e = .missing ↔ gap check_0ca52f429a69_39 e :=
  gap_iff check_0ca52f429a69_39 e
example : tests check_0ca52f429a69_39 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第二十三条（节选）　省、辖有自治县的市人民政府应当加强对少数民族传统工艺等非物质文化遗产和名胜古迹等物质文化遗产的保护和抢救工作，
加强工作
-/
def check_a412bed22c86_23 : Rule := ⟨"省、辖有自治县的市人民政府", .strengthen, "对少数民族传统工艺等非物质文化遗产和名胜古迹等物质文化遗产的保护和抢救工作"⟩
theorem rule_a412bed22c86_23 (e : Evidence) :
    review check_a412bed22c86_23 e = .missing ↔ gap check_a412bed22c86_23 e :=
  gap_iff check_a412bed22c86_23 e
example : tests check_a412bed22c86_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第十五条（节选）　省人民政府水行政主管部门应当开展地下水资源普查，
开展活动
-/
def check_417957edae3a_15 : Rule := ⟨"省人民政府水行政主管部门", .conduct, "地下水资源普查"⟩
theorem rule_417957edae3a_15 (e : Evidence) :
    review check_417957edae3a_15 e = .missing ↔ gap check_417957edae3a_15 e :=
  gap_iff check_417957edae3a_15 e
example : tests check_417957edae3a_15 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第十八条（节选）　省、市（州）人民政府标准化主管部门应当组织对地方标准送审稿内容的合法性、安全性、适用性、协调性、先进性进行技术审查，
组织活动
-/
def check_ba6f621dd53e_18 : Rule := ⟨"省、市（州）人民政府标准化主管部门", .organize, "对地方标准送审稿内容的合法性、安全性、适用性、协调性、先进性进行技术审查"⟩
theorem rule_ba6f621dd53e_18 (e : Evidence) :
    review check_ba6f621dd53e_18 e = .missing ↔ gap check_ba6f621dd53e_18 e :=
  gap_iff check_ba6f621dd53e_18 e
example : tests check_ba6f621dd53e_18 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第八条（节选）　各级人民政府、有关单位应当加强对促进民营经济发展工作先进经验做法和民营经济组织及其经营者创新创造等先进事迹的宣传报道，
加强工作
-/
def check_18a634f3a76b_8 : Rule := ⟨"各级人民政府、有关单位", .strengthen, "对促进民营经济发展工作先进经验做法和民营经济组织及其经营者创新创造等先进事迹的宣传报道"⟩
theorem rule_18a634f3a76b_8 (e : Evidence) :
    review check_18a634f3a76b_8 e = .missing ↔ gap check_18a634f3a76b_8 e :=
  gap_iff check_18a634f3a76b_8 e
example : tests check_18a634f3a76b_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第十一条（节选）　县级以上气象、自然资源、生态环境、住房和城乡建设、交通运输、水利、农业农村、文化和旅游、卫生健康、应急管理、林业和草原、能源等部门应当加强对气象因素引发的衍生、次生灾害的联合监测，
加强工作
-/
def check_948b9a0cbd3d_11 : Rule := ⟨"县级以上气象、自然资源、生态环境、住房和城乡建设、交通运输、水利、农业农村、文化和旅游、卫生健康、应急管理、林业和草原、能源等部门", .strengthen, "对气象因素引发的衍生、次生灾害的联合监测"⟩
theorem rule_948b9a0cbd3d_11 (e : Evidence) :
    review check_948b9a0cbd3d_11 e = .missing ↔ gap check_948b9a0cbd3d_11 e :=
  gap_iff check_948b9a0cbd3d_11 e
example : tests check_948b9a0cbd3d_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第二十一条（节选）　县级以上人民政府、有关部门应当加强农产品气候品质评价工作，
加强工作
-/
def check_948b9a0cbd3d_21 : Rule := ⟨"县级以上人民政府、有关部门", .strengthen, "农产品气候品质评价工作"⟩
theorem rule_948b9a0cbd3d_21 (e : Evidence) :
    review check_948b9a0cbd3d_21 e = .missing ↔ gap check_948b9a0cbd3d_21 e :=
  gap_iff check_948b9a0cbd3d_21 e
example : tests check_948b9a0cbd3d_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第十九条（节选）　公安、交通、铁路、民航等部门应当加强交通运输工具驾驶资格和从业资质申领的审核、管理，
加强工作
-/
def check_d544f69c1a05_19 : Rule := ⟨"公安、交通、铁路、民航等部门", .strengthen, "交通运输工具驾驶资格和从业资质申领的审核、管理"⟩
theorem rule_d544f69c1a05_19 (e : Evidence) :
    review check_d544f69c1a05_19 e = .missing ↔ gap check_d544f69c1a05_19 e :=
  gap_iff check_d544f69c1a05_19 e
example : tests check_d544f69c1a05_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第四条（节选）　各级人民政府应当加强对统计工作的组织领导，
加强工作
-/
def check_b0296096f321_4 : Rule := ⟨"各级人民政府", .strengthen, "对统计工作的组织领导"⟩
theorem rule_b0296096f321_4 (e : Evidence) :
    review check_b0296096f321_4 e = .missing ↔ gap check_b0296096f321_4 e :=
  gap_iff check_b0296096f321_4 e
example : tests check_b0296096f321_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第五条（节选）　县级以上人民政府统计机构和有关部门应当加强统计科学研究，
加强工作
-/
def check_b0296096f321_5 : Rule := ⟨"县级以上人民政府统计机构和有关部门", .strengthen, "统计科学研究"⟩
theorem rule_b0296096f321_5 (e : Evidence) :
    review check_b0296096f321_5 e = .missing ↔ gap check_b0296096f321_5 e :=
  gap_iff check_b0296096f321_5 e
example : tests check_b0296096f321_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第七条（节选）　县级以上人民政府应当加强绿色建筑人才的引进和培养，
加强工作
-/
def check_f4c0d6af6ef0_7 : Rule := ⟨"县级以上人民政府", .strengthen, "绿色建筑人才的引进和培养"⟩
theorem rule_f4c0d6af6ef0_7 (e : Evidence) :
    review check_f4c0d6af6ef0_7 e = .missing ↔ gap check_f4c0d6af6ef0_7 e :=
  gap_iff check_f4c0d6af6ef0_7 e
example : tests check_f4c0d6af6ef0_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第五条（节选）　财政部门应当加强对预算、国库、政府性债务、绩效评价、行政事业性国有资产、政府采购、财务会计等情况的监督。
加强工作
-/
def check_1dc403572e10_5 : Rule := ⟨"财政部门", .strengthen, "对预算、国库、政府性债务、绩效评价、行政事业性国有资产、政府采购、财务会计等情况的监督"⟩
theorem rule_1dc403572e10_5 (e : Evidence) :
    review check_1dc403572e10_5 e = .missing ↔ gap check_1dc403572e10_5 e :=
  gap_iff check_1dc403572e10_5 e
example : tests check_1dc403572e10_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第二十条（节选）　财政部门、有关部门应当加强财会监督结果运用，
加强工作
-/
def check_1dc403572e10_20 : Rule := ⟨"财政部门、有关部门", .strengthen, "财会监督结果运用"⟩
theorem rule_1dc403572e10_20 (e : Evidence) :
    review check_1dc403572e10_20 e = .missing ↔ gap check_1dc403572e10_20 e :=
  gap_iff check_1dc403572e10_20 e
example : tests check_1dc403572e10_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第二十三条（节选）　财政部门、有关部门应当加强信息化技术应用，
加强工作
-/
def check_1dc403572e10_23 : Rule := ⟨"财政部门、有关部门", .strengthen, "信息化技术应用"⟩
theorem rule_1dc403572e10_23 (e : Evidence) :
    review check_1dc403572e10_23 e = .missing ↔ gap check_1dc403572e10_23 e :=
  gap_iff check_1dc403572e10_23 e
example : tests check_1dc403572e10_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第七条（节选）　邮政企业、快递企业应当加强服务质量管理，
加强工作
-/
def check_efd5e265efff_7 : Rule := ⟨"邮政企业、快递企业", .strengthen, "服务质量管理"⟩
theorem rule_efd5e265efff_7 (e : Evidence) :
    review check_efd5e265efff_7 e = .missing ↔ gap check_efd5e265efff_7 e :=
  gap_iff check_efd5e265efff_7 e
example : tests check_efd5e265efff_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第二十条（节选）　铁路道口所在地的道路管理部门应当加强铁路道口警示标志、铁路道口路段标线的设置和维护，
加强工作
-/
def check_72b5d14dd88c_20 : Rule := ⟨"铁路道口所在地的道路管理部门", .strengthen, "铁路道口警示标志、铁路道口路段标线的设置和维护"⟩
theorem rule_72b5d14dd88c_20 (e : Evidence) :
    review check_72b5d14dd88c_20 e = .missing ↔ gap check_72b5d14dd88c_20 e :=
  gap_iff check_72b5d14dd88c_20 e
example : tests check_72b5d14dd88c_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第十条（节选）　河道管理机构、水利水电工程管理单位和江河沿岸有关单位必须加强对所辖水工程设施的管理维护，
加强工作
-/
def check_b7f3355d82a7_10 : Rule := ⟨"河道管理机构、水利水电工程管理单位和江河沿岸有关单位", .strengthen, "对所辖水工程设施的管理维护"⟩
theorem rule_b7f3355d82a7_10 (e : Evidence) :
    review check_b7f3355d82a7_10 e = .missing ↔ gap check_b7f3355d82a7_10 e :=
  gap_iff check_b7f3355d82a7_10 e
example : tests check_b7f3355d82a7_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第十四条（节选）　省人民政府交通运输主管部门应当加强对高速公路养护的监督管理，
加强工作
-/
def check_b7611b55c640_14 : Rule := ⟨"省人民政府交通运输主管部门", .strengthen, "对高速公路养护的监督管理"⟩
theorem rule_b7611b55c640_14 (e : Evidence) :
    review check_b7611b55c640_14 e = .missing ↔ gap check_b7611b55c640_14 e :=
  gap_iff check_b7611b55c640_14 e
example : tests check_b7611b55c640_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第三十七条（节选）　省人民政府交通运输主管部门、高速公路管理机构应当加强对所属高速公路监督检查人员的管理、教育和监督；
加强工作
-/
def check_b7611b55c640_37 : Rule := ⟨"省人民政府交通运输主管部门、高速公路管理机构", .strengthen, "对所属高速公路监督检查人员的管理、教育和监督"⟩
theorem rule_b7611b55c640_37 (e : Evidence) :
    review check_b7611b55c640_37 e = .missing ↔ gap check_b7611b55c640_37 e :=
  gap_iff check_b7611b55c640_37 e
example : tests check_b7611b55c640_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
