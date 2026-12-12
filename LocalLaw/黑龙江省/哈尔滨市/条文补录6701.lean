import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第二十四条（节选）　提案主体或者起草单位应当邀请市人民代表大会有关专门委员会、常务委员会法制工作机构提前参与地方性法规起草的有关工作，
同一记录办理事项核对
-/
def check_bfd4409ecff7_24 : Rule :=
  ⟨"提案主体或者起草单位应当", false, .actInvite, "市人民代表大会有关专门委员会、常务委员会法制工作机构提前参与地方性法规起草的有关工作"⟩
theorem rule_bfd4409ecff7_24 (e : Evidence) :
    review check_bfd4409ecff7_24 e = .matched ↔ backed check_bfd4409ecff7_24 e :=
  matched_iff check_bfd4409ecff7_24 e
example : tests check_bfd4409ecff7_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第四十四条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_bfd4409ecff7_44 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_bfd4409ecff7_44 (e : Evidence) :
    review check_bfd4409ecff7_44 e = .matched ↔ backed check_bfd4409ecff7_44 e :=
  matched_iff check_bfd4409ecff7_44 e
example : tests check_bfd4409ecff7_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第四条（节选）　开展全民体育健身活动应当遵守国家有关法律、法规和社会公德，
同一记录办理事项核对
-/
def check_9caed8fef630_4 : Rule :=
  ⟨"开展全民体育健身活动应当", false, .actObserve, "国家有关法律、法规和社会公德"⟩
theorem rule_9caed8fef630_4 (e : Evidence) :
    review check_9caed8fef630_4 e = .matched ↔ backed check_9caed8fef630_4 e :=
  matched_iff check_9caed8fef630_4 e
example : tests check_9caed8fef630_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第三条（节选）　养犬管理应当遵循管理与服务相结合，
同一记录办理事项核对
-/
def check_fe3a14d16910_3 : Rule :=
  ⟨"养犬管理应当", false, .actFollow, "管理与服务相结合"⟩
theorem rule_fe3a14d16910_3 (e : Evidence) :
    review check_fe3a14d16910_3 e = .matched ↔ backed check_fe3a14d16910_3 e :=
  matched_iff check_fe3a14d16910_3 e
example : tests check_fe3a14d16910_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第二十条（节选）　区县（市）人民政府、乡镇人民政府应当组织非规模化畜禽养殖密集区域的村民委员会，
同一记录办理事项核对
-/
def check_88a5f9195744_20 : Rule :=
  ⟨"区县（市）人民政府、乡镇人民政府应当", false, .actOrganize, "非规模化畜禽养殖密集区域的村民委员会"⟩
theorem rule_88a5f9195744_20 (e : Evidence) :
    review check_88a5f9195744_20 e = .matched ↔ backed check_88a5f9195744_20 e :=
  matched_iff check_88a5f9195744_20 e
example : tests check_88a5f9195744_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第三十四条（节选）　保护资金的使用和管理应当接受社会的监督。
同一记录办理事项核对
-/
def check_826390397154_34 : Rule :=
  ⟨"保护资金的使用和管理应当", false, .actUndergo, "社会的监督"⟩
theorem rule_826390397154_34 (e : Evidence) :
    review check_826390397154_34 e = .matched ↔ backed check_826390397154_34 e :=
  matched_iff check_826390397154_34 e
example : tests check_826390397154_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第七条（节选）　广播、电视、报刊、网站等媒体应当开展城乡容貌和环境卫生方面的公益性宣传。
同一记录办理事项核对
-/
def check_3dc8d3147aba_7 : Rule :=
  ⟨"广播、电视、报刊、网站等媒体应当", false, .actCarryOut, "城乡容貌和环境卫生方面的公益性宣传"⟩
theorem rule_3dc8d3147aba_7 (e : Evidence) :
    review check_3dc8d3147aba_7 e = .matched ↔ backed check_3dc8d3147aba_7 e :=
  matched_iff check_3dc8d3147aba_7 e
example : tests check_3dc8d3147aba_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第七十一条（节选）　城乡规划主管部门可以通知相关单位暂停向违法建设工程供水、供电，
同一记录可选事项核对
-/
def check_74a9f6ad62ef_71 : Rule :=
  ⟨"城乡规划主管部门可以", true, .actNotify, "相关单位暂停向违法建设工程供水、供电"⟩
theorem rule_74a9f6ad62ef_71 (e : Evidence) :
    review check_74a9f6ad62ef_71 e = .matched ↔ backed check_74a9f6ad62ef_71 e :=
  matched_iff check_74a9f6ad62ef_71 e
example : tests check_74a9f6ad62ef_71 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第十三条（节选）　新建城市公共供水设施及与其相连接的住宅二次供水设施，工程竣工验收合格、具备正常运行功能的，建设单位应当组织建管交接，
同一记录办理事项核对
-/
def check_5631913bfe46_13 : Rule :=
  ⟨"新建城市公共供水设施及与其相连接的住宅二次供水设施，工程竣工验收合格、具备正常运行功能的，建设单位应当", false, .actOrganize, "建管交接"⟩
theorem rule_5631913bfe46_13 (e : Evidence) :
    review check_5631913bfe46_13 e = .matched ↔ backed check_5631913bfe46_13 e :=
  matched_iff check_5631913bfe46_13 e
example : tests check_5631913bfe46_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第十二条（节选）　公共排水设施建设工程竣工验收合格、具备正常运行功能的，建设单位应当组织建管交接，
同一记录办理事项核对
-/
def check_36aa82c3d685_12 : Rule :=
  ⟨"公共排水设施建设工程竣工验收合格、具备正常运行功能的，建设单位应当", false, .actOrganize, "建管交接"⟩
theorem rule_36aa82c3d685_12 (e : Evidence) :
    review check_36aa82c3d685_12 e = .matched ↔ backed check_36aa82c3d685_12 e :=
  matched_iff check_36aa82c3d685_12 e
example : tests check_36aa82c3d685_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第十七条（节选）　城市排水设施维护运营单位从事管网维护、应急排水、井下及有限空间作业时，应当安排专人进行现场安全管理，
同一记录办理事项核对
-/
def check_36aa82c3d685_17 : Rule :=
  ⟨"城市排水设施维护运营单位从事管网维护、应急排水、井下及有限空间作业时，应当", false, .actArrange, "专人进行现场安全管理"⟩
theorem rule_36aa82c3d685_17 (e : Evidence) :
    review check_36aa82c3d685_17 e = .matched ↔ backed check_36aa82c3d685_17 e :=
  matched_iff check_36aa82c3d685_17 e
example : tests check_36aa82c3d685_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第五十条（节选）　挖掘城市道路施工现场，应当设置规范的封闭围挡设施、安全警示标志和统一监制的公告牌。
同一记录办理事项核对
-/
def check_764f5b15458f_50 : Rule :=
  ⟨"挖掘城市道路施工现场，应当", false, .actSetUp, "规范的封闭围挡设施、安全警示标志和统一监制的公告牌"⟩
theorem rule_764f5b15458f_50 (e : Evidence) :
    review check_764f5b15458f_50 e = .matched ↔ backed check_764f5b15458f_50 e :=
  matched_iff check_764f5b15458f_50 e
example : tests check_764f5b15458f_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第五十六条（节选）　在城市桥梁安全保护区域内从事河道疏浚、挖掘、打桩、地下管道顶进等作业的，施工单位应当制定安全保护措施，
同一记录办理事项核对
-/
def check_764f5b15458f_56 : Rule :=
  ⟨"在城市桥梁安全保护区域内从事河道疏浚、挖掘、打桩、地下管道顶进等作业的，施工单位应当", false, .actMake, "安全保护措施"⟩
theorem rule_764f5b15458f_56 (e : Evidence) :
    review check_764f5b15458f_56 e = .matched ↔ backed check_764f5b15458f_56 e :=
  matched_iff check_764f5b15458f_56 e
example : tests check_764f5b15458f_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第三十七条（节选）　管理单位或者运营单位在风景名胜区和机场、火车站、客运站等客流集散地设置的客运出租汽车专用停车场（站）、停车泊位、专用通道，应当设立相应标志标识，
同一记录办理事项核对
-/
def check_cde91cab2cd8_37 : Rule :=
  ⟨"管理单位或者运营单位在风景名胜区和机场、火车站、客运站等客流集散地设置的客运出租汽车专用停车场（站）、停车泊位、专用通道，应当", false, .actCreate, "相应标志标识"⟩
theorem rule_cde91cab2cd8_37 (e : Evidence) :
    review check_cde91cab2cd8_37 e = .matched ↔ backed check_cde91cab2cd8_37 e :=
  matched_iff check_cde91cab2cd8_37 e
example : tests check_cde91cab2cd8_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第十三条（节选）　建设或者置换期间，区县（市）人民政府应当安排过渡性用房，
同一记录办理事项核对
-/
def check_4e8c88a4fc02_13 : Rule :=
  ⟨"建设或者置换期间，区县（市）人民政府应当", false, .actArrange, "过渡性用房"⟩
theorem rule_4e8c88a4fc02_13 (e : Evidence) :
    review check_4e8c88a4fc02_13 e = .matched ↔ backed check_4e8c88a4fc02_13 e :=
  matched_iff check_4e8c88a4fc02_13 e
example : tests check_4e8c88a4fc02_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第三十二条（节选）　国家和省没有规定格式文本的，建设行政主管部门可以制定格式文本，
同一记录可选事项核对
-/
def check_8b7cb6ae18ec_32 : Rule :=
  ⟨"国家和省没有规定格式文本的，建设行政主管部门可以", true, .actMake, "格式文本"⟩
theorem rule_8b7cb6ae18ec_32 (e : Evidence) :
    review check_8b7cb6ae18ec_32 e = .matched ↔ backed check_8b7cb6ae18ec_32 e :=
  matched_iff check_8b7cb6ae18ec_32 e
example : tests check_8b7cb6ae18ec_32 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .unused, .unused, .unused, .unused] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第四条（节选）　从事房地产经纪活动应当遵循自愿、平等、公平和诚实信用的原则，
同一记录办理事项核对
-/
def check_149080b38a14_4 : Rule :=
  ⟨"从事房地产经纪活动应当", false, .actFollow, "自愿、平等、公平和诚实信用的原则"⟩
theorem rule_149080b38a14_4 (e : Evidence) :
    review check_149080b38a14_4 e = .matched ↔ backed check_149080b38a14_4 e :=
  matched_iff check_149080b38a14_4 e
example : tests check_149080b38a14_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第十二条（节选）　穿越松花江新发饮用水水源二级保护区的公路、铁路、桥梁以及非排放污染物的地下管道（线），建设单位或者管理单位应当设置警示标志、隔离防护设施和事故应急防护设施，
同一记录办理事项核对
-/
def check_56d712278cb2_12 : Rule :=
  ⟨"穿越松花江新发饮用水水源二级保护区的公路、铁路、桥梁以及非排放污染物的地下管道（线），建设单位或者管理单位应当", false, .actSetUp, "警示标志、隔离防护设施和事故应急防护设施"⟩
theorem rule_56d712278cb2_12 (e : Evidence) :
    review check_56d712278cb2_12 e = .matched ↔ backed check_56d712278cb2_12 e :=
  matched_iff check_56d712278cb2_12 e
example : tests check_56d712278cb2_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第六条（节选）　街道办事处、乡镇人民政府、居民委员会、村民委员会应当配备专（兼）职爱国卫生工作人员，
同一记录办理事项核对
-/
def check_1f3345a79058_6 : Rule :=
  ⟨"街道办事处、乡镇人民政府、居民委员会、村民委员会应当", false, .actEquip, "专（兼）职爱国卫生工作人员"⟩
theorem rule_1f3345a79058_6 (e : Evidence) :
    review check_1f3345a79058_6 e = .matched ↔ backed check_1f3345a79058_6 e :=
  matched_iff check_1f3345a79058_6 e
example : tests check_1f3345a79058_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第十条（节选）　每月最后一个星期五为卫生与健康行动日，机关、社会团体、企事业单位和其他组织应当开展环境卫生清理、健康教育宣传、爱国卫生志愿服务等活动。
同一记录办理事项核对
-/
def check_1f3345a79058_10 : Rule :=
  ⟨"每月最后一个星期五为卫生与健康行动日，机关、社会团体、企事业单位和其他组织应当", false, .actCarryOut, "环境卫生清理、健康教育宣传、爱国卫生志愿服务等活动"⟩
theorem rule_1f3345a79058_10 (e : Evidence) :
    review check_1f3345a79058_10 e = .matched ↔ backed check_1f3345a79058_10 e :=
  matched_iff check_1f3345a79058_10 e
example : tests check_1f3345a79058_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第二十七条（节选）　报纸、广播、电视、网络等媒体应当开展健康知识的公益宣传，
同一记录办理事项核对
-/
def check_1f3345a79058_27 : Rule :=
  ⟨"报纸、广播、电视、网络等媒体应当", false, .actCarryOut, "健康知识的公益宣传"⟩
theorem rule_1f3345a79058_27 (e : Evidence) :
    review check_1f3345a79058_27 e = .matched ↔ backed check_1f3345a79058_27 e :=
  matched_iff check_1f3345a79058_27 e
example : tests check_1f3345a79058_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第九条（节选）　安装使用的载人电梯，应当配备具有运行参数采集和网络远程传输功能的监测装置。
同一记录办理事项核对
-/
def check_7772e4cc1411_9 : Rule :=
  ⟨"安装使用的载人电梯，应当", false, .actEquip, "具有运行参数采集和网络远程传输功能的监测装置"⟩
theorem rule_7772e4cc1411_9 (e : Evidence) :
    review check_7772e4cc1411_9 e = .matched ↔ backed check_7772e4cc1411_9 e :=
  matched_iff check_7772e4cc1411_9 e
example : tests check_7772e4cc1411_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第二十五条（节选）　听证人、听证陈述人、旁听人以及新闻工作者应当遵守会场纪律。
同一记录办理事项核对
-/
def check_38db80434386_25 : Rule :=
  ⟨"听证人、听证陈述人、旁听人以及新闻工作者应当", false, .actObserve, "会场纪律"⟩
theorem rule_38db80434386_25 (e : Evidence) :
    review check_38db80434386_25 e = .matched ↔ backed check_38db80434386_25 e :=
  matched_iff check_38db80434386_25 e
example : tests check_38db80434386_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第三十四条（节选）　在听证会上，旁听人无权发言，但可以提交书面材料。
同一记录可选事项核对
-/
def check_38db80434386_34 : Rule :=
  ⟨"在听证会上，旁听人无权发言，但可以", true, .actSubmit, "书面材料"⟩
theorem rule_38db80434386_34 (e : Evidence) :
    review check_38db80434386_34 e = .matched ↔ backed check_38db80434386_34 e :=
  matched_iff check_38db80434386_34 e
example : tests check_38db80434386_34 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .matched, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
