import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第二十二条（节选）　云冈石窟保护范围内的地下采掘监测工作，由市规划和自然资源主管部门负责，
办理管理主体
-/
def check_200a2db448db_22 : Rule := ⟨"云冈石窟保护范围内的地下采掘监测工作，", "市规划和自然资源主管部门", .administer, "负责", false, false⟩
theorem rule_200a2db448db_22 (e : Evidence) :
    review check_200a2db448db_22 e = .missing ↔ gap check_200a2db448db_22 e :=
  gap_iff check_200a2db448db_22 e
example : tests check_200a2db448db_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第二十三条（节选）　云冈石窟建设控制地带内生态环境监测工作，由市生态环境主管部门负责，
办理管理主体
-/
def check_200a2db448db_23 : Rule := ⟨"云冈石窟建设控制地带内生态环境监测工作，", "市生态环境主管部门", .administer, "负责", false, false⟩
theorem rule_200a2db448db_23 (e : Evidence) :
    review check_200a2db448db_23 e = .missing ↔ gap check_200a2db448db_23 e :=
  gap_iff check_200a2db448db_23 e
example : tests check_200a2db448db_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第十条（节选）　乡、镇人民代表大会每次会议的筹备工作，由本级人民代表大会上次会议主席团负责组织进行。
办理管理主体
-/
def check_5b8472ceeae1_10 : Rule := ⟨"乡、镇人民代表大会每次会议的筹备工作，", "本级人民代表大会上次会议主席团", .administer, "负责组织进行", false, false⟩
theorem rule_5b8472ceeae1_10 (e : Evidence) :
    review check_5b8472ceeae1_10 e = .missing ↔ gap check_5b8472ceeae1_10 e :=
  gap_iff check_5b8472ceeae1_10 e
example : tests check_5b8472ceeae1_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第二十二条（节选）　在市人民代表大会换届后，由市人大常委会决定任命的市人民政府组成人员，
决定审批主体
-/
def check_9fe493ce44e8_22 : Rule := ⟨"在市人民代表大会换届后，", "市人大常委会", .decide, "决定任命的市人民政府组成人员", false, false⟩
theorem rule_9fe493ce44e8_22 (e : Evidence) :
    review check_9fe493ce44e8_22 e = .missing ↔ gap check_9fe493ce44e8_22 e :=
  gap_iff check_9fe493ce44e8_22 e
example : tests check_9fe493ce44e8_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第五十三条（节选）　视察的方案、内容和具体安排由市人民代表大会常务委员会主任会议确定。
决定审批主体
-/
def check_d204bd00ac2f_53 : Rule := ⟨"视察的方案、内容和具体安排", "市人民代表大会常务委员会主任会议", .decide, "确定", false, false⟩
theorem rule_d204bd00ac2f_53 (e : Evidence) :
    review check_d204bd00ac2f_53 e = .missing ↔ gap check_d204bd00ac2f_53 e :=
  gap_iff check_d204bd00ac2f_53 e
example : tests check_d204bd00ac2f_53 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第八条（节选）　常务委员会会议的议程草案，由主任会议拟订，
制定编制主体
-/
def check_37b178b023ed_8 : Rule := ⟨"常务委员会会议的议程草案，", "主任会议", .prepare, "拟订", false, false⟩
theorem rule_37b178b023ed_8 (e : Evidence) :
    review check_37b178b023ed_8 e = .missing ↔ gap check_37b178b023ed_8 e :=
  gap_iff check_37b178b023ed_8 e
example : tests check_37b178b023ed_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第二十条（节选）　全体会议设立旁听席，旁听人员名单由常务委员会主任会议确定。
决定审批主体
-/
def check_c1021ec9d121_20 : Rule := ⟨"全体会议设立旁听席，旁听人员名单", "常务委员会主任会议", .decide, "确定", false, false⟩
theorem rule_c1021ec9d121_20 (e : Evidence) :
    review check_c1021ec9d121_20 e = .missing ↔ gap check_c1021ec9d121_20 e :=
  gap_iff check_c1021ec9d121_20 e
example : tests check_c1021ec9d121_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第十四条（节选）　在大会会议期间提出的代表议案，由各代表团负责将代表提出的议案，
办理管理主体
-/
def check_d7a4c312e6e7_14 : Rule := ⟨"在大会会议期间提出的代表议案，", "各代表团", .administer, "负责将代表提出的议案", false, false⟩
theorem rule_d7a4c312e6e7_14 (e : Evidence) :
    review check_d7a4c312e6e7_14 e = .missing ↔ gap check_d7a4c312e6e7_14 e :=
  gap_iff check_d7a4c312e6e7_14 e
example : tests check_d7a4c312e6e7_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第二十七条（节选）　质询案答复方式由大会主席团决定。
决定审批主体
-/
def check_d7a4c312e6e7_27 : Rule := ⟨"质询案答复方式", "大会主席团", .decide, "决定", false, false⟩
theorem rule_d7a4c312e6e7_27 (e : Evidence) :
    review check_d7a4c312e6e7_27 e = .missing ↔ gap check_d7a4c312e6e7_27 e :=
  gap_iff check_d7a4c312e6e7_27 e
example : tests check_d7a4c312e6e7_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第十八条（节选）　农村公路养护资金的不足部分，由县（区）、乡（镇）人民政府统筹安排解决。
组织实施主体
-/
def check_fdc9dd0261d6_18 : Rule := ⟨"农村公路养护资金的不足部分，", "县（区）、乡（镇）人民政府", .organize, "统筹安排解决", false, false⟩
theorem rule_fdc9dd0261d6_18 (e : Evidence) :
    review check_fdc9dd0261d6_18 e = .missing ↔ gap check_fdc9dd0261d6_18 e :=
  gap_iff check_fdc9dd0261d6_18 e
example : tests check_fdc9dd0261d6_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第十九条（节选）　农村公路养护资金，由县（区）人民政府交通运输主管部门提出具体安排计划，
制定编制主体
-/
def check_fdc9dd0261d6_19 : Rule := ⟨"农村公路养护资金，", "县（区）人民政府交通运输主管部门", .prepare, "提出具体安排计划", false, false⟩
theorem rule_fdc9dd0261d6_19 (e : Evidence) :
    review check_fdc9dd0261d6_19 e = .missing ↔ gap check_fdc9dd0261d6_19 e :=
  gap_iff check_fdc9dd0261d6_19 e
example : tests check_fdc9dd0261d6_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第二十一条（节选）　依法收取车辆通行费的农村公路，在收费期限内，由收费单位负责养护工作。
办理管理主体
-/
def check_fdc9dd0261d6_21 : Rule := ⟨"依法收取车辆通行费的农村公路，在收费期限内，", "收费单位", .administer, "负责养护工作", false, false⟩
theorem rule_fdc9dd0261d6_21 (e : Evidence) :
    review check_fdc9dd0261d6_21 e = .missing ↔ gap check_fdc9dd0261d6_21 e :=
  gap_iff check_fdc9dd0261d6_21 e
example : tests check_fdc9dd0261d6_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第三十九条（节选）　报请批准地方性法规，由市人民代表大会常务委员会法制工作委员会负责办理。
办理管理主体
-/
def check_96651660d287_39 : Rule := ⟨"报请批准地方性法规，", "市人民代表大会常务委员会法制工作委员会", .administer, "负责办理", false, false⟩
theorem rule_96651660d287_39 (e : Evidence) :
    review check_96651660d287_39 e = .missing ↔ gap check_96651660d287_39 e :=
  gap_iff check_96651660d287_39 e
example : tests check_96651660d287_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第十条（节选）　县人民政府所在地镇总体规划，由县人民政府组织编制，
组织实施主体
-/
def check_f61218c63b89_10 : Rule := ⟨"县人民政府所在地镇总体规划，", "县人民政府", .organize, "组织编制", false, false⟩
theorem rule_f61218c63b89_10 (e : Evidence) :
    review check_f61218c63b89_10 e = .missing ↔ gap check_f61218c63b89_10 e :=
  gap_iff check_f61218c63b89_10 e
example : tests check_f61218c63b89_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第十三条（节选）　县人民政府所在地镇的控制性详细规划由县城乡规划主管部门组织编制，
组织实施主体
-/
def check_f61218c63b89_13 : Rule := ⟨"县人民政府所在地镇的控制性详细规划", "县城乡规划主管部门", .organize, "组织编制", false, false⟩
theorem rule_f61218c63b89_13 (e : Evidence) :
    review check_f61218c63b89_13 e = .missing ↔ gap check_f61218c63b89_13 e :=
  gap_iff check_f61218c63b89_13 e
example : tests check_f61218c63b89_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第十六条（节选）　经济技术开发区总体规划，由市城乡规划主管部门组织编制，
组织实施主体
-/
def check_f61218c63b89_16 : Rule := ⟨"经济技术开发区总体规划，", "市城乡规划主管部门", .organize, "组织编制", false, false⟩
theorem rule_f61218c63b89_16 (e : Evidence) :
    review check_f61218c63b89_16 e = .missing ↔ gap check_f61218c63b89_16 e :=
  gap_iff check_f61218c63b89_16 e
example : tests check_f61218c63b89_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第十一条（节选）　水表出户改造费用由市人民政府规定。
制定编制主体
-/
def check_5134dad0058b_11 : Rule := ⟨"水表出户改造费用", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_5134dad0058b_11 (e : Evidence) :
    review check_5134dad0058b_11 e = .missing ↔ gap check_5134dad0058b_11 e :=
  gap_iff check_5134dad0058b_11 e
example : tests check_5134dad0058b_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第四十二条（节选）　供热设施在保修期内的维修、养护、更新、改造费用由建设单位负责。
办理管理主体
-/
def check_972a537b5bc5_42 : Rule := ⟨"供热设施在保修期内的维修、养护、更新、改造费用", "建设单位", .administer, "负责", false, false⟩
theorem rule_972a537b5bc5_42 (e : Evidence) :
    review check_972a537b5bc5_42 e = .missing ↔ gap check_972a537b5bc5_42 e :=
  gap_iff check_972a537b5bc5_42 e
example : tests check_972a537b5bc5_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第二十二条（节选）　实行物业管理的区域，由物业服务企业负责；
办理管理主体
-/
def check_c4f271ab3711_22 : Rule := ⟨"实行物业管理的区域，", "物业服务企业", .administer, "负责", false, false⟩
theorem rule_c4f271ab3711_22 (e : Evidence) :
    review check_c4f271ab3711_22 e = .missing ↔ gap check_c4f271ab3711_22 e :=
  gap_iff check_c4f271ab3711_22 e
example : tests check_c4f271ab3711_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第二十条（节选）　未实行物业管理的居住区的绿地，由产权单位负责，
办理管理主体
-/
def check_5b060620975d_20 : Rule := ⟨"未实行物业管理的居住区的绿地，", "产权单位", .administer, "负责", false, false⟩
theorem rule_5b060620975d_20 (e : Evidence) :
    review check_5b060620975d_20 e = .missing ↔ gap check_5b060620975d_20 e :=
  gap_iff check_5b060620975d_20 e
example : tests check_5b060620975d_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第十四条（节选）　未依法移交的市政设施由建设单位负责养护、维修。
办理管理主体
-/
def check_945a181b61ed_14 : Rule := ⟨"未依法移交的市政设施", "建设单位", .administer, "负责养护、维修", false, false⟩
theorem rule_945a181b61ed_14 (e : Evidence) :
    review check_945a181b61ed_14 e = .missing ↔ gap check_945a181b61ed_14 e :=
  gap_iff check_945a181b61ed_14 e
example : tests check_945a181b61ed_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第二十五条（节选）　工程竣工后，符合标准的，由市建筑安全生产监督管理机构颁发建筑安全标准化工地证书。
办理管理主体
-/
def check_163982b22200_25 : Rule := ⟨"工程竣工后，符合标准的，", "市建筑安全生产监督管理机构", .administer, "颁发建筑安全标准化工地证书", false, false⟩
theorem rule_163982b22200_25 (e : Evidence) :
    review check_163982b22200_25 e = .missing ↔ gap check_163982b22200_25 e :=
  gap_iff check_163982b22200_25 e
example : tests check_163982b22200_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第八条（节选）　公开拍卖由市人民政府组织。
组织实施主体
-/
def check_bb825c5980f3_8 : Rule := ⟨"公开拍卖", "市人民政府", .organize, "组织", false, false⟩
theorem rule_bb825c5980f3_8 (e : Evidence) :
    review check_bb825c5980f3_8 e = .missing ↔ gap check_bb825c5980f3_8 e :=
  gap_iff check_bb825c5980f3_8 e
example : tests check_bb825c5980f3_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第二十条（节选）　在本办法实施中的具体问题由市民政部门负责解释。
办理管理主体
-/
def check_4282971dfe6b_20 : Rule := ⟨"在本办法实施中的具体问题", "市民政部门", .administer, "负责解释", false, false⟩
theorem rule_4282971dfe6b_20 (e : Evidence) :
    review check_4282971dfe6b_20 e = .missing ↔ gap check_4282971dfe6b_20 e :=
  gap_iff check_4282971dfe6b_20 e
example : tests check_4282971dfe6b_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第十三条（节选）　实行水环境质量生态补偿机制，补偿办法由市人民政府制定。
制定编制主体
-/
def check_e3b261dde8e6_13 : Rule := ⟨"实行水环境质量生态补偿机制，补偿办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_e3b261dde8e6_13 (e : Evidence) :
    review check_e3b261dde8e6_13 e = .missing ↔ gap check_e3b261dde8e6_13 e :=
  gap_iff check_e3b261dde8e6_13 e
example : tests check_e3b261dde8e6_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第十七条（节选）　对河道管理范围内阻碍行洪的障碍物，按照谁设障、谁清除的原则，由水行政主管部门提出清障计划和实施方案，
制定编制主体
-/
def check_3d83fec97de0_17 : Rule := ⟨"对河道管理范围内阻碍行洪的障碍物，按照谁设障、谁清除的原则，", "水行政主管部门", .prepare, "提出清障计划和实施方案", false, false⟩
theorem rule_3d83fec97de0_17 (e : Evidence) :
    review check_3d83fec97de0_17 e = .missing ↔ gap check_3d83fec97de0_17 e :=
  gap_iff check_3d83fec97de0_17 e
example : tests check_3d83fec97de0_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第四十条（节选）　依法关闭矿井，由县（区）人民政府组织实施，
组织实施主体
-/
def check_a58592d3c24a_40 : Rule := ⟨"依法关闭矿井，", "县（区）人民政府", .organize, "组织实施", false, false⟩
theorem rule_a58592d3c24a_40 (e : Evidence) :
    review check_a58592d3c24a_40 e = .missing ↔ gap check_a58592d3c24a_40 e :=
  gap_iff check_a58592d3c24a_40 e
example : tests check_a58592d3c24a_40 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第四十一条（节选）　矿井关闭后，由县（区）人民政府组织验收，
组织实施主体
-/
def check_a58592d3c24a_41 : Rule := ⟨"矿井关闭后，", "县（区）人民政府", .organize, "组织验收", false, false⟩
theorem rule_a58592d3c24a_41 (e : Evidence) :
    review check_a58592d3c24a_41 e = .missing ↔ gap check_a58592d3c24a_41 e :=
  gap_iff check_a58592d3c24a_41 e
example : tests check_a58592d3c24a_41 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第五十二条（节选）　业主委员会成立后，专项维修资金的使用由物业服务企业提出使用计划，
制定编制主体
-/
def check_e3545483c009_52 : Rule := ⟨"业主委员会成立后，专项维修资金的使用", "物业服务企业", .prepare, "提出使用计划", false, false⟩
theorem rule_e3545483c009_52 (e : Evidence) :
    review check_e3545483c009_52 e = .missing ↔ gap check_e3545483c009_52 e :=
  gap_iff check_e3545483c009_52 e
example : tests check_e3545483c009_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第二条（节选）　实施生活垃圾分类管理的具体区域由市人民政府确定，
决定审批主体
-/
def check_08e395906c66_2 : Rule := ⟨"实施生活垃圾分类管理的具体区域", "市人民政府", .decide, "确定", false, false⟩
theorem rule_08e395906c66_2 (e : Evidence) :
    review check_08e395906c66_2 e = .missing ↔ gap check_08e395906c66_2 e :=
  gap_iff check_08e395906c66_2 e
example : tests check_08e395906c66_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第二十条（节选）　未实行物业管理的农村集中居住区，由村民委员会负责。
办理管理主体
-/
def check_08e395906c66_20 : Rule := ⟨"未实行物业管理的农村集中居住区，", "村民委员会", .administer, "负责", false, false⟩
theorem rule_08e395906c66_20 (e : Evidence) :
    review check_08e395906c66_20 e = .missing ↔ gap check_08e395906c66_20 e :=
  gap_iff check_08e395906c66_20 e
example : tests check_08e395906c66_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第八条（节选）　行政执法机关及法律、法规授权的具有行政执法主体资格的组织由市、县（区）人民政府向社会公布。
公告发布主体
-/
def check_5fe93e8bc769_8 : Rule := ⟨"行政执法机关及法律、法规授权的具有行政执法主体资格的组织", "市、县（区）人民政府", .publish, "向社会公布", false, false⟩
theorem rule_5fe93e8bc769_8 (e : Evidence) :
    review check_5fe93e8bc769_8 e = .missing ↔ gap check_5fe93e8bc769_8 e :=
  gap_iff check_5fe93e8bc769_8 e
example : tests check_5fe93e8bc769_8 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
