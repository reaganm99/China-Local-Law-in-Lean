import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第三条（节选）　人民调解委员会调解民间纠纷，应当遵循自愿平等、依法合理、及时便民、尊重当事人权利的原则。
同一记录办理事项核对
-/
def check_059b6c9e0ed7_3 : Rule :=
  ⟨"人民调解委员会调解民间纠纷，应当", false, .actFollow, "自愿平等、依法合理、及时便民、尊重当事人权利的原则"⟩
theorem rule_059b6c9e0ed7_3 (e : Evidence) :
    review check_059b6c9e0ed7_3 e = .matched ↔ backed check_059b6c9e0ed7_3 e :=
  matched_iff check_059b6c9e0ed7_3 e
example : tests check_059b6c9e0ed7_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第二十一条（节选）　人民调解委员会应当公布人民调解员的相关信息，
同一记录办理事项核对
-/
def check_059b6c9e0ed7_21 : Rule :=
  ⟨"人民调解委员会应当", false, .actPublish, "人民调解员的相关信息"⟩
theorem rule_059b6c9e0ed7_21 (e : Evidence) :
    review check_059b6c9e0ed7_21 e = .matched ↔ backed check_059b6c9e0ed7_21 e :=
  matched_iff check_059b6c9e0ed7_21 e
example : tests check_059b6c9e0ed7_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .matched, .noRecord] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第四条（节选）　工资集体协商应当遵循合法、平等、诚信、利益兼顾、协商一致的原则，
同一记录办理事项核对
-/
def check_724d51797d69_4 : Rule :=
  ⟨"工资集体协商应当", false, .actFollow, "合法、平等、诚信、利益兼顾、协商一致的原则"⟩
theorem rule_724d51797d69_4 (e : Evidence) :
    review check_724d51797d69_4 e = .matched ↔ backed check_724d51797d69_4 e :=
  matched_iff check_724d51797d69_4 e
example : tests check_724d51797d69_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第六十条（节选）　业主、物业使用人应当遵守法律、法规的规定和临时管理规约、管理规约的约定，
同一记录办理事项核对
-/
def check_b4d71d310d83_60 : Rule :=
  ⟨"业主、物业使用人应当", false, .actObserve, "法律、法规的规定和临时管理规约、管理规约的约定"⟩
theorem rule_b4d71d310d83_60 (e : Evidence) :
    review check_b4d71d310d83_60 e = .matched ↔ backed check_b4d71d310d83_60 e :=
  matched_iff check_b4d71d310d83_60 e
example : tests check_b4d71d310d83_60 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第二十七条（节选）　国家机关、企事业单位和其他组织应当遵循因地制宜、小型多样、注重实效的原则，
同一记录办理事项核对
-/
def check_9278970dc434_27 : Rule :=
  ⟨"国家机关、企事业单位和其他组织应当", false, .actFollow, "因地制宜、小型多样、注重实效的原则"⟩
theorem rule_9278970dc434_27 (e : Evidence) :
    review check_9278970dc434_27 e = .matched ↔ backed check_9278970dc434_27 e :=
  matched_iff check_9278970dc434_27 e
example : tests check_9278970dc434_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第三条（节选）　全民阅读促进工作应当遵循政府主导、社会参与、优化服务、公益普惠的原则，
同一记录办理事项核对
-/
def check_5d7c07634606_3 : Rule :=
  ⟨"全民阅读促进工作应当", false, .actFollow, "政府主导、社会参与、优化服务、公益普惠的原则"⟩
theorem rule_5d7c07634606_3 (e : Evidence) :
    review check_5d7c07634606_3 e = .matched ↔ backed check_5d7c07634606_3 e :=
  matched_iff check_5d7c07634606_3 e
example : tests check_5d7c07634606_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第二十四条（节选）　在允许犬只活动的公共区域，可以设置注明区域范围、开放时间、警示事项等内容的标识牌，
同一记录可选事项核对
-/
def check_7b35da58f37a_24 : Rule :=
  ⟨"在允许犬只活动的公共区域，可以", true, .actSetUp, "注明区域范围、开放时间、警示事项等内容的标识牌"⟩
theorem rule_7b35da58f37a_24 (e : Evidence) :
    review check_7b35da58f37a_24 e = .matched ↔ backed check_7b35da58f37a_24 e :=
  matched_iff check_7b35da58f37a_24 e
example : tests check_7b35da58f37a_24 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第四条（节选）　再生资源回收利用应当遵循政府推动、市场运作、行业自律、社会参与的原则，
同一记录办理事项核对
-/
def check_d560f8826a40_4 : Rule :=
  ⟨"再生资源回收利用应当", false, .actFollow, "政府推动、市场运作、行业自律、社会参与的原则"⟩
theorem rule_d560f8826a40_4 (e : Evidence) :
    review check_d560f8826a40_4 e = .matched ↔ backed check_d560f8826a40_4 e :=
  matched_iff check_d560f8826a40_4 e
example : tests check_d560f8826a40_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第三条（节选）　制定地方性法规应当遵循立法法规定的基本原则，
同一记录办理事项核对
-/
def check_ff1c158752a9_3 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "立法法规定的基本原则"⟩
theorem rule_ff1c158752a9_3 (e : Evidence) :
    review check_ff1c158752a9_3 e = .matched ↔ backed check_ff1c158752a9_3 e :=
  matched_iff check_ff1c158752a9_3 e
example : tests check_ff1c158752a9_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第三条（节选）　历史文化名城、街区、名镇、名村以及历史建筑的保护，应当遵循政府主导、统一规划、整体保护、科学管理、保护优先、合理利用、多元参与、共治共享的原则，
同一记录办理事项核对
-/
def check_584f3ba643b1_3 : Rule :=
  ⟨"历史文化名城、街区、名镇、名村以及历史建筑的保护，应当", false, .actFollow, "政府主导、统一规划、整体保护、科学管理、保护优先、合理利用、多元参与、共治共享的原则"⟩
theorem rule_584f3ba643b1_3 (e : Evidence) :
    review check_584f3ba643b1_3 e = .matched ↔ backed check_584f3ba643b1_3 e :=
  matched_iff check_584f3ba643b1_3 e
example : tests check_584f3ba643b1_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第三条（节选）　城市排水和再生水利用工作应当遵循尊重自然、系统规划、配套建设、建管并重、保障安全、综合利用的原则，
同一记录办理事项核对
-/
def check_6ce645655e0c_3 : Rule :=
  ⟨"城市排水和再生水利用工作应当", false, .actFollow, "尊重自然、系统规划、配套建设、建管并重、保障安全、综合利用的原则"⟩
theorem rule_6ce645655e0c_3 (e : Evidence) :
    review check_6ce645655e0c_3 e = .matched ↔ backed check_6ce645655e0c_3 e :=
  matched_iff check_6ce645655e0c_3 e
example : tests check_6ce645655e0c_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第四十四条（节选）　从事房屋建筑及其附属设施建设和拆除，城市道路桥梁、园林绿化、给排水、燃气、热力等市政基础设施建设，河道整治，轨道交通建设等活动，应当设置硬质围挡，
同一记录办理事项核对
-/
def check_32273f68a95a_44 : Rule :=
  ⟨"从事房屋建筑及其附属设施建设和拆除，城市道路桥梁、园林绿化、给排水、燃气、热力等市政基础设施建设，河道整治，轨道交通建设等活动，应当", false, .actSetUp, "硬质围挡"⟩
theorem rule_32273f68a95a_44 (e : Evidence) :
    review check_32273f68a95a_44 e = .matched ↔ backed check_32273f68a95a_44 e :=
  matched_iff check_32273f68a95a_44 e
example : tests check_32273f68a95a_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第四十六条（节选）　大型煤场、物料堆场、混凝土搅拌站应当建立密闭料仓和传送装置。
同一记录办理事项核对
-/
def check_32273f68a95a_46 : Rule :=
  ⟨"大型煤场、物料堆场、混凝土搅拌站应当", false, .actBuild, "密闭料仓和传送装置"⟩
theorem rule_32273f68a95a_46 (e : Evidence) :
    review check_32273f68a95a_46 e = .matched ↔ backed check_32273f68a95a_46 e :=
  matched_iff check_32273f68a95a_46 e
example : tests check_32273f68a95a_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第二十一条（节选）　学校和接收学生参加教育教学活动的单位应当提供相应的安全保护措施。
同一记录办理事项核对
-/
def check_d0bbd11e06a9_21 : Rule :=
  ⟨"学校和接收学生参加教育教学活动的单位应当", false, .actSupply, "相应的安全保护措施"⟩
theorem rule_d0bbd11e06a9_21 (e : Evidence) :
    review check_d0bbd11e06a9_21 e = .matched ↔ backed check_d0bbd11e06a9_21 e :=
  matched_iff check_d0bbd11e06a9_21 e
example : tests check_d0bbd11e06a9_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第四条（节选）　居家养老服务应当遵循家庭尽责、政府主导、社会参与、保障基本、适度普惠的原则，
同一记录办理事项核对
-/
def check_ee6df81f37b6_4 : Rule :=
  ⟨"居家养老服务应当", false, .actFollow, "家庭尽责、政府主导、社会参与、保障基本、适度普惠的原则"⟩
theorem rule_ee6df81f37b6_4 (e : Evidence) :
    review check_ee6df81f37b6_4 e = .matched ↔ backed check_ee6df81f37b6_4 e :=
  matched_iff check_ee6df81f37b6_4 e
example : tests check_ee6df81f37b6_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第五条（节选）　老年人的子女和其他依法负有赡养、扶养义务的人，应当履行对老年人经济供养、生活照料、健康护理和精神慰藉等义务。
同一记录办理事项核对
-/
def check_ee6df81f37b6_5 : Rule :=
  ⟨"老年人的子女和其他依法负有赡养、扶养义务的人，应当", false, .actFulfill, "对老年人经济供养、生活照料、健康护理和精神慰藉等义务"⟩
theorem rule_ee6df81f37b6_5 (e : Evidence) :
    review check_ee6df81f37b6_5 e = .matched ↔ backed check_ee6df81f37b6_5 e :=
  matched_iff check_ee6df81f37b6_5 e
example : tests check_ee6df81f37b6_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第九条（节选）　广播、电视、报刊等新闻媒体和公共场所的宣传牌（栏），应当安排市容环境卫生方面的公益性宣传内容。
同一记录办理事项核对
-/
def check_df9634484fae_9 : Rule :=
  ⟨"广播、电视、报刊等新闻媒体和公共场所的宣传牌（栏），应当", false, .actArrange, "市容环境卫生方面的公益性宣传内容"⟩
theorem rule_df9634484fae_9 (e : Evidence) :
    review check_df9634484fae_9 e = .matched ↔ backed check_df9634484fae_9 e :=
  matched_iff check_df9634484fae_9 e
example : tests check_df9634484fae_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第六十三条（节选）　实施行政处罚时，应当告知当事人行政处罚的依据、理由、标准，
同一记录办理事项核对
-/
def check_df9634484fae_63 : Rule :=
  ⟨"实施行政处罚时，应当", false, .actInform, "当事人行政处罚的依据、理由、标准"⟩
theorem rule_df9634484fae_63 (e : Evidence) :
    review check_df9634484fae_63 e = .matched ↔ backed check_df9634484fae_63 e :=
  matched_iff check_df9634484fae_63 e
example : tests check_df9634484fae_63 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第三十八条（节选）　在城市桥涵上敷设或者架设各种管线以及助航、声屏障、防撞、防眩、防抛等设施的，应当提交桥涵原设计单位出具的技术安全意见以及相关材料，
同一记录办理事项核对
-/
def check_d9814042bbfa_38 : Rule :=
  ⟨"在城市桥涵上敷设或者架设各种管线以及助航、声屏障、防撞、防眩、防抛等设施的，应当", false, .actSubmit, "桥涵原设计单位出具的技术安全意见以及相关材料"⟩
theorem rule_d9814042bbfa_38 (e : Evidence) :
    review check_d9814042bbfa_38 e = .matched ↔ backed check_d9814042bbfa_38 e :=
  matched_iff check_d9814042bbfa_38 e
example : tests check_d9814042bbfa_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第十五条（节选）　广播电视台（站）、广播电视网络运营单位、信息网络传播视听节目服务单位和公共视听载体运营单位传播广播电视节目，应当遵守相关法律法规和国家有关规定，
同一记录办理事项核对
-/
def check_645e77e2a964_15 : Rule :=
  ⟨"广播电视台（站）、广播电视网络运营单位、信息网络传播视听节目服务单位和公共视听载体运营单位传播广播电视节目，应当", false, .actObserve, "相关法律法规和国家有关规定"⟩
theorem rule_645e77e2a964_15 (e : Evidence) :
    review check_645e77e2a964_15 e = .matched ↔ backed check_645e77e2a964_15 e :=
  matched_iff check_645e77e2a964_15 e
example : tests check_645e77e2a964_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第三条（节选）　志愿服务应当遵循自愿、无偿、平等、诚信、合法的原则，
同一记录办理事项核对
-/
def check_47fe2886eb36_3 : Rule :=
  ⟨"志愿服务应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_47fe2886eb36_3 (e : Evidence) :
    review check_47fe2886eb36_3 e = .matched ↔ backed check_47fe2886eb36_3 e :=
  matched_iff check_47fe2886eb36_3 e
example : tests check_47fe2886eb36_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第九条（节选）　市和区县（市）依法成立的志愿服务联合会，是由志愿服务组织、志愿服务团队、志愿者以及相关单位组成的志愿服务联合组织，应当履行引领、联合、服务、促进职责，
同一记录办理事项核对
-/
def check_47fe2886eb36_9 : Rule :=
  ⟨"市和区县（市）依法成立的志愿服务联合会，是由志愿服务组织、志愿服务团队、志愿者以及相关单位组成的志愿服务联合组织，应当", false, .actFulfill, "引领、联合、服务、促进职责"⟩
theorem rule_47fe2886eb36_9 (e : Evidence) :
    review check_47fe2886eb36_9 e = .matched ↔ backed check_47fe2886eb36_9 e :=
  matched_iff check_47fe2886eb36_9 e
example : tests check_47fe2886eb36_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第八条（节选）　开展涉及个人信息的数据处理应当遵循合法、正当、必要原则，
同一记录办理事项核对
-/
def check_17a0f069791d_8 : Rule :=
  ⟨"开展涉及个人信息的数据处理应当", false, .actFollow, "合法、正当、必要原则"⟩
theorem rule_17a0f069791d_8 (e : Evidence) :
    review check_17a0f069791d_8 e = .matched ↔ backed check_17a0f069791d_8 e :=
  matched_iff check_17a0f069791d_8 e
example : tests check_17a0f069791d_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第九条（节选）　公民应当遵守公共秩序文明行为规范，
同一记录办理事项核对
-/
def check_c76c2ac3b521_9 : Rule :=
  ⟨"公民应当", false, .actObserve, "公共秩序文明行为规范"⟩
theorem rule_c76c2ac3b521_9 (e : Evidence) :
    review check_c76c2ac3b521_9 e = .matched ↔ backed check_c76c2ac3b521_9 e :=
  matched_iff check_c76c2ac3b521_9 e
example : tests check_c76c2ac3b521_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第十条（节选）　公民应当遵守交通文明行为规范，
同一记录办理事项核对
-/
def check_c76c2ac3b521_10 : Rule :=
  ⟨"公民应当", false, .actObserve, "交通文明行为规范"⟩
theorem rule_c76c2ac3b521_10 (e : Evidence) :
    review check_c76c2ac3b521_10 e = .matched ↔ backed check_c76c2ac3b521_10 e :=
  matched_iff check_c76c2ac3b521_10 e
example : tests check_c76c2ac3b521_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第十一条（节选）　公民应当遵守社区公共文明行为规范，
同一记录办理事项核对
-/
def check_c76c2ac3b521_11 : Rule :=
  ⟨"公民应当", false, .actObserve, "社区公共文明行为规范"⟩
theorem rule_c76c2ac3b521_11 (e : Evidence) :
    review check_c76c2ac3b521_11 e = .matched ↔ backed check_c76c2ac3b521_11 e :=
  matched_iff check_c76c2ac3b521_11 e
example : tests check_c76c2ac3b521_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第四条（节选）　文物保护点保护工作应当遵循科学规划、保护为主、抢救第一、合理利用、加强管理的原则。
同一记录办理事项核对
-/
def check_d78dbc6c625a_4 : Rule :=
  ⟨"文物保护点保护工作应当", false, .actFollow, "科学规划、保护为主、抢救第一、合理利用、加强管理的原则"⟩
theorem rule_d78dbc6c625a_4 (e : Evidence) :
    review check_d78dbc6c625a_4 e = .matched ↔ backed check_d78dbc6c625a_4 e :=
  matched_iff check_d78dbc6c625a_4 e
example : tests check_d78dbc6c625a_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第十五条（节选）　迁移、修缮文物保护点应当遵循不改变文物原状原则，
同一记录办理事项核对
-/
def check_d78dbc6c625a_15 : Rule :=
  ⟨"迁移、修缮文物保护点应当", false, .actFollow, "不改变文物原状原则"⟩
theorem rule_d78dbc6c625a_15 (e : Evidence) :
    review check_d78dbc6c625a_15 e = .matched ↔ backed check_d78dbc6c625a_15 e :=
  matched_iff check_d78dbc6c625a_15 e
example : tests check_d78dbc6c625a_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第三条（节选）　经济和社会建设及文物利用应当遵循文物保护工作的方针，
同一记录办理事项核对
-/
def check_0620c51a80d2_3 : Rule :=
  ⟨"经济和社会建设及文物利用应当", false, .actFollow, "文物保护工作的方针"⟩
theorem rule_0620c51a80d2_3 (e : Evidence) :
    review check_0620c51a80d2_3 e = .matched ↔ backed check_0620c51a80d2_3 e :=
  matched_iff check_0620c51a80d2_3 e
example : tests check_0620c51a80d2_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第十条（节选）　在爱国卫生活动月期间，爱卫会应当组织有关部门和单位，
同一记录办理事项核对
-/
def check_6189c2d16e07_10 : Rule :=
  ⟨"在爱国卫生活动月期间，爱卫会应当", false, .actOrganize, "有关部门和单位"⟩
theorem rule_6189c2d16e07_10 (e : Evidence) :
    review check_6189c2d16e07_10 e = .matched ↔ backed check_6189c2d16e07_10 e :=
  matched_iff check_6189c2d16e07_10 e
example : tests check_6189c2d16e07_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第四条（节选）　生活垃圾分类管理，应当遵循政府主导、全民参与、城乡统筹、因地制宜、创新发展、系统推进的原则，
同一记录办理事项核对
-/
def check_1532cc55f251_4 : Rule :=
  ⟨"生活垃圾分类管理，应当", false, .actFollow, "政府主导、全民参与、城乡统筹、因地制宜、创新发展、系统推进的原则"⟩
theorem rule_1532cc55f251_4 (e : Evidence) :
    review check_1532cc55f251_4 e = .matched ↔ backed check_1532cc55f251_4 e :=
  matched_iff check_1532cc55f251_4 e
example : tests check_1532cc55f251_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第四十条（节选）　市容环境卫生、农业农村、文化广电旅游、司法行政、通信管理、交通运输等主管部门应当采取多种方式向社会公众普及生活垃圾分类知识，
同一记录办理事项核对
-/
def check_1532cc55f251_40 : Rule :=
  ⟨"市容环境卫生、农业农村、文化广电旅游、司法行政、通信管理、交通运输等主管部门应当", false, .actTake, "多种方式向社会公众普及生活垃圾分类知识"⟩
theorem rule_1532cc55f251_40 (e : Evidence) :
    review check_1532cc55f251_40 e = .matched ↔ backed check_1532cc55f251_40 e :=
  matched_iff check_1532cc55f251_40 e
example : tests check_1532cc55f251_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第三条（节选）　科普工作应当遵循政府推动、社会支持、全民参与、普惠共享的原则，
同一记录办理事项核对
-/
def check_60c958db5407_3 : Rule :=
  ⟨"科普工作应当", false, .actFollow, "政府推动、社会支持、全民参与、普惠共享的原则"⟩
theorem rule_60c958db5407_3 (e : Evidence) :
    review check_60c958db5407_3 e = .matched ↔ backed check_60c958db5407_3 e :=
  matched_iff check_60c958db5407_3 e
example : tests check_60c958db5407_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第三条（节选）　精神卫生工作应当遵循预防为主、防治结合、广泛覆盖、重点干预、依法管理的原则，
同一记录办理事项核对
-/
def check_37398e1d1bef_3 : Rule :=
  ⟨"精神卫生工作应当", false, .actFollow, "预防为主、防治结合、广泛覆盖、重点干预、依法管理的原则"⟩
theorem rule_37398e1d1bef_3 (e : Evidence) :
    review check_37398e1d1bef_3 e = .matched ↔ backed check_37398e1d1bef_3 e :=
  matched_iff check_37398e1d1bef_3 e
example : tests check_37398e1d1bef_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第二十八条（节选）　广播、电视、报刊、网络等媒体应当开展终身教育宣传，
同一记录办理事项核对
-/
def check_c6d7483ef278_28 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", false, .actCarryOut, "终身教育宣传"⟩
theorem rule_c6d7483ef278_28 (e : Evidence) :
    review check_c6d7483ef278_28 e = .matched ↔ backed check_c6d7483ef278_28 e :=
  matched_iff check_c6d7483ef278_28 e
example : tests check_c6d7483ef278_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第二十条（节选）　象山港沿岸及岛屿范围内的滨海度假村、宾馆、酒店等排放的污水未纳入城市污水处理设施进行集中处理的，必须设置污水处理设施，
同一记录办理事项核对
-/
def check_28c97f0a803d_20 : Rule :=
  ⟨"象山港沿岸及岛屿范围内的滨海度假村、宾馆、酒店等排放的污水未纳入城市污水处理设施进行集中处理的，必须", false, .actSetUp, "污水处理设施"⟩
theorem rule_28c97f0a803d_20 (e : Evidence) :
    review check_28c97f0a803d_20 e = .matched ↔ backed check_28c97f0a803d_20 e :=
  matched_iff check_28c97f0a803d_20 e
example : tests check_28c97f0a803d_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第三十三条（节选）　市和区县（市）两级财政每年应当安排一定经费，
同一记录办理事项核对
-/
def check_80df588a594a_33 : Rule :=
  ⟨"市和区县（市）两级财政每年应当", false, .actArrange, "一定经费"⟩
theorem rule_80df588a594a_33 (e : Evidence) :
    review check_80df588a594a_33 e = .matched ↔ backed check_80df588a594a_33 e :=
  matched_iff check_80df588a594a_33 e
example : tests check_80df588a594a_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
