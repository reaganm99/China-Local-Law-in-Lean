import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第三十七条（节选）　科学技术、公安、出入境管理等有关部门应当为在自贸试验区内就业的外籍人员办理工作许可证和居留证件提供便利化服务，并为跨境务工申报提供便利，提高跨境务工证件办理效率。
明确要求的主语或事项与履行记录
-/
def check_113d7b3ae463_37 : Rule :=
  ⟨"科学技术、公安、出入境管理等有关部门", .subject, "应当为在自贸试验区内就业的外籍人员办理工作许可证和居留证件提供便利化服务，并为跨境务工申报提供便利，提高跨境务工证件办理效率"⟩
theorem rule_113d7b3ae463_37 (e : Evidence) :
    review check_113d7b3ae463_37 e = .supports ↔ e.scope check_113d7b3ae463_37.lead = .yes ∧
      e.subject check_113d7b3ae463_37.lead = .yes ∧ frameMatches check_113d7b3ae463_37 e = .yes ∧ e.excepted = .no ∧
      found check_113d7b3ae463_37 e true = true ∧ found check_113d7b3ae463_37 e false = false :=
  support_iff check_113d7b3ae463_37 e
example : tests check_113d7b3ae463_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第四十一条（节选）　自贸试验区应当在科技、教育、医疗、体育、文化、旅游等方面加强与毗邻国家交流合作，探索在专业服务领域建立投资合作机制。
明确要求的主语或事项与履行记录
-/
def check_113d7b3ae463_41 : Rule :=
  ⟨"自贸试验区", .subject, "应当在科技、教育、医疗、体育、文化、旅游等方面加强与毗邻国家交流合作，探索在专业服务领域建立投资合作机制"⟩
theorem rule_113d7b3ae463_41 (e : Evidence) :
    review check_113d7b3ae463_41 e = .supports ↔ e.scope check_113d7b3ae463_41.lead = .yes ∧
      e.subject check_113d7b3ae463_41.lead = .yes ∧ frameMatches check_113d7b3ae463_41 e = .yes ∧ e.excepted = .no ∧
      found check_113d7b3ae463_41 e true = true ∧ found check_113d7b3ae463_41 e false = false :=
  support_iff check_113d7b3ae463_41 e
example : tests check_113d7b3ae463_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第二十八条（节选）　特别优秀辅警报考公安机关人民警察职位，同等条件下应当优先录用。
明确要求的主语或事项与履行记录
-/
def check_1c05df9149d2_28 : Rule :=
  ⟨"特别优秀辅警报考公安机关人民警察职位，同等条件下", .subject, "应当优先录用"⟩
theorem rule_1c05df9149d2_28 (e : Evidence) :
    review check_1c05df9149d2_28 e = .supports ↔ e.scope check_1c05df9149d2_28.lead = .yes ∧
      e.subject check_1c05df9149d2_28.lead = .yes ∧ frameMatches check_1c05df9149d2_28 e = .yes ∧ e.excepted = .no ∧
      found check_1c05df9149d2_28 e true = true ∧ found check_1c05df9149d2_28 e false = false :=
  support_iff check_1c05df9149d2_28 e
example : tests check_1c05df9149d2_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第三十一条（节选）　造成损失的，应当依法予以赔偿。
明确要求的前件与履行记录
-/
def check_65200513a5f1_31 : Rule :=
  ⟨"造成损失的，", .condition, "应当依法予以赔偿"⟩
theorem rule_65200513a5f1_31 (e : Evidence) :
    review check_65200513a5f1_31 e = .supports ↔ e.scope check_65200513a5f1_31.lead = .yes ∧
      e.subject check_65200513a5f1_31.lead = .yes ∧ frameMatches check_65200513a5f1_31 e = .yes ∧ e.excepted = .no ∧
      found check_65200513a5f1_31 e true = true ∧ found check_65200513a5f1_31 e false = false :=
  support_iff check_65200513a5f1_31 e
example : tests check_65200513a5f1_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第二十九条（节选）　属于永久性建设用地的，建设单位应当在不晚于应急处置工作结束六个月内申请补办建设用地审批手续。
明确要求的前件与履行记录
-/
def check_c35184502caf_29 : Rule :=
  ⟨"属于永久性建设用地的，建设单位", .condition, "应当在不晚于应急处置工作结束六个月内申请补办建设用地审批手续"⟩
theorem rule_c35184502caf_29 (e : Evidence) :
    review check_c35184502caf_29 e = .supports ↔ e.scope check_c35184502caf_29.lead = .yes ∧
      e.subject check_c35184502caf_29.lead = .yes ∧ frameMatches check_c35184502caf_29 e = .yes ∧ e.excepted = .no ∧
      found check_c35184502caf_29 e true = true ∧ found check_c35184502caf_29 e false = false :=
  support_iff check_c35184502caf_29 e
example : tests check_c35184502caf_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第十五条（节选）　各级卫生行政部门和残疾人联合会应当组织医疗机构和残疾人康复服务机构开展残疾儿童筛查、诊断、评估、监测和转介工作，建立健全残疾儿童康复档案和数据库。
明确要求的主语或事项与履行记录
-/
def check_0c10d98d54c1_15 : Rule :=
  ⟨"各级卫生行政部门和残疾人联合会", .subject, "应当组织医疗机构和残疾人康复服务机构开展残疾儿童筛查、诊断、评估、监测和转介工作，建立健全残疾儿童康复档案和数据库"⟩
theorem rule_0c10d98d54c1_15 (e : Evidence) :
    review check_0c10d98d54c1_15 e = .supports ↔ e.scope check_0c10d98d54c1_15.lead = .yes ∧
      e.subject check_0c10d98d54c1_15.lead = .yes ∧ frameMatches check_0c10d98d54c1_15 e = .yes ∧ e.excepted = .no ∧
      found check_0c10d98d54c1_15 e true = true ∧ found check_0c10d98d54c1_15 e false = false :=
  support_iff check_0c10d98d54c1_15 e
example : tests check_0c10d98d54c1_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第十五条（节选）　广播、电视、报纸、电信、信息网络等媒体，收到气象主管机构所属的气象台（站）要求播发的灾害性天气预报、警报后，应当及时无偿地向公众传播；
明确要求的办理场合与履行记录
-/
def check_4d08e0b01843_15 : Rule :=
  ⟨"广播、电视、报纸、电信、信息网络等媒体，收到气象主管机构所属的气象台（站）要求播发的灾害性天气预报、警报后，", .event, "应当及时无偿地向公众传播"⟩
theorem rule_4d08e0b01843_15 (e : Evidence) :
    review check_4d08e0b01843_15 e = .supports ↔ e.scope check_4d08e0b01843_15.lead = .yes ∧
      e.subject check_4d08e0b01843_15.lead = .yes ∧ frameMatches check_4d08e0b01843_15 e = .yes ∧ e.excepted = .no ∧
      found check_4d08e0b01843_15 e true = true ∧ found check_4d08e0b01843_15 e false = false :=
  support_iff check_4d08e0b01843_15 e
example : tests check_4d08e0b01843_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第四十二条（节选）　给献血者健康造成损害的，应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予行政处分;
明确要求的前件与履行记录
-/
def check_0bad8bc0616e_42 : Rule :=
  ⟨"给献血者健康造成损害的，", .condition, "应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予行政处分"⟩
theorem rule_0bad8bc0616e_42 (e : Evidence) :
    review check_0bad8bc0616e_42 e = .supports ↔ e.scope check_0bad8bc0616e_42.lead = .yes ∧
      e.subject check_0bad8bc0616e_42.lead = .yes ∧ frameMatches check_0bad8bc0616e_42 e = .yes ∧ e.excepted = .no ∧
      found check_0bad8bc0616e_42 e true = true ∧ found check_0bad8bc0616e_42 e false = false :=
  support_iff check_0bad8bc0616e_42 e
example : tests check_0bad8bc0616e_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第三十条（节选）　从事畜禽产品销售、肉食品生产加工的单位和个人以及餐饮服务经营者、集体供餐、配送单位，销售、使用的畜禽产品应当是畜禽定点屠宰厂（场）屠宰的畜禽产品或者小型生猪屠宰场点屠宰的生猪产品。
明确要求的主语或事项与履行记录
-/
def check_3ad135230c5a_30 : Rule :=
  ⟨"从事畜禽产品销售、肉食品生产加工的单位和个人以及餐饮服务经营者、集体供餐、配送单位，销售、使用的畜禽产品", .subject, "应当是畜禽定点屠宰厂（场）屠宰的畜禽产品或者小型生猪屠宰场点屠宰的生猪产品"⟩
theorem rule_3ad135230c5a_30 (e : Evidence) :
    review check_3ad135230c5a_30 e = .supports ↔ e.scope check_3ad135230c5a_30.lead = .yes ∧
      e.subject check_3ad135230c5a_30.lead = .yes ∧ frameMatches check_3ad135230c5a_30 e = .yes ∧ e.excepted = .no ∧
      found check_3ad135230c5a_30 e true = true ∧ found check_3ad135230c5a_30 e false = false :=
  support_iff check_3ad135230c5a_30 e
example : tests check_3ad135230c5a_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第四十二条（节选）　依法成立的参与禁毒、社区矫正、社会帮教等社会治安综合治理工作的社会组织应当建立健全专业社会工作者的聘用、管理、考核、激励机制。
明确要求的主语或事项与履行记录
-/
def check_ee201675896d_42 : Rule :=
  ⟨"依法成立的参与禁毒、社区矫正、社会帮教等社会治安综合治理工作的社会组织", .subject, "应当建立健全专业社会工作者的聘用、管理、考核、激励机制"⟩
theorem rule_ee201675896d_42 (e : Evidence) :
    review check_ee201675896d_42 e = .supports ↔ e.scope check_ee201675896d_42.lead = .yes ∧
      e.subject check_ee201675896d_42.lead = .yes ∧ frameMatches check_ee201675896d_42 e = .yes ∧ e.excepted = .no ∧
      found check_ee201675896d_42 e true = true ∧ found check_ee201675896d_42 e false = false :=
  support_iff check_ee201675896d_42 e
example : tests check_ee201675896d_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第五十二条（节选）　调解组织和调解人员对当事人的个人隐私和商业秘密应当予以保密。
明确要求的主语或事项与履行记录
-/
def check_982cf178c284_52 : Rule :=
  ⟨"调解组织和调解人员对当事人的个人隐私和商业秘密", .subject, "应当予以保密"⟩
theorem rule_982cf178c284_52 (e : Evidence) :
    review check_982cf178c284_52 e = .supports ↔ e.scope check_982cf178c284_52.lead = .yes ∧
      e.subject check_982cf178c284_52.lead = .yes ∧ frameMatches check_982cf178c284_52 e = .yes ∧ e.excepted = .no ∧
      found check_982cf178c284_52 e true = true ∧ found check_982cf178c284_52 e false = false :=
  support_iff check_982cf178c284_52 e
example : tests check_982cf178c284_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第四十一条（节选）　公安民警、戒毒机构工作人员、社区工作人员、志愿者以及其他由于工作原因获知戒毒人员信息的人员，对戒毒人员戒毒的个人信息应当依法予以保密。
明确要求的主语或事项与履行记录
-/
def check_f2c9fc2b78f2_41 : Rule :=
  ⟨"公安民警、戒毒机构工作人员、社区工作人员、志愿者以及其他由于工作原因获知戒毒人员信息的人员，对戒毒人员戒毒的个人信息", .subject, "应当依法予以保密"⟩
theorem rule_f2c9fc2b78f2_41 (e : Evidence) :
    review check_f2c9fc2b78f2_41 e = .supports ↔ e.scope check_f2c9fc2b78f2_41.lead = .yes ∧
      e.subject check_f2c9fc2b78f2_41.lead = .yes ∧ frameMatches check_f2c9fc2b78f2_41 e = .yes ∧ e.excepted = .no ∧
      found check_f2c9fc2b78f2_41 e true = true ∧ found check_f2c9fc2b78f2_41 e false = false :=
  support_iff check_f2c9fc2b78f2_41 e
example : tests check_f2c9fc2b78f2_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第四十五条（节选）　新建、改建、扩建道路建设项目时，交通安全设施应当与道路同时设计、同时施工、同时投入使用。
明确要求的办理场合与履行记录
-/
def check_d3f68cd1e21b_45 : Rule :=
  ⟨"新建、改建、扩建道路建设项目时，交通安全设施", .event, "应当与道路同时设计、同时施工、同时投入使用"⟩
theorem rule_d3f68cd1e21b_45 (e : Evidence) :
    review check_d3f68cd1e21b_45 e = .supports ↔ e.scope check_d3f68cd1e21b_45.lead = .yes ∧
      e.subject check_d3f68cd1e21b_45.lead = .yes ∧ frameMatches check_d3f68cd1e21b_45 e = .yes ∧ e.excepted = .no ∧
      found check_d3f68cd1e21b_45 e true = true ∧ found check_d3f68cd1e21b_45 e false = false :=
  support_iff check_d3f68cd1e21b_45 e
example : tests check_d3f68cd1e21b_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第十三条（节选）　捐献人在捐献登记表中注明需要保密的事项以及个人隐私，登记机构和接受机构应当予以保密。
明确要求的主语或事项与履行记录
-/
def check_2890d68474e8_13 : Rule :=
  ⟨"捐献人在捐献登记表中注明需要保密的事项以及个人隐私，登记机构和接受机构", .subject, "应当予以保密"⟩
theorem rule_2890d68474e8_13 (e : Evidence) :
    review check_2890d68474e8_13 e = .supports ↔ e.scope check_2890d68474e8_13.lead = .yes ∧
      e.subject check_2890d68474e8_13.lead = .yes ∧ frameMatches check_2890d68474e8_13 e = .yes ∧ e.excepted = .no ∧
      found check_2890d68474e8_13 e true = true ∧ found check_2890d68474e8_13 e false = false :=
  support_iff check_2890d68474e8_13 e
example : tests check_2890d68474e8_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
