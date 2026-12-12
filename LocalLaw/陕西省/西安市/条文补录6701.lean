import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第十七条（节选）　本市征收的教育事业费附加，每年应当安排一定的比例用于发展中等职业教育。
同一记录办理事项核对
-/
def check_ab9b3469abc2_17 : Rule :=
  ⟨"本市征收的教育事业费附加，每年应当", false, .actArrange, "一定的比例用于发展中等职业教育"⟩
theorem rule_ab9b3469abc2_17 (e : Evidence) :
    review check_ab9b3469abc2_17 e = .matched ↔ backed check_ab9b3469abc2_17 e :=
  matched_iff check_ab9b3469abc2_17 e
example : tests check_ab9b3469abc2_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第十八条（节选）　市、区县人民政府的扶贫资金，应当安排一定比例用于发展中等职业教育。
同一记录办理事项核对
-/
def check_ab9b3469abc2_18 : Rule :=
  ⟨"市、区县人民政府的扶贫资金，应当", false, .actArrange, "一定比例用于发展中等职业教育"⟩
theorem rule_ab9b3469abc2_18 (e : Evidence) :
    review check_ab9b3469abc2_18 e = .matched ↔ backed check_ab9b3469abc2_18 e :=
  matched_iff check_ab9b3469abc2_18 e
example : tests check_ab9b3469abc2_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第三十一条（节选）　职工代表大会及企业工会应当监督企业依法实行厂务公开，
同一记录办理事项核对
-/
def check_fbb1087d55a0_31 : Rule :=
  ⟨"职工代表大会及企业工会应当", false, .actOversee, "企业依法实行厂务公开"⟩
theorem rule_fbb1087d55a0_31 (e : Evidence) :
    review check_fbb1087d55a0_31 e = .matched ↔ backed check_fbb1087d55a0_31 e :=
  matched_iff check_fbb1087d55a0_31 e
example : tests check_fbb1087d55a0_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第四条（节选）　体育经营活动的管理，应当遵循开放、搞活、扶持、引导的方针，
同一记录办理事项核对
-/
def check_70f79fc066e5_4 : Rule :=
  ⟨"体育经营活动的管理，应当", false, .actFollow, "开放、搞活、扶持、引导的方针"⟩
theorem rule_70f79fc066e5_4 (e : Evidence) :
    review check_70f79fc066e5_4 e = .matched ↔ backed check_70f79fc066e5_4 e :=
  matched_iff check_70f79fc066e5_4 e
example : tests check_70f79fc066e5_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第十条（节选）　经营者向消费者提供商品或者服务，应当履行《中华人民共和国消费者权益保护法》和其他有关法律、法规规定的义务。
同一记录办理事项核对
-/
def check_7193f0a2cdcc_10 : Rule :=
  ⟨"经营者向消费者提供商品或者服务，应当", false, .actFulfill, "《中华人民共和国消费者权益保护法》和其他有关法律、法规规定的义务"⟩
theorem rule_7193f0a2cdcc_10 (e : Evidence) :
    review check_7193f0a2cdcc_10 e = .matched ↔ backed check_7193f0a2cdcc_10 e :=
  matched_iff check_7193f0a2cdcc_10 e
example : tests check_7193f0a2cdcc_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第二十一条（节选）　公共汽车首末站及中途站点应当设置站牌，
同一记录办理事项核对
-/
def check_deb1de553f84_21 : Rule :=
  ⟨"公共汽车首末站及中途站点应当", false, .actSetUp, "站牌"⟩
theorem rule_deb1de553f84_21 (e : Evidence) :
    review check_deb1de553f84_21 e = .matched ↔ backed check_deb1de553f84_21 e :=
  matched_iff check_deb1de553f84_21 e
example : tests check_deb1de553f84_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第十五条（节选）　遗址公园的设计应当遵守文物保护的规定，
同一记录办理事项核对
-/
def check_429505fb179b_15 : Rule :=
  ⟨"遗址公园的设计应当", false, .actObserve, "文物保护的规定"⟩
theorem rule_429505fb179b_15 (e : Evidence) :
    review check_429505fb179b_15 e = .matched ↔ backed check_429505fb179b_15 e :=
  matched_iff check_429505fb179b_15 e
example : tests check_429505fb179b_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第二十条（节选）　公园主要园路、活动广场、出入口、公共厕所等处应当设置无障碍设施。
同一记录办理事项核对
-/
def check_429505fb179b_20 : Rule :=
  ⟨"公园主要园路、活动广场、出入口、公共厕所等处应当", false, .actSetUp, "无障碍设施"⟩
theorem rule_429505fb179b_20 (e : Evidence) :
    review check_429505fb179b_20 e = .matched ↔ backed check_429505fb179b_20 e :=
  matched_iff check_429505fb179b_20 e
example : tests check_429505fb179b_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第二十五条（节选）　镇人民政府、街道办事处应当落实政府购买服务、经费补贴等扶持政策，
同一记录办理事项核对
-/
def check_9d9c457ca49c_25 : Rule :=
  ⟨"镇人民政府、街道办事处应当", false, .actImplement, "政府购买服务、经费补贴等扶持政策"⟩
theorem rule_9d9c457ca49c_25 (e : Evidence) :
    review check_9d9c457ca49c_25 e = .matched ↔ backed check_9d9c457ca49c_25 e :=
  matched_iff check_9d9c457ca49c_25 e
example : tests check_9d9c457ca49c_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第十五条（节选）　依照法律法规，按照国家、省有关规定，取用地下水的单位和个人应当缴纳水资源税，
同一记录办理事项核对
-/
def check_c565a1d273ee_15 : Rule :=
  ⟨"依照法律法规，按照国家、省有关规定，取用地下水的单位和个人应当", false, .actPay, "水资源税"⟩
theorem rule_c565a1d273ee_15 (e : Evidence) :
    review check_c565a1d273ee_15 e = .matched ↔ backed check_c565a1d273ee_15 e :=
  matched_iff check_c565a1d273ee_15 e
example : tests check_c565a1d273ee_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第二十七条（节选）　兴建地下工程设施或者进行地下勘探、采矿等活动，应当采取有效防护措施，
同一记录办理事项核对
-/
def check_c565a1d273ee_27 : Rule :=
  ⟨"兴建地下工程设施或者进行地下勘探、采矿等活动，应当", false, .actTake, "有效防护措施"⟩
theorem rule_c565a1d273ee_27 (e : Evidence) :
    review check_c565a1d273ee_27 e = .matched ↔ backed check_c565a1d273ee_27 e :=
  matched_iff check_c565a1d273ee_27 e
example : tests check_c565a1d273ee_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第四条（节选）　地方立法应当遵循《中华人民共和国立法法》和《陕西省地方立法条例》确立的立法原则，
同一记录办理事项核对
-/
def check_3c64ec771c33_4 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "《中华人民共和国立法法》和《陕西省地方立法条例》确立的立法原则"⟩
theorem rule_3c64ec771c33_4 (e : Evidence) :
    review check_3c64ec771c33_4 e = .matched ↔ backed check_3c64ec771c33_4 e :=
  matched_iff check_3c64ec771c33_4 e
example : tests check_3c64ec771c33_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第十条（节选）　市人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制措施的，应当遵守《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限的规定。
同一记录办理事项核对
-/
def check_3c64ec771c33_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制措施的，应当", false, .actObserve, "《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限的规定"⟩
theorem rule_3c64ec771c33_10 (e : Evidence) :
    review check_3c64ec771c33_10 e = .matched ↔ backed check_3c64ec771c33_10 e :=
  matched_iff check_3c64ec771c33_10 e
example : tests check_3c64ec771c33_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第三十九条（节选）　专门委员会或者常务委员会工作委员会审议、审查法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_3c64ec771c33_39 : Rule :=
  ⟨"专门委员会或者常务委员会工作委员会审议、审查法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_3c64ec771c33_39 (e : Evidence) :
    review check_3c64ec771c33_39 e = .matched ↔ backed check_3c64ec771c33_39 e :=
  matched_iff check_3c64ec771c33_39 e
example : tests check_3c64ec771c33_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第八十二条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_3c64ec771c33_82 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_3c64ec771c33_82 (e : Evidence) :
    review check_3c64ec771c33_82 e = .matched ↔ backed check_3c64ec771c33_82 e :=
  matched_iff check_3c64ec771c33_82 e
example : tests check_3c64ec771c33_82 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第十八条（节选）　建设、勘察、设计、施工、监理单位应当落实质量安全主体责任，
同一记录办理事项核对
-/
def check_917b78c19c03_18 : Rule :=
  ⟨"建设、勘察、设计、施工、监理单位应当", false, .actImplement, "质量安全主体责任"⟩
theorem rule_917b78c19c03_18 (e : Evidence) :
    review check_917b78c19c03_18 e = .matched ↔ backed check_917b78c19c03_18 e :=
  matched_iff check_917b78c19c03_18 e
example : tests check_917b78c19c03_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第三十八条（节选）　各类垃圾收集容器应当完善密闭设施，
同一记录办理事项核对
-/
def check_1ea097c8c981_38 : Rule :=
  ⟨"各类垃圾收集容器应当", false, .actImprove, "密闭设施"⟩
theorem rule_1ea097c8c981_38 (e : Evidence) :
    review check_1ea097c8c981_38 e = .matched ↔ backed check_1ea097c8c981_38 e :=
  matched_iff check_1ea097c8c981_38 e
example : tests check_1ea097c8c981_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第四十二条（节选）　产生厨余垃圾的餐饮经营者应当设置集中收集设施，
同一记录办理事项核对
-/
def check_1ea097c8c981_42 : Rule :=
  ⟨"产生厨余垃圾的餐饮经营者应当", false, .actSetUp, "集中收集设施"⟩
theorem rule_1ea097c8c981_42 (e : Evidence) :
    review check_1ea097c8c981_42 e = .matched ↔ backed check_1ea097c8c981_42 e :=
  matched_iff check_1ea097c8c981_42 e
example : tests check_1ea097c8c981_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第二十一条（节选）　在房屋租赁期限内，因房屋自然损坏影响正常使用的，承租人应当通知出租人及时修缮，
同一记录办理事项核对
-/
def check_43c3ff0b4ddb_21 : Rule :=
  ⟨"在房屋租赁期限内，因房屋自然损坏影响正常使用的，承租人应当", false, .actNotify, "出租人及时修缮"⟩
theorem rule_43c3ff0b4ddb_21 (e : Evidence) :
    review check_43c3ff0b4ddb_21 e = .matched ↔ backed check_43c3ff0b4ddb_21 e :=
  matched_iff check_43c3ff0b4ddb_21 e
example : tests check_43c3ff0b4ddb_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第五十条（节选）　检查和维修记录应当保存至土建工程、车辆和运营设备的使用期限到期。
同一记录办理事项核对
-/
def check_8b2372de0ece_50 : Rule :=
  ⟨"检查和维修记录应当", false, .actSave, "至土建工程、车辆和运营设备的使用期限到期"⟩
theorem rule_8b2372de0ece_50 (e : Evidence) :
    review check_8b2372de0ece_50 e = .matched ↔ backed check_8b2372de0ece_50 e :=
  matched_iff check_8b2372de0ece_50 e
example : tests check_8b2372de0ece_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第七条（节选）　阎良区、临潼区、长安区、高陵区、鄠邑区和各县城市饮用水地下水源地，应当划定保护区。
同一记录办理事项核对
-/
def check_db0e6432d667_7 : Rule :=
  ⟨"阎良区、临潼区、长安区、高陵区、鄠邑区和各县城市饮用水地下水源地，应当", false, .actDemarcate, "保护区"⟩
theorem rule_db0e6432d667_7 (e : Evidence) :
    review check_db0e6432d667_7 e = .matched ↔ backed check_db0e6432d667_7 e :=
  matched_iff check_db0e6432d667_7 e
example : tests check_db0e6432d667_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第十二条（节选）　浐河、黑河、石砭峪、田峪、沣峪等城市饮用水地表水源地应当划定保护区。
同一记录办理事项核对
-/
def check_db0e6432d667_12 : Rule :=
  ⟨"浐河、黑河、石砭峪、田峪、沣峪等城市饮用水地表水源地应当", false, .actDemarcate, "保护区"⟩
theorem rule_db0e6432d667_12 (e : Evidence) :
    review check_db0e6432d667_12 e = .matched ↔ backed check_db0e6432d667_12 e :=
  matched_iff check_db0e6432d667_12 e
example : tests check_db0e6432d667_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第七条（节选）　市、区县人民政府和开发区管理委员会应当建立健全大气污染防治问责制度。
同一记录办理事项核对
-/
def check_cb6296618fdc_7 : Rule :=
  ⟨"市、区县人民政府和开发区管理委员会应当", false, .actBuildAndImprove, "大气污染防治问责制度"⟩
theorem rule_cb6296618fdc_7 (e : Evidence) :
    review check_cb6296618fdc_7 e = .matched ↔ backed check_cb6296618fdc_7 e :=
  matched_iff check_cb6296618fdc_7 e
example : tests check_cb6296618fdc_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第九条（节选）　广播、电视、报刊、互联网等媒体应当开展大气污染防治法律、法规和大气环境保护科学知识的宣传，
同一记录办理事项核对
-/
def check_cb6296618fdc_9 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体应当", false, .actCarryOut, "大气污染防治法律、法规和大气环境保护科学知识的宣传"⟩
theorem rule_cb6296618fdc_9 (e : Evidence) :
    review check_cb6296618fdc_9 e = .matched ↔ backed check_cb6296618fdc_9 e :=
  matched_iff check_cb6296618fdc_9 e
example : tests check_cb6296618fdc_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第四十六条（节选）　挥发性有机物控制重点行业应当开展挥发性有机物污染治理，
同一记录办理事项核对
-/
def check_cb6296618fdc_46 : Rule :=
  ⟨"挥发性有机物控制重点行业应当", false, .actCarryOut, "挥发性有机物污染治理"⟩
theorem rule_cb6296618fdc_46 (e : Evidence) :
    review check_cb6296618fdc_46 e = .matched ↔ backed check_cb6296618fdc_46 e :=
  matched_iff check_cb6296618fdc_46 e
example : tests check_cb6296618fdc_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第五十三条（节选）　区县人民政府和开发区管理委员会可以划定禁止建设畜禽养殖场、养殖小区的区域，
同一记录可选事项核对
-/
def check_cb6296618fdc_53 : Rule :=
  ⟨"区县人民政府和开发区管理委员会可以", true, .actDemarcate, "禁止建设畜禽养殖场、养殖小区的区域"⟩
theorem rule_cb6296618fdc_53 (e : Evidence) :
    review check_cb6296618fdc_53 e = .matched ↔ backed check_cb6296618fdc_53 e :=
  matched_iff check_cb6296618fdc_53 e
example : tests check_cb6296618fdc_53 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第四十四条（节选）　被监察单位应当配合节能监察人员依法实施节能监察，
同一记录办理事项核对
-/
def check_a705fd01a9b7_44 : Rule :=
  ⟨"被监察单位应当", false, .actAssist, "节能监察人员依法实施节能监察"⟩
theorem rule_a705fd01a9b7_44 (e : Evidence) :
    review check_a705fd01a9b7_44 e = .matched ↔ backed check_a705fd01a9b7_44 e :=
  matched_iff check_a705fd01a9b7_44 e
example : tests check_a705fd01a9b7_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第十二条（节选）　在城市道路进行管线铺设、道路开挖、管道清污等施工作业的建筑垃圾排放人，应当采取有效保洁措施，
同一记录办理事项核对
-/
def check_d115a318d2bd_12 : Rule :=
  ⟨"在城市道路进行管线铺设、道路开挖、管道清污等施工作业的建筑垃圾排放人，应当", false, .actTake, "有效保洁措施"⟩
theorem rule_d115a318d2bd_12 (e : Evidence) :
    review check_d115a318d2bd_12 e = .matched ↔ backed check_d115a318d2bd_12 e :=
  matched_iff check_d115a318d2bd_12 e
example : tests check_d115a318d2bd_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第十四条（节选）　物业服务企业或者其他管理人应当配合执行相关部门依法采取的监督管理措施。
同一记录办理事项核对
-/
def check_f4013dba9c85_14 : Rule :=
  ⟨"物业服务企业或者其他管理人应当", false, .actAssist, "执行相关部门依法采取的监督管理措施"⟩
theorem rule_f4013dba9c85_14 (e : Evidence) :
    review check_f4013dba9c85_14 e = .matched ↔ backed check_f4013dba9c85_14 e :=
  matched_iff check_f4013dba9c85_14 e
example : tests check_f4013dba9c85_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第三十三条（节选）　住宅装饰装修应当遵守建筑装饰装修和房屋安全使用的规定、管理规约。
同一记录办理事项核对
-/
def check_f4013dba9c85_33 : Rule :=
  ⟨"住宅装饰装修应当", false, .actObserve, "建筑装饰装修和房屋安全使用的规定、管理规约"⟩
theorem rule_f4013dba9c85_33 (e : Evidence) :
    review check_f4013dba9c85_33 e = .matched ↔ backed check_f4013dba9c85_33 e :=
  matched_iff check_f4013dba9c85_33 e
example : tests check_f4013dba9c85_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第六条（节选）　开发区应当建立完善的投资服务体系，
同一记录办理事项核对
-/
def check_55d766e71e23_6 : Rule :=
  ⟨"开发区应当", false, .actBuild, "完善的投资服务体系"⟩
theorem rule_55d766e71e23_6 (e : Evidence) :
    review check_55d766e71e23_6 e = .matched ↔ backed check_55d766e71e23_6 e :=
  matched_iff check_55d766e71e23_6 e
example : tests check_55d766e71e23_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第四十九条（节选）　市、区县人民政府和开发区管理委员会应当设立不文明行为曝光平台，
同一记录办理事项核对
-/
def check_b941546247ee_49 : Rule :=
  ⟨"市、区县人民政府和开发区管理委员会应当", false, .actCreate, "不文明行为曝光平台"⟩
theorem rule_b941546247ee_49 (e : Evidence) :
    review check_b941546247ee_49 e = .matched ↔ backed check_b941546247ee_49 e :=
  matched_iff check_b941546247ee_49 e
example : tests check_b941546247ee_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第二十三条（节选）　档案馆和档案机构在档案保管中应当配备适应档案管理需要的现代化技术设备，
同一记录办理事项核对
-/
def check_99e3e5a0c876_23 : Rule :=
  ⟨"档案馆和档案机构在档案保管中应当", false, .actEquip, "适应档案管理需要的现代化技术设备"⟩
theorem rule_99e3e5a0c876_23 (e : Evidence) :
    review check_99e3e5a0c876_23 e = .matched ↔ backed check_99e3e5a0c876_23 e :=
  matched_iff check_99e3e5a0c876_23 e
example : tests check_99e3e5a0c876_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第二十七条（节选）　施工单位应当履行保修义务，
同一记录办理事项核对
-/
def check_954c46650cc6_27 : Rule :=
  ⟨"施工单位应当", false, .actFulfill, "保修义务"⟩
theorem rule_954c46650cc6_27 (e : Evidence) :
    review check_954c46650cc6_27 e = .matched ↔ backed check_954c46650cc6_27 e :=
  matched_iff check_954c46650cc6_27 e
example : tests check_954c46650cc6_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第三十二条（节选）　市、区县人民政府应当制定政策措施，
同一记录办理事项核对
-/
def check_216763adea20_32 : Rule :=
  ⟨"市、区县人民政府应当", false, .actMake, "政策措施"⟩
theorem rule_216763adea20_32 (e : Evidence) :
    review check_216763adea20_32 e = .matched ↔ backed check_216763adea20_32 e :=
  matched_iff check_216763adea20_32 e
example : tests check_216763adea20_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第四十九条（节选）　燃气行政主管部门、开发区管理委员会应当建立举报和投诉制度，
同一记录办理事项核对
-/
def check_4e370f67cd8c_49 : Rule :=
  ⟨"燃气行政主管部门、开发区管理委员会应当", false, .actBuild, "举报和投诉制度"⟩
theorem rule_4e370f67cd8c_49 (e : Evidence) :
    review check_4e370f67cd8c_49 e = .matched ↔ backed check_4e370f67cd8c_49 e :=
  matched_iff check_4e370f67cd8c_49 e
example : tests check_4e370f67cd8c_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第七十四条（节选）　老旧住宅小区改造提升完成后，街道办事处、镇人民政府或者开发区管理委员会应当组织召开业主大会会议，
同一记录办理事项核对
-/
def check_299bd6a0a564_74 : Rule :=
  ⟨"老旧住宅小区改造提升完成后，街道办事处、镇人民政府或者开发区管理委员会应当", false, .actOrganize, "召开业主大会会议"⟩
theorem rule_299bd6a0a564_74 (e : Evidence) :
    review check_299bd6a0a564_74 e = .matched ↔ backed check_299bd6a0a564_74 e :=
  matched_iff check_299bd6a0a564_74 e
example : tests check_299bd6a0a564_74 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文节选
第八条（节选）　报纸、广播、电视、网络等媒体应当开展献血的公益性宣传，
同一记录办理事项核对
-/
def check_9bda1af5ee4e_8 : Rule :=
  ⟨"报纸、广播、电视、网络等媒体应当", false, .actCarryOut, "献血的公益性宣传"⟩
theorem rule_9bda1af5ee4e_8 (e : Evidence) :
    review check_9bda1af5ee4e_8 e = .matched ↔ backed check_9bda1af5ee4e_8 e :=
  matched_iff check_9bda1af5ee4e_8 e
example : tests check_9bda1af5ee4e_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第三十七条（节选）　在噪声敏感建筑物集中区域，禁止新建排放噪声的工业企业，改建、扩建工业企业的，应当采取有效措施防止工业噪声污染。
同一记录办理事项核对
-/
def check_0ca721803c3d_37 : Rule :=
  ⟨"在噪声敏感建筑物集中区域，禁止新建排放噪声的工业企业，改建、扩建工业企业的，应当", false, .actTake, "有效措施防止工业噪声污染"⟩
theorem rule_0ca721803c3d_37 (e : Evidence) :
    review check_0ca721803c3d_37 e = .matched ↔ backed check_0ca721803c3d_37 e :=
  matched_iff check_0ca721803c3d_37 e
example : tests check_0ca721803c3d_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第二十六条（节选）　董事、监事、经理（厂长）应当遵守企业章程，
同一记录办理事项核对
-/
def check_76c98eb6d021_26 : Rule :=
  ⟨"董事、监事、经理（厂长）应当", false, .actObserve, "企业章程"⟩
theorem rule_76c98eb6d021_26 (e : Evidence) :
    review check_76c98eb6d021_26 e = .matched ↔ backed check_76c98eb6d021_26 e :=
  matched_iff check_76c98eb6d021_26 e
example : tests check_76c98eb6d021_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第十五条（节选）　征用、占用蔬菜基地应当遵循先补后占的原则，
同一记录办理事项核对
-/
def check_3b62a3db8c7f_15 : Rule :=
  ⟨"征用、占用蔬菜基地应当", false, .actFollow, "先补后占的原则"⟩
theorem rule_3b62a3db8c7f_15 (e : Evidence) :
    review check_3b62a3db8c7f_15 e = .matched ↔ backed check_3b62a3db8c7f_15 e :=
  matched_iff check_3b62a3db8c7f_15 e
example : tests check_3b62a3db8c7f_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第十四条（节选）　市、区、县人民政府及相关管理部门应当完善道路、停车场、道路配套设施建设，
同一记录办理事项核对
-/
def check_7a974c3dd5b4_14 : Rule :=
  ⟨"市、区、县人民政府及相关管理部门应当", false, .actImprove, "道路、停车场、道路配套设施建设"⟩
theorem rule_7a974c3dd5b4_14 (e : Evidence) :
    review check_7a974c3dd5b4_14 e = .matched ↔ backed check_7a974c3dd5b4_14 e :=
  matched_iff check_7a974c3dd5b4_14 e
example : tests check_7a974c3dd5b4_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
