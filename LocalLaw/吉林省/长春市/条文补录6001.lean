import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第二十三条（节选）　对全国、省人民代表大会常务委员会或者专门委员会下发的征求意见的法律、法规草案，以及委托市人民代表大会常务委员会开展的执法检查，有关专门委员会应当按照要求办理，并及时报告办理意见和结果。
同案两步履行核对
-/
def check_0aaffe2a5415_23 : Rule :=
  ⟨"对全国、省人民代表大会常务委员会或者专门委员会下发的征求意见的法律、法规草案，以及委托市人民代表大会常务委员会开展的执法检查，有关专门委员会应当", "按照要求办理", "并", "及时报告办理意见和结果", .must⟩
theorem rule_0aaffe2a5415_23 (e : Evidence) :
    review check_0aaffe2a5415_23 e = .met ↔ complete check_0aaffe2a5415_23 e :=
  met_iff check_0aaffe2a5415_23 e
example : tests check_0aaffe2a5415_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第四十八条（节选）　候选人的提名人，应当向会议介绍候选人的情况和提名理由，并对代表提出的问题作必要的口头或者书面说明。
同案两步履行核对
-/
def check_ba56b5dabdff_48 : Rule :=
  ⟨"候选人的提名人，应当", "向会议介绍候选人的情况和提名理由", "并", "对代表提出的问题作必要的口头或者书面说明", .must⟩
theorem rule_ba56b5dabdff_48 (e : Evidence) :
    review check_ba56b5dabdff_48 e = .met ↔ complete check_ba56b5dabdff_48 e :=
  met_iff check_ba56b5dabdff_48 e
example : tests check_ba56b5dabdff_48 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第十六条（节选）　在城市公共供水管网覆盖范围内的自备水井，应当予以关闭，不得使用。
同案履行及禁止核对
-/
def check_7b8391d0e3f8_16 : Rule :=
  ⟨"在城市公共供水管网覆盖范围内的自备水井，应当", "予以关闭", "不得", "使用", .mustNot⟩
theorem rule_7b8391d0e3f8_16 (e : Evidence) :
    review check_7b8391d0e3f8_16 e = .met ↔ complete check_7b8391d0e3f8_16 e :=
  met_iff check_7b8391d0e3f8_16 e
example : tests check_7b8391d0e3f8_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第二十四条（节选）　有关部门对侵犯老年人合法权益的申诉、控告、检举，应当依照法定程序及时查处，不得推诿、拖延。
同案履行及禁止核对
-/
def check_80470668d3a0_24 : Rule :=
  ⟨"有关部门对侵犯老年人合法权益的申诉、控告、检举，应当", "依照法定程序及时查处", "不得", "推诿、拖延", .mustNot⟩
theorem rule_80470668d3a0_24 (e : Evidence) :
    review check_80470668d3a0_24 e = .met ↔ complete check_80470668d3a0_24 e :=
  met_iff check_80470668d3a0_24 e
example : tests check_80470668d3a0_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第八条（节选）　各级各类体育协会、俱乐部、健身辅导站(点)应当接受体育行政部门的指导，依法组织开展科学、文明、安全的全民健身活动。
并列行动分别核对
-/
def check_a12901c45cbf_8 : Rule :=
  ⟨"各级各类体育协会、俱乐部、健身辅导站(点)应当", "接受体育行政部门的指导", "", "依法组织开展科学、文明、安全的全民健身活动", .must⟩
theorem rule_a12901c45cbf_8 (e : Evidence) :
    review check_a12901c45cbf_8 e = .met ↔ complete check_a12901c45cbf_8 e :=
  met_iff check_a12901c45cbf_8 e
example : tests check_a12901c45cbf_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第九条（节选）　新闻媒体应当开展对全民健身活动的宣传，推广、普及全民健身知识。
并列行动分别核对
-/
def check_a12901c45cbf_9 : Rule :=
  ⟨"新闻媒体应当", "开展对全民健身活动的宣传", "", "推广、普及全民健身知识", .must⟩
theorem rule_a12901c45cbf_9 (e : Evidence) :
    review check_a12901c45cbf_9 e = .met ↔ complete check_a12901c45cbf_9 e :=
  met_iff check_a12901c45cbf_9 e
example : tests check_a12901c45cbf_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第十二条（节选）　村农民技术人员经有关部门考核评定，符合条件的应当按有关规定授予相应的技术职称，并发给证书。
同案两步履行核对
-/
def check_f2cfa542b52f_12 : Rule :=
  ⟨"村农民技术人员经有关部门考核评定，符合条件的应当", "按有关规定授予相应的技术职称", "并", "发给证书", .must⟩
theorem rule_f2cfa542b52f_12 (e : Evidence) :
    review check_f2cfa542b52f_12 e = .met ↔ complete check_f2cfa542b52f_12 e :=
  met_iff check_f2cfa542b52f_12 e
example : tests check_f2cfa542b52f_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第六条（节选）　城乡规划和建设应当保护历史建筑、历史文化街区、历史文化名镇（村）等历史文化遗产，保护城乡特有风貌。
并列行动分别核对
-/
def check_5152916e18a2_6 : Rule :=
  ⟨"城乡规划和建设应当", "保护历史建筑、历史文化街区、历史文化名镇（村）等历史文化遗产", "", "保护城乡特有风貌", .must⟩
theorem rule_5152916e18a2_6 (e : Evidence) :
    review check_5152916e18a2_6 e = .met ↔ complete check_5152916e18a2_6 e :=
  met_iff check_5152916e18a2_6 e
example : tests check_5152916e18a2_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第三十三条（节选）　向供热经营企业供应水、电、燃气、燃油、煤炭或者热能的单位，应当保障供应，不得擅自中断。
同案履行及禁止核对
-/
def check_50454684dd2d_33 : Rule :=
  ⟨"向供热经营企业供应水、电、燃气、燃油、煤炭或者热能的单位，应当", "保障供应", "不得", "擅自中断", .mustNot⟩
theorem rule_50454684dd2d_33 (e : Evidence) :
    review check_50454684dd2d_33 e = .met ↔ complete check_50454684dd2d_33 e :=
  met_iff check_50454684dd2d_33 e
example : tests check_50454684dd2d_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第十四条（节选）　房地产权利人转让房地产，应当向房地产交易机构和税务机关如实申报成交价格，不得瞒报或者作不实的申报。
同案履行及禁止核对
-/
def check_264a0976f5e9_14 : Rule :=
  ⟨"房地产权利人转让房地产，应当", "向房地产交易机构和税务机关如实申报成交价格", "不得", "瞒报或者作不实的申报", .mustNot⟩
theorem rule_264a0976f5e9_14 (e : Evidence) :
    review check_264a0976f5e9_14 e = .met ↔ complete check_264a0976f5e9_14 e :=
  met_iff check_264a0976f5e9_14 e
example : tests check_264a0976f5e9_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第二十一条（节选）　用水单位的设备冷却水、空调冷却水必须循环使用，不得直接排放。
同案履行及禁止核对
-/
def check_fcab172d4a99_21 : Rule :=
  ⟨"用水单位的设备冷却水、空调冷却水必须", "循环使用", "不得", "直接排放", .mustNot⟩
theorem rule_fcab172d4a99_21 (e : Evidence) :
    review check_fcab172d4a99_21 e = .met ↔ complete check_fcab172d4a99_21 e :=
  met_iff check_fcab172d4a99_21 e
example : tests check_fcab172d4a99_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第十二条（节选）　市、县（市）区、乡镇人民代表大会的代表中，按照有关规定应当有适当数量的妇女代表，并逐步提高妇女代表的比例。
同案两步履行核对
-/
def check_9f45e7c83c59_12 : Rule :=
  ⟨"市、县（市）区、乡镇人民代表大会的代表中，按照有关规定应当", "有适当数量的妇女代表", "并", "逐步提高妇女代表的比例", .must⟩
theorem rule_9f45e7c83c59_12 (e : Evidence) :
    review check_9f45e7c83c59_12 e = .met ↔ complete check_9f45e7c83c59_12 e :=
  met_iff check_9f45e7c83c59_12 e
example : tests check_9f45e7c83c59_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第十一条（节选）　广播、电视、报刊、网络等媒体应当履行安全生产公益宣传教育义务，加强对安全生产的舆论监督。
并列行动分别核对
-/
def check_df78ac8642fc_11 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", "履行安全生产公益宣传教育义务", "", "加强对安全生产的舆论监督", .must⟩
theorem rule_df78ac8642fc_11 (e : Evidence) :
    review check_df78ac8642fc_11 e = .met ↔ complete check_df78ac8642fc_11 e :=
  met_iff check_df78ac8642fc_11 e
example : tests check_df78ac8642fc_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第五十二条（节选）　新建、改建、扩建的工程项目，应当按照城市排水与污水处理规划同步配套建设城市排水设施，并同时投入使用。
同案两步履行核对
-/
def check_232aed0c9b24_52 : Rule :=
  ⟨"新建、改建、扩建的工程项目，应当", "按照城市排水与污水处理规划同步配套建设城市排水设施", "并", "同时投入使用", .must⟩
theorem rule_232aed0c9b24_52 (e : Evidence) :
    review check_232aed0c9b24_52 e = .met ↔ complete check_232aed0c9b24_52 e :=
  met_iff check_232aed0c9b24_52 e
example : tests check_232aed0c9b24_52 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第六十四条（节选）　权利人处分房屋申请登记，登记机构受理登记申请但尚未将申请登记事项记载于房屋登记簿之前，第三人申请异议登记的，登记机构应当中止办理原登记申请，并书面通知申请人。
同案两步履行核对
-/
def check_d00e61dcbfa1_64 : Rule :=
  ⟨"权利人处分房屋申请登记，登记机构受理登记申请但尚未将申请登记事项记载于房屋登记簿之前，第三人申请异议登记的，登记机构应当", "中止办理原登记申请", "并", "书面通知申请人", .must⟩
theorem rule_d00e61dcbfa1_64 (e : Evidence) :
    review check_d00e61dcbfa1_64 e = .met ↔ complete check_d00e61dcbfa1_64 e :=
  met_iff check_d00e61dcbfa1_64 e
example : tests check_d00e61dcbfa1_64 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第二十四条（节选）　居住小区的物业服务企业或者其他管理人应当完善物业管理区域内停车管理制度，维护车辆停放秩序。
并列行动分别核对
-/
def check_a13915b9f595_24 : Rule :=
  ⟨"居住小区的物业服务企业或者其他管理人应当", "完善物业管理区域内停车管理制度", "", "维护车辆停放秩序", .must⟩
theorem rule_a13915b9f595_24 (e : Evidence) :
    review check_a13915b9f595_24 e = .met ↔ complete check_a13915b9f595_24 e :=
  met_iff check_a13915b9f595_24 e
example : tests check_a13915b9f595_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第十九条（节选）　装订档案应当使用国家统一规定的用品，并装入柜架保管。
同案两步履行核对
-/
def check_9ee2f44c6a15_19 : Rule :=
  ⟨"装订档案应当", "使用国家统一规定的用品", "并", "装入柜架保管", .must⟩
theorem rule_9ee2f44c6a15_19 (e : Evidence) :
    review check_9ee2f44c6a15_19 e = .met ↔ complete check_9ee2f44c6a15_19 e :=
  met_iff check_9ee2f44c6a15_19 e
example : tests check_9ee2f44c6a15_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第十条（节选）　永久基本农田规划应当以国土空间规划和农业资源调查区划为依据，并与城市总体规划、村镇建设规划、农业发展规划相协调。
同案两步履行核对
-/
def check_ed6aa9107147_10 : Rule :=
  ⟨"永久基本农田规划应当", "以国土空间规划和农业资源调查区划为依据", "并", "与城市总体规划、村镇建设规划、农业发展规划相协调", .must⟩
theorem rule_ed6aa9107147_10 (e : Evidence) :
    review check_ed6aa9107147_10 e = .met ↔ complete check_ed6aa9107147_10 e :=
  met_iff check_ed6aa9107147_10 e
example : tests check_ed6aa9107147_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第四条（节选）　生活垃圾处理应当遵循政府主导、全民参与、城乡统筹、系统推进的原则，实行减量化、资源化、无害化管理。
并列行动分别核对
-/
def check_37a5d2476fb6_4 : Rule :=
  ⟨"生活垃圾处理应当", "遵循政府主导、全民参与、城乡统筹、系统推进的原则", "", "实行减量化、资源化、无害化管理", .must⟩
theorem rule_37a5d2476fb6_4 (e : Evidence) :
    review check_37a5d2476fb6_4 e = .met ↔ complete check_37a5d2476fb6_4 e :=
  met_iff check_37a5d2476fb6_4 e
example : tests check_37a5d2476fb6_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第七十条（节选）　首次投放市场的，政府采购应当率先购买，不得以商业业绩为由予以限制。
同案履行及禁止核对
-/
def check_61cff7ee9619_70 : Rule :=
  ⟨"首次投放市场的，政府采购应当", "率先购买", "不得", "以商业业绩为由予以限制", .mustNot⟩
theorem rule_61cff7ee9619_70 (e : Evidence) :
    review check_61cff7ee9619_70 e = .met ↔ complete check_61cff7ee9619_70 e :=
  met_iff check_61cff7ee9619_70 e
example : tests check_61cff7ee9619_70 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第三十一条（节选）　从事畜禽屠宰，肉品生产、加工、贮存、运输、销售等经营活动的组织和个人应当接受有关部门的监督检查，并按照规定提供相关资料和样品。
同案两步履行核对
-/
def check_d77b6c85b624_31 : Rule :=
  ⟨"从事畜禽屠宰，肉品生产、加工、贮存、运输、销售等经营活动的组织和个人应当", "接受有关部门的监督检查", "并", "按照规定提供相关资料和样品", .must⟩
theorem rule_d77b6c85b624_31 (e : Evidence) :
    review check_d77b6c85b624_31 e = .met ↔ complete check_d77b6c85b624_31 e :=
  met_iff check_d77b6c85b624_31 e
example : tests check_d77b6c85b624_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第十五条（节选）　计划用水户应当根据年度用水计划自行确定月度计划用水量，并报送辖区水行政主管部门或者城市节约用水主管部门。
同案两步履行核对
-/
def check_3cc866b87cd9_15 : Rule :=
  ⟨"计划用水户应当", "根据年度用水计划自行确定月度计划用水量", "并", "报送辖区水行政主管部门或者城市节约用水主管部门", .must⟩
theorem rule_3cc866b87cd9_15 (e : Evidence) :
    review check_3cc866b87cd9_15 e = .met ↔ complete check_3cc866b87cd9_15 e :=
  met_iff check_3cc866b87cd9_15 e
example : tests check_3cc866b87cd9_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第十七条（节选）　设计单位在工程项目或者产品设计中应当遵守国家节能规范和标准，不得采用国家明令淘汰的用能产品。
同案履行及禁止核对
-/
def check_a3affde58831_17 : Rule :=
  ⟨"设计单位在工程项目或者产品设计中应当", "遵守国家节能规范和标准", "不得", "采用国家明令淘汰的用能产品", .mustNot⟩
theorem rule_a3affde58831_17 (e : Evidence) :
    review check_a3affde58831_17 e = .met ↔ complete check_a3affde58831_17 e :=
  met_iff check_a3affde58831_17 e
example : tests check_a3affde58831_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第十四条（节选）　街道办事处应当落实国家和省、市有关就业促进的政策和措施，开展以就业援助为重点的公共就业服务。
并列行动分别核对
-/
def check_f05c7bb461dc_14 : Rule :=
  ⟨"街道办事处应当", "落实国家和省、市有关就业促进的政策和措施", "", "开展以就业援助为重点的公共就业服务", .must⟩
theorem rule_f05c7bb461dc_14 (e : Evidence) :
    review check_f05c7bb461dc_14 e = .met ↔ complete check_f05c7bb461dc_14 e :=
  met_iff check_f05c7bb461dc_14 e
example : tests check_f05c7bb461dc_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第三十九条（节选）　街道办事处应当加强与工会、共青团、妇联等组织和辖区企事业单位的沟通协调，组织、引导其有序参与辖区有关服务管理活动和社会治理。
并列行动分别核对
-/
def check_f05c7bb461dc_39 : Rule :=
  ⟨"街道办事处应当", "加强与工会、共青团、妇联等组织和辖区企事业单位的沟通协调", "", "组织、引导其有序参与辖区有关服务管理活动和社会治理", .must⟩
theorem rule_f05c7bb461dc_39 (e : Evidence) :
    review check_f05c7bb461dc_39 e = .met ↔ complete check_f05c7bb461dc_39 e :=
  met_iff check_f05c7bb461dc_39 e
example : tests check_f05c7bb461dc_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第三十五条（节选）　在轨道交通车站或者车厢内拍摄影视剧、广告、宣传片等，应当征得轨道交通运营单位同意，并遵守相关法律、法规的规定。
同案两步履行核对
-/
def check_2ed894ca30c5_35 : Rule :=
  ⟨"在轨道交通车站或者车厢内拍摄影视剧、广告、宣传片等，应当", "征得轨道交通运营单位同意", "并", "遵守相关法律、法规的规定", .must⟩
theorem rule_2ed894ca30c5_35 (e : Evidence) :
    review check_2ed894ca30c5_35 e = .met ↔ complete check_2ed894ca30c5_35 e :=
  met_iff check_2ed894ca30c5_35 e
example : tests check_2ed894ca30c5_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第十二条（节选）　市、县（市）和双阳区、九台区人民政府应当建设应急水源或者备用水源，并加强对现有设施的维护和管理。
同案两步履行核对
-/
def check_5c11ad1a5271_12 : Rule :=
  ⟨"市、县（市）和双阳区、九台区人民政府应当", "建设应急水源或者备用水源", "并", "加强对现有设施的维护和管理", .must⟩
theorem rule_5c11ad1a5271_12 (e : Evidence) :
    review check_5c11ad1a5271_12 e = .met ↔ complete check_5c11ad1a5271_12 e :=
  met_iff check_5c11ad1a5271_12 e
example : tests check_5c11ad1a5271_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
