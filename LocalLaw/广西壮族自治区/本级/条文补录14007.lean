import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第十二条（节选）　县级以上人民政府及其有关部门应当落实国家对小型微型企业行政事业性收费减免优惠政策，
同一记录办理事项核对
-/
def check_1d5c2d7c2c8b_12 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当", false, .actImplement, "国家对小型微型企业行政事业性收费减免优惠政策"⟩
theorem rule_1d5c2d7c2c8b_12 (e : Evidence) :
    review check_1d5c2d7c2c8b_12 e = .matched ↔ backed check_1d5c2d7c2c8b_12 e :=
  matched_iff check_1d5c2d7c2c8b_12 e
example : tests check_1d5c2d7c2c8b_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第四十四条（节选）　各级人民政府及其有关部门应当实施国土综合整治，
同一记录办理事项核对
-/
def check_0abd633ae6c7_44 : Rule :=
  ⟨"各级人民政府及其有关部门应当", false, .actApply, "国土综合整治"⟩
theorem rule_0abd633ae6c7_44 (e : Evidence) :
    review check_0abd633ae6c7_44 e = .matched ↔ backed check_0abd633ae6c7_44 e :=
  matched_iff check_0abd633ae6c7_44 e
example : tests check_0abd633ae6c7_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第五十二条（节选）　自治区人民政府及其有关部门应当健全乡镇人民政府、街道办事处行使相对集中行政处罚权的保障机制和业务指导监督机制；
同一记录办理事项核对
-/
def check_0abd633ae6c7_52 : Rule :=
  ⟨"自治区人民政府及其有关部门应当", false, .actStrengthen, "乡镇人民政府、街道办事处行使相对集中行政处罚权的保障机制和业务指导监督机制"⟩
theorem rule_0abd633ae6c7_52 (e : Evidence) :
    review check_0abd633ae6c7_52 e = .matched ↔ backed check_0abd633ae6c7_52 e :=
  matched_iff check_0abd633ae6c7_52 e
example : tests check_0abd633ae6c7_52 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第二条（节选）　农业机械安全监督管理，应当遵循依法管理、安全生产、方便群众的原则。
同一记录办理事项核对
-/
def check_db16ac8789e5_2 : Rule :=
  ⟨"农业机械安全监督管理，应当", false, .actFollow, "依法管理、安全生产、方便群众的原则"⟩
theorem rule_db16ac8789e5_2 (e : Evidence) :
    review check_db16ac8789e5_2 e = .matched ↔ backed check_db16ac8789e5_2 e :=
  matched_iff check_db16ac8789e5_2 e
example : tests check_db16ac8789e5_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第三十四条（节选）　没收违法所得和收缴罚款，应当出具自治区财政主管部门印制的罚没收据。
同一记录办理事项核对
-/
def check_1249672d3bd7_34 : Rule :=
  ⟨"没收违法所得和收缴罚款，应当", false, .actProvide, "自治区财政主管部门印制的罚没收据"⟩
theorem rule_1249672d3bd7_34 (e : Evidence) :
    review check_1249672d3bd7_34 e = .matched ↔ backed check_1249672d3bd7_34 e :=
  matched_iff check_1249672d3bd7_34 e
example : tests check_1249672d3bd7_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第十条（节选）　执法检查组成员从本级人大常委会组成人员、有关专门委员会组成人员或者工作机构的人员中确定，并可以邀请本级人民代表大会代表参加。
同一记录可选事项核对
-/
def check_8472b5f24357_10 : Rule :=
  ⟨"执法检查组成员从本级人大常委会组成人员、有关专门委员会组成人员或者工作机构的人员中确定，并可以", true, .actInvite, "本级人民代表大会代表参加"⟩
theorem rule_8472b5f24357_10 (e : Evidence) :
    review check_8472b5f24357_10 e = .matched ↔ backed check_8472b5f24357_10 e :=
  matched_iff check_8472b5f24357_10 e
example : tests check_8472b5f24357_10 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第四条（节选）　城市管理综合执法应当遵循合法、合理、公正、公开原则，
同一记录办理事项核对
-/
def check_168518b7c9d2_4 : Rule :=
  ⟨"城市管理综合执法应当", false, .actFollow, "合法、合理、公正、公开原则"⟩
theorem rule_168518b7c9d2_4 (e : Evidence) :
    review check_168518b7c9d2_4 e = .matched ↔ backed check_168518b7c9d2_4 e :=
  matched_iff check_168518b7c9d2_4 e
example : tests check_168518b7c9d2_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第三十一条（节选）　城市管理综合执法部门作出行政处罚决定之前，应当告知当事人拟作出的行政处罚决定内容以及事实、理由、依据，
同一记录办理事项核对
-/
def check_168518b7c9d2_31 : Rule :=
  ⟨"城市管理综合执法部门作出行政处罚决定之前，应当", false, .actInform, "当事人拟作出的行政处罚决定内容以及事实、理由、依据"⟩
theorem rule_168518b7c9d2_31 (e : Evidence) :
    review check_168518b7c9d2_31 e = .matched ↔ backed check_168518b7c9d2_31 e :=
  matched_iff check_168518b7c9d2_31 e
example : tests check_168518b7c9d2_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第八条（节选）　台湾同胞投资者依法可以设立股份公司、投资性公司、保税工厂、保税仓库；
同一记录可选事项核对
-/
def check_60290c8d1d1c_8 : Rule :=
  ⟨"台湾同胞投资者依法可以", true, .actCreate, "股份公司、投资性公司、保税工厂、保税仓库"⟩
theorem rule_60290c8d1d1c_8 (e : Evidence) :
    review check_60290c8d1d1c_8 e = .matched ↔ backed check_60290c8d1d1c_8 e :=
  matched_iff check_60290c8d1d1c_8 e
example : tests check_60290c8d1d1c_8 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第十九条（节选）　各级人民政府应当采取特殊政策和措施，
同一记录办理事项核对
-/
def check_dc5ccb12a94a_19 : Rule :=
  ⟨"各级人民政府应当", false, .actTake, "特殊政策和措施"⟩
theorem rule_dc5ccb12a94a_19 (e : Evidence) :
    review check_dc5ccb12a94a_19 e = .matched ↔ backed check_dc5ccb12a94a_19 e :=
  matched_iff check_dc5ccb12a94a_19 e
example : tests check_dc5ccb12a94a_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第五十条（节选）　县级以上人民政府及其有关部门应当组织有关专业机构和人员，
同一记录办理事项核对
-/
def check_1f21668d2bba_50 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当", false, .actOrganize, "有关专业机构和人员"⟩
theorem rule_1f21668d2bba_50 (e : Evidence) :
    review check_1f21668d2bba_50 e = .matched ↔ backed check_1f21668d2bba_50 e :=
  matched_iff check_1f21668d2bba_50 e
example : tests check_1f21668d2bba_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第三十八条（节选）　巴马盘阳河流域各级人民政府应当制定优先保护水源涵养林、水土保持林的优惠政策和措施，
同一记录办理事项核对
-/
def check_43f787d9297f_38 : Rule :=
  ⟨"巴马盘阳河流域各级人民政府应当", false, .actMake, "优先保护水源涵养林、水土保持林的优惠政策和措施"⟩
theorem rule_43f787d9297f_38 (e : Evidence) :
    review check_43f787d9297f_38 e = .matched ↔ backed check_43f787d9297f_38 e :=
  matched_iff check_43f787d9297f_38 e
example : tests check_43f787d9297f_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第二十三条（节选）　志愿服务组织与境外组织合作开展志愿服务活动，应当遵守国家有关规定，
同一记录办理事项核对
-/
def check_36cb7aec25a5_23 : Rule :=
  ⟨"志愿服务组织与境外组织合作开展志愿服务活动，应当", false, .actObserve, "国家有关规定"⟩
theorem rule_36cb7aec25a5_23 (e : Evidence) :
    review check_36cb7aec25a5_23 e = .matched ↔ backed check_36cb7aec25a5_23 e :=
  matched_iff check_36cb7aec25a5_23 e
example : tests check_36cb7aec25a5_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第二十六条（节选）　县级以上人民政府交通运输主管部门以及负责水路运输管理的部门应当建立水路运输经营者、水路运输辅助业务经营者诚信档案，
同一记录办理事项核对
-/
def check_df6a4cf76645_26 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门以及负责水路运输管理的部门应当", false, .actBuild, "水路运输经营者、水路运输辅助业务经营者诚信档案"⟩
theorem rule_df6a4cf76645_26 (e : Evidence) :
    review check_df6a4cf76645_26 e = .matched ↔ backed check_df6a4cf76645_26 e :=
  matched_iff check_df6a4cf76645_26 e
example : tests check_df6a4cf76645_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第十八条（节选）　自治区和漓江流域各级人民政府应当制定优先保护水源涵养林、水土保持林的优惠政策和措施，
同一记录办理事项核对
-/
def check_7f50d9566151_18 : Rule :=
  ⟨"自治区和漓江流域各级人民政府应当", false, .actMake, "优先保护水源涵养林、水土保持林的优惠政策和措施"⟩
theorem rule_7f50d9566151_18 (e : Evidence) :
    review check_7f50d9566151_18 e = .matched ↔ backed check_7f50d9566151_18 e :=
  matched_iff check_7f50d9566151_18 e
example : tests check_7f50d9566151_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第九十一条（节选）　街道办事处、乡镇人民政府应当明确负责物业管理的工作机构，
同一记录办理事项核对
-/
def check_d2c63f5fc350_91 : Rule :=
  ⟨"街道办事处、乡镇人民政府应当", false, .actSpecify, "负责物业管理的工作机构"⟩
theorem rule_d2c63f5fc350_91 (e : Evidence) :
    review check_d2c63f5fc350_91 e = .matched ↔ backed check_d2c63f5fc350_91 e :=
  matched_iff check_d2c63f5fc350_91 e
example : tests check_d2c63f5fc350_91 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第三十条（节选）　县级以上人民政府应当制定职业教育师资队伍建设规划，
同一记录办理事项核对
-/
def check_389391b7d573_30 : Rule :=
  ⟨"县级以上人民政府应当", false, .actMake, "职业教育师资队伍建设规划"⟩
theorem rule_389391b7d573_30 (e : Evidence) :
    review check_389391b7d573_30 e = .matched ↔ backed check_389391b7d573_30 e :=
  matched_iff check_389391b7d573_30 e
example : tests check_389391b7d573_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第三条（节选）　预防未成年人犯罪应当遵循预防为主原则，
同一记录办理事项核对
-/
def check_7fb4ee274020_3 : Rule :=
  ⟨"预防未成年人犯罪应当", false, .actFollow, "预防为主原则"⟩
theorem rule_7fb4ee274020_3 (e : Evidence) :
    review check_7fb4ee274020_3 e = .matched ↔ backed check_7fb4ee274020_3 e :=
  matched_iff check_7fb4ee274020_3 e
example : tests check_7fb4ee274020_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
