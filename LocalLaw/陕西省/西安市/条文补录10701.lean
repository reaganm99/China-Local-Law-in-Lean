import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第二十一条（节选）　中等职业教育机构举办企业和从事社会服务的收入应当主要用于发展中等职业教育。
主语或事项与履行记录
-/
def check_ab9b3469abc2_21 : Rule :=
  ⟨"中等职业教育机构举办企业和从事社会服务的收入", .subject, "应当主要用于发展中等职业教育"⟩
theorem rule_ab9b3469abc2_21 (e : Evidence) :
    review check_ab9b3469abc2_21 e = .supports ↔ e.scope check_ab9b3469abc2_21.lead = .yes ∧
      e.subject check_ab9b3469abc2_21.lead = .yes ∧ frameMatches check_ab9b3469abc2_21 e = .yes ∧ e.excepted = .no ∧
      found check_ab9b3469abc2_21 e true = true ∧ found check_ab9b3469abc2_21 e false = false :=
  support_iff check_ab9b3469abc2_21 e
example : tests check_ab9b3469abc2_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第十八条（节选）　城市道路和河道两侧以及荒滩、荒坡、荒地，有条件的应当结合周边环境建设公园。
主语或事项与履行记录
-/
def check_429505fb179b_18 : Rule :=
  ⟨"城市道路和河道两侧以及荒滩、荒坡、荒地，有条件的", .subject, "应当结合周边环境建设公园"⟩
theorem rule_429505fb179b_18 (e : Evidence) :
    review check_429505fb179b_18 e = .supports ↔ e.scope check_429505fb179b_18.lead = .yes ∧
      e.subject check_429505fb179b_18.lead = .yes ∧ frameMatches check_429505fb179b_18 e = .yes ∧ e.excepted = .no ∧
      found check_429505fb179b_18 e true = true ∧ found check_429505fb179b_18 e false = false :=
  support_iff check_429505fb179b_18 e
example : tests check_429505fb179b_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第三十一条（节选）　出租汽车个体工商户应当与受委托的出租汽车经营企业签订服务管理协议。
主语或事项与履行记录
-/
def check_64a2967834fa_31 : Rule :=
  ⟨"出租汽车个体工商户", .subject, "应当与受委托的出租汽车经营企业签订服务管理协议"⟩
theorem rule_64a2967834fa_31 (e : Evidence) :
    review check_64a2967834fa_31 e = .supports ↔ e.scope check_64a2967834fa_31.lead = .yes ∧
      e.subject check_64a2967834fa_31.lead = .yes ∧ frameMatches check_64a2967834fa_31 e = .yes ∧ e.excepted = .no ∧
      found check_64a2967834fa_31 e true = true ∧ found check_64a2967834fa_31 e false = false :=
  support_iff check_64a2967834fa_31 e
example : tests check_64a2967834fa_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第十三条（节选）　机关、人民团体、国有企业事业单位，公职人员、人大代表、政协委员、先进模范人物、教育工作者、社会公众人物应当带头倡导健康文明节俭的餐饮消费理念，在反餐饮浪费工作中发挥示范表率作用。
主语或事项与履行记录
-/
def check_c8d13dc5f9ba_13 : Rule :=
  ⟨"机关、人民团体、国有企业事业单位，公职人员、人大代表、政协委员、先进模范人物、教育工作者、社会公众人物", .subject, "应当带头倡导健康文明节俭的餐饮消费理念，在反餐饮浪费工作中发挥示范表率作用"⟩
theorem rule_c8d13dc5f9ba_13 (e : Evidence) :
    review check_c8d13dc5f9ba_13 e = .supports ↔ e.scope check_c8d13dc5f9ba_13.lead = .yes ∧
      e.subject check_c8d13dc5f9ba_13.lead = .yes ∧ frameMatches check_c8d13dc5f9ba_13 e = .yes ∧ e.excepted = .no ∧
      found check_c8d13dc5f9ba_13 e true = true ∧ found check_c8d13dc5f9ba_13 e false = false :=
  support_iff check_c8d13dc5f9ba_13 e
example : tests check_c8d13dc5f9ba_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第二十四条（节选）　婚丧嫁娶、商务宴请、家庭聚会、朋友聚餐等团体用餐、宴席的组织者，应当按照文明节俭的要求备餐、点餐，防止铺张浪费。
主语或事项与履行记录
-/
def check_c8d13dc5f9ba_24 : Rule :=
  ⟨"婚丧嫁娶、商务宴请、家庭聚会、朋友聚餐等团体用餐、宴席的组织者，", .subject, "应当按照文明节俭的要求备餐、点餐，防止铺张浪费"⟩
theorem rule_c8d13dc5f9ba_24 (e : Evidence) :
    review check_c8d13dc5f9ba_24 e = .supports ↔ e.scope check_c8d13dc5f9ba_24.lead = .yes ∧
      e.subject check_c8d13dc5f9ba_24.lead = .yes ∧ frameMatches check_c8d13dc5f9ba_24 e = .yes ∧ e.excepted = .no ∧
      found check_c8d13dc5f9ba_24 e true = true ∧ found check_c8d13dc5f9ba_24 e false = false :=
  support_iff check_c8d13dc5f9ba_24 e
example : tests check_c8d13dc5f9ba_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第十五条（节选）　储备土地供应所获收益，应当全额上缴财政。
主语或事项与履行记录
-/
def check_24c136789d16_15 : Rule :=
  ⟨"储备土地供应所获收益，", .subject, "应当全额上缴财政"⟩
theorem rule_24c136789d16_15 (e : Evidence) :
    review check_24c136789d16_15 e = .supports ↔ e.scope check_24c136789d16_15.lead = .yes ∧
      e.subject check_24c136789d16_15.lead = .yes ∧ frameMatches check_24c136789d16_15 e = .yes ∧ e.excepted = .no ∧
      found check_24c136789d16_15 e true = true ∧ found check_24c136789d16_15 e false = false :=
  support_iff check_24c136789d16_15 e
example : tests check_24c136789d16_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第三十五条（节选）　城建档案馆应当开发利用档案信息资源，定期公布已开放的档案目录，编制必要的参考资料，为城乡建设提供服务。
主语或事项与履行记录
-/
def check_9c186aef0df5_35 : Rule :=
  ⟨"城建档案馆", .subject, "应当开发利用档案信息资源，定期公布已开放的档案目录，编制必要的参考资料，为城乡建设提供服务"⟩
theorem rule_9c186aef0df5_35 (e : Evidence) :
    review check_9c186aef0df5_35 e = .supports ↔ e.scope check_9c186aef0df5_35.lead = .yes ∧
      e.subject check_9c186aef0df5_35.lead = .yes ∧ frameMatches check_9c186aef0df5_35 e = .yes ∧ e.excepted = .no ∧
      found check_9c186aef0df5_35 e true = true ∧ found check_9c186aef0df5_35 e false = false :=
  support_iff check_9c186aef0df5_35 e
example : tests check_9c186aef0df5_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第三十六条（节选）　城建档案馆对保管的重要珍贵档案应当用复制品代替原件提供利用。
主语或事项与履行记录
-/
def check_9c186aef0df5_36 : Rule :=
  ⟨"城建档案馆对保管的重要珍贵档案", .subject, "应当用复制品代替原件提供利用"⟩
theorem rule_9c186aef0df5_36 (e : Evidence) :
    review check_9c186aef0df5_36 e = .supports ↔ e.scope check_9c186aef0df5_36.lead = .yes ∧
      e.subject check_9c186aef0df5_36.lead = .yes ∧ frameMatches check_9c186aef0df5_36 e = .yes ∧ e.excepted = .no ∧
      found check_9c186aef0df5_36 e true = true ∧ found check_9c186aef0df5_36 e false = false :=
  support_iff check_9c186aef0df5_36 e
example : tests check_9c186aef0df5_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第三十八条（节选）　城市道路、桥梁、隧道、广场、绿地，地下管线及架空线路的平面、高程、横纵断面，行道树、杆塔等位置，应当经规划行政管理部门审核。
主语或事项与履行记录
-/
def check_c9ea1e6622f2_38 : Rule :=
  ⟨"城市道路、桥梁、隧道、广场、绿地，地下管线及架空线路的平面、高程、横纵断面，行道树、杆塔等位置，", .subject, "应当经规划行政管理部门审核"⟩
theorem rule_c9ea1e6622f2_38 (e : Evidence) :
    review check_c9ea1e6622f2_38 e = .supports ↔ e.scope check_c9ea1e6622f2_38.lead = .yes ∧
      e.subject check_c9ea1e6622f2_38.lead = .yes ∧ frameMatches check_c9ea1e6622f2_38 e = .yes ∧ e.excepted = .no ∧
      found check_c9ea1e6622f2_38 e true = true ∧ found check_c9ea1e6622f2_38 e false = false :=
  support_iff check_c9ea1e6622f2_38 e
example : tests check_c9ea1e6622f2_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第二十五条（节选）　城市环境卫生的清扫保洁，垃圾粪便的收集清运，环境卫生设施的管理，应当符合国家和本市环境卫生质量标准。
主语或事项与履行记录
-/
def check_1ea097c8c981_25 : Rule :=
  ⟨"城市环境卫生的清扫保洁，垃圾粪便的收集清运，环境卫生设施的管理，", .subject, "应当符合国家和本市环境卫生质量标准"⟩
theorem rule_1ea097c8c981_25 (e : Evidence) :
    review check_1ea097c8c981_25 e = .supports ↔ e.scope check_1ea097c8c981_25.lead = .yes ∧
      e.subject check_1ea097c8c981_25.lead = .yes ∧ frameMatches check_1ea097c8c981_25 e = .yes ∧ e.excepted = .no ∧
      found check_1ea097c8c981_25 e true = true ∧ found check_1ea097c8c981_25 e false = false :=
  support_iff check_1ea097c8c981_25 e
example : tests check_1ea097c8c981_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第三十六条（节选）　建筑渣土必须倾倒在区县城市管理部门指定的消纳场。
主语或事项与履行记录
-/
def check_1ea097c8c981_36 : Rule :=
  ⟨"建筑渣土", .subject, "必须倾倒在区县城市管理部门指定的消纳场"⟩
theorem rule_1ea097c8c981_36 (e : Evidence) :
    review check_1ea097c8c981_36 e = .supports ↔ e.scope check_1ea097c8c981_36.lead = .yes ∧
      e.subject check_1ea097c8c981_36.lead = .yes ∧ frameMatches check_1ea097c8c981_36 e = .yes ∧ e.excepted = .no ∧
      found check_1ea097c8c981_36 e true = true ∧ found check_1ea097c8c981_36 e false = false :=
  support_iff check_1ea097c8c981_36 e
example : tests check_1ea097c8c981_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第四十条（节选）　厕所的粪便应当排入贮粪池或者经化粪池排入城市污水排放系统。
主语或事项与履行记录
-/
def check_1ea097c8c981_40 : Rule :=
  ⟨"厕所的粪便", .subject, "应当排入贮粪池或者经化粪池排入城市污水排放系统"⟩
theorem rule_1ea097c8c981_40 (e : Evidence) :
    review check_1ea097c8c981_40 e = .supports ↔ e.scope check_1ea097c8c981_40.lead = .yes ∧
      e.subject check_1ea097c8c981_40.lead = .yes ∧ frameMatches check_1ea097c8c981_40 e = .yes ∧ e.excepted = .no ∧
      found check_1ea097c8c981_40 e true = true ∧ found check_1ea097c8c981_40 e false = false :=
  support_iff check_1ea097c8c981_40 e
example : tests check_1ea097c8c981_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第十七条（节选）　本条例施行前已建成使用的建筑物，应当根据城市污水处理和再生水利用区域规划，逐步进行改造，配套建设再生水利用设施。
主语或事项与履行记录
-/
def check_c71cad8116bb_17 : Rule :=
  ⟨"本条例施行前已建成使用的建筑物，", .subject, "应当根据城市污水处理和再生水利用区域规划，逐步进行改造，配套建设再生水利用设施"⟩
theorem rule_c71cad8116bb_17 (e : Evidence) :
    review check_c71cad8116bb_17 e = .supports ↔ e.scope check_c71cad8116bb_17.lead = .yes ∧
      e.subject check_c71cad8116bb_17.lead = .yes ∧ frameMatches check_c71cad8116bb_17 e = .yes ∧ e.excepted = .no ∧
      found check_c71cad8116bb_17 e true = true ∧ found check_c71cad8116bb_17 e false = false :=
  support_iff check_c71cad8116bb_17 e
example : tests check_c71cad8116bb_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第三条（节选）　防治大气污染应当以治理颗粒物污染与臭氧污染为重点，坚持源头治理、规划先行、预防为主、防治结合、公众参与、损害担责的原则。
主语或事项与履行记录
-/
def check_cb6296618fdc_3 : Rule :=
  ⟨"防治大气污染", .subject, "应当以治理颗粒物污染与臭氧污染为重点，坚持源头治理、规划先行、预防为主、防治结合、公众参与、损害担责的原则"⟩
theorem rule_cb6296618fdc_3 (e : Evidence) :
    review check_cb6296618fdc_3 e = .supports ↔ e.scope check_cb6296618fdc_3.lead = .yes ∧
      e.subject check_cb6296618fdc_3.lead = .yes ∧ frameMatches check_cb6296618fdc_3 e = .yes ∧ e.excepted = .no ∧
      found check_cb6296618fdc_3 e true = true ∧ found check_cb6296618fdc_3 e false = false :=
  support_iff check_cb6296618fdc_3 e
example : tests check_cb6296618fdc_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第四十七条（节选）　与城市排水管渠相通的湖、库、河道的水位管理，应当兼顾城市排水、防洪的需要。
主语或事项与履行记录
-/
def check_138cc67b1861_47 : Rule :=
  ⟨"与城市排水管渠相通的湖、库、河道的水位管理，", .subject, "应当兼顾城市排水、防洪的需要"⟩
theorem rule_138cc67b1861_47 (e : Evidence) :
    review check_138cc67b1861_47 e = .supports ↔ e.scope check_138cc67b1861_47.lead = .yes ∧
      e.subject check_138cc67b1861_47.lead = .yes ∧ frameMatches check_138cc67b1861_47 e = .yes ∧ e.excepted = .no ∧
      found check_138cc67b1861_47 e true = true ∧ found check_138cc67b1861_47 e false = false :=
  support_iff check_138cc67b1861_47 e
example : tests check_138cc67b1861_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第十一条（节选）　建筑垃圾排放人应当在施工现场配备建筑垃圾排放管理人员，监督建筑垃圾装载，保证建筑垃圾运输车辆密闭、整洁出场。
主语或事项与履行记录
-/
def check_d115a318d2bd_11 : Rule :=
  ⟨"建筑垃圾排放人", .subject, "应当在施工现场配备建筑垃圾排放管理人员，监督建筑垃圾装载，保证建筑垃圾运输车辆密闭、整洁出场"⟩
theorem rule_d115a318d2bd_11 (e : Evidence) :
    review check_d115a318d2bd_11 e = .supports ↔ e.scope check_d115a318d2bd_11.lead = .yes ∧
      e.subject check_d115a318d2bd_11.lead = .yes ∧ frameMatches check_d115a318d2bd_11 e = .yes ∧ e.excepted = .no ∧
      found check_d115a318d2bd_11 e true = true ∧ found check_d115a318d2bd_11 e false = false :=
  support_iff check_d115a318d2bd_11 e
example : tests check_d115a318d2bd_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第二十条（节选）　建筑垃圾运输人应当在施工现场配备管理人员，监督运输车辆的密闭启运和清洗，督促驾驶人规范使用运输车辆安装的卫星定位系统等相关电子装置，安全文明行驶。
主语或事项与履行记录
-/
def check_d115a318d2bd_20 : Rule :=
  ⟨"建筑垃圾运输人", .subject, "应当在施工现场配备管理人员，监督运输车辆的密闭启运和清洗，督促驾驶人规范使用运输车辆安装的卫星定位系统等相关电子装置，安全文明行驶"⟩
theorem rule_d115a318d2bd_20 (e : Evidence) :
    review check_d115a318d2bd_20 e = .supports ↔ e.scope check_d115a318d2bd_20.lead = .yes ∧
      e.subject check_d115a318d2bd_20.lead = .yes ∧ frameMatches check_d115a318d2bd_20 e = .yes ∧ e.excepted = .no ∧
      found check_d115a318d2bd_20 e true = true ∧ found check_d115a318d2bd_20 e false = false :=
  support_iff check_d115a318d2bd_20 e
example : tests check_d115a318d2bd_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第十二条（节选）　关系社会公共利益和公众安全的基础设施项目、公用事业项目，使用国有资金投资项目、国家融资项目，使用国际组织或者外国政府贷款、援助资金项目的建设工程勘察、设计，应当依法进行招标发包。
主语或事项与履行记录
-/
def check_09679902a487_12 : Rule :=
  ⟨"关系社会公共利益和公众安全的基础设施项目、公用事业项目，使用国有资金投资项目、国家融资项目，使用国际组织或者外国政府贷款、援助资金项目的建设工程勘察、设计，", .subject, "应当依法进行招标发包"⟩
theorem rule_09679902a487_12 (e : Evidence) :
    review check_09679902a487_12 e = .supports ↔ e.scope check_09679902a487_12.lead = .yes ∧
      e.subject check_09679902a487_12.lead = .yes ∧ frameMatches check_09679902a487_12 e = .yes ∧ e.excepted = .no ∧
      found check_09679902a487_12 e true = true ∧ found check_09679902a487_12 e false = false :=
  support_iff check_09679902a487_12 e
example : tests check_09679902a487_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第二十五条（节选）　建设工程勘察文件、设计文件应当真实、准确、规范、完整。
主语或事项与履行记录
-/
def check_09679902a487_25 : Rule :=
  ⟨"建设工程勘察文件、设计文件", .subject, "应当真实、准确、规范、完整"⟩
theorem rule_09679902a487_25 (e : Evidence) :
    review check_09679902a487_25 e = .supports ↔ e.scope check_09679902a487_25.lead = .yes ∧
      e.subject check_09679902a487_25.lead = .yes ∧ frameMatches check_09679902a487_25 e = .yes ∧ e.excepted = .no ∧
      found check_09679902a487_25 e true = true ∧ found check_09679902a487_25 e false = false :=
  support_iff check_09679902a487_25 e
example : tests check_09679902a487_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第二十八条（节选）　转让依法取得的户外广告设置权，转让双方应当持转让申请、《户外广告设置许可证》、转让协议、主体资格证明等资料，向户外广告设置行政主管部门办理变更登记手续。
主语或事项与履行记录
-/
def check_99a294d7202d_28 : Rule :=
  ⟨"转让依法取得的户外广告设置权，转让双方", .subject, "应当持转让申请、《户外广告设置许可证》、转让协议、主体资格证明等资料，向户外广告设置行政主管部门办理变更登记手续"⟩
theorem rule_99a294d7202d_28 (e : Evidence) :
    review check_99a294d7202d_28 e = .supports ↔ e.scope check_99a294d7202d_28.lead = .yes ∧
      e.subject check_99a294d7202d_28.lead = .yes ∧ frameMatches check_99a294d7202d_28 e = .yes ∧ e.excepted = .no ∧
      found check_99a294d7202d_28 e true = true ∧ found check_99a294d7202d_28 e false = false :=
  support_iff check_99a294d7202d_28 e
example : tests check_99a294d7202d_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第三十四条（节选）　物料堆场、露天仓库应当划分物料堆放区域与道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁。
主语或事项与履行记录
-/
def check_725e4391ea74_34 : Rule :=
  ⟨"物料堆场、露天仓库", .subject, "应当划分物料堆放区域与道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁"⟩
theorem rule_725e4391ea74_34 (e : Evidence) :
    review check_725e4391ea74_34 e = .supports ↔ e.scope check_725e4391ea74_34.lead = .yes ∧
      e.subject check_725e4391ea74_34.lead = .yes ∧ frameMatches check_725e4391ea74_34 e = .yes ∧ e.excepted = .no ∧
      found check_725e4391ea74_34 e true = true ∧ found check_725e4391ea74_34 e false = false :=
  support_iff check_725e4391ea74_34 e
example : tests check_725e4391ea74_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第八条（节选）　新闻媒体应当积极宣传文明行为，传播文明理念，营造全社会促进文明行为的氛围。
主语或事项与履行记录
-/
def check_b941546247ee_8 : Rule :=
  ⟨"新闻媒体", .subject, "应当积极宣传文明行为，传播文明理念，营造全社会促进文明行为的氛围"⟩
theorem rule_b941546247ee_8 (e : Evidence) :
    review check_b941546247ee_8 e = .supports ↔ e.scope check_b941546247ee_8.lead = .yes ∧
      e.subject check_b941546247ee_8.lead = .yes ∧ frameMatches check_b941546247ee_8 e = .yes ∧ e.excepted = .no ∧
      found check_b941546247ee_8 e true = true ∧ found check_b941546247ee_8 e false = false :=
  support_iff check_b941546247ee_8 e
example : tests check_b941546247ee_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第十条（节选）　规划和建设停车场，应当集约利用土地，充分利用地上地下空间，合理配置资源，并与城市综合交通体系建设相衔接。
主语或事项与履行记录
-/
def check_e298ba20766e_10 : Rule :=
  ⟨"规划和建设停车场，", .subject, "应当集约利用土地，充分利用地上地下空间，合理配置资源，并与城市综合交通体系建设相衔接"⟩
theorem rule_e298ba20766e_10 (e : Evidence) :
    review check_e298ba20766e_10 e = .supports ↔ e.scope check_e298ba20766e_10.lead = .yes ∧
      e.subject check_e298ba20766e_10.lead = .yes ∧ frameMatches check_e298ba20766e_10 e = .yes ∧ e.excepted = .no ∧
      found check_e298ba20766e_10 e true = true ∧ found check_e298ba20766e_10 e false = false :=
  support_iff check_e298ba20766e_10 e
example : tests check_e298ba20766e_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第九条（节选）　城镇周边的村庄应当依托城镇和产业发展进行改建，实现基础设施、公共设施与城镇共享。
主语或事项与履行记录
-/
def check_d93acc19c5bc_9 : Rule :=
  ⟨"城镇周边的村庄", .subject, "应当依托城镇和产业发展进行改建，实现基础设施、公共设施与城镇共享"⟩
theorem rule_d93acc19c5bc_9 (e : Evidence) :
    review check_d93acc19c5bc_9 e = .supports ↔ e.scope check_d93acc19c5bc_9.lead = .yes ∧
      e.subject check_d93acc19c5bc_9.lead = .yes ∧ frameMatches check_d93acc19c5bc_9 e = .yes ∧ e.excepted = .no ∧
      found check_d93acc19c5bc_9 e true = true ∧ found check_d93acc19c5bc_9 e false = false :=
  support_iff check_d93acc19c5bc_9 e
example : tests check_d93acc19c5bc_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第十三条（节选）　建设布局和土地利用不合理，住宅建筑不规范，基础设施、公共设施不完善的村镇，应当逐步进行改建、改造，达到规划的要求。
主语或事项与履行记录
-/
def check_d93acc19c5bc_13 : Rule :=
  ⟨"建设布局和土地利用不合理，住宅建筑不规范，基础设施、公共设施不完善的村镇，", .subject, "应当逐步进行改建、改造，达到规划的要求"⟩
theorem rule_d93acc19c5bc_13 (e : Evidence) :
    review check_d93acc19c5bc_13 e = .supports ↔ e.scope check_d93acc19c5bc_13.lead = .yes ∧
      e.subject check_d93acc19c5bc_13.lead = .yes ∧ frameMatches check_d93acc19c5bc_13 e = .yes ∧ e.excepted = .no ∧
      found check_d93acc19c5bc_13 e true = true ∧ found check_d93acc19c5bc_13 e false = false :=
  support_iff check_d93acc19c5bc_13 e
example : tests check_d93acc19c5bc_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第十四条（节选）　村镇建设工程设计，应当适用、安全、经济、美观，体现地方特色。
主语或事项与履行记录
-/
def check_d93acc19c5bc_14 : Rule :=
  ⟨"村镇建设工程设计，", .subject, "应当适用、安全、经济、美观，体现地方特色"⟩
theorem rule_d93acc19c5bc_14 (e : Evidence) :
    review check_d93acc19c5bc_14 e = .supports ↔ e.scope check_d93acc19c5bc_14.lead = .yes ∧
      e.subject check_d93acc19c5bc_14.lead = .yes ∧ frameMatches check_d93acc19c5bc_14 e = .yes ∧ e.excepted = .no ∧
      found check_d93acc19c5bc_14 e true = true ∧ found check_d93acc19c5bc_14 e false = false :=
  support_iff check_d93acc19c5bc_14 e
example : tests check_d93acc19c5bc_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第三十五条（节选）　村民建设跨度超过九米或者二层以上的房屋，应当由具有相应资质的单位进行设计，也可选用住房建设行政主管部门认可的通用设计或者标准设计。
主语或事项与履行记录
-/
def check_d93acc19c5bc_35 : Rule :=
  ⟨"村民建设跨度超过九米或者二层以上的房屋，", .subject, "应当由具有相应资质的单位进行设计，也可选用住房建设行政主管部门认可的通用设计或者标准设计"⟩
theorem rule_d93acc19c5bc_35 (e : Evidence) :
    review check_d93acc19c5bc_35 e = .supports ↔ e.scope check_d93acc19c5bc_35.lead = .yes ∧
      e.subject check_d93acc19c5bc_35.lead = .yes ∧ frameMatches check_d93acc19c5bc_35 e = .yes ∧ e.excepted = .no ∧
      found check_d93acc19c5bc_35 e true = true ∧ found check_d93acc19c5bc_35 e false = false :=
  support_iff check_d93acc19c5bc_35 e
example : tests check_d93acc19c5bc_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第十五条（节选）　市、区县人民政府应当依据相关法律法规的规定，结合本地区水资源、水环境承载能力，合理规划产业布局，调整产业结构，推行清洁生产，确保水污染物达标排放。
主语或事项与履行记录
-/
def check_13c7196527c7_15 : Rule :=
  ⟨"市、区县人民政府", .subject, "应当依据相关法律法规的规定，结合本地区水资源、水环境承载能力，合理规划产业布局，调整产业结构，推行清洁生产，确保水污染物达标排放"⟩
theorem rule_13c7196527c7_15 (e : Evidence) :
    review check_13c7196527c7_15 e = .supports ↔ e.scope check_13c7196527c7_15.lead = .yes ∧
      e.subject check_13c7196527c7_15.lead = .yes ∧ frameMatches check_13c7196527c7_15 e = .yes ∧ e.excepted = .no ∧
      found check_13c7196527c7_15 e true = true ∧ found check_13c7196527c7_15 e false = false :=
  support_iff check_13c7196527c7_15 e
example : tests check_13c7196527c7_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第二十五条（节选）　物业服务合同（含前期物业服务合同）应当在物业管理服务事项中约定生活垃圾分类投放的内容。
主语或事项与履行记录
-/
def check_bd90f033091b_25 : Rule :=
  ⟨"物业服务合同（含前期物业服务合同）", .subject, "应当在物业管理服务事项中约定生活垃圾分类投放的内容"⟩
theorem rule_bd90f033091b_25 (e : Evidence) :
    review check_bd90f033091b_25 e = .supports ↔ e.scope check_bd90f033091b_25.lead = .yes ∧
      e.subject check_bd90f033091b_25.lead = .yes ∧ frameMatches check_bd90f033091b_25 e = .yes ∧ e.excepted = .no ∧
      found check_bd90f033091b_25 e true = true ∧ found check_bd90f033091b_25 e false = false :=
  support_iff check_bd90f033091b_25 e
example : tests check_bd90f033091b_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第二十七条（节选）　编制秦岭生态环境保护规划，应当坚持生态优先、绿色发展，体现人与自然和谐共生、区域协调发展和经济社会全面进步的要求，突出秦岭的自然特性、文化内涵。
主语或事项与履行记录
-/
def check_d3c2dd0ec7f5_27 : Rule :=
  ⟨"编制秦岭生态环境保护规划，", .subject, "应当坚持生态优先、绿色发展，体现人与自然和谐共生、区域协调发展和经济社会全面进步的要求，突出秦岭的自然特性、文化内涵"⟩
theorem rule_d3c2dd0ec7f5_27 (e : Evidence) :
    review check_d3c2dd0ec7f5_27 e = .supports ↔ e.scope check_d3c2dd0ec7f5_27.lead = .yes ∧
      e.subject check_d3c2dd0ec7f5_27.lead = .yes ∧ frameMatches check_d3c2dd0ec7f5_27 e = .yes ∧ e.excepted = .no ∧
      found check_d3c2dd0ec7f5_27 e true = true ∧ found check_d3c2dd0ec7f5_27 e false = false :=
  support_iff check_d3c2dd0ec7f5_27 e
example : tests check_d3c2dd0ec7f5_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第三十五条（节选）　一般保护区范围应当严于《陕西省秦岭生态环境保护条例》关于一般保护区范围的划分标准划定。
主语或事项与履行记录
-/
def check_d3c2dd0ec7f5_35 : Rule :=
  ⟨"一般保护区范围", .subject, "应当严于《陕西省秦岭生态环境保护条例》关于一般保护区范围的划分标准划定"⟩
theorem rule_d3c2dd0ec7f5_35 (e : Evidence) :
    review check_d3c2dd0ec7f5_35 e = .supports ↔ e.scope check_d3c2dd0ec7f5_35.lead = .yes ∧
      e.subject check_d3c2dd0ec7f5_35.lead = .yes ∧ frameMatches check_d3c2dd0ec7f5_35 e = .yes ∧ e.excepted = .no ∧
      found check_d3c2dd0ec7f5_35 e true = true ∧ found check_d3c2dd0ec7f5_35 e false = false :=
  support_iff check_d3c2dd0ec7f5_35 e
example : tests check_d3c2dd0ec7f5_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第六十七条（节选）　秦岭范围内的交通设施建设，应当尽可能利用现有基础扩能改造，避免对重要自然景观和生态系统的分割。
主语或事项与履行记录
-/
def check_d3c2dd0ec7f5_67 : Rule :=
  ⟨"秦岭范围内的交通设施建设，", .subject, "应当尽可能利用现有基础扩能改造，避免对重要自然景观和生态系统的分割"⟩
theorem rule_d3c2dd0ec7f5_67 (e : Evidence) :
    review check_d3c2dd0ec7f5_67 e = .supports ↔ e.scope check_d3c2dd0ec7f5_67.lead = .yes ∧
      e.subject check_d3c2dd0ec7f5_67.lead = .yes ∧ frameMatches check_d3c2dd0ec7f5_67 e = .yes ∧ e.excepted = .no ∧
      found check_d3c2dd0ec7f5_67 e true = true ∧ found check_d3c2dd0ec7f5_67 e false = false :=
  support_iff check_d3c2dd0ec7f5_67 e
example : tests check_d3c2dd0ec7f5_67 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第十七条（节选）　经纪人收取佣金必须开具税务部门规定的统一发票。
主语或事项与履行记录
-/
def check_4aaf1f404228_17 : Rule :=
  ⟨"经纪人收取佣金", .subject, "必须开具税务部门规定的统一发票"⟩
theorem rule_4aaf1f404228_17 (e : Evidence) :
    review check_4aaf1f404228_17 e = .supports ↔ e.scope check_4aaf1f404228_17.lead = .yes ∧
      e.subject check_4aaf1f404228_17.lead = .yes ∧ frameMatches check_4aaf1f404228_17 e = .yes ∧ e.excepted = .no ∧
      found check_4aaf1f404228_17 e true = true ∧ found check_4aaf1f404228_17 e false = false :=
  support_iff check_4aaf1f404228_17 e
example : tests check_4aaf1f404228_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
