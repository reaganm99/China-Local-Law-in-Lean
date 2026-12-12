import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第二条（节选）　省人民代表大会常务委员会（以下简称省人大常委会）任免国家机关工作人员，必须落实信念坚定、为民服务、勤政务实、敢于担当、清正廉洁的好干部标准，
同一记录办理事项核对
-/
def check_68dd06430c95_2 : Rule :=
  ⟨"省人民代表大会常务委员会（以下简称省人大常委会）任免国家机关工作人员，必须", false, .actImplement, "信念坚定、为民服务、勤政务实、敢于担当、清正廉洁的好干部标准"⟩
theorem rule_68dd06430c95_2 (e : Evidence) :
    review check_68dd06430c95_2 e = .matched ↔ backed check_68dd06430c95_2 e :=
  matched_iff check_68dd06430c95_2 e
example : tests check_68dd06430c95_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第十五条（节选）　常务委员会根据主任会议或者五分之一以上的常务委员会组成人员书面联名，可以组织关于特定问题的调查委员会，
同一记录可选事项核对
-/
def check_07c7abefa00e_15 : Rule :=
  ⟨"常务委员会根据主任会议或者五分之一以上的常务委员会组成人员书面联名，可以", true, .actOrganize, "关于特定问题的调查委员会"⟩
theorem rule_07c7abefa00e_15 (e : Evidence) :
    review check_07c7abefa00e_15 e = .matched ↔ backed check_07c7abefa00e_15 e :=
  matched_iff check_07c7abefa00e_15 e
example : tests check_07c7abefa00e_15 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《青海省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286165af2081
原文节选
第十条（节选）　常委会组成人员出席常委会会议，应当遵守常委会议事规则和有关规定，
同一记录办理事项核对
-/
def check_d11d357d96b4_10 : Rule :=
  ⟨"常委会组成人员出席常委会会议，应当", false, .actObserve, "常委会议事规则和有关规定"⟩
theorem rule_d11d357d96b4_10 (e : Evidence) :
    review check_d11d357d96b4_10 e = .matched ↔ backed check_d11d357d96b4_10 e :=
  matched_iff check_d11d357d96b4_10 e
example : tests check_d11d357d96b4_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省人民代表大会常务委员会组成人员履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630a9fcc553ed2
原文节选
第十一条（节选）　常委会办公厅、人事代表选举工作委员会应当采取问卷调查、开展评议等多种方式经常听取人大代表和基层群众对常委会组成人员履职情况的意见和评价，
同一记录办理事项核对
-/
def check_9617f1cc44be_11 : Rule :=
  ⟨"常委会办公厅、人事代表选举工作委员会应当", false, .actTake, "问卷调查、开展评议等多种方式经常听取人大代表和基层群众对常委会组成人员履职情况的意见和评价"⟩
theorem rule_9617f1cc44be_11 (e : Evidence) :
    review check_9617f1cc44be_11 e = .matched ↔ backed check_9617f1cc44be_11 e :=
  matched_iff check_9617f1cc44be_11 e
example : tests check_9617f1cc44be_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第十六条（节选）　常务委员会全体会议、联组会议对议案或者有关报告进行审议的时候，常务委员会办公厅应当通知有关机关负责人到会，
同一记录办理事项核对
-/
def check_e2000a668a9f_16 : Rule :=
  ⟨"常务委员会全体会议、联组会议对议案或者有关报告进行审议的时候，常务委员会办公厅应当", false, .actNotify, "有关机关负责人到会"⟩
theorem rule_e2000a668a9f_16 (e : Evidence) :
    review check_e2000a668a9f_16 e = .matched ↔ backed check_e2000a668a9f_16 e :=
  matched_iff check_e2000a668a9f_16 e
example : tests check_e2000a668a9f_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第二十六条（节选）　列入会议议程的议案，提案人和有关的省人民代表大会专门委员会、有关的省人民代表大会常务委员会工作机构应当提供有关的资料。
同一记录办理事项核对
-/
def check_b84ce2eb02a2_26 : Rule :=
  ⟨"列入会议议程的议案，提案人和有关的省人民代表大会专门委员会、有关的省人民代表大会常务委员会工作机构应当", false, .actSupply, "有关的资料"⟩
theorem rule_b84ce2eb02a2_26 (e : Evidence) :
    review check_b84ce2eb02a2_26 e = .matched ↔ backed check_b84ce2eb02a2_26 e :=
  matched_iff check_b84ce2eb02a2_26 e
example : tests check_b84ce2eb02a2_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第三十三条（节选）　双方应当履行合同，
同一记录办理事项核对
-/
def check_2e4dd505878b_33 : Rule :=
  ⟨"双方应当", false, .actFulfill, "合同"⟩
theorem rule_2e4dd505878b_33 (e : Evidence) :
    review check_2e4dd505878b_33 e = .matched ↔ backed check_2e4dd505878b_33 e :=
  matched_iff check_2e4dd505878b_33 e
example : tests check_2e4dd505878b_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第三十三条（节选）　推行政务服务事项告知承诺制，除直接涉及公共安全、金融安全、生态环境以及直接关系人身健康、生命财产安全的事项外，能够通过事中事后监管达到申请条件且不会产生严重后果的政务服务事项，可以采取告知承诺方式办理。
同一记录可选事项核对
-/
def check_b0874dab98fa_33 : Rule :=
  ⟨"推行政务服务事项告知承诺制，除直接涉及公共安全、金融安全、生态环境以及直接关系人身健康、生命财产安全的事项外，能够通过事中事后监管达到申请条件且不会产生严重后果的政务服务事项，可以", true, .actTake, "告知承诺方式办理"⟩
theorem rule_b0874dab98fa_33 (e : Evidence) :
    review check_b0874dab98fa_33 e = .matched ↔ backed check_b0874dab98fa_33 e :=
  matched_iff check_b0874dab98fa_33 e
example : tests check_b0874dab98fa_33 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第二十条（节选）　任何组织或者个人在全民健身活动中应当遵守法律法规和社会公德，
同一记录办理事项核对
-/
def check_525242599ec7_20 : Rule :=
  ⟨"任何组织或者个人在全民健身活动中应当", false, .actObserve, "法律法规和社会公德"⟩
theorem rule_525242599ec7_20 (e : Evidence) :
    review check_525242599ec7_20 e = .matched ↔ backed check_525242599ec7_20 e :=
  matched_iff check_525242599ec7_20 e
example : tests check_525242599ec7_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第二十五条（节选）　驾驶、操作实行牌证管理的农业机械的人员，必须接受专业培训和安全教育，
同一记录办理事项核对
-/
def check_1da674b2f354_25 : Rule :=
  ⟨"驾驶、操作实行牌证管理的农业机械的人员，必须", false, .actUndergo, "专业培训和安全教育"⟩
theorem rule_1da674b2f354_25 (e : Evidence) :
    review check_1da674b2f354_25 e = .matched ↔ backed check_1da674b2f354_25 e :=
  matched_iff check_1da674b2f354_25 e
example : tests check_1da674b2f354_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第四十五条（节选）　司法行政部门依法履行监督、检查职责，可以采取现场检查、调阅有关资料等措施。
同一记录可选事项核对
-/
def check_10e746c3e530_45 : Rule :=
  ⟨"司法行政部门依法履行监督、检查职责，可以", true, .actTake, "现场检查、调阅有关资料等措施"⟩
theorem rule_10e746c3e530_45 (e : Evidence) :
    review check_10e746c3e530_45 e = .matched ↔ backed check_10e746c3e530_45 e :=
  matched_iff check_10e746c3e530_45 e
example : tests check_10e746c3e530_45 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第十条（节选）　县级以上人民政府组织编制本行政区域的国土空间规划，应当落实国家对青藏高原国土空间开发保护要求，
同一记录办理事项核对
-/
def check_725980c6b219_10 : Rule :=
  ⟨"县级以上人民政府组织编制本行政区域的国土空间规划，应当", false, .actImplement, "国家对青藏高原国土空间开发保护要求"⟩
theorem rule_725980c6b219_10 (e : Evidence) :
    review check_725980c6b219_10 e = .matched ↔ backed check_725980c6b219_10 e :=
  matched_iff check_725980c6b219_10 e
example : tests check_725980c6b219_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第六条（节选）　生产经营单位制定或者修改安全生产规章制度、作出有关安全生产的决定，应当听取工会的意见。
同一记录办理事项核对
-/
def check_4a0c77326696_6 : Rule :=
  ⟨"生产经营单位制定或者修改安全生产规章制度、作出有关安全生产的决定，应当", false, .actHear, "工会的意见"⟩
theorem rule_4a0c77326696_6 (e : Evidence) :
    review check_4a0c77326696_6 e = .matched ↔ backed check_4a0c77326696_6 e :=
  matched_iff check_4a0c77326696_6 e
example : tests check_4a0c77326696_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第四十四条（节选）　进入宗教活动场所的人员，应当遵守宗教活动场所的有关规定，
同一记录办理事项核对
-/
def check_f3c20823b84a_44 : Rule :=
  ⟨"进入宗教活动场所的人员，应当", false, .actObserve, "宗教活动场所的有关规定"⟩
theorem rule_f3c20823b84a_44 (e : Evidence) :
    review check_f3c20823b84a_44 e = .matched ↔ backed check_f3c20823b84a_44 e :=
  matched_iff check_f3c20823b84a_44 e
example : tests check_f3c20823b84a_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第四十八条（节选）　主办的宗教团体、寺观教堂应当采取有效措施防止意外事故的发生，
同一记录办理事项核对
-/
def check_f3c20823b84a_48 : Rule :=
  ⟨"主办的宗教团体、寺观教堂应当", false, .actTake, "有效措施防止意外事故的发生"⟩
theorem rule_f3c20823b84a_48 (e : Evidence) :
    review check_f3c20823b84a_48 e = .matched ↔ backed check_f3c20823b84a_48 e :=
  matched_iff check_f3c20823b84a_48 e
example : tests check_f3c20823b84a_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第二十条（节选）　违法生产者或者销售者逃匿的，有关部门应当发布公告，
同一记录办理事项核对
-/
def check_21f017c20b8f_20 : Rule :=
  ⟨"违法生产者或者销售者逃匿的，有关部门应当", false, .actIssue, "公告"⟩
theorem rule_21f017c20b8f_20 (e : Evidence) :
    review check_21f017c20b8f_20 e = .matched ↔ backed check_21f017c20b8f_20 e :=
  matched_iff check_21f017c20b8f_20 e
example : tests check_21f017c20b8f_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第六条（节选）　从事母婴保健工作的人员，应当遵守职业道德，
同一记录办理事项核对
-/
def check_6fb228e6e27c_6 : Rule :=
  ⟨"从事母婴保健工作的人员，应当", false, .actObserve, "职业道德"⟩
theorem rule_6fb228e6e27c_6 (e : Evidence) :
    review check_6fb228e6e27c_6 e = .matched ↔ backed check_6fb228e6e27c_6 e :=
  matched_iff check_6fb228e6e27c_6 e
example : tests check_6fb228e6e27c_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第二十八条（节选）　从事水土保持的方案编制、工程监理、监测和评估的技术服务单位，应当执行国家有关技术规范和要求，
同一记录办理事项核对
-/
def check_c2d07e3a94ca_28 : Rule :=
  ⟨"从事水土保持的方案编制、工程监理、监测和评估的技术服务单位，应当", false, .actExecute, "国家有关技术规范和要求"⟩
theorem rule_c2d07e3a94ca_28 (e : Evidence) :
    review check_c2d07e3a94ca_28 e = .matched ↔ backed check_c2d07e3a94ca_28 e :=
  matched_iff check_c2d07e3a94ca_28 e
example : tests check_c2d07e3a94ca_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第三十六条（节选）　使用水工程供应的水应当缴纳水费。
同一记录办理事项核对
-/
def check_df3cae04d503_36 : Rule :=
  ⟨"使用水工程供应的水应当", false, .actPay, "水费"⟩
theorem rule_df3cae04d503_36 (e : Evidence) :
    review check_df3cae04d503_36 e = .matched ↔ backed check_df3cae04d503_36 e :=
  matched_iff check_df3cae04d503_36 e
example : tests check_df3cae04d503_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第三条（节选）　献血工作应当遵循政府主导、部门协调、公民自愿、社会参与的原则。
同一记录办理事项核对
-/
def check_cb302f924219_3 : Rule :=
  ⟨"献血工作应当", false, .actFollow, "政府主导、部门协调、公民自愿、社会参与的原则"⟩
theorem rule_cb302f924219_3 (e : Evidence) :
    review check_cb302f924219_3 e = .matched ↔ backed check_cb302f924219_3 e :=
  matched_iff check_cb302f924219_3 e
example : tests check_cb302f924219_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第十一条（节选）　广播、电视、报刊、网络等新闻媒体，应当开展献血公益性宣传，
同一记录办理事项核对
-/
def check_cb302f924219_11 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体，应当", false, .actCarryOut, "献血公益性宣传"⟩
theorem rule_cb302f924219_11 (e : Evidence) :
    review check_cb302f924219_11 e = .matched ↔ backed check_cb302f924219_11 e :=
  matched_iff check_cb302f924219_11 e
example : tests check_cb302f924219_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第三十条（节选）　因抢救事故需要移动部分物件时，必须作出标志，
同一记录办理事项核对
-/
def check_92ee84967417_30 : Rule :=
  ⟨"因抢救事故需要移动部分物件时，必须", false, .actRender, "标志"⟩
theorem rule_92ee84967417_30 (e : Evidence) :
    review check_92ee84967417_30 e = .matched ↔ backed check_92ee84967417_30 e :=
  matched_iff check_92ee84967417_30 e
example : tests check_92ee84967417_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第四十一条（节选）　省、州级人民政府应当设立节能专项资金，
同一记录办理事项核对
-/
def check_c7cf16e358ea_41 : Rule :=
  ⟨"省、州级人民政府应当", false, .actCreate, "节能专项资金"⟩
theorem rule_c7cf16e358ea_41 (e : Evidence) :
    review check_c7cf16e358ea_41 e = .matched ↔ backed check_c7cf16e358ea_41 e :=
  matched_iff check_c7cf16e358ea_41 e
example : tests check_c7cf16e358ea_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第二十六条（节选）　经批准猎捕或者经营利用野生动物及其产品的单位和个人，应当缴纳野生动物资源保护管理费。
同一记录办理事项核对
-/
def check_af9bf155eacf_26 : Rule :=
  ⟨"经批准猎捕或者经营利用野生动物及其产品的单位和个人，应当", false, .actPay, "野生动物资源保护管理费"⟩
theorem rule_af9bf155eacf_26 (e : Evidence) :
    review check_af9bf155eacf_26 e = .matched ↔ backed check_af9bf155eacf_26 e :=
  matched_iff check_af9bf155eacf_26 e
example : tests check_af9bf155eacf_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第四条（节选）　公民行使集会、游行、示威的权利，必须遵守宪法、法律和法规，
同一记录办理事项核对
-/
def check_50a0708a700a_4 : Rule :=
  ⟨"公民行使集会、游行、示威的权利，必须", false, .actObserve, "宪法、法律和法规"⟩
theorem rule_50a0708a700a_4 (e : Evidence) :
    review check_50a0708a700a_4 e = .matched ↔ backed check_50a0708a700a_4 e :=
  matched_iff check_50a0708a700a_4 e
example : tests check_50a0708a700a_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第十五条（节选）　村（社区）责任河长湖长应当开展河湖保护宣传；
同一记录办理事项核对
-/
def check_64ca5f05315d_15 : Rule :=
  ⟨"村（社区）责任河长湖长应当", false, .actCarryOut, "河湖保护宣传"⟩
theorem rule_64ca5f05315d_15 (e : Evidence) :
    review check_64ca5f05315d_15 e = .matched ↔ backed check_64ca5f05315d_15 e :=
  matched_iff check_64ca5f05315d_15 e
example : tests check_64ca5f05315d_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第三十条（节选）　学校应当执行国家和省教育行政部门关于课时和作业量的规定，
同一记录办理事项核对
-/
def check_640598eb8fb8_30 : Rule :=
  ⟨"学校应当", false, .actExecute, "国家和省教育行政部门关于课时和作业量的规定"⟩
theorem rule_640598eb8fb8_30 (e : Evidence) :
    review check_640598eb8fb8_30 e = .matched ↔ backed check_640598eb8fb8_30 e :=
  matched_iff check_640598eb8fb8_30 e
example : tests check_640598eb8fb8_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第十八条（节选）　工程造价咨询单位可以接受委托，
同一记录可选事项核对
-/
def check_37664d9b87a1_18 : Rule :=
  ⟨"工程造价咨询单位可以", true, .actUndergo, "委托"⟩
theorem rule_37664d9b87a1_18 (e : Evidence) :
    review check_37664d9b87a1_18 e = .matched ↔ backed check_37664d9b87a1_18 e :=
  matched_iff check_37664d9b87a1_18 e
example : tests check_37664d9b87a1_18 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第四十条（节选）　网络产品和服务提供者、个人信息处理者、智能终端产品制造者和销售者应当接受有关部门和社会的监督，
同一记录办理事项核对
-/
def check_d6fcc620bbf9_40 : Rule :=
  ⟨"网络产品和服务提供者、个人信息处理者、智能终端产品制造者和销售者应当", false, .actUndergo, "有关部门和社会的监督"⟩
theorem rule_d6fcc620bbf9_40 (e : Evidence) :
    review check_d6fcc620bbf9_40 e = .matched ↔ backed check_d6fcc620bbf9_40 e :=
  matched_iff check_d6fcc620bbf9_40 e
example : tests check_d6fcc620bbf9_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第十条（节选）　乡（镇）人民政府村民委员会选举工作指导机构或者本村五分之一以上有选举权的村民对不依法履行职责的村民选举委员会成员，可以提出免职建议。
同一记录可选事项核对
-/
def check_a93a589f7836_10 : Rule :=
  ⟨"乡（镇）人民政府村民委员会选举工作指导机构或者本村五分之一以上有选举权的村民对不依法履行职责的村民选举委员会成员，可以", true, .actPropose, "免职建议"⟩
theorem rule_a93a589f7836_10 (e : Evidence) :
    review check_a93a589f7836_10 e = .matched ↔ backed check_a93a589f7836_10 e :=
  matched_iff check_a93a589f7836_10 e
example : tests check_a93a589f7836_10 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第七条（节选）　省人民政府和涉及枸杞产业的市、县级人民政府以及新闻媒体应当开展枸杞产品质量安全法律、法规和枸杞产品知识的宣传，
同一记录办理事项核对
-/
def check_bc22e5c01edd_7 : Rule :=
  ⟨"省人民政府和涉及枸杞产业的市、县级人民政府以及新闻媒体应当", false, .actCarryOut, "枸杞产品质量安全法律、法规和枸杞产品知识的宣传"⟩
theorem rule_bc22e5c01edd_7 (e : Evidence) :
    review check_bc22e5c01edd_7 e = .matched ↔ backed check_bc22e5c01edd_7 e :=
  matched_iff check_bc22e5c01edd_7 e
example : tests check_bc22e5c01edd_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第十五条（节选）　涉及国家安全事项的建设项目竣工验收时，建设单位应当通知国家安全机关参与竣工验收，
同一记录办理事项核对
-/
def check_74002ef5e9ea_15 : Rule :=
  ⟨"涉及国家安全事项的建设项目竣工验收时，建设单位应当", false, .actNotify, "国家安全机关参与竣工验收"⟩
theorem rule_74002ef5e9ea_15 (e : Evidence) :
    review check_74002ef5e9ea_15 e = .matched ↔ backed check_74002ef5e9ea_15 e :=
  matched_iff check_74002ef5e9ea_15 e
example : tests check_74002ef5e9ea_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第二十六条（节选）　被检查单位应当配合检查并如实反映情况，
同一记录办理事项核对
-/
def check_886bc59cec07_26 : Rule :=
  ⟨"被检查单位应当", false, .actAssist, "检查并如实反映情况"⟩
theorem rule_886bc59cec07_26 (e : Evidence) :
    review check_886bc59cec07_26 e = .matched ↔ backed check_886bc59cec07_26 e :=
  matched_iff check_886bc59cec07_26 e
example : tests check_886bc59cec07_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第四十条（节选）　国家公园、自然保护区等管理机构及其所在地人民政府和住房城乡建设、交通运输等部门应当建立严格的生活垃圾、建筑垃圾等固体废物管理制度,加强对生活垃圾、建筑垃圾等固体废物非法转移和倾倒的联防联控，
同一记录办理事项核对
-/
def check_d11045ed66cf_40 : Rule :=
  ⟨"国家公园、自然保护区等管理机构及其所在地人民政府和住房城乡建设、交通运输等部门应当", false, .actBuild, "严格的生活垃圾、建筑垃圾等固体废物管理制度,加强对生活垃圾、建筑垃圾等固体废物非法转移和倾倒的联防联控"⟩
theorem rule_d11045ed66cf_40 (e : Evidence) :
    review check_d11045ed66cf_40 e = .matched ↔ backed check_d11045ed66cf_40 e :=
  matched_iff check_d11045ed66cf_40 e
example : tests check_d11045ed66cf_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第四十六条（节选）　依法应当编制环境影响报告书、环境影响报告表的建设项目，
同一记录办理事项核对
-/
def check_d11045ed66cf_46 : Rule :=
  ⟨"依法应当", false, .actPrepare, "环境影响报告书、环境影响报告表的建设项目"⟩
theorem rule_d11045ed66cf_46 (e : Evidence) :
    review check_d11045ed66cf_46 e = .matched ↔ backed check_d11045ed66cf_46 e :=
  matched_iff check_d11045ed66cf_46 e
example : tests check_d11045ed66cf_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第二十一条（节选）　建筑物、隧道等信号盲区或者弱覆盖区，电信业务经营者应当设置通信设备室内分布系统，
同一记录办理事项核对
-/
def check_78c568db1442_21 : Rule :=
  ⟨"建筑物、隧道等信号盲区或者弱覆盖区，电信业务经营者应当", false, .actSetUp, "通信设备室内分布系统"⟩
theorem rule_78c568db1442_21 (e : Evidence) :
    review check_78c568db1442_21 e = .matched ↔ backed check_78c568db1442_21 e :=
  matched_iff check_78c568db1442_21 e
example : tests check_78c568db1442_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第二十三条（节选）　由电梯所有权人承担电梯日常运行及重大修理、改造、更新所需资金的，业主委员会或者业主代表可以组织筹集资金，
同一记录可选事项核对
-/
def check_f59bb485620d_23 : Rule :=
  ⟨"由电梯所有权人承担电梯日常运行及重大修理、改造、更新所需资金的，业主委员会或者业主代表可以", true, .actOrganize, "筹集资金"⟩
theorem rule_f59bb485620d_23 (e : Evidence) :
    review check_f59bb485620d_23 e = .matched ↔ backed check_f59bb485620d_23 e :=
  matched_iff check_f59bb485620d_23 e
example : tests check_f59bb485620d_23 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第四十九条（节选）　勘查、开采矿产资源，应当遵守有关环境保护法律、法规，
同一记录办理事项核对
-/
def check_06a1ef19c08b_49 : Rule :=
  ⟨"勘查、开采矿产资源，应当", false, .actObserve, "有关环境保护法律、法规"⟩
theorem rule_06a1ef19c08b_49 (e : Evidence) :
    review check_06a1ef19c08b_49 e = .matched ↔ backed check_06a1ef19c08b_49 e :=
  matched_iff check_06a1ef19c08b_49 e
example : tests check_06a1ef19c08b_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第十四条（节选）　父母或者其他监护人应当配合学校和其他教育机构，
同一记录办理事项核对
-/
def check_5d4de8d3b67a_14 : Rule :=
  ⟨"父母或者其他监护人应当", false, .actAssist, "学校和其他教育机构"⟩
theorem rule_5d4de8d3b67a_14 (e : Evidence) :
    review check_5d4de8d3b67a_14 e = .matched ↔ backed check_5d4de8d3b67a_14 e :=
  matched_iff check_5d4de8d3b67a_14 e
example : tests check_5d4de8d3b67a_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第三条（节选）　科学技术进步工作应当实施科教兴青、人才强省战略，
同一记录办理事项核对
-/
def check_522700cae99f_3 : Rule :=
  ⟨"科学技术进步工作应当", false, .actApply, "科教兴青、人才强省战略"⟩
theorem rule_522700cae99f_3 (e : Evidence) :
    review check_522700cae99f_3 e = .matched ↔ backed check_522700cae99f_3 e :=
  matched_iff check_522700cae99f_3 e
example : tests check_522700cae99f_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文节选
第六条（节选）　国务院和省人民政府决定在本省相关领域相对集中行使行政执法职权的，依法承接职权的机关开展行政执法工作，应当接受本级人民政府行政执法监督机构的监督。
同一记录办理事项核对
-/
def check_5b672b06cc6b_6 : Rule :=
  ⟨"国务院和省人民政府决定在本省相关领域相对集中行使行政执法职权的，依法承接职权的机关开展行政执法工作，应当", false, .actUndergo, "本级人民政府行政执法监督机构的监督"⟩
theorem rule_5b672b06cc6b_6 (e : Evidence) :
    review check_5b672b06cc6b_6 e = .matched ↔ backed check_5b672b06cc6b_6 e :=
  matched_iff check_5b672b06cc6b_6 e
example : tests check_5b672b06cc6b_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文节选
第十四条（节选）　行政执法监督机构实施行政执法监督可以采取要求行政执法机关自查、说明情况，
同一记录可选事项核对
-/
def check_5b672b06cc6b_14 : Rule :=
  ⟨"行政执法监督机构实施行政执法监督可以", true, .actTake, "要求行政执法机关自查、说明情况"⟩
theorem rule_5b672b06cc6b_14 (e : Evidence) :
    review check_5b672b06cc6b_14 e = .matched ↔ backed check_5b672b06cc6b_14 e :=
  matched_iff check_5b672b06cc6b_14 e
example : tests check_5b672b06cc6b_14 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第十八条（节选）　县级以上人民政府应当建立本级非物质文化遗产代表性项目（以下简称代表性项目）名录，
同一记录办理事项核对
-/
def check_5c83bb455641_18 : Rule :=
  ⟨"县级以上人民政府应当", false, .actBuild, "本级非物质文化遗产代表性项目（以下简称代表性项目）名录"⟩
theorem rule_5c83bb455641_18 (e : Evidence) :
    review check_5c83bb455641_18 e = .matched ↔ backed check_5c83bb455641_18 e :=
  matched_iff check_5c83bb455641_18 e
example : tests check_5c83bb455641_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第二十一条（节选）　县级以上人民代表大会常务委员会听取预算执行情况报告前，人民代表大会财政经济委员会应当开展预算执行情况调研，
同一记录办理事项核对
-/
def check_0da8de37db15_21 : Rule :=
  ⟨"县级以上人民代表大会常务委员会听取预算执行情况报告前，人民代表大会财政经济委员会应当", false, .actCarryOut, "预算执行情况调研"⟩
theorem rule_0da8de37db15_21 (e : Evidence) :
    review check_0da8de37db15_21 e = .matched ↔ backed check_0da8de37db15_21 e :=
  matched_iff check_0da8de37db15_21 e
example : tests check_0da8de37db15_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第五十七条（节选）　县级以上人民代表大会常务委员会在预算备案审查中发现报备的文件超越法定权限，与有关法律、法规相抵触，与上级或者本级人民代表大会及其常务委员会作出的决议、决定相抵触的，预算、决算数据不真实、不准确、编制不完整的，应当通知本级人民政府责成下一级人民政府、有关部门进行修正，
同一记录办理事项核对
-/
def check_0da8de37db15_57 : Rule :=
  ⟨"县级以上人民代表大会常务委员会在预算备案审查中发现报备的文件超越法定权限，与有关法律、法规相抵触，与上级或者本级人民代表大会及其常务委员会作出的决议、决定相抵触的，预算、决算数据不真实、不准确、编制不完整的，应当", false, .actNotify, "本级人民政府责成下一级人民政府、有关部门进行修正"⟩
theorem rule_0da8de37db15_57 (e : Evidence) :
    review check_0da8de37db15_57 e = .matched ↔ backed check_0da8de37db15_57 e :=
  matched_iff check_0da8de37db15_57 e
example : tests check_0da8de37db15_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第五十八条（节选）　县级以上人民代表大会常务委员会应当监督本级人民政府及其有关部门，
同一记录办理事项核对
-/
def check_0da8de37db15_58 : Rule :=
  ⟨"县级以上人民代表大会常务委员会应当", false, .actOversee, "本级人民政府及其有关部门"⟩
theorem rule_0da8de37db15_58 (e : Evidence) :
    review check_0da8de37db15_58 e = .matched ↔ backed check_0da8de37db15_58 e :=
  matched_iff check_0da8de37db15_58 e
example : tests check_0da8de37db15_58 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当开展食品安全知识公益宣传，
同一记录办理事项核对
-/
def check_356f829d330f_7 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", false, .actCarryOut, "食品安全知识公益宣传"⟩
theorem rule_356f829d330f_7 (e : Evidence) :
    review check_356f829d330f_7 e = .matched ↔ backed check_356f829d330f_7 e :=
  matched_iff check_356f829d330f_7 e
example : tests check_356f829d330f_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第三十二条（节选）　高原美丽城镇建设应当落实乡村振兴战略，
同一记录办理事项核对
-/
def check_c25e3eea7ada_32 : Rule :=
  ⟨"高原美丽城镇建设应当", false, .actImplement, "乡村振兴战略"⟩
theorem rule_c25e3eea7ada_32 (e : Evidence) :
    review check_c25e3eea7ada_32 e = .matched ↔ backed check_c25e3eea7ada_32 e :=
  matched_iff check_c25e3eea7ada_32 e
example : tests check_c25e3eea7ada_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
