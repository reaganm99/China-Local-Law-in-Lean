import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第三十条（节选）　乡镇人民代表大会代表在本级人民代表大会闭会期间，参加由主席团安排的代表活动，其所在单位必须给予时间保障。
正向行为及其限定核对
-/
def check_a5e50f10c443_30 : Rule :=
  ⟨"乡镇人民代表大会代表在本级人民代表大会闭会期间，参加由主席团安排的代表活动，其所在单位", .duty, none, "给予", "时间保障"⟩
theorem rule_a5e50f10c443_30 (e : Evidence) :
    review check_a5e50f10c443_30 e = .fulfilled ∨ review check_a5e50f10c443_30 e = .exercised ∨
      review check_a5e50f10c443_30 e = .prohibited ↔ occurred check_a5e50f10c443_30 e :=
  event_iff check_a5e50f10c443_30 e
example : tests check_a5e50f10c443_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第十一条（节选）　地质公园内的火山遗迹资源，应当保持其原始性、系统性和完整性。
正向行为及其限定核对
-/
def check_c8471662bcb3_11 : Rule :=
  ⟨"地质公园内的火山遗迹资源，", .duty, none, "保持", "其原始性、系统性和完整性"⟩
theorem rule_c8471662bcb3_11 (e : Evidence) :
    review check_c8471662bcb3_11 e = .fulfilled ∨ review check_c8471662bcb3_11 e = .exercised ∨
      review check_c8471662bcb3_11 e = .prohibited ↔ occurred check_c8471662bcb3_11 e :=
  event_iff check_c8471662bcb3_11 e
example : tests check_c8471662bcb3_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第二十四条（节选）　在地质公园范围内涉及资源保护、利用和各类建设活动应当符合总体规划，
正向行为及其限定核对
-/
def check_c8471662bcb3_24 : Rule :=
  ⟨"在地质公园范围内涉及资源保护、利用和各类建设活动", .duty, none, "符合", "总体规划"⟩
theorem rule_c8471662bcb3_24 (e : Evidence) :
    review check_c8471662bcb3_24 e = .fulfilled ∨ review check_c8471662bcb3_24 e = .exercised ∨
      review check_c8471662bcb3_24 e = .prohibited ↔ occurred check_c8471662bcb3_24 e :=
  event_iff check_c8471662bcb3_24 e
example : tests check_c8471662bcb3_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_56ec4f7d4708_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_56ec4f7d4708_5 (e : Evidence) :
    review check_56ec4f7d4708_5 e = .fulfilled ∨ review check_56ec4f7d4708_5 e = .exercised ∨
      review check_56ec4f7d4708_5 e = .prohibited ↔ occurred check_56ec4f7d4708_5 e :=
  event_iff check_56ec4f7d4708_5 e
example : tests check_56ec4f7d4708_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第七条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_56ec4f7d4708_7 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_56ec4f7d4708_7 (e : Evidence) :
    review check_56ec4f7d4708_7 e = .fulfilled ∨ review check_56ec4f7d4708_7 e = .exercised ∨
      review check_56ec4f7d4708_7 e = .prohibited ↔ occurred check_56ec4f7d4708_7 e :=
  event_iff check_56ec4f7d4708_7 e
example : tests check_56ec4f7d4708_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_56ec4f7d4708_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_56ec4f7d4708_9 (e : Evidence) :
    review check_56ec4f7d4708_9 e = .fulfilled ∨ review check_56ec4f7d4708_9 e = .exercised ∨
      review check_56ec4f7d4708_9 e = .prohibited ↔ occurred check_56ec4f7d4708_9 e :=
  event_iff check_56ec4f7d4708_9 e
example : tests check_56ec4f7d4708_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第十四条（节选）　立法经费应当列入财政预算。
正向行为及其限定核对
-/
def check_56ec4f7d4708_14 : Rule :=
  ⟨"立法经费", .duty, none, "列入", "财政预算"⟩
theorem rule_56ec4f7d4708_14 (e : Evidence) :
    review check_56ec4f7d4708_14 e = .fulfilled ∨ review check_56ec4f7d4708_14 e = .exercised ∨
      review check_56ec4f7d4708_14 e = .prohibited ↔ occurred check_56ec4f7d4708_14 e :=
  event_iff check_56ec4f7d4708_14 e
example : tests check_56ec4f7d4708_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第六十二条（节选）　发言内容应当维护人民群众的共同利益，
正向行为及其限定核对
-/
def check_812790524f39_62 : Rule :=
  ⟨"发言内容", .duty, none, "维护", "人民群众的共同利益"⟩
theorem rule_812790524f39_62 (e : Evidence) :
    review check_812790524f39_62 e = .fulfilled ∨ review check_812790524f39_62 e = .exercised ∨
      review check_812790524f39_62 e = .prohibited ↔ occurred check_812790524f39_62 e :=
  event_iff check_812790524f39_62 e
example : tests check_812790524f39_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省企业事业单位公开管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b
原文节选
第五条（节选）　省、市（地）、县（市、区）应当确定相应机构，
正向行为及其限定核对
-/
def check_ee18577bbcff_5 : Rule :=
  ⟨"省、市（地）、县（市、区）", .duty, none, "确定", "相应机构"⟩
theorem rule_ee18577bbcff_5 (e : Evidence) :
    review check_ee18577bbcff_5 e = .fulfilled ∨ review check_ee18577bbcff_5 e = .exercised ∨
      review check_ee18577bbcff_5 e = .prohibited ↔ occurred check_ee18577bbcff_5 e :=
  event_iff check_ee18577bbcff_5 e
example : tests check_ee18577bbcff_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第三十二条（节选）　各级人民政府对代表本行政区域参加上一级组织举办的运动会并取得优异成绩的运动员及其教练员，应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_bb38994544c2_32 : Rule :=
  ⟨"各级人民政府对代表本行政区域参加上一级组织举办的运动会并取得优异成绩的运动员及其教练员，", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_bb38994544c2_32 (e : Evidence) :
    review check_bb38994544c2_32 e = .fulfilled ∨ review check_bb38994544c2_32 e = .exercised ∨
      review check_bb38994544c2_32 e = .prohibited ↔ occurred check_bb38994544c2_32 e :=
  event_iff check_bb38994544c2_32 e
example : tests check_bb38994544c2_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第五十二条（节选）　采购人应当提高政府采购首付款比例，
正向行为及其限定核对
-/
def check_579466a734db_52 : Rule :=
  ⟨"采购人", .duty, none, "提高", "政府采购首付款比例"⟩
theorem rule_579466a734db_52 (e : Evidence) :
    review check_579466a734db_52 e = .fulfilled ∨ review check_579466a734db_52 e = .exercised ∨
      review check_579466a734db_52 e = .prohibited ↔ occurred check_579466a734db_52 e :=
  event_iff check_579466a734db_52 e
example : tests check_579466a734db_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第八条（节选）　各级散装水泥管理机构应当做好水泥、预拌混凝土和预拌砂浆生产企业享受税收优惠的协调服务工作。
正向行为及其限定核对
-/
def check_7511d632e827_8 : Rule :=
  ⟨"各级散装水泥管理机构", .duty, none, "做好", "水泥、预拌混凝土和预拌砂浆生产企业享受税收优惠的协调服务工作"⟩
theorem rule_7511d632e827_8 (e : Evidence) :
    review check_7511d632e827_8 e = .fulfilled ∨ review check_7511d632e827_8 e = .exercised ∨
      review check_7511d632e827_8 e = .prohibited ↔ occurred check_7511d632e827_8 e :=
  event_iff check_7511d632e827_8 e
example : tests check_7511d632e827_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第二十七条（节选）　高速公路、机场、港口、桥梁、涵洞等重点建设工程和建筑物结构工程，预拌混凝土生产企业和大型预制构件生产企业应当使用符合国家规定类型和品种的水泥。
正向行为及其限定核对
-/
def check_7511d632e827_27 : Rule :=
  ⟨"高速公路、机场、港口、桥梁、涵洞等重点建设工程和建筑物结构工程，预拌混凝土生产企业和大型预制构件生产企业", .duty, none, "使用", "符合国家规定类型和品种的水泥"⟩
theorem rule_7511d632e827_27 (e : Evidence) :
    review check_7511d632e827_27 e = .fulfilled ∨ review check_7511d632e827_27 e = .exercised ∨
      review check_7511d632e827_27 e = .prohibited ↔ occurred check_7511d632e827_27 e :=
  event_iff check_7511d632e827_27 e
example : tests check_7511d632e827_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第十五条（节选）　科技成果完成人或者课题负责人，不得阻碍职务科技成果的转化，
禁止行为与对象同案核对
-/
def check_e2406d99cb28_15 : Rule :=
  ⟨"科技成果完成人或者课题负责人，", .ban, none, "阻碍", "职务科技成果的转化"⟩
theorem rule_e2406d99cb28_15 (e : Evidence) :
    review check_e2406d99cb28_15 e = .fulfilled ∨ review check_e2406d99cb28_15 e = .exercised ∨
      review check_e2406d99cb28_15 e = .prohibited ↔ occurred check_e2406d99cb28_15 e :=
  event_iff check_e2406d99cb28_15 e
example : tests check_e2406d99cb28_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第十七条（节选）　认种、认养等收入应当纳入政府非税收入管理。
正向行为及其限定核对
-/
def check_b4b01a578af5_17 : Rule :=
  ⟨"认种、认养等收入", .duty, none, "纳入", "政府非税收入管理"⟩
theorem rule_b4b01a578af5_17 (e : Evidence) :
    review check_b4b01a578af5_17 e = .fulfilled ∨ review check_b4b01a578af5_17 e = .exercised ∨
      review check_b4b01a578af5_17 e = .prohibited ↔ occurred check_b4b01a578af5_17 e :=
  event_iff check_b4b01a578af5_17 e
example : tests check_b4b01a578af5_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第十八条（节选）　用于义务植树的苗木，应当符合规定的品种和标准，
正向行为及其限定核对
-/
def check_b4b01a578af5_18 : Rule :=
  ⟨"用于义务植树的苗木，", .duty, none, "符合", "规定的品种和标准"⟩
theorem rule_b4b01a578af5_18 (e : Evidence) :
    review check_b4b01a578af5_18 e = .fulfilled ∨ review check_b4b01a578af5_18 e = .exercised ∨
      review check_b4b01a578af5_18 e = .prohibited ↔ occurred check_b4b01a578af5_18 e :=
  event_iff check_b4b01a578af5_18 e
example : tests check_b4b01a578af5_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第二十八条（节选）　对已列入公路发展规划拟新建、改建的公路，交通主管部门应当事先通知有关部门，
正向行为及其限定核对
-/
def check_847340ced319_28 : Rule :=
  ⟨"对已列入公路发展规划拟新建、改建的公路，交通主管部门", .duty, (some "事先"), "通知", "有关部门"⟩
theorem rule_847340ced319_28 (e : Evidence) :
    review check_847340ced319_28 e = .fulfilled ∨ review check_847340ced319_28 e = .exercised ∨
      review check_847340ced319_28 e = .prohibited ↔ occurred check_847340ced319_28 e :=
  event_iff check_847340ced319_28 e
example : tests check_847340ced319_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第二十一条（节选）　内部审计机构或者人员应当进行审前调查，
正向行为及其限定核对
-/
def check_b8a8b0246b34_21 : Rule :=
  ⟨"内部审计机构或者人员", .duty, none, "进行", "审前调查"⟩
theorem rule_b8a8b0246b34_21 (e : Evidence) :
    review check_b8a8b0246b34_21 e = .fulfilled ∨ review check_b8a8b0246b34_21 e = .exercised ∨
      review check_b8a8b0246b34_21 e = .prohibited ↔ occurred check_b8a8b0246b34_21 e :=
  event_iff check_b8a8b0246b34_21 e
example : tests check_b8a8b0246b34_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第十七条（节选）　农村公路的水泥（沥青）混凝土路面、桥涵等专项工程，应当选择具有相应资质的专业队伍施工。
正向行为及其限定核对
-/
def check_9f51e910a6a9_17 : Rule :=
  ⟨"农村公路的水泥（沥青）混凝土路面、桥涵等专项工程，", .duty, none, "选择", "具有相应资质的专业队伍施工"⟩
theorem rule_9f51e910a6a9_17 (e : Evidence) :
    review check_9f51e910a6a9_17 e = .fulfilled ∨ review check_9f51e910a6a9_17 e = .exercised ∨
      review check_9f51e910a6a9_17 e = .prohibited ↔ occurred check_9f51e910a6a9_17 e :=
  event_iff check_9f51e910a6a9_17 e
example : tests check_9f51e910a6a9_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第三十二条（节选）　从事规模化户用沼气池、秸秆气化集中供气、集约化养殖场沼气等农村可再生能源专业工程的设计、施工单位，应当具备相应的技术等级和资质，
正向行为及其限定核对
-/
def check_fbffbd5cd8bd_32 : Rule :=
  ⟨"从事规模化户用沼气池、秸秆气化集中供气、集约化养殖场沼气等农村可再生能源专业工程的设计、施工单位，", .duty, none, "具备", "相应的技术等级和资质"⟩
theorem rule_fbffbd5cd8bd_32 (e : Evidence) :
    review check_fbffbd5cd8bd_32 e = .fulfilled ∨ review check_fbffbd5cd8bd_32 e = .exercised ∨
      review check_fbffbd5cd8bd_32 e = .prohibited ↔ occurred check_fbffbd5cd8bd_32 e :=
  event_iff check_fbffbd5cd8bd_32 e
example : tests check_fbffbd5cd8bd_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第十二条（节选）　经营者应当自觉接受物价监督检查，
正向行为及其限定核对
-/
def check_5381e953ac77_12 : Rule :=
  ⟨"经营者", .duty, (some "自觉"), "接受", "物价监督检查"⟩
theorem rule_5381e953ac77_12 (e : Evidence) :
    review check_5381e953ac77_12 e = .fulfilled ∨ review check_5381e953ac77_12 e = .exercised ∨
      review check_5381e953ac77_12 e = .prohibited ↔ occurred check_5381e953ac77_12 e :=
  event_iff check_5381e953ac77_12 e
example : tests check_5381e953ac77_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第二十条（节选）　公共职业中介机构应当使用全国统一标识。
正向行为及其限定核对
-/
def check_84da2867285b_20 : Rule :=
  ⟨"公共职业中介机构", .duty, none, "使用", "全国统一标识"⟩
theorem rule_84da2867285b_20 (e : Evidence) :
    review check_84da2867285b_20 e = .fulfilled ∨ review check_84da2867285b_20 e = .exercised ∨
      review check_84da2867285b_20 e = .prohibited ↔ occurred check_84da2867285b_20 e :=
  event_iff check_84da2867285b_20 e
example : tests check_84da2867285b_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第三十一条（节选）　公共职业中介机构应当实行计算机管理与服务，
正向行为及其限定核对
-/
def check_84da2867285b_31 : Rule :=
  ⟨"公共职业中介机构", .duty, none, "实行", "计算机管理与服务"⟩
theorem rule_84da2867285b_31 (e : Evidence) :
    review check_84da2867285b_31 e = .fulfilled ∨ review check_84da2867285b_31 e = .exercised ∨
      review check_84da2867285b_31 e = .prohibited ↔ occurred check_84da2867285b_31 e :=
  event_iff check_84da2867285b_31 e
example : tests check_84da2867285b_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第九条（节选）　经营者不得伪造企业名称，
禁止行为与对象同案核对
-/
def check_edfff2d48ad5_9 : Rule :=
  ⟨"经营者", .ban, none, "伪造", "企业名称"⟩
theorem rule_edfff2d48ad5_9 (e : Evidence) :
    review check_edfff2d48ad5_9 e = .fulfilled ∨ review check_edfff2d48ad5_9 e = .exercised ∨
      review check_edfff2d48ad5_9 e = .prohibited ↔ occurred check_edfff2d48ad5_9 e :=
  event_iff check_edfff2d48ad5_9 e
example : tests check_edfff2d48ad5_9 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第十三条（节选）　政府及其所属部门不得滥用行政权力，
禁止行为与对象同案核对
-/
def check_edfff2d48ad5_13 : Rule :=
  ⟨"政府及其所属部门", .ban, none, "滥用", "行政权力"⟩
theorem rule_edfff2d48ad5_13 (e : Evidence) :
    review check_edfff2d48ad5_13 e = .fulfilled ∨ review check_edfff2d48ad5_13 e = .exercised ∨
      review check_edfff2d48ad5_13 e = .prohibited ↔ occurred check_edfff2d48ad5_13 e :=
  event_iff check_edfff2d48ad5_13 e
example : tests check_edfff2d48ad5_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第三十条（节选）　备案审查工作机构、有关专门委员会、常务委员会工作机构开展备案审查工作应当加强调查研究，
正向行为及其限定核对
-/
def check_f488c3c61add_30 : Rule :=
  ⟨"备案审查工作机构、有关专门委员会、常务委员会工作机构开展备案审查工作", .duty, none, "加强", "调查研究"⟩
theorem rule_f488c3c61add_30 (e : Evidence) :
    review check_f488c3c61add_30 e = .fulfilled ∨ review check_f488c3c61add_30 e = .exercised ∨
      review check_f488c3c61add_30 e = .prohibited ↔ occurred check_f488c3c61add_30 e :=
  event_iff check_f488c3c61add_30 e
example : tests check_f488c3c61add_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第十八条（节选）　矿产资源的勘查、开采，应当采用有利于保护生态环境和防止固体废物污染的勘查、开采方法和工艺技术，
正向行为及其限定核对
-/
def check_9e85cf7fb87a_18 : Rule :=
  ⟨"矿产资源的勘查、开采，", .duty, none, "采用", "有利于保护生态环境和防止固体废物污染的勘查、开采方法和工艺技术"⟩
theorem rule_9e85cf7fb87a_18 (e : Evidence) :
    review check_9e85cf7fb87a_18 e = .fulfilled ∨ review check_9e85cf7fb87a_18 e = .exercised ∨
      review check_9e85cf7fb87a_18 e = .prohibited ↔ occurred check_9e85cf7fb87a_18 e :=
  event_iff check_9e85cf7fb87a_18 e
example : tests check_9e85cf7fb87a_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第五条（节选）　详细规划应当服从总体规划；
正向行为及其限定核对
-/
def check_c35184502caf_5 : Rule :=
  ⟨"详细规划", .duty, none, "服从", "总体规划"⟩
theorem rule_c35184502caf_5 (e : Evidence) :
    review check_c35184502caf_5 e = .fulfilled ∨ review check_c35184502caf_5 e = .exercised ∨
      review check_c35184502caf_5 e = .prohibited ↔ occurred check_c35184502caf_5 e :=
  event_iff check_c35184502caf_5 e
example : tests check_c35184502caf_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第三十九条（节选）　代表在本级人民代表大会闭会期间，参加统一组织和安排的代表履职活动，代表所在单位必须给予时间保障。
正向行为及其限定核对
-/
def check_84ad85b43a94_39 : Rule :=
  ⟨"代表在本级人民代表大会闭会期间，参加统一组织和安排的代表履职活动，代表所在单位", .duty, none, "给予", "时间保障"⟩
theorem rule_84ad85b43a94_39 (e : Evidence) :
    review check_84ad85b43a94_39 e = .fulfilled ∨ review check_84ad85b43a94_39 e = .exercised ∨
      review check_84ad85b43a94_39 e = .prohibited ↔ occurred check_84ad85b43a94_39 e :=
  event_iff check_84ad85b43a94_39 e
example : tests check_84ad85b43a94_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第四十三条（节选）　各类园区、开发区、城市新区的设立，应当符合城市、镇总体规划确定的规划建设用地范围和规划布局，
正向行为及其限定核对
-/
def check_2f5df1a2147b_43 : Rule :=
  ⟨"各类园区、开发区、城市新区的设立，", .duty, none, "符合", "城市、镇总体规划确定的规划建设用地范围和规划布局"⟩
theorem rule_2f5df1a2147b_43 (e : Evidence) :
    review check_2f5df1a2147b_43 e = .fulfilled ∨ review check_2f5df1a2147b_43 e = .exercised ∨
      review check_2f5df1a2147b_43 e = .prohibited ↔ occurred check_2f5df1a2147b_43 e :=
  event_iff check_2f5df1a2147b_43 e
example : tests check_2f5df1a2147b_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第四十一条（节选）　文化、教育、体育等公益性设施应当实行计量收费。
正向行为及其限定核对
-/
def check_4e963ceef32e_41 : Rule :=
  ⟨"文化、教育、体育等公益性设施", .duty, none, "实行", "计量收费"⟩
theorem rule_4e963ceef32e_41 (e : Evidence) :
    review check_4e963ceef32e_41 e = .fulfilled ∨ review check_4e963ceef32e_41 e = .exercised ∨
      review check_4e963ceef32e_41 e = .prohibited ↔ occurred check_4e963ceef32e_41 e :=
  event_iff check_4e963ceef32e_41 e
example : tests check_4e963ceef32e_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第四条（节选）　房地产开发应当符合国家的产业政策，
正向行为及其限定核对
-/
def check_cd1a5c8936f2_4 : Rule :=
  ⟨"房地产开发", .duty, none, "符合", "国家的产业政策"⟩
theorem rule_cd1a5c8936f2_4 (e : Evidence) :
    review check_cd1a5c8936f2_4 e = .fulfilled ∨ review check_cd1a5c8936f2_4 e = .exercised ∨
      review check_cd1a5c8936f2_4 e = .prohibited ↔ occurred check_cd1a5c8936f2_4 e :=
  event_iff check_cd1a5c8936f2_4 e
example : tests check_cd1a5c8936f2_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第八条（节选）　城市清除冰雪可以采取市场化方式。
可选行为及其限定核对
-/
def check_b7c3712e1ee0_8 : Rule :=
  ⟨"城市清除冰雪", .option, none, "采取", "市场化方式"⟩
theorem rule_b7c3712e1ee0_8 (e : Evidence) :
    review check_b7c3712e1ee0_8 e = .fulfilled ∨ review check_b7c3712e1ee0_8 e = .exercised ∨
      review check_b7c3712e1ee0_8 e = .prohibited ↔ occurred check_b7c3712e1ee0_8 e :=
  event_iff check_b7c3712e1ee0_8 e
example : tests check_b7c3712e1ee0_8 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第二十五条（节选）　燃煤电厂、燃煤供热锅炉以及其他燃煤单位，应当采用清洁生产工艺，
正向行为及其限定核对
-/
def check_97badc8bd6e7_25 : Rule :=
  ⟨"燃煤电厂、燃煤供热锅炉以及其他燃煤单位，", .duty, none, "采用", "清洁生产工艺"⟩
theorem rule_97badc8bd6e7_25 (e : Evidence) :
    review check_97badc8bd6e7_25 e = .fulfilled ∨ review check_97badc8bd6e7_25 e = .exercised ∨
      review check_97badc8bd6e7_25 e = .prohibited ↔ occurred check_97badc8bd6e7_25 e :=
  event_iff check_97badc8bd6e7_25 e
example : tests check_97badc8bd6e7_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第七十一条（节选）　对生态环境主管部门和其他负有大气环境保护监督管理职责部门的行政行为不服的，行政行为的相对人以及其他与行政行为有利害关系的公民、法人和其他组织，可以依法申请行政复议或者提起行政诉讼。
可选行为及其限定核对
-/
def check_97badc8bd6e7_71 : Rule :=
  ⟨"对生态环境主管部门和其他负有大气环境保护监督管理职责部门的行政行为不服的，行政行为的相对人以及其他与行政行为有利害关系的公民、法人和其他组织，", .option, (some "依法"), "申请", "行政复议或者提起行政诉讼"⟩
theorem rule_97badc8bd6e7_71 (e : Evidence) :
    review check_97badc8bd6e7_71 e = .fulfilled ∨ review check_97badc8bd6e7_71 e = .exercised ∨
      review check_97badc8bd6e7_71 e = .prohibited ↔ occurred check_97badc8bd6e7_71 e :=
  event_iff check_97badc8bd6e7_71 e
example : tests check_97badc8bd6e7_71 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第二十四条（节选）　对归侨、侨眷在资金、技术、人才、设备引进和商品出口、劳务输出中做出贡献者，有关部门和单位应当给予适当奖励。
正向行为及其限定核对
-/
def check_4a7fc570db0b_24 : Rule :=
  ⟨"对归侨、侨眷在资金、技术、人才、设备引进和商品出口、劳务输出中做出贡献者，有关部门和单位", .duty, none, "给予", "适当奖励"⟩
theorem rule_4a7fc570db0b_24 (e : Evidence) :
    review check_4a7fc570db0b_24 e = .fulfilled ∨ review check_4a7fc570db0b_24 e = .exercised ∨
      review check_4a7fc570db0b_24 e = .prohibited ↔ occurred check_4a7fc570db0b_24 e :=
  event_iff check_4a7fc570db0b_24 e
example : tests check_4a7fc570db0b_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第十九条（节选）　工业园区、经济技术开发区、高新技术产业开发区、生态园区等园区规划，农业灌溉、电力、石油石化、钢铁、煤炭、造纸、化工等高耗水行业的专项规划，应当进行水资源论证。
正向行为及其限定核对
-/
def check_abb45b412ec9_19 : Rule :=
  ⟨"工业园区、经济技术开发区、高新技术产业开发区、生态园区等园区规划，农业灌溉、电力、石油石化、钢铁、煤炭、造纸、化工等高耗水行业的专项规划，", .duty, none, "进行", "水资源论证"⟩
theorem rule_abb45b412ec9_19 (e : Evidence) :
    review check_abb45b412ec9_19 e = .fulfilled ∨ review check_abb45b412ec9_19 e = .exercised ∨
      review check_abb45b412ec9_19 e = .prohibited ↔ occurred check_abb45b412ec9_19 e :=
  event_iff check_abb45b412ec9_19 e
example : tests check_abb45b412ec9_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第十七条（节选）　直接受益于蓄滞洪区的地区和单位，对蓄滞洪区应当承担补偿、救助义务。
正向行为及其限定核对
-/
def check_d2e42380659c_17 : Rule :=
  ⟨"直接受益于蓄滞洪区的地区和单位，对蓄滞洪区", .duty, none, "承担", "补偿、救助义务"⟩
theorem rule_d2e42380659c_17 (e : Evidence) :
    review check_d2e42380659c_17 e = .fulfilled ∨ review check_d2e42380659c_17 e = .exercised ∨
      review check_d2e42380659c_17 e = .prohibited ↔ occurred check_d2e42380659c_17 e :=
  event_iff check_d2e42380659c_17 e
example : tests check_d2e42380659c_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第三十七条（节选）　实行分级负担、分级储备、分级管理、分级使用的原则，下级储备的防汛抢险物资，应当服从上级防汛指挥机构的统筹调用。
正向行为及其限定核对
-/
def check_d2e42380659c_37 : Rule :=
  ⟨"实行分级负担、分级储备、分级管理、分级使用的原则，下级储备的防汛抢险物资，", .duty, none, "服从", "上级防汛指挥机构的统筹调用"⟩
theorem rule_d2e42380659c_37 (e : Evidence) :
    review check_d2e42380659c_37 e = .fulfilled ∨ review check_d2e42380659c_37 e = .exercised ∨
      review check_d2e42380659c_37 e = .prohibited ↔ occurred check_d2e42380659c_37 e :=
  event_iff check_d2e42380659c_37 e
example : tests check_d2e42380659c_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第十四条（节选）　集体合同、专项集体合同草案应当提交职工代表大会或者全体职工讨论通过。
正向行为及其限定核对
-/
def check_d15cef4cd80c_14 : Rule :=
  ⟨"集体合同、专项集体合同草案", .duty, none, "提交", "职工代表大会或者全体职工讨论通过"⟩
theorem rule_d15cef4cd80c_14 (e : Evidence) :
    review check_d15cef4cd80c_14 e = .fulfilled ∨ review check_d15cef4cd80c_14 e = .exercised ∨
      review check_d15cef4cd80c_14 e = .prohibited ↔ occurred check_d15cef4cd80c_14 e :=
  event_iff check_d15cef4cd80c_14 e
example : tests check_d15cef4cd80c_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第七条（节选）　勘察、设计单位，应当取得建设行政主管部门颁发的相应资质证书，
正向行为及其限定核对
-/
def check_c2c080fa5a85_7 : Rule :=
  ⟨"勘察、设计单位，", .duty, none, "取得", "建设行政主管部门颁发的相应资质证书"⟩
theorem rule_c2c080fa5a85_7 (e : Evidence) :
    review check_c2c080fa5a85_7 e = .fulfilled ∨ review check_c2c080fa5a85_7 e = .exercised ∨
      review check_c2c080fa5a85_7 e = .prohibited ↔ occurred check_c2c080fa5a85_7 e :=
  event_iff check_c2c080fa5a85_7 e
example : tests check_c2c080fa5a85_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第二十七条（节选）　建设工程交付使用前，应当取得工程质量监督机构核发的《建设工程竣工验收备案证书》，
正向行为及其限定核对
-/
def check_751d72f078e2_27 : Rule :=
  ⟨"建设工程交付使用前，", .duty, none, "取得", "工程质量监督机构核发的《建设工程竣工验收备案证书》"⟩
theorem rule_751d72f078e2_27 (e : Evidence) :
    review check_751d72f078e2_27 e = .fulfilled ∨ review check_751d72f078e2_27 e = .exercised ∨
      review check_751d72f078e2_27 e = .prohibited ↔ occurred check_751d72f078e2_27 e :=
  event_iff check_751d72f078e2_27 e
example : tests check_751d72f078e2_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第十三条（节选）　执收单位征收政府非税收入，应当采取直接缴库以及集中汇缴的方式。
正向行为及其限定核对
-/
def check_c6a58f4084db_13 : Rule :=
  ⟨"执收单位征收政府非税收入，", .duty, none, "采取", "直接缴库以及集中汇缴的方式"⟩
theorem rule_c6a58f4084db_13 (e : Evidence) :
    review check_c6a58f4084db_13 e = .fulfilled ∨ review check_c6a58f4084db_13 e = .exercised ∨
      review check_c6a58f4084db_13 e = .prohibited ↔ occurred check_c6a58f4084db_13 e :=
  event_iff check_c6a58f4084db_13 e
example : tests check_c6a58f4084db_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第七条（节选）　文明单位建设活动应当列入各级领导干部任期目标责任制。
正向行为及其限定核对
-/
def check_199f3cada03f_7 : Rule :=
  ⟨"文明单位建设活动", .duty, none, "列入", "各级领导干部任期目标责任制"⟩
theorem rule_199f3cada03f_7 (e : Evidence) :
    review check_199f3cada03f_7 e = .fulfilled ∨ review check_199f3cada03f_7 e = .exercised ∨
      review check_199f3cada03f_7 e = .prohibited ↔ occurred check_199f3cada03f_7 e :=
  event_iff check_199f3cada03f_7 e
example : tests check_199f3cada03f_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第十六条（节选）　机关、社会团体、企业、事业单位和其他组织，申报文明单位应当采取自愿原则。
正向行为及其限定核对
-/
def check_199f3cada03f_16 : Rule :=
  ⟨"机关、社会团体、企业、事业单位和其他组织，申报文明单位", .duty, none, "采取", "自愿原则"⟩
theorem rule_199f3cada03f_16 (e : Evidence) :
    review check_199f3cada03f_16 e = .fulfilled ∨ review check_199f3cada03f_16 e = .exercised ∨
      review check_199f3cada03f_16 e = .prohibited ↔ occurred check_199f3cada03f_16 e :=
  event_iff check_199f3cada03f_16 e
example : tests check_199f3cada03f_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第十七条（节选）　学校应当尊重未成年学生接受教育的权利，
正向行为及其限定核对
-/
def check_8e306630cda0_17 : Rule :=
  ⟨"学校", .duty, none, "尊重", "未成年学生接受教育的权利"⟩
theorem rule_8e306630cda0_17 (e : Evidence) :
    review check_8e306630cda0_17 e = .fulfilled ∨ review check_8e306630cda0_17 e = .exercised ∨
      review check_8e306630cda0_17 e = .prohibited ↔ occurred check_8e306630cda0_17 e :=
  event_iff check_8e306630cda0_17 e
example : tests check_8e306630cda0_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第二十四条（节选）　学校处分未成年学生，应当充分听取未成年学生的申辩及其父母或者其他监护人的意见。
正向行为及其限定核对
-/
def check_8e306630cda0_24 : Rule :=
  ⟨"学校处分未成年学生，", .duty, (some "充分"), "听取", "未成年学生的申辩及其父母或者其他监护人的意见"⟩
theorem rule_8e306630cda0_24 (e : Evidence) :
    review check_8e306630cda0_24 e = .fulfilled ∨ review check_8e306630cda0_24 e = .exercised ∨
      review check_8e306630cda0_24 e = .prohibited ↔ occurred check_8e306630cda0_24 e :=
  event_iff check_8e306630cda0_24 e
example : tests check_8e306630cda0_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第五十二条（节选）　学校、社区居民委员会、村民委员会以及未成年人的亲属、邻居等可以帮助未成年人申请法律援助或者司法救助。
可选行为及其限定核对
-/
def check_8e306630cda0_52 : Rule :=
  ⟨"学校、社区居民委员会、村民委员会以及未成年人的亲属、邻居等", .option, none, "帮助", "未成年人申请法律援助或者司法救助"⟩
theorem rule_8e306630cda0_52 (e : Evidence) :
    review check_8e306630cda0_52 e = .fulfilled ∨ review check_8e306630cda0_52 e = .exercised ∨
      review check_8e306630cda0_52 e = .prohibited ↔ occurred check_8e306630cda0_52 e :=
  event_iff check_8e306630cda0_52 e
example : tests check_8e306630cda0_52 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第十四条（节选）　对直接接触实体档案的工作人员，应当采取必要的劳动保护措施。
正向行为及其限定核对
-/
def check_ed81c7c294a7_14 : Rule :=
  ⟨"对直接接触实体档案的工作人员，", .duty, none, "采取", "必要的劳动保护措施"⟩
theorem rule_ed81c7c294a7_14 (e : Evidence) :
    review check_ed81c7c294a7_14 e = .fulfilled ∨ review check_ed81c7c294a7_14 e = .exercised ∨
      review check_ed81c7c294a7_14 e = .prohibited ↔ occurred check_ed81c7c294a7_14 e :=
  event_iff check_ed81c7c294a7_14 e
example : tests check_ed81c7c294a7_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省森林植物园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce
原文节选
第五条（节选）　植物园的保护和建设应当纳入省人民政府国民经济和社会发展规划。
正向行为及其限定核对
-/
def check_8ee4c4ac4371_5 : Rule :=
  ⟨"植物园的保护和建设", .duty, none, "纳入", "省人民政府国民经济和社会发展规划"⟩
theorem rule_8ee4c4ac4371_5 (e : Evidence) :
    review check_8ee4c4ac4371_5 e = .fulfilled ∨ review check_8ee4c4ac4371_5 e = .exercised ∨
      review check_8ee4c4ac4371_5 e = .prohibited ↔ occurred check_8ee4c4ac4371_5 e :=
  event_iff check_8ee4c4ac4371_5 e
example : tests check_8ee4c4ac4371_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第十二条（节选）　各级广播、电视台站和人民政府指定的报纸，应当安排专门的时间或者版面，
正向行为及其限定核对
-/
def check_c50aadf5543a_12 : Rule :=
  ⟨"各级广播、电视台站和人民政府指定的报纸，", .duty, none, "安排", "专门的时间或者版面"⟩
theorem rule_c50aadf5543a_12 (e : Evidence) :
    review check_c50aadf5543a_12 e = .fulfilled ∨ review check_c50aadf5543a_12 e = .exercised ∨
      review check_c50aadf5543a_12 e = .prohibited ↔ occurred check_c50aadf5543a_12 e :=
  event_iff check_c50aadf5543a_12 e
example : tests check_c50aadf5543a_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第二十三条（节选）　无法避让的，应当提高防治标准，
正向行为及其限定核对
-/
def check_6a7349b3b443_23 : Rule :=
  ⟨"无法避让的，", .duty, none, "提高", "防治标准"⟩
theorem rule_6a7349b3b443_23 (e : Evidence) :
    review check_6a7349b3b443_23 e = .fulfilled ∨ review check_6a7349b3b443_23 e = .exercised ∨
      review check_6a7349b3b443_23 e = .prohibited ↔ occurred check_6a7349b3b443_23 e :=
  event_iff check_6a7349b3b443_23 e
example : tests check_6a7349b3b443_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第三十六条（节选）　畜禽散养密集区内的畜禽养殖户应当建设畜禽粪污临时贮存设施，
正向行为及其限定核对
-/
def check_2c25f6946a96_36 : Rule :=
  ⟨"畜禽散养密集区内的畜禽养殖户", .duty, none, "建设", "畜禽粪污临时贮存设施"⟩
theorem rule_2c25f6946a96_36 (e : Evidence) :
    review check_2c25f6946a96_36 e = .fulfilled ∨ review check_2c25f6946a96_36 e = .exercised ∨
      review check_2c25f6946a96_36 e = .prohibited ↔ occurred check_2c25f6946a96_36 e :=
  event_iff check_2c25f6946a96_36 e
example : tests check_2c25f6946a96_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第七条（节选）　从事测绘地理信息活动应当使用国家规定的测绘基准和测绘系统，
正向行为及其限定核对
-/
def check_e6885318f8d5_7 : Rule :=
  ⟨"从事测绘地理信息活动", .duty, none, "使用", "国家规定的测绘基准和测绘系统"⟩
theorem rule_e6885318f8d5_7 (e : Evidence) :
    review check_e6885318f8d5_7 e = .fulfilled ∨ review check_e6885318f8d5_7 e = .exercised ∨
      review check_e6885318f8d5_7 e = .prohibited ↔ occurred check_e6885318f8d5_7 e :=
  event_iff check_e6885318f8d5_7 e
example : tests check_e6885318f8d5_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第十四条（节选）　有关单位或者部门规划、建设城镇道路、桥梁、隧道、轨道交通等，应当事先通知电信管理机构和电信设施建设单位，
正向行为及其限定核对
-/
def check_dd381af9db56_14 : Rule :=
  ⟨"有关单位或者部门规划、建设城镇道路、桥梁、隧道、轨道交通等，", .duty, (some "事先"), "通知", "电信管理机构和电信设施建设单位"⟩
theorem rule_dd381af9db56_14 (e : Evidence) :
    review check_dd381af9db56_14 e = .fulfilled ∨ review check_dd381af9db56_14 e = .exercised ∨
      review check_dd381af9db56_14 e = .prohibited ↔ occurred check_dd381af9db56_14 e :=
  event_iff check_dd381af9db56_14 e
example : tests check_dd381af9db56_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第二十四条（节选）　电力设施所有人或者其委托的管理人应当协助电力行政主管部门，
正向行为及其限定核对
-/
def check_6609f2a8cf6b_24 : Rule :=
  ⟨"电力设施所有人或者其委托的管理人", .duty, none, "协助", "电力行政主管部门"⟩
theorem rule_6609f2a8cf6b_24 (e : Evidence) :
    review check_6609f2a8cf6b_24 e = .fulfilled ∨ review check_6609f2a8cf6b_24 e = .exercised ∨
      review check_6609f2a8cf6b_24 e = .prohibited ↔ occurred check_6609f2a8cf6b_24 e :=
  event_iff check_6609f2a8cf6b_24 e
example : tests check_6609f2a8cf6b_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第三十五条（节选）　电子商务平台经营者以及其他网络服务提供者，应当依法履行知识产权保护义务，
正向行为及其限定核对
-/
def check_7035628d2f11_35 : Rule :=
  ⟨"电子商务平台经营者以及其他网络服务提供者，", .duty, (some "依法"), "履行", "知识产权保护义务"⟩
theorem rule_7035628d2f11_35 (e : Evidence) :
    review check_7035628d2f11_35 e = .fulfilled ∨ review check_7035628d2f11_35 e = .exercised ∨
      review check_7035628d2f11_35 e = .prohibited ↔ occurred check_7035628d2f11_35 e :=
  event_iff check_7035628d2f11_35 e
example : tests check_7035628d2f11_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第五十五条（节选）　人民调解委员会工作补助经费、人民调解员补贴经费、劳动人事争议仲裁委员会经费、农村土地承包经营纠纷仲裁工作经费应当纳入各级人民政府财政预算。
正向行为及其限定核对
-/
def check_982cf178c284_55 : Rule :=
  ⟨"人民调解委员会工作补助经费、人民调解员补贴经费、劳动人事争议仲裁委员会经费、农村土地承包经营纠纷仲裁工作经费", .duty, none, "纳入", "各级人民政府财政预算"⟩
theorem rule_982cf178c284_55 (e : Evidence) :
    review check_982cf178c284_55 e = .fulfilled ∨ review check_982cf178c284_55 e = .exercised ∨
      review check_982cf178c284_55 e = .prohibited ↔ occurred check_982cf178c284_55 e :=
  event_iff check_982cf178c284_55 e
example : tests check_982cf178c284_55 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第二条（节选）　国家机关、社会团体、企业、事业单位以及其他组织和公民，应当依法履行禁毒职责或者义务。
正向行为及其限定核对
-/
def check_f2c9fc2b78f2_2 : Rule :=
  ⟨"国家机关、社会团体、企业、事业单位以及其他组织和公民，", .duty, (some "依法"), "履行", "禁毒职责或者义务"⟩
theorem rule_f2c9fc2b78f2_2 (e : Evidence) :
    review check_f2c9fc2b78f2_2 e = .fulfilled ∨ review check_f2c9fc2b78f2_2 e = .exercised ∨
      review check_f2c9fc2b78f2_2 e = .prohibited ↔ occurred check_f2c9fc2b78f2_2 e :=
  event_iff check_f2c9fc2b78f2_2 e
example : tests check_f2c9fc2b78f2_2 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第十八条（节选）　乡（镇）、村文化站（室）、广播站应当宣传科学、文明的生产和生活方式。
正向行为及其限定核对
-/
def check_5fb3084b58f7_18 : Rule :=
  ⟨"乡（镇）、村文化站（室）、广播站", .duty, none, "宣传", "科学、文明的生产和生活方式"⟩
theorem rule_5fb3084b58f7_18 (e : Evidence) :
    review check_5fb3084b58f7_18 e = .fulfilled ∨ review check_5fb3084b58f7_18 e = .exercised ∨
      review check_5fb3084b58f7_18 e = .prohibited ↔ occurred check_5fb3084b58f7_18 e :=
  event_iff check_5fb3084b58f7_18 e
example : tests check_5fb3084b58f7_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第三十五条（节选）　大型洽谈会、博览会、重大体育赛事等大型活动的承办单位，应当利用场馆和设施设置相关的科普宣传内容。
正向行为及其限定核对
-/
def check_5fb3084b58f7_35 : Rule :=
  ⟨"大型洽谈会、博览会、重大体育赛事等大型活动的承办单位，", .duty, none, "利用", "场馆和设施设置相关的科普宣传内容"⟩
theorem rule_5fb3084b58f7_35 (e : Evidence) :
    review check_5fb3084b58f7_35 e = .fulfilled ∨ review check_5fb3084b58f7_35 e = .exercised ∨
      review check_5fb3084b58f7_35 e = .prohibited ↔ occurred check_5fb3084b58f7_35 e :=
  event_iff check_5fb3084b58f7_35 e
example : tests check_5fb3084b58f7_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第二十三条（节选）　税务机关及税务人员为纳税人、扣缴义务人提供纳税服务不得收取费用，
禁止行为与对象同案核对
-/
def check_edb296c1ed6e_23 : Rule :=
  ⟨"税务机关及税务人员为纳税人、扣缴义务人提供纳税服务", .ban, none, "收取", "费用"⟩
theorem rule_edb296c1ed6e_23 (e : Evidence) :
    review check_edb296c1ed6e_23 e = .fulfilled ∨ review check_edb296c1ed6e_23 e = .exercised ∨
      review check_edb296c1ed6e_23 e = .prohibited ↔ occurred check_edb296c1ed6e_23 e :=
  event_iff check_edb296c1ed6e_23 e
example : tests check_edb296c1ed6e_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第十九条（节选）　耕地基础设施建设项目应当符合耕地质量保护的相关要求，
正向行为及其限定核对
-/
def check_cb770fcd9e39_19 : Rule :=
  ⟨"耕地基础设施建设项目", .duty, none, "符合", "耕地质量保护的相关要求"⟩
theorem rule_cb770fcd9e39_19 (e : Evidence) :
    review check_cb770fcd9e39_19 e = .fulfilled ∨ review check_cb770fcd9e39_19 e = .exercised ∨
      review check_cb770fcd9e39_19 e = .prohibited ↔ occurred check_cb770fcd9e39_19 e :=
  event_iff check_cb770fcd9e39_19 e
example : tests check_cb770fcd9e39_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第二十六条（节选）　经营洗浴、洗车、游泳场馆、水上娱乐场所、滑雪场等高耗水服务业，应当采用国家规定的节水工艺，
正向行为及其限定核对
-/
def check_98188cfec13d_26 : Rule :=
  ⟨"经营洗浴、洗车、游泳场馆、水上娱乐场所、滑雪场等高耗水服务业，", .duty, none, "采用", "国家规定的节水工艺"⟩
theorem rule_98188cfec13d_26 (e : Evidence) :
    review check_98188cfec13d_26 e = .fulfilled ∨ review check_98188cfec13d_26 e = .exercised ∨
      review check_98188cfec13d_26 e = .prohibited ↔ occurred check_98188cfec13d_26 e :=
  event_iff check_98188cfec13d_26 e
example : tests check_98188cfec13d_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第五十九条（节选）　公共场所和商业广告照明，应当安装节能控制装置。
正向行为及其限定核对
-/
def check_bfb2189f743e_59 : Rule :=
  ⟨"公共场所和商业广告照明，", .duty, none, "安装", "节能控制装置"⟩
theorem rule_bfb2189f743e_59 (e : Evidence) :
    review check_bfb2189f743e_59 e = .fulfilled ∨ review check_bfb2189f743e_59 e = .exercised ∨
      review check_bfb2189f743e_59 e = .prohibited ↔ occurred check_bfb2189f743e_59 e :=
  event_iff check_bfb2189f743e_59 e
example : tests check_bfb2189f743e_59 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第三十三条（节选）　事业单位、行业协会实施行政许可，应当严格遵守《中华人民共和国行政许可法》和本条例的有关规定。
正向行为及其限定核对
-/
def check_5c0b07f7e66c_33 : Rule :=
  ⟨"事业单位、行业协会实施行政许可，", .duty, (some "严格"), "遵守", "《中华人民共和国行政许可法》和本条例的有关规定"⟩
theorem rule_5c0b07f7e66c_33 (e : Evidence) :
    review check_5c0b07f7e66c_33 e = .fulfilled ∨ review check_5c0b07f7e66c_33 e = .exercised ∨
      review check_5c0b07f7e66c_33 e = .prohibited ↔ occurred check_5c0b07f7e66c_33 e :=
  event_iff check_5c0b07f7e66c_33 e
example : tests check_5c0b07f7e66c_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第八十四条（节选）　禁止驾驶擅自改变已登记的结构、构造或者特征的机动车上道路行驶。
禁止行为与对象同案核对
-/
def check_d3f68cd1e21b_84 : Rule :=
  ⟨"", .ban, none, "驾驶", "擅自改变已登记的结构、构造或者特征的机动车上道路行驶"⟩
theorem rule_d3f68cd1e21b_84 (e : Evidence) :
    review check_d3f68cd1e21b_84 e = .fulfilled ∨ review check_d3f68cd1e21b_84 e = .exercised ∨
      review check_d3f68cd1e21b_84 e = .prohibited ↔ occurred check_d3f68cd1e21b_84 e :=
  event_iff check_d3f68cd1e21b_84 e
example : tests check_d3f68cd1e21b_84 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第九十一条（节选）　遇有宽度不足四米的窄路、窄桥会车困难等情形，校车相对方向行驶的车辆应当选择适当地点停车让行。
正向行为及其限定核对
-/
def check_d3f68cd1e21b_91 : Rule :=
  ⟨"遇有宽度不足四米的窄路、窄桥会车困难等情形，校车相对方向行驶的车辆", .duty, none, "选择", "适当地点停车让行"⟩
theorem rule_d3f68cd1e21b_91 (e : Evidence) :
    review check_d3f68cd1e21b_91 e = .fulfilled ∨ review check_d3f68cd1e21b_91 e = .exercised ∨
      review check_d3f68cd1e21b_91 e = .prohibited ↔ occurred check_d3f68cd1e21b_91 e :=
  event_iff check_d3f68cd1e21b_91 e
example : tests check_d3f68cd1e21b_91 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第四十一条（节选）　道路旅客运输站（场）经营者、票务代理机构应当使用全省统一式样的客票，
正向行为及其限定核对
-/
def check_12453068b92d_41 : Rule :=
  ⟨"道路旅客运输站（场）经营者、票务代理机构", .duty, none, "使用", "全省统一式样的客票"⟩
theorem rule_12453068b92d_41 (e : Evidence) :
    review check_12453068b92d_41 e = .fulfilled ∨ review check_12453068b92d_41 e = .exercised ∨
      review check_12453068b92d_41 e = .prohibited ↔ occurred check_12453068b92d_41 e :=
  event_iff check_12453068b92d_41 e
example : tests check_12453068b92d_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第十条（节选）　在参加平等协商活动期间和集体合同履行期间，用人单位调整职工协商代表工作岗位应当征得其本人同意，
正向行为及其限定核对
-/
def check_13379cd1c1cf_10 : Rule :=
  ⟨"在参加平等协商活动期间和集体合同履行期间，用人单位调整职工协商代表工作岗位", .duty, none, "征得", "其本人同意"⟩
theorem rule_13379cd1c1cf_10 (e : Evidence) :
    review check_13379cd1c1cf_10 e = .fulfilled ∨ review check_13379cd1c1cf_10 e = .exercised ∨
      review check_13379cd1c1cf_10 e = .prohibited ↔ occurred check_13379cd1c1cf_10 e :=
  event_iff check_13379cd1c1cf_10 e
example : tests check_13379cd1c1cf_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第二十一条（节选）　高速公路广告设置不得影响安全视距，
禁止行为与对象同案核对
-/
def check_41a05fc83c29_21 : Rule :=
  ⟨"高速公路广告设置", .ban, none, "影响", "安全视距"⟩
theorem rule_41a05fc83c29_21 (e : Evidence) :
    review check_41a05fc83c29_21 e = .fulfilled ∨ review check_41a05fc83c29_21 e = .exercised ∨
      review check_41a05fc83c29_21 e = .prohibited ↔ occurred check_41a05fc83c29_21 e :=
  event_iff check_41a05fc83c29_21 e
example : tests check_41a05fc83c29_21 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第二十条（节选）　黑土地保护规划、质量标准和其他保护标准的编制、制定和调整，应当进行可行性论证，
正向行为及其限定核对
-/
def check_66727f392d76_20 : Rule :=
  ⟨"黑土地保护规划、质量标准和其他保护标准的编制、制定和调整，", .duty, none, "进行", "可行性论证"⟩
theorem rule_66727f392d76_20 (e : Evidence) :
    review check_66727f392d76_20 e = .fulfilled ∨ review check_66727f392d76_20 e = .exercised ∨
      review check_66727f392d76_20 e = .prohibited ↔ occurred check_66727f392d76_20 e :=
  event_iff check_66727f392d76_20 e
example : tests check_66727f392d76_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
