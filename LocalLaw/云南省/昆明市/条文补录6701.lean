import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第九条（节选）　主席团审议决定列入大会议程的代表议案，大会全体会议应当听取议案提出人关于议案的说明，
同一记录办理事项核对
-/
def check_d6e0292b4402_9 : Rule :=
  ⟨"主席团审议决定列入大会议程的代表议案，大会全体会议应当", false, .actHear, "议案提出人关于议案的说明"⟩
theorem rule_d6e0292b4402_9 (e : Evidence) :
    review check_d6e0292b4402_9 e = .matched ↔ backed check_d6e0292b4402_9 e :=
  matched_iff check_d6e0292b4402_9 e
example : tests check_d6e0292b4402_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第四条（节选）　市人民代表大会及其常务委员会的立法应当遵循《中华人民共和国立法法》确立的基本原则，
同一记录办理事项核对
-/
def check_ad2f08168a05_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会的立法应当", false, .actFollow, "《中华人民共和国立法法》确立的基本原则"⟩
theorem rule_ad2f08168a05_4 (e : Evidence) :
    review check_ad2f08168a05_4 e = .matched ↔ backed check_ad2f08168a05_4 e :=
  matched_iff check_ad2f08168a05_4 e
example : tests check_ad2f08168a05_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第三十三条（节选）　列入会议议程的议案，提案人和市人民代表大会有关专门委员会、常务委员会有关工作委员会应当提供有关资料。
同一记录办理事项核对
-/
def check_2a43a59234a9_33 : Rule :=
  ⟨"列入会议议程的议案，提案人和市人民代表大会有关专门委员会、常务委员会有关工作委员会应当", false, .actSupply, "有关资料"⟩
theorem rule_2a43a59234a9_33 (e : Evidence) :
    review check_2a43a59234a9_33 e = .matched ↔ backed check_2a43a59234a9_33 e :=
  matched_iff check_2a43a59234a9_33 e
example : tests check_2a43a59234a9_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第十八条（节选）　办理养犬登记应当缴纳管理费。
同一记录办理事项核对
-/
def check_989a2c6474d8_18 : Rule :=
  ⟨"办理养犬登记应当", false, .actPay, "管理费"⟩
theorem rule_989a2c6474d8_18 (e : Evidence) :
    review check_989a2c6474d8_18 e = .matched ↔ backed check_989a2c6474d8_18 e :=
  matched_iff check_989a2c6474d8_18 e
example : tests check_989a2c6474d8_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第三条（节选）　养老服务应当遵循政府主导、统筹发展、社会参与、市场运作、保障基本、适度普惠的原则，
同一记录办理事项核对
-/
def check_314241a8136c_3 : Rule :=
  ⟨"养老服务应当", false, .actFollow, "政府主导、统筹发展、社会参与、市场运作、保障基本、适度普惠的原则"⟩
theorem rule_314241a8136c_3 (e : Evidence) :
    review check_314241a8136c_3 e = .matched ↔ backed check_314241a8136c_3 e :=
  matched_iff check_314241a8136c_3 e
example : tests check_314241a8136c_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第十三条（节选）　城市轨道交通建设使用地下、地上空间的，其上方、周边相邻土地和建（构）筑所有权人、使用权人应当提供必要的便利，
同一记录办理事项核对
-/
def check_9fe057337e06_13 : Rule :=
  ⟨"城市轨道交通建设使用地下、地上空间的，其上方、周边相邻土地和建（构）筑所有权人、使用权人应当", false, .actSupply, "必要的便利"⟩
theorem rule_9fe057337e06_13 (e : Evidence) :
    review check_9fe057337e06_13 e = .matched ↔ backed check_9fe057337e06_13 e :=
  matched_iff check_9fe057337e06_13 e
example : tests check_9fe057337e06_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第三条（节选）　城镇排水与污水处理应当遵循尊重自然、统筹规划、配套建设、建管并重、保障安全、综合利用的原则，
同一记录办理事项核对
-/
def check_b731d81dfe0d_3 : Rule :=
  ⟨"城镇排水与污水处理应当", false, .actFollow, "尊重自然、统筹规划、配套建设、建管并重、保障安全、综合利用的原则"⟩
theorem rule_b731d81dfe0d_3 (e : Evidence) :
    review check_b731d81dfe0d_3 e = .matched ↔ backed check_b731d81dfe0d_3 e :=
  matched_iff check_b731d81dfe0d_3 e
example : tests check_b731d81dfe0d_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第二十六条（节选）　绿化工程竣工验收应当通知项目所在地县（市、区）绿化行政管理部门，
同一记录办理事项核对
-/
def check_9068056a7dfd_26 : Rule :=
  ⟨"绿化工程竣工验收应当", false, .actNotify, "项目所在地县（市、区）绿化行政管理部门"⟩
theorem rule_9068056a7dfd_26 (e : Evidence) :
    review check_9068056a7dfd_26 e = .matched ↔ backed check_9068056a7dfd_26 e :=
  matched_iff check_9068056a7dfd_26 e
example : tests check_9068056a7dfd_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第四十二条（节选）　市、县（市、区）人民政府和农业农村主管部门应当制定有关政策、鼓励和引导农业生产方式的转变，
同一记录办理事项核对
-/
def check_2de1d706e95b_42 : Rule :=
  ⟨"市、县（市、区）人民政府和农业农村主管部门应当", false, .actMake, "有关政策、鼓励和引导农业生产方式的转变"⟩
theorem rule_2de1d706e95b_42 (e : Evidence) :
    review check_2de1d706e95b_42 e = .matched ↔ backed check_2de1d706e95b_42 e :=
  matched_iff check_2de1d706e95b_42 e
example : tests check_2de1d706e95b_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第三条（节选）　学校安全工作应当遵循以人为本、预防为主、属地管理、各负其责、社会参与、综合治理的原则。
同一记录办理事项核对
-/
def check_fe97ab6ebb28_3 : Rule :=
  ⟨"学校安全工作应当", false, .actFollow, "以人为本、预防为主、属地管理、各负其责、社会参与、综合治理的原则"⟩
theorem rule_fe97ab6ebb28_3 (e : Evidence) :
    review check_fe97ab6ebb28_3 e = .matched ↔ backed check_fe97ab6ebb28_3 e :=
  matched_iff check_fe97ab6ebb28_3 e
example : tests check_fe97ab6ebb28_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第十二条（节选）　为学校提供教育教学和生活设施设备、物品、场地、服务的单位和个人，应当落实各项安全措施，
同一记录办理事项核对
-/
def check_fe97ab6ebb28_12 : Rule :=
  ⟨"为学校提供教育教学和生活设施设备、物品、场地、服务的单位和个人，应当", false, .actImplement, "各项安全措施"⟩
theorem rule_fe97ab6ebb28_12 (e : Evidence) :
    review check_fe97ab6ebb28_12 e = .matched ↔ backed check_fe97ab6ebb28_12 e :=
  matched_iff check_fe97ab6ebb28_12 e
example : tests check_fe97ab6ebb28_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第十四条（节选）　工会应当监督用人单位、职工通过集体合同制度、职工代表大会制度和厂务公开等形式，
同一记录办理事项核对
-/
def check_34dc228e38ec_14 : Rule :=
  ⟨"工会应当", false, .actOversee, "用人单位、职工通过集体合同制度、职工代表大会制度和厂务公开等形式"⟩
theorem rule_34dc228e38ec_14 (e : Evidence) :
    review check_34dc228e38ec_14 e = .matched ↔ backed check_34dc228e38ec_14 e :=
  matched_iff check_34dc228e38ec_14 e
example : tests check_34dc228e38ec_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第四条（节选）　志愿服务活动应当遵循自愿、无偿、平等、诚信、合法的原则。
同一记录办理事项核对
-/
def check_1c29325dfb70_4 : Rule :=
  ⟨"志愿服务活动应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_1c29325dfb70_4 (e : Evidence) :
    review check_1c29325dfb70_4 e = .matched ↔ backed check_1c29325dfb70_4 e :=
  matched_iff check_1c29325dfb70_4 e
example : tests check_1c29325dfb70_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第二十二条（节选）　志愿者组织可以接受市、县（市、区）人民政府的委托，
同一记录可选事项核对
-/
def check_1c29325dfb70_22 : Rule :=
  ⟨"志愿者组织可以", true, .actUndergo, "市、县（市、区）人民政府的委托"⟩
theorem rule_1c29325dfb70_22 (e : Evidence) :
    review check_1c29325dfb70_22 e = .matched ↔ backed check_1c29325dfb70_22 e :=
  matched_iff check_1c29325dfb70_22 e
example : tests check_1c29325dfb70_22 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第二十五条（节选）　广告主、广告经营者、广告发布者、其他广告参与者应当接受工商行政管理、城市管理等行政部门的监督检查，
同一记录办理事项核对
-/
def check_9ba129a496f0_25 : Rule :=
  ⟨"广告主、广告经营者、广告发布者、其他广告参与者应当", false, .actUndergo, "工商行政管理、城市管理等行政部门的监督检查"⟩
theorem rule_9ba129a496f0_25 (e : Evidence) :
    review check_9ba129a496f0_25 e = .matched ↔ backed check_9ba129a496f0_25 e :=
  matched_iff check_9ba129a496f0_25 e
example : tests check_9ba129a496f0_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第十三条（节选）　流动人口应当提供真实、准确、完整的居住登记信息，
同一记录办理事项核对
-/
def check_3ea0235e0099_13 : Rule :=
  ⟨"流动人口应当", false, .actSupply, "真实、准确、完整的居住登记信息"⟩
theorem rule_3ea0235e0099_13 (e : Evidence) :
    review check_3ea0235e0099_13 e = .matched ↔ backed check_3ea0235e0099_13 e :=
  matched_iff check_3ea0235e0099_13 e
example : tests check_3ea0235e0099_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第二十二条（节选）　建筑物实行承包、租赁或者委托经营、管理时，当事人在订立的合同中应当明确各方的消防安全责任。
同一记录办理事项核对
-/
def check_30b2145e9465_22 : Rule :=
  ⟨"建筑物实行承包、租赁或者委托经营、管理时，当事人在订立的合同中应当", false, .actSpecify, "各方的消防安全责任"⟩
theorem rule_30b2145e9465_22 (e : Evidence) :
    review check_30b2145e9465_22 e = .matched ↔ backed check_30b2145e9465_22 e :=
  matched_iff check_30b2145e9465_22 e
example : tests check_30b2145e9465_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第二十三条（节选）　学校、幼儿园、医院、机场、车站、旅游景区、会议中心等，有条件的应当设立清真餐厅。
同一记录办理事项核对
-/
def check_9134a8b2eaa8_23 : Rule :=
  ⟨"学校、幼儿园、医院、机场、车站、旅游景区、会议中心等，有条件的应当", false, .actCreate, "清真餐厅"⟩
theorem rule_9134a8b2eaa8_23 (e : Evidence) :
    review check_9134a8b2eaa8_23 e = .matched ↔ backed check_9134a8b2eaa8_23 e :=
  matched_iff check_9134a8b2eaa8_23 e
example : tests check_9134a8b2eaa8_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第三十条（节选）　抢修室内燃气设施时，用户应当配合抢修人员拆除影响抢修作业的装饰、装修物和其他构筑物。
同一记录办理事项核对
-/
def check_e1db376a4822_30 : Rule :=
  ⟨"抢修室内燃气设施时，用户应当", false, .actAssist, "抢修人员拆除影响抢修作业的装饰、装修物和其他构筑物"⟩
theorem rule_e1db376a4822_30 (e : Evidence) :
    review check_e1db376a4822_30 e = .matched ↔ backed check_e1db376a4822_30 e :=
  matched_iff check_e1db376a4822_30 e
example : tests check_e1db376a4822_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第三十三条（节选）　对获得国家级、省级卫生创建荣誉称号的乡镇（街道）、村（社区），市、县（市、区）人民政府可以采取多种方式奖励。
同一记录可选事项核对
-/
def check_52a38d29d67c_33 : Rule :=
  ⟨"对获得国家级、省级卫生创建荣誉称号的乡镇（街道）、村（社区），市、县（市、区）人民政府可以", true, .actTake, "多种方式奖励"⟩
theorem rule_52a38d29d67c_33 (e : Evidence) :
    review check_52a38d29d67c_33 e = .matched ↔ backed check_52a38d29d67c_33 e :=
  matched_iff check_52a38d29d67c_33 e
example : tests check_52a38d29d67c_33 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第四十六条（节选）　业主、物业使用人应当遵守法律、法规和规章的规定以及管理规约的约定，
同一记录办理事项核对
-/
def check_d9b6de488bcc_46 : Rule :=
  ⟨"业主、物业使用人应当", false, .actObserve, "法律、法规和规章的规定以及管理规约的约定"⟩
theorem rule_d9b6de488bcc_46 (e : Evidence) :
    review check_d9b6de488bcc_46 e = .matched ↔ backed check_d9b6de488bcc_46 e :=
  matched_iff check_d9b6de488bcc_46 e
example : tests check_d9b6de488bcc_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第二十二条（节选）　单位、家庭和个人应当履行垃圾分类投放义务，
同一记录办理事项核对
-/
def check_8e05d4791ce3_22 : Rule :=
  ⟨"单位、家庭和个人应当", false, .actFulfill, "垃圾分类投放义务"⟩
theorem rule_8e05d4791ce3_22 (e : Evidence) :
    review check_8e05d4791ce3_22 e = .matched ↔ backed check_8e05d4791ce3_22 e :=
  matched_iff check_8e05d4791ce3_22 e
example : tests check_8e05d4791ce3_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第四十五条（节选）　科学技术研究开发机构、高等学校、企业事业单位等应当履行科技伦理管理主体责任，
同一记录办理事项核对
-/
def check_9a320f1e1525_45 : Rule :=
  ⟨"科学技术研究开发机构、高等学校、企业事业单位等应当", false, .actFulfill, "科技伦理管理主体责任"⟩
theorem rule_9a320f1e1525_45 (e : Evidence) :
    review check_9a320f1e1525_45 e = .matched ↔ backed check_9a320f1e1525_45 e :=
  matched_iff check_9a320f1e1525_45 e
example : tests check_9a320f1e1525_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第十一条（节选）　赡养人应当履行对老年人经济上供养的义务，
同一记录办理事项核对
-/
def check_5e3c948f57b0_11 : Rule :=
  ⟨"赡养人应当", false, .actFulfill, "对老年人经济上供养的义务"⟩
theorem rule_5e3c948f57b0_11 (e : Evidence) :
    review check_5e3c948f57b0_11 e = .matched ↔ backed check_5e3c948f57b0_11 e :=
  matched_iff check_5e3c948f57b0_11 e
example : tests check_5e3c948f57b0_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第三条（节选）　节能工作应当遵循政府引导，
同一记录办理事项核对
-/
def check_961704906fb9_3 : Rule :=
  ⟨"节能工作应当", false, .actFollow, "政府引导"⟩
theorem rule_961704906fb9_3 (e : Evidence) :
    review check_961704906fb9_3 e = .matched ↔ backed check_961704906fb9_3 e :=
  matched_iff check_961704906fb9_3 e
example : tests check_961704906fb9_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第六十三条（节选）　对道路交通安全违法行为实施处罚，应当遵循合法、公正、公开、及时的原则，
同一记录办理事项核对
-/
def check_fbea430a187b_63 : Rule :=
  ⟨"对道路交通安全违法行为实施处罚，应当", false, .actFollow, "合法、公正、公开、及时的原则"⟩
theorem rule_fbea430a187b_63 (e : Evidence) :
    review check_fbea430a187b_63 e = .matched ↔ backed check_fbea430a187b_63 e :=
  matched_iff check_fbea430a187b_63 e
example : tests check_fbea430a187b_63 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第六条（节选）　市、县（市、区）人民政府应当设立非物质文化遗产保护专项资金，
同一记录办理事项核对
-/
def check_7574ffbe1e09_6 : Rule :=
  ⟨"市、县（市、区）人民政府应当", false, .actCreate, "非物质文化遗产保护专项资金"⟩
theorem rule_7574ffbe1e09_6 (e : Evidence) :
    review check_7574ffbe1e09_6 e = .matched ↔ backed check_7574ffbe1e09_6 e :=
  matched_iff check_7574ffbe1e09_6 e
example : tests check_7574ffbe1e09_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第十五条（节选）　市文化行政主管部门应当制定记忆性保护、抢救性保护、生产性保护、整体性保护的管理办法。
同一记录办理事项核对
-/
def check_7574ffbe1e09_15 : Rule :=
  ⟨"市文化行政主管部门应当", false, .actMake, "记忆性保护、抢救性保护、生产性保护、整体性保护的管理办法"⟩
theorem rule_7574ffbe1e09_15 (e : Evidence) :
    review check_7574ffbe1e09_15 e = .matched ↔ backed check_7574ffbe1e09_15 e :=
  matched_iff check_7574ffbe1e09_15 e
example : tests check_7574ffbe1e09_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第五条（节选）　预防职务犯罪工作应当建立单位各负其责，
同一记录办理事项核对
-/
def check_42ecadf79dfa_5 : Rule :=
  ⟨"预防职务犯罪工作应当", false, .actBuild, "单位各负其责"⟩
theorem rule_42ecadf79dfa_5 (e : Evidence) :
    review check_42ecadf79dfa_5 e = .matched ↔ backed check_42ecadf79dfa_5 e :=
  matched_iff check_42ecadf79dfa_5 e
example : tests check_42ecadf79dfa_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第十条（节选）　管委会应当设立企业专项扶持资金，
同一记录办理事项核对
-/
def check_6603e1f86389_10 : Rule :=
  ⟨"管委会应当", false, .actCreate, "企业专项扶持资金"⟩
theorem rule_6603e1f86389_10 (e : Evidence) :
    review check_6603e1f86389_10 e = .matched ↔ backed check_6603e1f86389_10 e :=
  matched_iff check_6603e1f86389_10 e
example : tests check_6603e1f86389_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
