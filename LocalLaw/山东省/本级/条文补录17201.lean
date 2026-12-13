import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第四条（节选）　自贸试验区应当对标国际国内先进经验，推动经济发展质量变革、效率变革、动力变革，建立与国际投资贸易规则相衔接的制度框架和监管机制，逐步建成贸易投资便利、金融服务完善、监管安全高效、辐射带动作用突出的高标准高质量自由贸易园区。
明确要求的主语或事项与履行记录
-/
def check_4568229a5cfb_4 : Rule :=
  ⟨"自贸试验区", .subject, "应当对标国际国内先进经验，推动经济发展质量变革、效率变革、动力变革，建立与国际投资贸易规则相衔接的制度框架和监管机制，逐步建成贸易投资便利、金融服务完善、监管安全高效、辐射带动作用突出的高标准高质量自由贸易园区"⟩
theorem rule_4568229a5cfb_4 (e : Evidence) :
    review check_4568229a5cfb_4 e = .supports ↔ e.scope check_4568229a5cfb_4.lead = .yes ∧
      e.subject check_4568229a5cfb_4.lead = .yes ∧ frameMatches check_4568229a5cfb_4 e = .yes ∧ e.excepted = .no ∧
      found check_4568229a5cfb_4 e true = true ∧ found check_4568229a5cfb_4 e false = false :=
  support_iff check_4568229a5cfb_4 e
example : tests check_4568229a5cfb_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第三十八条（节选）　对接受自贸试验区企业邀请开展商务贸易的外籍人员，公安机关出入境管理部门应当给予落地签证或者临时入境的便利。
明确要求的主语或事项与履行记录
-/
def check_4568229a5cfb_38 : Rule :=
  ⟨"对接受自贸试验区企业邀请开展商务贸易的外籍人员，公安机关出入境管理部门", .subject, "应当给予落地签证或者临时入境的便利"⟩
theorem rule_4568229a5cfb_38 (e : Evidence) :
    review check_4568229a5cfb_38 e = .supports ↔ e.scope check_4568229a5cfb_38.lead = .yes ∧
      e.subject check_4568229a5cfb_38.lead = .yes ∧ frameMatches check_4568229a5cfb_38 e = .yes ∧ e.excepted = .no ∧
      found check_4568229a5cfb_38 e true = true ∧ found check_4568229a5cfb_38 e false = false :=
  support_iff check_4568229a5cfb_38 e
example : tests check_4568229a5cfb_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第三条（节选）　全社会应当大力发展体育事业，增强全民体育意识，振奋民族精神，为经济建设、国防建设和社会发展服务。
明确要求的主语或事项与履行记录
-/
def check_3c17d88d1e05_3 : Rule :=
  ⟨"全社会", .subject, "应当大力发展体育事业，增强全民体育意识，振奋民族精神，为经济建设、国防建设和社会发展服务"⟩
theorem rule_3c17d88d1e05_3 (e : Evidence) :
    review check_3c17d88d1e05_3 e = .supports ↔ e.scope check_3c17d88d1e05_3.lead = .yes ∧
      e.subject check_3c17d88d1e05_3.lead = .yes ∧ frameMatches check_3c17d88d1e05_3 e = .yes ∧ e.excepted = .no ∧
      found check_3c17d88d1e05_3 e true = true ∧ found check_3c17d88d1e05_3 e false = false :=
  support_iff check_3c17d88d1e05_3 e
example : tests check_3c17d88d1e05_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第二十四条（节选）　经营限制类农药的，经营者应当为农药使用者提供用药指导，并逐步提供统一用药服务。
明确要求的前件与履行记录
-/
def check_f1aa2e44d4e4_24 : Rule :=
  ⟨"经营限制类农药的，经营者", .condition, "应当为农药使用者提供用药指导，并逐步提供统一用药服务"⟩
theorem rule_f1aa2e44d4e4_24 (e : Evidence) :
    review check_f1aa2e44d4e4_24 e = .supports ↔ e.scope check_f1aa2e44d4e4_24.lead = .yes ∧
      e.subject check_f1aa2e44d4e4_24.lead = .yes ∧ frameMatches check_f1aa2e44d4e4_24 e = .yes ∧ e.excepted = .no ∧
      found check_f1aa2e44d4e4_24 e true = true ∧ found check_f1aa2e44d4e4_24 e false = false :=
  support_iff check_f1aa2e44d4e4_24 e
example : tests check_f1aa2e44d4e4_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第四十一条（节选）　农产品生产企业和农民专业合作社在其农产品收获、屠宰或者采摘上市前，应当根据质量安全控制要求自行或者委托检测机构对农产品质量安全进行检测，并留存快速检测凭据或者定量检测报告。
明确要求的办理场合与履行记录
-/
def check_f1aa2e44d4e4_41 : Rule :=
  ⟨"农产品生产企业和农民专业合作社在其农产品收获、屠宰或者采摘上市前，", .event, "应当根据质量安全控制要求自行或者委托检测机构对农产品质量安全进行检测，并留存快速检测凭据或者定量检测报告"⟩
theorem rule_f1aa2e44d4e4_41 (e : Evidence) :
    review check_f1aa2e44d4e4_41 e = .supports ↔ e.scope check_f1aa2e44d4e4_41.lead = .yes ∧
      e.subject check_f1aa2e44d4e4_41.lead = .yes ∧ frameMatches check_f1aa2e44d4e4_41 e = .yes ∧ e.excepted = .no ∧
      found check_f1aa2e44d4e4_41 e true = true ∧ found check_f1aa2e44d4e4_41 e false = false :=
  support_iff check_f1aa2e44d4e4_41 e
example : tests check_f1aa2e44d4e4_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第四十条（节选）　从事畜禽养殖、屠宰生产经营活动的单位和个人，应当对畜禽养殖、屠宰产生的污水、废弃物进行及时收集、贮存、处理、处置和综合利用，加强氨、恶臭等废气收集和处理，防止对周边环境造成恶臭影响。
明确要求的主语或事项与履行记录
-/
def check_3a96df763123_40 : Rule :=
  ⟨"从事畜禽养殖、屠宰生产经营活动的单位和个人，", .subject, "应当对畜禽养殖、屠宰产生的污水、废弃物进行及时收集、贮存、处理、处置和综合利用，加强氨、恶臭等废气收集和处理，防止对周边环境造成恶臭影响"⟩
theorem rule_3a96df763123_40 (e : Evidence) :
    review check_3a96df763123_40 e = .supports ↔ e.scope check_3a96df763123_40.lead = .yes ∧
      e.subject check_3a96df763123_40.lead = .yes ∧ frameMatches check_3a96df763123_40 e = .yes ∧ e.excepted = .no ∧
      found check_3a96df763123_40 e true = true ∧ found check_3a96df763123_40 e false = false :=
  support_iff check_3a96df763123_40 e
example : tests check_3a96df763123_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第五十三条（节选）　港口、码头、装卸站（点）应当制定污染防治方案和水污染事故应急预案，建设污染物、废弃物接收、转运及处理处置装置，配备相应的应急设备、器材，定期组织应急演练；
明确要求的主语或事项与履行记录
-/
def check_8979e7549857_53 : Rule :=
  ⟨"港口、码头、装卸站（点）", .subject, "应当制定污染防治方案和水污染事故应急预案，建设污染物、废弃物接收、转运及处理处置装置，配备相应的应急设备、器材，定期组织应急演练"⟩
theorem rule_8979e7549857_53 (e : Evidence) :
    review check_8979e7549857_53 e = .supports ↔ e.scope check_8979e7549857_53.lead = .yes ∧
      e.subject check_8979e7549857_53.lead = .yes ∧ frameMatches check_8979e7549857_53 e = .yes ∧ e.excepted = .no ∧
      found check_8979e7549857_53 e true = true ∧ found check_8979e7549857_53 e false = false :=
  support_iff check_8979e7549857_53 e
example : tests check_8979e7549857_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第三十四条（节选）　在作业完成后应当及时清理现场，消除火灾隐患。
明确要求的主语或事项与履行记录
-/
def check_ca9dd422bfcd_34 : Rule :=
  ⟨"在作业完成后", .subject, "应当及时清理现场，消除火灾隐患"⟩
theorem rule_ca9dd422bfcd_34 (e : Evidence) :
    review check_ca9dd422bfcd_34 e = .supports ↔ e.scope check_ca9dd422bfcd_34.lead = .yes ∧
      e.subject check_ca9dd422bfcd_34.lead = .yes ∧ frameMatches check_ca9dd422bfcd_34 e = .yes ∧ e.excepted = .no ∧
      found check_ca9dd422bfcd_34 e true = true ∧ found check_ca9dd422bfcd_34 e false = false :=
  support_iff check_ca9dd422bfcd_34 e
example : tests check_ca9dd422bfcd_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第三十二条（节选）　港口经营人从事港口作业时，应当优先安排抢险、救灾和国防建设等急需物资的作业。
明确要求的办理场合与履行记录
-/
def check_4d5da570eeed_32 : Rule :=
  ⟨"港口经营人从事港口作业时，", .event, "应当优先安排抢险、救灾和国防建设等急需物资的作业"⟩
theorem rule_4d5da570eeed_32 (e : Evidence) :
    review check_4d5da570eeed_32 e = .supports ↔ e.scope check_4d5da570eeed_32.lead = .yes ∧
      e.subject check_4d5da570eeed_32.lead = .yes ∧ frameMatches check_4d5da570eeed_32 e = .yes ∧ e.excepted = .no ∧
      found check_4d5da570eeed_32 e true = true ∧ found check_4d5da570eeed_32 e false = false :=
  support_iff check_4d5da570eeed_32 e
example : tests check_4d5da570eeed_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文节选
第八条（节选）　各级人民政府人口和计划生育行政部门或者工作机构，应当严格区分非医学需要的选择性别和非选择性别的人工终止妊娠，有针对性地加强管理。
明确要求的主语或事项与履行记录
-/
def check_5dbd15b1fc65_8 : Rule :=
  ⟨"各级人民政府人口和计划生育行政部门或者工作机构，", .subject, "应当严格区分非医学需要的选择性别和非选择性别的人工终止妊娠，有针对性地加强管理"⟩
theorem rule_5dbd15b1fc65_8 (e : Evidence) :
    review check_5dbd15b1fc65_8 e = .supports ↔ e.scope check_5dbd15b1fc65_8.lead = .yes ∧
      e.subject check_5dbd15b1fc65_8.lead = .yes ∧ frameMatches check_5dbd15b1fc65_8 e = .yes ∧ e.excepted = .no ∧
      found check_5dbd15b1fc65_8 e true = true ∧ found check_5dbd15b1fc65_8 e false = false :=
  support_iff check_5dbd15b1fc65_8 e
example : tests check_5dbd15b1fc65_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第三十五条（节选）　各级人民政府组织开展戒毒工作，应当采取社区戒毒、强制隔离戒毒、社区康复等措施，建立戒毒治疗、心理矫治、康复指导、救助服务兼备的工作体系，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员。
明确要求的主语或事项与履行记录
-/
def check_6858842852fa_35 : Rule :=
  ⟨"各级人民政府组织开展戒毒工作，", .subject, "应当采取社区戒毒、强制隔离戒毒、社区康复等措施，建立戒毒治疗、心理矫治、康复指导、救助服务兼备的工作体系，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员"⟩
theorem rule_6858842852fa_35 (e : Evidence) :
    review check_6858842852fa_35 e = .supports ↔ e.scope check_6858842852fa_35.lead = .yes ∧
      e.subject check_6858842852fa_35.lead = .yes ∧ frameMatches check_6858842852fa_35 e = .yes ∧ e.excepted = .no ∧
      found check_6858842852fa_35 e true = true ∧ found check_6858842852fa_35 e false = false :=
  support_iff check_6858842852fa_35 e
example : tests check_6858842852fa_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第四十条（节选）　社区戒毒人员、社区康复人员应当按照规定到社区戒毒、社区康复执行地乡镇人民政府、街道办事处报到。
明确要求的主语或事项与履行记录
-/
def check_6858842852fa_40 : Rule :=
  ⟨"社区戒毒人员、社区康复人员", .subject, "应当按照规定到社区戒毒、社区康复执行地乡镇人民政府、街道办事处报到"⟩
theorem rule_6858842852fa_40 (e : Evidence) :
    review check_6858842852fa_40 e = .supports ↔ e.scope check_6858842852fa_40.lead = .yes ∧
      e.subject check_6858842852fa_40.lead = .yes ∧ frameMatches check_6858842852fa_40 e = .yes ∧ e.excepted = .no ∧
      found check_6858842852fa_40 e true = true ∧ found check_6858842852fa_40 e false = false :=
  support_iff check_6858842852fa_40 e
example : tests check_6858842852fa_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第四十三条（节选）　强制隔离戒毒场所收治戒毒人员，应当对其身体进行检查；
明确要求的主语或事项与履行记录
-/
def check_6858842852fa_43 : Rule :=
  ⟨"强制隔离戒毒场所收治戒毒人员，", .subject, "应当对其身体进行检查"⟩
theorem rule_6858842852fa_43 (e : Evidence) :
    review check_6858842852fa_43 e = .supports ↔ e.scope check_6858842852fa_43.lead = .yes ∧
      e.subject check_6858842852fa_43.lead = .yes ∧ frameMatches check_6858842852fa_43 e = .yes ∧ e.excepted = .no ∧
      found check_6858842852fa_43 e true = true ∧ found check_6858842852fa_43 e false = false :=
  support_iff check_6858842852fa_43 e
example : tests check_6858842852fa_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第二十条（节选）　申请品种省级审定的，应当向品种审定委员会提供申请表、品种选育报告、品种比较试验报告等材料，并对材料的真实性负责。
明确要求的前件与履行记录
-/
def check_d9e5e12fe0d8_20 : Rule :=
  ⟨"申请品种省级审定的，", .condition, "应当向品种审定委员会提供申请表、品种选育报告、品种比较试验报告等材料，并对材料的真实性负责"⟩
theorem rule_d9e5e12fe0d8_20 (e : Evidence) :
    review check_d9e5e12fe0d8_20 e = .supports ↔ e.scope check_d9e5e12fe0d8_20.lead = .yes ∧
      e.subject check_d9e5e12fe0d8_20.lead = .yes ∧ frameMatches check_d9e5e12fe0d8_20 e = .yes ∧ e.excepted = .no ∧
      found check_d9e5e12fe0d8_20 e true = true ∧ found check_d9e5e12fe0d8_20 e false = false :=
  support_iff check_d9e5e12fe0d8_20 e
example : tests check_d9e5e12fe0d8_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第二十二条（节选）　选育生产经营相结合的主要农作物种子企业自行开展自主研发品种试验，在品种审定通过后，应当将品种标准样品提交至农业农村部植物品种标准样品库保存。
明确要求的办理场合与履行记录
-/
def check_d9e5e12fe0d8_22 : Rule :=
  ⟨"选育生产经营相结合的主要农作物种子企业自行开展自主研发品种试验，在品种审定通过后，", .event, "应当将品种标准样品提交至农业农村部植物品种标准样品库保存"⟩
theorem rule_d9e5e12fe0d8_22 (e : Evidence) :
    review check_d9e5e12fe0d8_22 e = .supports ↔ e.scope check_d9e5e12fe0d8_22.lead = .yes ∧
      e.subject check_d9e5e12fe0d8_22.lead = .yes ∧ frameMatches check_d9e5e12fe0d8_22 e = .yes ∧ e.excepted = .no ∧
      found check_d9e5e12fe0d8_22 e true = true ∧ found check_d9e5e12fe0d8_22 e false = false :=
  support_iff check_d9e5e12fe0d8_22 e
example : tests check_d9e5e12fe0d8_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第二十三条（节选）　疑似精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全危险的，精神卫生医疗机构应当将其留院观察，并及时进行诊断。
明确要求的前件与履行记录
-/
def check_2ea357cf28ea_23 : Rule :=
  ⟨"疑似精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全危险的，精神卫生医疗机构", .condition, "应当将其留院观察，并及时进行诊断"⟩
theorem rule_2ea357cf28ea_23 (e : Evidence) :
    review check_2ea357cf28ea_23 e = .supports ↔ e.scope check_2ea357cf28ea_23.lead = .yes ∧
      e.subject check_2ea357cf28ea_23.lead = .yes ∧ frameMatches check_2ea357cf28ea_23 e = .yes ∧ e.excepted = .no ∧
      found check_2ea357cf28ea_23 e true = true ∧ found check_2ea357cf28ea_23 e false = false :=
  support_iff check_2ea357cf28ea_23 e
example : tests check_2ea357cf28ea_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第十二条（节选）　用药人应当根据药品的品种、属性、数量设置相应的专用场所和设施，并配备养护人员。
明确要求的主语或事项与履行记录
-/
def check_e5fa8420741b_12 : Rule :=
  ⟨"用药人", .subject, "应当根据药品的品种、属性、数量设置相应的专用场所和设施，并配备养护人员"⟩
theorem rule_e5fa8420741b_12 (e : Evidence) :
    review check_e5fa8420741b_12 e = .supports ↔ e.scope check_e5fa8420741b_12.lead = .yes ∧
      e.subject check_e5fa8420741b_12.lead = .yes ∧ frameMatches check_e5fa8420741b_12 e = .yes ∧ e.excepted = .no ∧
      found check_e5fa8420741b_12 e true = true ∧ found check_e5fa8420741b_12 e false = false :=
  support_iff check_e5fa8420741b_12 e
example : tests check_e5fa8420741b_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第十三条（节选）　用药人应当按照药品的属性和类别分库、分区、分垛存放药品，并采取控温、防潮、避光、通风、防虫、防鼠、防火、防污染等措施。
明确要求的主语或事项与履行记录
-/
def check_e5fa8420741b_13 : Rule :=
  ⟨"用药人", .subject, "应当按照药品的属性和类别分库、分区、分垛存放药品，并采取控温、防潮、避光、通风、防虫、防鼠、防火、防污染等措施"⟩
theorem rule_e5fa8420741b_13 (e : Evidence) :
    review check_e5fa8420741b_13 e = .supports ↔ e.scope check_e5fa8420741b_13.lead = .yes ∧
      e.subject check_e5fa8420741b_13.lead = .yes ∧ frameMatches check_e5fa8420741b_13 e = .yes ∧ e.excepted = .no ∧
      found check_e5fa8420741b_13 e true = true ∧ found check_e5fa8420741b_13 e false = false :=
  support_iff check_e5fa8420741b_13 e
example : tests check_e5fa8420741b_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第二十四条（节选）　用药人应当尊重受药人或者其利害关系人的权利，并履行相应的告知义务。
明确要求的主语或事项与履行记录
-/
def check_e5fa8420741b_24 : Rule :=
  ⟨"用药人", .subject, "应当尊重受药人或者其利害关系人的权利，并履行相应的告知义务"⟩
theorem rule_e5fa8420741b_24 (e : Evidence) :
    review check_e5fa8420741b_24 e = .supports ↔ e.scope check_e5fa8420741b_24.lead = .yes ∧
      e.subject check_e5fa8420741b_24.lead = .yes ∧ frameMatches check_e5fa8420741b_24 e = .yes ∧ e.excepted = .no ∧
      found check_e5fa8420741b_24 e true = true ∧ found check_e5fa8420741b_24 e false = false :=
  support_iff check_e5fa8420741b_24 e
example : tests check_e5fa8420741b_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第二十八条（节选）　用药人应当配合药品监督管理、卫生健康部门对疑似药品不良反应或者群体不良事件的调查，并提供调查所需的资料。
明确要求的主语或事项与履行记录
-/
def check_e5fa8420741b_28 : Rule :=
  ⟨"用药人", .subject, "应当配合药品监督管理、卫生健康部门对疑似药品不良反应或者群体不良事件的调查，并提供调查所需的资料"⟩
theorem rule_e5fa8420741b_28 (e : Evidence) :
    review check_e5fa8420741b_28 e = .supports ↔ e.scope check_e5fa8420741b_28.lead = .yes ∧
      e.subject check_e5fa8420741b_28.lead = .yes ∧ frameMatches check_e5fa8420741b_28 e = .yes ∧ e.excepted = .no ∧
      found check_e5fa8420741b_28 e true = true ∧ found check_e5fa8420741b_28 e false = false :=
  support_iff check_e5fa8420741b_28 e
example : tests check_e5fa8420741b_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第三十一条（节选）　对涉及当事人隐私或者商业秘密的，应当予以保密。
明确要求的前件与履行记录
-/
def check_e6384622f691_31 : Rule :=
  ⟨"对涉及当事人隐私或者商业秘密的，", .condition, "应当予以保密"⟩
theorem rule_e6384622f691_31 (e : Evidence) :
    review check_e6384622f691_31 e = .supports ↔ e.scope check_e6384622f691_31.lead = .yes ∧
      e.subject check_e6384622f691_31.lead = .yes ∧ frameMatches check_e6384622f691_31 e = .yes ∧ e.excepted = .no ∧
      found check_e6384622f691_31 e true = true ∧ found check_e6384622f691_31 e false = false :=
  support_iff check_e6384622f691_31 e
example : tests check_e6384622f691_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第八条（节选）　急救网络医院、急救站点等应当服从急救（指挥）中心的统一指挥调度，及时完成院前医疗急救相关工作。
明确要求的主语或事项与履行记录
-/
def check_3e6fad004101_8 : Rule :=
  ⟨"急救网络医院、急救站点等", .subject, "应当服从急救（指挥）中心的统一指挥调度，及时完成院前医疗急救相关工作"⟩
theorem rule_3e6fad004101_8 (e : Evidence) :
    review check_3e6fad004101_8 e = .supports ↔ e.scope check_3e6fad004101_8.lead = .yes ∧
      e.subject check_3e6fad004101_8.lead = .yes ∧ frameMatches check_3e6fad004101_8 e = .yes ∧ e.excepted = .no ∧
      found check_3e6fad004101_8 e true = true ∧ found check_3e6fad004101_8 e false = false :=
  support_iff check_3e6fad004101_8 e
example : tests check_3e6fad004101_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第十二条（节选）　患者需要送至医疗机构救治的，院前医疗急救医师应当根据病情，按照就近、就急、满足专业需要的原则，及时将患者送至相应的医疗机构进行救治。
明确要求的前件与履行记录
-/
def check_3e6fad004101_12 : Rule :=
  ⟨"患者需要送至医疗机构救治的，院前医疗急救医师", .condition, "应当根据病情，按照就近、就急、满足专业需要的原则，及时将患者送至相应的医疗机构进行救治"⟩
theorem rule_3e6fad004101_12 (e : Evidence) :
    review check_3e6fad004101_12 e = .supports ↔ e.scope check_3e6fad004101_12.lead = .yes ∧
      e.subject check_3e6fad004101_12.lead = .yes ∧ frameMatches check_3e6fad004101_12 e = .yes ∧ e.excepted = .no ∧
      found check_3e6fad004101_12 e true = true ∧ found check_3e6fad004101_12 e false = false :=
  support_iff check_3e6fad004101_12 e
example : tests check_3e6fad004101_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第五十四条（节选）　人民法院审理未成年人犯罪案件，应当采取适合未成年人身心特点的审判方式，根据未成年被告人性格特点和犯罪行为等实际情况，剖析引发犯罪的主客观原因，有针对性地开展法庭教育，引导未成年被告人正确认识犯罪行为的社会危害，促使其改过自新。
明确要求的主语或事项与履行记录
-/
def check_0384efc776c0_54 : Rule :=
  ⟨"人民法院审理未成年人犯罪案件，", .subject, "应当采取适合未成年人身心特点的审判方式，根据未成年被告人性格特点和犯罪行为等实际情况，剖析引发犯罪的主客观原因，有针对性地开展法庭教育，引导未成年被告人正确认识犯罪行为的社会危害，促使其改过自新"⟩
theorem rule_0384efc776c0_54 (e : Evidence) :
    review check_0384efc776c0_54 e = .supports ↔ e.scope check_0384efc776c0_54.lead = .yes ∧
      e.subject check_0384efc776c0_54.lead = .yes ∧ frameMatches check_0384efc776c0_54 e = .yes ∧ e.excepted = .no ∧
      found check_0384efc776c0_54 e true = true ∧ found check_0384efc776c0_54 e false = false :=
  support_iff check_0384efc776c0_54 e
example : tests check_0384efc776c0_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第三条（节选）　食品小作坊、小餐饮和食品摊点应当依法从事食品生产经营活动，保证食品卫生、无毒、无害，对其生产经营食品的安全负责，接受社会监督，承担社会责任。
明确要求的主语或事项与履行记录
-/
def check_9ca261700e48_3 : Rule :=
  ⟨"食品小作坊、小餐饮和食品摊点", .subject, "应当依法从事食品生产经营活动，保证食品卫生、无毒、无害，对其生产经营食品的安全负责，接受社会监督，承担社会责任"⟩
theorem rule_9ca261700e48_3 (e : Evidence) :
    review check_9ca261700e48_3 e = .supports ↔ e.scope check_9ca261700e48_3.lead = .yes ∧
      e.subject check_9ca261700e48_3.lead = .yes ∧ frameMatches check_9ca261700e48_3 e = .yes ∧ e.excepted = .no ∧
      found check_9ca261700e48_3 e true = true ∧ found check_9ca261700e48_3 e false = false :=
  support_iff check_9ca261700e48_3 e
example : tests check_9ca261700e48_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第九条（节选）　高速公路发展规划应当依据国家路网规划，按照本省国民经济和社会发展规划以及国防建设的需要编制，并与城市总体规划和其他交通运输发展规划相协调。
明确要求的主语或事项与履行记录
-/
def check_f7c97ebb36e0_9 : Rule :=
  ⟨"高速公路发展规划", .subject, "应当依据国家路网规划，按照本省国民经济和社会发展规划以及国防建设的需要编制，并与城市总体规划和其他交通运输发展规划相协调"⟩
theorem rule_f7c97ebb36e0_9 (e : Evidence) :
    review check_f7c97ebb36e0_9 e = .supports ↔ e.scope check_f7c97ebb36e0_9.lead = .yes ∧
      e.subject check_f7c97ebb36e0_9.lead = .yes ∧ frameMatches check_f7c97ebb36e0_9 e = .yes ∧ e.excepted = .no ∧
      found check_f7c97ebb36e0_9 e true = true ∧ found check_f7c97ebb36e0_9 e false = false :=
  support_iff check_f7c97ebb36e0_9 e
example : tests check_f7c97ebb36e0_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
