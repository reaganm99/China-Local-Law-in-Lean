import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第八条（节选）　省林业和草原主管部门和保护区管理局，可以接受国内组织和个人的捐赠，
同一记录可选事项核对
-/
def check_812a4f9f750c_8 : Rule :=
  ⟨"省林业和草原主管部门和保护区管理局，可以", true, .actUndergo, "国内组织和个人的捐赠"⟩
theorem rule_812a4f9f750c_8 (e : Evidence) :
    review check_812a4f9f750c_8 e = .matched ↔ backed check_812a4f9f750c_8 e :=
  matched_iff check_812a4f9f750c_8 e
example : tests check_812a4f9f750c_8 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第二十条（节选）　旅游景点应当设置停车场及公共卫生等设施。
同一记录办理事项核对
-/
def check_a52e78b2d8da_20 : Rule :=
  ⟨"旅游景点应当", false, .actSetUp, "停车场及公共卫生等设施"⟩
theorem rule_a52e78b2d8da_20 (e : Evidence) :
    review check_a52e78b2d8da_20 e = .matched ↔ backed check_a52e78b2d8da_20 e :=
  matched_iff check_a52e78b2d8da_20 e
example : tests check_a52e78b2d8da_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第二十条（节选）　有乡镇人民代表大会代表三人以上的居民地区或者生产单位可以组织代表小组，
同一记录可选事项核对
-/
def check_337714c0de42_20 : Rule :=
  ⟨"有乡镇人民代表大会代表三人以上的居民地区或者生产单位可以", true, .actOrganize, "代表小组"⟩
theorem rule_337714c0de42_20 (e : Evidence) :
    review check_337714c0de42_20 e = .matched ↔ backed check_337714c0de42_20 e :=
  matched_iff check_337714c0de42_20 e
example : tests check_337714c0de42_20 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第二十条（节选）　对列入常务委员会会议议程的议案，提议案的机关，有关的专门委员会，常务委员会有关办事机构、工作机构，应当提供有关资料。
同一记录办理事项核对
-/
def check_f38deb8c9401_20 : Rule :=
  ⟨"对列入常务委员会会议议程的议案，提议案的机关，有关的专门委员会，常务委员会有关办事机构、工作机构，应当", false, .actSupply, "有关资料"⟩
theorem rule_f38deb8c9401_20 (e : Evidence) :
    review check_f38deb8c9401_20 e = .matched ↔ backed check_f38deb8c9401_20 e :=
  matched_iff check_f38deb8c9401_20 e
example : tests check_f38deb8c9401_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第二十九条（节选）　列入会议议程的议案，提案人和有关的省人民代表大会专门委员会、有关的省人民代表大会常务委员会工作部门，应当提供有关的资料。
同一记录办理事项核对
-/
def check_d63fdf5fb53d_29 : Rule :=
  ⟨"列入会议议程的议案，提案人和有关的省人民代表大会专门委员会、有关的省人民代表大会常务委员会工作部门，应当", false, .actSupply, "有关的资料"⟩
theorem rule_d63fdf5fb53d_29 (e : Evidence) :
    review check_d63fdf5fb53d_29 e = .matched ↔ backed check_d63fdf5fb53d_29 e :=
  matched_iff check_d63fdf5fb53d_29 e
example : tests check_d63fdf5fb53d_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第五条（节选）　工资集体协商应当遵循合法、公开、平等、诚信的原则，
同一记录办理事项核对
-/
def check_044effc70ce4_5 : Rule :=
  ⟨"工资集体协商应当", false, .actFollow, "合法、公开、平等、诚信的原则"⟩
theorem rule_044effc70ce4_5 (e : Evidence) :
    review check_044effc70ce4_5 e = .matched ↔ backed check_044effc70ce4_5 e :=
  matched_iff check_044effc70ce4_5 e
example : tests check_044effc70ce4_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第二十五条（节选）　研究开发机构、高等院校的主管部门以及财政、科学技术等有关部门应当建立有利于促进科技成果转化的绩效考核评价体系，
同一记录办理事项核对
-/
def check_4624ad00a18e_25 : Rule :=
  ⟨"研究开发机构、高等院校的主管部门以及财政、科学技术等有关部门应当", false, .actBuild, "有利于促进科技成果转化的绩效考核评价体系"⟩
theorem rule_4624ad00a18e_25 (e : Evidence) :
    review check_4624ad00a18e_25 e = .matched ↔ backed check_4624ad00a18e_25 e :=
  matched_iff check_4624ad00a18e_25 e
example : tests check_4624ad00a18e_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第三十五条（节选）　有条件的公共图书馆和高校图书馆、农家书屋、社区书屋、职工书屋等应当提供多语种、多载体的出版物借阅服务和咨询服务。
同一记录办理事项核对
-/
def check_e2c4a707c4fe_35 : Rule :=
  ⟨"有条件的公共图书馆和高校图书馆、农家书屋、社区书屋、职工书屋等应当", false, .actSupply, "多语种、多载体的出版物借阅服务和咨询服务"⟩
theorem rule_e2c4a707c4fe_35 (e : Evidence) :
    review check_e2c4a707c4fe_35 e = .matched ↔ backed check_e2c4a707c4fe_35 e :=
  matched_iff check_e2c4a707c4fe_35 e
example : tests check_e2c4a707c4fe_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省公民旁听省人大常委会会议办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabc4f6f6163
原文节选
第八条（节选）　省人大常委会办公厅也可以召开座谈会，
同一记录可选事项核对
-/
def check_e500dd9fbc16_8 : Rule :=
  ⟨"省人大常委会办公厅也可以", true, .actConvene, "座谈会"⟩
theorem rule_e500dd9fbc16_8 (e : Evidence) :
    review check_e500dd9fbc16_8 e = .matched ↔ backed check_e500dd9fbc16_8 e :=
  matched_iff check_e500dd9fbc16_8 e
example : tests check_e500dd9fbc16_8 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第三十三条（节选）　必要时，应当安排专人引导车辆、行人通过。
同一记录办理事项核对
-/
def check_7a7bb120f123_33 : Rule :=
  ⟨"必要时，应当", false, .actArrange, "专人引导车辆、行人通过"⟩
theorem rule_7a7bb120f123_33 (e : Evidence) :
    review check_7a7bb120f123_33 e = .matched ↔ backed check_7a7bb120f123_33 e :=
  matched_iff check_7a7bb120f123_33 e
example : tests check_7a7bb120f123_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第三十一条（节选）　施工单位对承担的公路水运工程，应当落实施工现场安全生产条件，
同一记录办理事项核对
-/
def check_67bb7440d11e_31 : Rule :=
  ⟨"施工单位对承担的公路水运工程，应当", false, .actImplement, "施工现场安全生产条件"⟩
theorem rule_67bb7440d11e_31 (e : Evidence) :
    review check_67bb7440d11e_31 e = .matched ↔ backed check_67bb7440d11e_31 e :=
  matched_iff check_67bb7440d11e_31 e
example : tests check_67bb7440d11e_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第三十条（节选）　拖拉机、联合收割机的驾驶、操作人员，应当接受省农业机械行政主管部门认定资质的农业机械驾驶培训机构的岗前专业技术培训，
同一记录办理事项核对
-/
def check_5659c0141131_30 : Rule :=
  ⟨"拖拉机、联合收割机的驾驶、操作人员，应当", false, .actUndergo, "省农业机械行政主管部门认定资质的农业机械驾驶培训机构的岗前专业技术培训"⟩
theorem rule_5659c0141131_30 (e : Evidence) :
    review check_5659c0141131_30 e = .matched ↔ backed check_5659c0141131_30 e :=
  matched_iff check_5659c0141131_30 e
example : tests check_5659c0141131_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第十二条（节选）　农村公路建设施工现场应当设立质量责任公告牌，
同一记录办理事项核对
-/
def check_2bc483dbde76_12 : Rule :=
  ⟨"农村公路建设施工现场应当", false, .actCreate, "质量责任公告牌"⟩
theorem rule_2bc483dbde76_12 (e : Evidence) :
    review check_2bc483dbde76_12 e = .matched ↔ backed check_2bc483dbde76_12 e :=
  matched_iff check_2bc483dbde76_12 e
example : tests check_2bc483dbde76_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第二十三条（节选）　博物馆应当完善法人治理结构，
同一记录办理事项核对
-/
def check_c585ace03d55_23 : Rule :=
  ⟨"博物馆应当", false, .actImprove, "法人治理结构"⟩
theorem rule_c585ace03d55_23 (e : Evidence) :
    review check_c585ace03d55_23 e = .matched ↔ backed check_c585ace03d55_23 e :=
  matched_iff check_c585ace03d55_23 e
example : tests check_c585ace03d55_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第三十八条（节选）　历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑的活化利用，应当遵循必要适度的原则，
同一记录办理事项核对
-/
def check_cb72b751a051_38 : Rule :=
  ⟨"历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑的活化利用，应当", false, .actFollow, "必要适度的原则"⟩
theorem rule_cb72b751a051_38 (e : Evidence) :
    review check_cb72b751a051_38 e = .matched ↔ backed check_cb72b751a051_38 e :=
  matched_iff check_cb72b751a051_38 e
example : tests check_cb72b751a051_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6
原文节选
第二条（节选）　在本省行政区域内从事商品生产、经营或者提供服务（以下所称商品包括服务）的自然人、法人和非法人组织（以下统称经营者）在生产经营活动中，应当遵循自愿、平等、公平、诚信的原则，
同一记录办理事项核对
-/
def check_308f8be9c30e_2 : Rule :=
  ⟨"在本省行政区域内从事商品生产、经营或者提供服务（以下所称商品包括服务）的自然人、法人和非法人组织（以下统称经营者）在生产经营活动中，应当", false, .actFollow, "自愿、平等、公平、诚信的原则"⟩
theorem rule_308f8be9c30e_2 (e : Evidence) :
    review check_308f8be9c30e_2 e = .matched ↔ backed check_308f8be9c30e_2 e :=
  matched_iff check_308f8be9c30e_2 e
example : tests check_308f8be9c30e_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6
原文节选
第十四条（节选）　经营者利用网络从事生产经营活动，应当遵守法律、法规和商业道德，
同一记录办理事项核对
-/
def check_308f8be9c30e_14 : Rule :=
  ⟨"经营者利用网络从事生产经营活动，应当", false, .actObserve, "法律、法规和商业道德"⟩
theorem rule_308f8be9c30e_14 (e : Evidence) :
    review check_308f8be9c30e_14 e = .matched ↔ backed check_308f8be9c30e_14 e :=
  matched_iff check_308f8be9c30e_14 e
example : tests check_308f8be9c30e_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第三十二条（节选）　征收土地前，县级以上人民政府应当开展社会稳定风险评估，
同一记录办理事项核对
-/
def check_818527fe48c0_32 : Rule :=
  ⟨"征收土地前，县级以上人民政府应当", false, .actCarryOut, "社会稳定风险评估"⟩
theorem rule_818527fe48c0_32 (e : Evidence) :
    review check_818527fe48c0_32 e = .matched ↔ backed check_818527fe48c0_32 e :=
  matched_iff check_818527fe48c0_32 e
example : tests check_818527fe48c0_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第三十六条（节选）　专门委员会审议法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_cd18224d19e5_36 : Rule :=
  ⟨"专门委员会审议法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_cd18224d19e5_36 (e : Evidence) :
    review check_cd18224d19e5_36 e = .matched ↔ backed check_cd18224d19e5_36 e :=
  matched_iff check_cd18224d19e5_36 e
example : tests check_cd18224d19e5_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第三十一条（节选）　从事环境卫生作业，应当遵守作业规范，
同一记录办理事项核对
-/
def check_fc175734a1ee_31 : Rule :=
  ⟨"从事环境卫生作业，应当", false, .actObserve, "作业规范"⟩
theorem rule_fc175734a1ee_31 (e : Evidence) :
    review check_fc175734a1ee_31 e = .matched ↔ backed check_fc175734a1ee_31 e :=
  matched_iff check_fc175734a1ee_31 e
example : tests check_fc175734a1ee_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第五十七条（节选）　市（州）、县（市）人民政府城市市容和环境卫生主管部门制定或者修改城市市容和环境卫生标准以及各项有关规定，应当征求公众意见并向社会公布。
同一记录办理事项核对
-/
def check_fc175734a1ee_57 : Rule :=
  ⟨"市（州）、县（市）人民政府城市市容和环境卫生主管部门制定或者修改城市市容和环境卫生标准以及各项有关规定，应当", false, .actSeek, "公众意见并向社会公布"⟩
theorem rule_fc175734a1ee_57 (e : Evidence) :
    review check_fc175734a1ee_57 e = .matched ↔ backed check_fc175734a1ee_57 e :=
  matched_iff check_fc175734a1ee_57 e
example : tests check_fc175734a1ee_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第二十一条（节选）　房屋租赁应当遵循自愿、平等、互利的原则。
同一记录办理事项核对
-/
def check_3c433f1e91c9_21 : Rule :=
  ⟨"房屋租赁应当", false, .actFollow, "自愿、平等、互利的原则"⟩
theorem rule_3c433f1e91c9_21 (e : Evidence) :
    review check_3c433f1e91c9_21 e = .matched ↔ backed check_3c433f1e91c9_21 e :=
  matched_iff check_3c433f1e91c9_21 e
example : tests check_3c433f1e91c9_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第二十三条（节选）　房屋租赁的当事人应当签订书面租赁合同，
同一记录办理事项核对
-/
def check_3c433f1e91c9_23 : Rule :=
  ⟨"房屋租赁的当事人应当", false, .actSign, "书面租赁合同"⟩
theorem rule_3c433f1e91c9_23 (e : Evidence) :
    review check_3c433f1e91c9_23 e = .matched ↔ backed check_3c433f1e91c9_23 e :=
  matched_iff check_3c433f1e91c9_23 e
example : tests check_3c433f1e91c9_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第二十七条（节选）　房屋转让应当签订书面合同，
同一记录办理事项核对
-/
def check_3c433f1e91c9_27 : Rule :=
  ⟨"房屋转让应当", false, .actSign, "书面合同"⟩
theorem rule_3c433f1e91c9_27 (e : Evidence) :
    review check_3c433f1e91c9_27 e = .matched ↔ backed check_3c433f1e91c9_27 e :=
  matched_iff check_3c433f1e91c9_27 e
example : tests check_3c433f1e91c9_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第三十一条（节选）　县级以上人民政府生态环境、水行政主管部门及所属的城镇饮用水水源管理机构，应当建立城镇饮用水水源的巡查制度，
同一记录办理事项核对
-/
def check_38d11e89674b_31 : Rule :=
  ⟨"县级以上人民政府生态环境、水行政主管部门及所属的城镇饮用水水源管理机构，应当", false, .actBuild, "城镇饮用水水源的巡查制度"⟩
theorem rule_38d11e89674b_31 (e : Evidence) :
    review check_38d11e89674b_31 e = .matched ↔ backed check_38d11e89674b_31 e :=
  matched_iff check_38d11e89674b_31 e
example : tests check_38d11e89674b_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第四十一条（节选）　经当事人同意，也可以邀请相关组织和人员参与，
同一记录可选事项核对
-/
def check_7e9aa5386f95_41 : Rule :=
  ⟨"经当事人同意，也可以", true, .actInvite, "相关组织和人员参与"⟩
theorem rule_7e9aa5386f95_41 (e : Evidence) :
    review check_7e9aa5386f95_41 e = .matched ↔ backed check_7e9aa5386f95_41 e :=
  matched_iff check_7e9aa5386f95_41 e
example : tests check_7e9aa5386f95_41 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第八十条（节选）　行政机关、公共企事业单位以及其他数据处理者开展数据处理活动，应当遵守法律法规、公序良俗和科技伦理，
同一记录办理事项核对
-/
def check_d64efb7df639_80 : Rule :=
  ⟨"行政机关、公共企事业单位以及其他数据处理者开展数据处理活动，应当", false, .actObserve, "法律法规、公序良俗和科技伦理"⟩
theorem rule_d64efb7df639_80 (e : Evidence) :
    review check_d64efb7df639_80 e = .matched ↔ backed check_d64efb7df639_80 e :=
  matched_iff check_d64efb7df639_80 e
example : tests check_d64efb7df639_80 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第三条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_1ff4c66268bc_3 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_1ff4c66268bc_3 (e : Evidence) :
    review check_1ff4c66268bc_3 e = .matched ↔ backed check_1ff4c66268bc_3 e :=
  matched_iff check_1ff4c66268bc_3 e
example : tests check_1ff4c66268bc_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第二十六条（节选）　代表小组应当建立活动制度，
同一记录办理事项核对
-/
def check_1ff4c66268bc_26 : Rule :=
  ⟨"代表小组应当", false, .actBuild, "活动制度"⟩
theorem rule_1ff4c66268bc_26 (e : Evidence) :
    review check_1ff4c66268bc_26 e = .matched ↔ backed check_1ff4c66268bc_26 e :=
  matched_iff check_1ff4c66268bc_26 e
example : tests check_1ff4c66268bc_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第四十条（节选）　代表执行代表职务，其所在单位应当提供便利条件，
同一记录办理事项核对
-/
def check_1ff4c66268bc_40 : Rule :=
  ⟨"代表执行代表职务，其所在单位应当", false, .actSupply, "便利条件"⟩
theorem rule_1ff4c66268bc_40 (e : Evidence) :
    review check_1ff4c66268bc_40 e = .matched ↔ backed check_1ff4c66268bc_40 e :=
  matched_iff check_1ff4c66268bc_40 e
example : tests check_1ff4c66268bc_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第五十二条（节选）　县级以上地方各级人民代表大会常务委员会和乡、镇人民代表大会，应当建立本级人民代表大会代表执行职务档案登记及通报制度。
同一记录办理事项核对
-/
def check_1ff4c66268bc_52 : Rule :=
  ⟨"县级以上地方各级人民代表大会常务委员会和乡、镇人民代表大会，应当", false, .actBuild, "本级人民代表大会代表执行职务档案登记及通报制度"⟩
theorem rule_1ff4c66268bc_52 (e : Evidence) :
    review check_1ff4c66268bc_52 e = .matched ↔ backed check_1ff4c66268bc_52 e :=
  matched_iff check_1ff4c66268bc_52 e
example : tests check_1ff4c66268bc_52 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第三十七条（节选）　人民政府、人民法院或者人民检察院以及相关单位应当接受常务委员会的执法检查，
同一记录办理事项核对
-/
def check_8c311be551e7_37 : Rule :=
  ⟨"人民政府、人民法院或者人民检察院以及相关单位应当", false, .actUndergo, "常务委员会的执法检查"⟩
theorem rule_8c311be551e7_37 (e : Evidence) :
    review check_8c311be551e7_37 e = .matched ↔ backed check_8c311be551e7_37 e :=
  matched_iff check_8c311be551e7_37 e
example : tests check_8c311be551e7_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第三条（节选）　妇女应当遵守国家法律，
同一记录办理事项核对
-/
def check_f642563e0525_3 : Rule :=
  ⟨"妇女应当", false, .actObserve, "国家法律"⟩
theorem rule_f642563e0525_3 (e : Evidence) :
    review check_f642563e0525_3 e = .matched ↔ backed check_f642563e0525_3 e :=
  matched_iff check_f642563e0525_3 e
example : tests check_f642563e0525_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第十三条（节选）　女职工委员会委员、女职工委员由同级工会委员会提名，在充分协商的基础上产生，也可以召开女职工大会或女职工代表大会选举产生。
同一记录可选事项核对
-/
def check_bef7a32f49c4_13 : Rule :=
  ⟨"女职工委员会委员、女职工委员由同级工会委员会提名，在充分协商的基础上产生，也可以", true, .actConvene, "女职工大会或女职工代表大会选举产生"⟩
theorem rule_bef7a32f49c4_13 (e : Evidence) :
    review check_bef7a32f49c4_13 e = .matched ↔ backed check_bef7a32f49c4_13 e :=
  matched_iff check_bef7a32f49c4_13 e
example : tests check_bef7a32f49c4_13 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第二十五条（节选）　建立工会组织的用人单位应当缴纳工会经费。
同一记录办理事项核对
-/
def check_bef7a32f49c4_25 : Rule :=
  ⟨"建立工会组织的用人单位应当", false, .actPay, "工会经费"⟩
theorem rule_bef7a32f49c4_25 (e : Evidence) :
    review check_bef7a32f49c4_25 e = .matched ↔ backed check_bef7a32f49c4_25 e :=
  matched_iff check_bef7a32f49c4_25 e
example : tests check_bef7a32f49c4_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第二十六条（节选）　民族自治地方应当采取多种形式扩大劳动就业，
同一记录办理事项核对
-/
def check_a412bed22c86_26 : Rule :=
  ⟨"民族自治地方应当", false, .actTake, "多种形式扩大劳动就业"⟩
theorem rule_a412bed22c86_26 (e : Evidence) :
    review check_a412bed22c86_26 e = .matched ↔ backed check_a412bed22c86_26 e :=
  matched_iff check_a412bed22c86_26 e
example : tests check_a412bed22c86_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第二十五条（节选）　中小学校应当落实家访制度，
同一记录办理事项核对
-/
def check_2c2c9f7ed72f_25 : Rule :=
  ⟨"中小学校应当", false, .actImplement, "家访制度"⟩
theorem rule_2c2c9f7ed72f_25 (e : Evidence) :
    review check_2c2c9f7ed72f_25 e = .matched ↔ backed check_2c2c9f7ed72f_25 e :=
  matched_iff check_2c2c9f7ed72f_25 e
example : tests check_2c2c9f7ed72f_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第四条（节选）　少数民族教育必须执行国家有关教育和少数民族的法律、法规，
同一记录办理事项核对
-/
def check_6fad89b6f5e2_4 : Rule :=
  ⟨"少数民族教育必须", false, .actExecute, "国家有关教育和少数民族的法律、法规"⟩
theorem rule_6fad89b6f5e2_4 (e : Evidence) :
    review check_6fad89b6f5e2_4 e = .matched ↔ backed check_6fad89b6f5e2_4 e :=
  matched_iff check_6fad89b6f5e2_4 e
example : tests check_6fad89b6f5e2_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第十九条（节选）　建设单位应当健全工程项目质量管理体系，
同一记录办理事项核对
-/
def check_251b2e9bf458_19 : Rule :=
  ⟨"建设单位应当", false, .actStrengthen, "工程项目质量管理体系"⟩
theorem rule_251b2e9bf458_19 (e : Evidence) :
    review check_251b2e9bf458_19 e = .matched ↔ backed check_251b2e9bf458_19 e :=
  matched_iff check_251b2e9bf458_19 e
example : tests check_251b2e9bf458_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第十一条（节选）　行业组织应当建立健全行业规范，
同一记录办理事项核对
-/
def check_5fa4f7e55716_11 : Rule :=
  ⟨"行业组织应当", false, .actBuildAndImprove, "行业规范"⟩
theorem rule_5fa4f7e55716_11 (e : Evidence) :
    review check_5fa4f7e55716_11 e = .matched ↔ backed check_5fa4f7e55716_11 e :=
  matched_iff check_5fa4f7e55716_11 e
example : tests check_5fa4f7e55716_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第二十一条（节选）　有文物收藏的博物馆、纪念馆、陈列馆和其它文物收藏单位，应当接受县级以上人民政府文物行政部门的业务指导和监督管理。
同一记录办理事项核对
-/
def check_79b0a8d5c013_21 : Rule :=
  ⟨"有文物收藏的博物馆、纪念馆、陈列馆和其它文物收藏单位，应当", false, .actUndergo, "县级以上人民政府文物行政部门的业务指导和监督管理"⟩
theorem rule_79b0a8d5c013_21 (e : Evidence) :
    review check_79b0a8d5c013_21 e = .matched ↔ backed check_79b0a8d5c013_21 e :=
  matched_iff check_79b0a8d5c013_21 e
example : tests check_79b0a8d5c013_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第四十九条（节选）　从事导游业务的人员应当参加国家旅游主管部门统一组织的导游资格考试。
同一记录办理事项核对
-/
def check_919056f00d1e_49 : Rule :=
  ⟨"从事导游业务的人员应当", false, .actAttend, "国家旅游主管部门统一组织的导游资格考试"⟩
theorem rule_919056f00d1e_49 (e : Evidence) :
    review check_919056f00d1e_49 e = .matched ↔ backed check_919056f00d1e_49 e :=
  matched_iff check_919056f00d1e_49 e
example : tests check_919056f00d1e_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第十一条（节选）　保护局应当配备专职保护管理人员，
同一记录办理事项核对
-/
def check_bed2be018281_11 : Rule :=
  ⟨"保护局应当", false, .actEquip, "专职保护管理人员"⟩
theorem rule_bed2be018281_11 (e : Evidence) :
    review check_bed2be018281_11 e = .matched ↔ backed check_bed2be018281_11 e :=
  matched_iff check_bed2be018281_11 e
example : tests check_bed2be018281_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第十二条（节选）　湖面区应当设立界线标志。
同一记录办理事项核对
-/
def check_bed2be018281_12 : Rule :=
  ⟨"湖面区应当", false, .actCreate, "界线标志"⟩
theorem rule_bed2be018281_12 (e : Evidence) :
    review check_bed2be018281_12 e = .matched ↔ backed check_bed2be018281_12 e :=
  matched_iff check_bed2be018281_12 e
example : tests check_bed2be018281_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第十七条（节选）　近湖区应当设立界线标志。
同一记录办理事项核对
-/
def check_bed2be018281_17 : Rule :=
  ⟨"近湖区应当", false, .actCreate, "界线标志"⟩
theorem rule_bed2be018281_17 (e : Evidence) :
    review check_bed2be018281_17 e = .matched ↔ backed check_bed2be018281_17 e :=
  matched_iff check_bed2be018281_17 e
example : tests check_bed2be018281_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第二十四条（节选）　保护区周边应当设立界线标志。
同一记录办理事项核对
-/
def check_bed2be018281_24 : Rule :=
  ⟨"保护区周边应当", false, .actCreate, "界线标志"⟩
theorem rule_bed2be018281_24 (e : Evidence) :
    review check_bed2be018281_24 e = .matched ↔ backed check_bed2be018281_24 e :=
  matched_iff check_bed2be018281_24 e
example : tests check_bed2be018281_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第二十九条（节选）　森林防火期内，对无民事行为能力人和限制民事行为能力人负有监护责任的单位和个人，应当履行监护职责，
同一记录办理事项核对
-/
def check_016e878c4211_29 : Rule :=
  ⟨"森林防火期内，对无民事行为能力人和限制民事行为能力人负有监护责任的单位和个人，应当", false, .actFulfill, "监护职责"⟩
theorem rule_016e878c4211_29 (e : Evidence) :
    review check_016e878c4211_29 e = .matched ↔ backed check_016e878c4211_29 e :=
  matched_iff check_016e878c4211_29 e
example : tests check_016e878c4211_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第十三条（节选）　宗教团体、宗教院校和宗教活动场所，应当开展铸牢中华民族共同体意识宣传教育，
同一记录办理事项核对
-/
def check_a981f432ac65_13 : Rule :=
  ⟨"宗教团体、宗教院校和宗教活动场所，应当", false, .actCarryOut, "铸牢中华民族共同体意识宣传教育"⟩
theorem rule_a981f432ac65_13 (e : Evidence) :
    review check_a981f432ac65_13 e = .matched ↔ backed check_a981f432ac65_13 e :=
  matched_iff check_a981f432ac65_13 e
example : tests check_a981f432ac65_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第二十七条（节选）　报刊、广播、电视等新闻媒体和出版单位、网络服务提供者应当开展有关铸牢中华民族共同体意识、推进中华民族共同体建设的宣传报道、成就展示等工作。
同一记录办理事项核对
-/
def check_a981f432ac65_27 : Rule :=
  ⟨"报刊、广播、电视等新闻媒体和出版单位、网络服务提供者应当", false, .actCarryOut, "有关铸牢中华民族共同体意识、推进中华民族共同体建设的宣传报道、成就展示等工作"⟩
theorem rule_a981f432ac65_27 (e : Evidence) :
    review check_a981f432ac65_27 e = .matched ↔ backed check_a981f432ac65_27 e :=
  matched_iff check_a981f432ac65_27 e
example : tests check_a981f432ac65_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第三十一条（节选）　机场管理机构、航空运输企业和为航班提供直接服务的驻机场单位，应当遵守航班服务保障工作制度，
同一记录办理事项核对
-/
def check_91b31d7a41ce_31 : Rule :=
  ⟨"机场管理机构、航空运输企业和为航班提供直接服务的驻机场单位，应当", false, .actObserve, "航班服务保障工作制度"⟩
theorem rule_91b31d7a41ce_31 (e : Evidence) :
    review check_91b31d7a41ce_31 e = .matched ↔ backed check_91b31d7a41ce_31 e :=
  matched_iff check_91b31d7a41ce_31 e
example : tests check_91b31d7a41ce_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第三十七条（节选）　驾驶车辆进入机场内，应当接受机场管理机构的管理，
同一记录办理事项核对
-/
def check_91b31d7a41ce_37 : Rule :=
  ⟨"驾驶车辆进入机场内，应当", false, .actUndergo, "机场管理机构的管理"⟩
theorem rule_91b31d7a41ce_37 (e : Evidence) :
    review check_91b31d7a41ce_37 e = .matched ↔ backed check_91b31d7a41ce_37 e :=
  matched_iff check_91b31d7a41ce_37 e
example : tests check_91b31d7a41ce_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第三十八条（节选）　进入机场内的出租汽车，应当遵守机场管理秩序，
同一记录办理事项核对
-/
def check_91b31d7a41ce_38 : Rule :=
  ⟨"进入机场内的出租汽车，应当", false, .actObserve, "机场管理秩序"⟩
theorem rule_91b31d7a41ce_38 (e : Evidence) :
    review check_91b31d7a41ce_38 e = .matched ↔ backed check_91b31d7a41ce_38 e :=
  matched_iff check_91b31d7a41ce_38 e
example : tests check_91b31d7a41ce_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第十一条（节选）　各级人民政府及其有关部门应当落实公平竞争审查制度，
同一记录办理事项核对
-/
def check_18a634f3a76b_11 : Rule :=
  ⟨"各级人民政府及其有关部门应当", false, .actImplement, "公平竞争审查制度"⟩
theorem rule_18a634f3a76b_11 (e : Evidence) :
    review check_18a634f3a76b_11 e = .matched ↔ backed check_18a634f3a76b_11 e :=
  matched_iff check_18a634f3a76b_11 e
example : tests check_18a634f3a76b_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第三条（节选）　其他有关部门所属的气象台站，应当接受同级气象主管机构对其气象工作的指导、监督和行业管理。
同一记录办理事项核对
-/
def check_9f629c603d43_3 : Rule :=
  ⟨"其他有关部门所属的气象台站，应当", false, .actUndergo, "同级气象主管机构对其气象工作的指导、监督和行业管理"⟩
theorem rule_9f629c603d43_3 (e : Evidence) :
    review check_9f629c603d43_3 e = .matched ↔ backed check_9f629c603d43_3 e :=
  matched_iff check_9f629c603d43_3 e
example : tests check_9f629c603d43_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第三十条（节选）　依法应当编制水土保持方案的生产建设项目，
同一记录办理事项核对
-/
def check_090c60e210c8_30 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目"⟩
theorem rule_090c60e210c8_30 (e : Evidence) :
    review check_090c60e210c8_30 e = .matched ↔ backed check_090c60e210c8_30 e :=
  matched_iff check_090c60e210c8_30 e
example : tests check_090c60e210c8_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第十一条（节选）　水网建设规划应当采取扩排、增蓄、控险相结合的举措，
同一记录办理事项核对
-/
def check_c24229e3dc52_11 : Rule :=
  ⟨"水网建设规划应当", false, .actTake, "扩排、增蓄、控险相结合的举措"⟩
theorem rule_c24229e3dc52_11 (e : Evidence) :
    review check_c24229e3dc52_11 e = .matched ↔ backed check_c24229e3dc52_11 e :=
  matched_iff check_c24229e3dc52_11 e
example : tests check_c24229e3dc52_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第十五条（节选）　水能资源开发利用中，扩大装机容量的，应当提出申请，
同一记录办理事项核对
-/
def check_a85a2dc4d327_15 : Rule :=
  ⟨"水能资源开发利用中，扩大装机容量的，应当", false, .actPropose, "申请"⟩
theorem rule_a85a2dc4d327_15 (e : Evidence) :
    review check_a85a2dc4d327_15 e = .matched ↔ backed check_a85a2dc4d327_15 e :=
  matched_iff check_a85a2dc4d327_15 e
example : tests check_a85a2dc4d327_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第十三条（节选）　省、市州、县（市、区）应当设置河长制办公室，
同一记录办理事项核对
-/
def check_9a0e18412545_13 : Rule :=
  ⟨"省、市州、县（市、区）应当", false, .actSetUp, "河长制办公室"⟩
theorem rule_9a0e18412545_13 (e : Evidence) :
    review check_9a0e18412545_13 e = .matched ↔ backed check_9a0e18412545_13 e :=
  matched_iff check_9a0e18412545_13 e
example : tests check_9a0e18412545_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第二十条（节选）　符合法律援助条件的当事人，不服司法机关生效裁判或者决定，具有法定申诉理由及明确事实依据，并经人民法院或者人民检察院决定受理的，可以申请法律援助。
同一记录可选事项核对
-/
def check_b04da6b8ebff_20 : Rule :=
  ⟨"符合法律援助条件的当事人，不服司法机关生效裁判或者决定，具有法定申诉理由及明确事实依据，并经人民法院或者人民检察院决定受理的，可以", true, .actApplyFor, "法律援助"⟩
theorem rule_b04da6b8ebff_20 (e : Evidence) :
    review check_b04da6b8ebff_20 e = .matched ↔ backed check_b04da6b8ebff_20 e :=
  matched_iff check_b04da6b8ebff_20 e
example : tests check_b04da6b8ebff_20 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第三条（节选）　经营者与消费者进行交易，应当遵循自愿、平等、公平、诚实信用的原则。
同一记录办理事项核对
-/
def check_e9cd50e8c94a_3 : Rule :=
  ⟨"经营者与消费者进行交易，应当", false, .actFollow, "自愿、平等、公平、诚实信用的原则"⟩
theorem rule_e9cd50e8c94a_3 (e : Evidence) :
    review check_e9cd50e8c94a_3 e = .matched ↔ backed check_e9cd50e8c94a_3 e :=
  matched_iff check_e9cd50e8c94a_3 e
example : tests check_e9cd50e8c94a_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第三十条（节选）　值班人员和更夫应当履行消防安全职责和单位消防规章制度。
同一记录办理事项核对
-/
def check_25a3e998ed82_30 : Rule :=
  ⟨"值班人员和更夫应当", false, .actFulfill, "消防安全职责和单位消防规章制度"⟩
theorem rule_25a3e998ed82_30 (e : Evidence) :
    review check_25a3e998ed82_30 e = .matched ↔ backed check_25a3e998ed82_30 e :=
  matched_iff check_25a3e998ed82_30 e
example : tests check_25a3e998ed82_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第七条（节选）　报纸、广播、电视、网络等新闻媒体应当开展献血的社会公益宣传，
同一记录办理事项核对
-/
def check_470db5baf8b0_7 : Rule :=
  ⟨"报纸、广播、电视、网络等新闻媒体应当", false, .actCarryOut, "献血的社会公益宣传"⟩
theorem rule_470db5baf8b0_7 (e : Evidence) :
    review check_470db5baf8b0_7 e = .matched ↔ backed check_470db5baf8b0_7 e :=
  matched_iff check_470db5baf8b0_7 e
example : tests check_470db5baf8b0_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第三条（节选）　粮食流通应当遵循市场调节与政府调控相结合原则，
同一记录办理事项核对
-/
def check_48e77c1b2f4f_3 : Rule :=
  ⟨"粮食流通应当", false, .actFollow, "市场调节与政府调控相结合原则"⟩
theorem rule_48e77c1b2f4f_3 (e : Evidence) :
    review check_48e77c1b2f4f_3 e = .matched ↔ backed check_48e77c1b2f4f_3 e :=
  matched_iff check_48e77c1b2f4f_3 e
example : tests check_48e77c1b2f4f_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第二十条（节选）　禁止生产、销售应当登记而未登记的肥料。
同一记录办理事项核对
-/
def check_aed8d7f8c4bc_20 : Rule :=
  ⟨"禁止生产、销售应当", false, .actRegister, "而未登记的肥料"⟩
theorem rule_aed8d7f8c4bc_20 (e : Evidence) :
    review check_aed8d7f8c4bc_20 e = .matched ↔ backed check_aed8d7f8c4bc_20 e :=
  matched_iff check_aed8d7f8c4bc_20 e
example : tests check_aed8d7f8c4bc_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第八条（节选）　凡符合国家规定建立自然保护区条件和标准的自然区域，应当建立自然保护区。
同一记录办理事项核对
-/
def check_28637dc7c46c_8 : Rule :=
  ⟨"凡符合国家规定建立自然保护区条件和标准的自然区域，应当", false, .actBuild, "自然保护区"⟩
theorem rule_28637dc7c46c_8 (e : Evidence) :
    review check_28637dc7c46c_8 e = .matched ↔ backed check_28637dc7c46c_8 e :=
  matched_iff check_28637dc7c46c_8 e
example : tests check_28637dc7c46c_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第四条（节选）　行政复议机关履行行政复议职责，应当遵循合法、公正、公开、及时、便民的原则，
同一记录办理事项核对
-/
def check_f7e7571aa064_4 : Rule :=
  ⟨"行政复议机关履行行政复议职责，应当", false, .actFollow, "合法、公正、公开、及时、便民的原则"⟩
theorem rule_f7e7571aa064_4 (e : Evidence) :
    review check_f7e7571aa064_4 e = .matched ↔ backed check_f7e7571aa064_4 e :=
  matched_iff check_f7e7571aa064_4 e
example : tests check_f7e7571aa064_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第二十二条（节选）　林业职工和农民依照有关法律、法规的规定，承包经营、管护森林与林木的，在不影响林木生长培育前提下，经当地林业行政主管部门批准后，可以实施林下经营，
同一记录可选事项核对
-/
def check_2aea0b61f66b_22 : Rule :=
  ⟨"林业职工和农民依照有关法律、法规的规定，承包经营、管护森林与林木的，在不影响林木生长培育前提下，经当地林业行政主管部门批准后，可以", true, .actApply, "林下经营"⟩
theorem rule_2aea0b61f66b_22 (e : Evidence) :
    review check_2aea0b61f66b_22 e = .matched ↔ backed check_2aea0b61f66b_22 e :=
  matched_iff check_2aea0b61f66b_22 e
example : tests check_2aea0b61f66b_22 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第五条（节选）　省、市（州）、县（市、区）人民政府应当安排用于见义勇为人员奖励和保护的专项拨款。
同一记录办理事项核对
-/
def check_3fee857051a3_5 : Rule :=
  ⟨"省、市（州）、县（市、区）人民政府应当", false, .actArrange, "用于见义勇为人员奖励和保护的专项拨款"⟩
theorem rule_3fee857051a3_5 (e : Evidence) :
    review check_3fee857051a3_5 e = .matched ↔ backed check_3fee857051a3_5 e :=
  matched_iff check_3fee857051a3_5 e
example : tests check_3fee857051a3_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第十六条（节选）　监督对象应当配合财政部门、有关部门依法开展的财会监督工作，
同一记录办理事项核对
-/
def check_1dc403572e10_16 : Rule :=
  ⟨"监督对象应当", false, .actAssist, "财政部门、有关部门依法开展的财会监督工作"⟩
theorem rule_1dc403572e10_16 (e : Evidence) :
    review check_1dc403572e10_16 e = .matched ↔ backed check_1dc403572e10_16 e :=
  matched_iff check_1dc403572e10_16 e
example : tests check_1dc403572e10_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第三条（节选）　经营者应当遵守公平和诚信的原则，
同一记录办理事项核对
-/
def check_b7724ec948d2_3 : Rule :=
  ⟨"经营者应当", false, .actObserve, "公平和诚信的原则"⟩
theorem rule_b7724ec948d2_3 (e : Evidence) :
    review check_b7724ec948d2_3 e = .matched ↔ backed check_b7724ec948d2_3 e :=
  matched_iff check_b7724ec948d2_3 e
example : tests check_b7724ec948d2_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第二十九条（节选）　从事辐射工作的人员应当接受有关法律法规、专业技术、安全防护和事故应急响应处理的培训和考核。
同一记录办理事项核对
-/
def check_480a04fad682_29 : Rule :=
  ⟨"从事辐射工作的人员应当", false, .actUndergo, "有关法律法规、专业技术、安全防护和事故应急响应处理的培训和考核"⟩
theorem rule_480a04fad682_29 (e : Evidence) :
    review check_480a04fad682_29 e = .matched ↔ backed check_480a04fad682_29 e :=
  matched_iff check_480a04fad682_29 e
example : tests check_480a04fad682_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第七十条（节选）　从事地下勘探、采矿、工程降排水、地下空间开发利用等可能干扰地下含水层的活动，应当采取防止破坏和污染地下水资源的措施。
同一记录办理事项核对
-/
def check_219ff7648ca9_70 : Rule :=
  ⟨"从事地下勘探、采矿、工程降排水、地下空间开发利用等可能干扰地下含水层的活动，应当", false, .actTake, "防止破坏和污染地下水资源的措施"⟩
theorem rule_219ff7648ca9_70 (e : Evidence) :
    review check_219ff7648ca9_70 e = .matched ↔ backed check_219ff7648ca9_70 e :=
  matched_iff check_219ff7648ca9_70 e
example : tests check_219ff7648ca9_70 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第九十四条（节选）　对不顾生态环境盲目决策，导致流域水环境质量恶化，造成严重后果的领导干部，应当记录在案，
同一记录办理事项核对
-/
def check_219ff7648ca9_94 : Rule :=
  ⟨"对不顾生态环境盲目决策，导致流域水环境质量恶化，造成严重后果的领导干部，应当", false, .actRecord, "在案"⟩
theorem rule_219ff7648ca9_94 (e : Evidence) :
    review check_219ff7648ca9_94 e = .matched ↔ backed check_219ff7648ca9_94 e :=
  matched_iff check_219ff7648ca9_94 e
example : tests check_219ff7648ca9_94 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第三十三条（节选）　旅客应当遵守列车管理秩序，
同一记录办理事项核对
-/
def check_72b5d14dd88c_33 : Rule :=
  ⟨"旅客应当", false, .actObserve, "列车管理秩序"⟩
theorem rule_72b5d14dd88c_33 (e : Evidence) :
    review check_72b5d14dd88c_33 e = .matched ↔ backed check_72b5d14dd88c_33 e :=
  matched_iff check_72b5d14dd88c_33 e
example : tests check_72b5d14dd88c_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第九条（节选）　集体经济组织调换林地所有权时，应当签订协议，
同一记录办理事项核对
-/
def check_97747815740f_9 : Rule :=
  ⟨"集体经济组织调换林地所有权时，应当", false, .actSign, "协议"⟩
theorem rule_97747815740f_9 (e : Evidence) :
    review check_97747815740f_9 e = .matched ↔ backed check_97747815740f_9 e :=
  matched_iff check_97747815740f_9 e
example : tests check_97747815740f_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第十五条（节选）　行政机关应当完善行政管理制度，
同一记录办理事项核对
-/
def check_8459f33416d3_15 : Rule :=
  ⟨"行政机关应当", false, .actImprove, "行政管理制度"⟩
theorem rule_8459f33416d3_15 (e : Evidence) :
    review check_8459f33416d3_15 e = .matched ↔ backed check_8459f33416d3_15 e :=
  matched_iff check_8459f33416d3_15 e
example : tests check_8459f33416d3_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第十三条（节选）　高速公路养护作业需要部分封闭路面或者中断交通的，应当编制施工路段现场管理方案，
同一记录办理事项核对
-/
def check_b7611b55c640_13 : Rule :=
  ⟨"高速公路养护作业需要部分封闭路面或者中断交通的，应当", false, .actPrepare, "施工路段现场管理方案"⟩
theorem rule_b7611b55c640_13 (e : Evidence) :
    review check_b7611b55c640_13 e = .matched ↔ backed check_b7611b55c640_13 e :=
  matched_iff check_b7611b55c640_13 e
example : tests check_b7611b55c640_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
