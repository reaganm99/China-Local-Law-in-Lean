import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第三条（节选）　在本市行政区域内从事体育活动经营、消费、管理的单位和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_70f79fc066e5_3 : Rule :=
  ⟨"在本市行政区域内从事体育活动经营、消费、管理的单位和个人，均", .subject, "应遵守本条例"⟩
theorem rule_70f79fc066e5_3 (e : Evidence) :
    review check_70f79fc066e5_3 e = .supports ↔ e.scope check_70f79fc066e5_3.lead = .yes ∧
      e.subject check_70f79fc066e5_3.lead = .yes ∧ frameMatches check_70f79fc066e5_3 e = .yes ∧ e.excepted = .no ∧
      found check_70f79fc066e5_3 e true = true ∧ found check_70f79fc066e5_3 e false = false :=
  support_iff check_70f79fc066e5_3 e
example : tests check_70f79fc066e5_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第十二条（节选）　经营者提供商品或服务给消费者造成人身伤害，在事故未处结前，经营者应先行垫付消费者治疗所需医疗费用。
单字义务词与办理场合与履行记录
-/
def check_7193f0a2cdcc_12 : Rule :=
  ⟨"经营者提供商品或服务给消费者造成人身伤害，在事故未处结前，经营者", .event, "应先行垫付消费者治疗所需医疗费用"⟩
theorem rule_7193f0a2cdcc_12 (e : Evidence) :
    review check_7193f0a2cdcc_12 e = .supports ↔ e.scope check_7193f0a2cdcc_12.lead = .yes ∧
      e.subject check_7193f0a2cdcc_12.lead = .yes ∧ frameMatches check_7193f0a2cdcc_12 e = .yes ∧ e.excepted = .no ∧
      found check_7193f0a2cdcc_12 e true = true ∧ found check_7193f0a2cdcc_12 e false = false :=
  support_iff check_7193f0a2cdcc_12 e
example : tests check_7193f0a2cdcc_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第二条（节选）　本市行政区域内的外商投资企业、私人投资企业（以下统称企业）和企业工会组织，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_8c883f548e4a_2 : Rule :=
  ⟨"本市行政区域内的外商投资企业、私人投资企业（以下统称企业）和企业工会组织，均", .subject, "应遵守本条例"⟩
theorem rule_8c883f548e4a_2 (e : Evidence) :
    review check_8c883f548e4a_2 e = .supports ↔ e.scope check_8c883f548e4a_2.lead = .yes ∧
      e.subject check_8c883f548e4a_2.lead = .yes ∧ frameMatches check_8c883f548e4a_2 e = .yes ∧ e.excepted = .no ∧
      found check_8c883f548e4a_2 e true = true ∧ found check_8c883f548e4a_2 e false = false :=
  support_iff check_8c883f548e4a_2 e
example : tests check_8c883f548e4a_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第八条（节选）　企业工会组织的建立，须报上一级工会批准。
单字义务词与主语或事项与履行记录
-/
def check_8c883f548e4a_8 : Rule :=
  ⟨"企业工会组织的建立，", .subject, "须报上一级工会批准"⟩
theorem rule_8c883f548e4a_8 (e : Evidence) :
    review check_8c883f548e4a_8 e = .supports ↔ e.scope check_8c883f548e4a_8.lead = .yes ∧
      e.subject check_8c883f548e4a_8.lead = .yes ∧ frameMatches check_8c883f548e4a_8 e = .yes ∧ e.excepted = .no ∧
      found check_8c883f548e4a_8 e true = true ∧ found check_8c883f548e4a_8 e false = false :=
  support_iff check_8c883f548e4a_8 e
example : tests check_8c883f548e4a_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第四十三条（节选）　排入城市排水设施的污水，应符合国家排放标准。
单字义务词与主语或事项与履行记录
-/
def check_138cc67b1861_43 : Rule :=
  ⟨"排入城市排水设施的污水，", .subject, "应符合国家排放标准"⟩
theorem rule_138cc67b1861_43 (e : Evidence) :
    review check_138cc67b1861_43 e = .supports ↔ e.scope check_138cc67b1861_43.lead = .yes ∧
      e.subject check_138cc67b1861_43.lead = .yes ∧ frameMatches check_138cc67b1861_43 e = .yes ∧ e.excepted = .no ∧
      found check_138cc67b1861_43 e true = true ∧ found check_138cc67b1861_43 e false = false :=
  support_iff check_138cc67b1861_43 e
example : tests check_138cc67b1861_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第三条（节选）　本市的国家机关、社会团体、企业事业单位和其他组织（以下统称各单位）以及个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_99e3e5a0c876_3 : Rule :=
  ⟨"本市的国家机关、社会团体、企业事业单位和其他组织（以下统称各单位）以及个人，均", .subject, "应遵守本条例"⟩
theorem rule_99e3e5a0c876_3 (e : Evidence) :
    review check_99e3e5a0c876_3 e = .supports ↔ e.scope check_99e3e5a0c876_3.lead = .yes ∧
      e.subject check_99e3e5a0c876_3.lead = .yes ∧ frameMatches check_99e3e5a0c876_3 e = .yes ∧ e.excepted = .no ∧
      found check_99e3e5a0c876_3 e true = true ∧ found check_99e3e5a0c876_3 e false = false :=
  support_iff check_99e3e5a0c876_3 e
example : tests check_99e3e5a0c876_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第七条（节选）　司法机关、行政执法机关、海关和仲裁机构在办理案件过程中，凡涉及到需要对案件标的物进行价格鉴证的，都应委托案件管辖地同级价格认证中心进行价格鉴证，必要时也可委托上一级价格认证中心进行价格鉴证。
单字义务词与前件与履行记录
-/
def check_c82fa09f88f7_7 : Rule :=
  ⟨"司法机关、行政执法机关、海关和仲裁机构在办理案件过程中，凡涉及到需要对案件标的物进行价格鉴证的，都", .condition, "应委托案件管辖地同级价格认证中心进行价格鉴证，必要时也可委托上一级价格认证中心进行价格鉴证"⟩
theorem rule_c82fa09f88f7_7 (e : Evidence) :
    review check_c82fa09f88f7_7 e = .supports ↔ e.scope check_c82fa09f88f7_7.lead = .yes ∧
      e.subject check_c82fa09f88f7_7.lead = .yes ∧ frameMatches check_c82fa09f88f7_7 e = .yes ∧ e.excepted = .no ∧
      found check_c82fa09f88f7_7 e true = true ∧ found check_c82fa09f88f7_7 e false = false :=
  support_iff check_c82fa09f88f7_7 e
example : tests check_c82fa09f88f7_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第十四条（节选）　价格认证中心对涉案物品的价格鉴证，应以基准日当地同类物品的价格为基准价，并根据涉案物品的质量状况和新旧程度认定。
单字义务词与主语或事项与履行记录
-/
def check_c82fa09f88f7_14 : Rule :=
  ⟨"价格认证中心对涉案物品的价格鉴证，", .subject, "应以基准日当地同类物品的价格为基准价，并根据涉案物品的质量状况和新旧程度认定"⟩
theorem rule_c82fa09f88f7_14 (e : Evidence) :
    review check_c82fa09f88f7_14 e = .supports ↔ e.scope check_c82fa09f88f7_14.lead = .yes ∧
      e.subject check_c82fa09f88f7_14.lead = .yes ∧ frameMatches check_c82fa09f88f7_14 e = .yes ∧ e.excepted = .no ∧
      found check_c82fa09f88f7_14 e true = true ∧ found check_c82fa09f88f7_14 e false = false :=
  support_iff check_c82fa09f88f7_14 e
example : tests check_c82fa09f88f7_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第十八条（节选）　价格认证中心应建立健全各项管理制度，对涉案物品价格鉴证有关资料负责保密。
单字义务词与主语或事项与履行记录
-/
def check_c82fa09f88f7_18 : Rule :=
  ⟨"价格认证中心", .subject, "应建立健全各项管理制度，对涉案物品价格鉴证有关资料负责保密"⟩
theorem rule_c82fa09f88f7_18 (e : Evidence) :
    review check_c82fa09f88f7_18 e = .supports ↔ e.scope check_c82fa09f88f7_18.lead = .yes ∧
      e.subject check_c82fa09f88f7_18.lead = .yes ∧ frameMatches check_c82fa09f88f7_18 e = .yes ∧ e.excepted = .no ∧
      found check_c82fa09f88f7_18 e true = true ∧ found check_c82fa09f88f7_18 e false = false :=
  support_iff check_c82fa09f88f7_18 e
example : tests check_c82fa09f88f7_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第三条（节选）　凡在本市行政区域内从事经纪活动的经纪人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_4aaf1f404228_3 : Rule :=
  ⟨"凡在本市行政区域内从事经纪活动的经纪人，均", .subject, "应遵守本条例"⟩
theorem rule_4aaf1f404228_3 (e : Evidence) :
    review check_4aaf1f404228_3 e = .supports ↔ e.scope check_4aaf1f404228_3.lead = .yes ∧
      e.subject check_4aaf1f404228_3.lead = .yes ∧ frameMatches check_4aaf1f404228_3 e = .yes ∧ e.excepted = .no ∧
      found check_4aaf1f404228_3 e true = true ∧ found check_4aaf1f404228_3 e false = false :=
  support_iff check_4aaf1f404228_3 e
example : tests check_4aaf1f404228_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第九条（节选）　设立经纪人服务企业，应依法向工商行政管理部门申请登记注册，领取营业执照。
单字义务词与主语或事项与履行记录
-/
def check_4aaf1f404228_9 : Rule :=
  ⟨"设立经纪人服务企业，", .subject, "应依法向工商行政管理部门申请登记注册，领取营业执照"⟩
theorem rule_4aaf1f404228_9 (e : Evidence) :
    review check_4aaf1f404228_9 e = .supports ↔ e.scope check_4aaf1f404228_9.lead = .yes ∧
      e.subject check_4aaf1f404228_9.lead = .yes ∧ frameMatches check_4aaf1f404228_9 e = .yes ∧ e.excepted = .no ∧
      found check_4aaf1f404228_9 e true = true ∧ found check_4aaf1f404228_9 e false = false :=
  support_iff check_4aaf1f404228_9 e
example : tests check_4aaf1f404228_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第十条（节选）　经纪人服务企业应定期向工商行政管理部门报送个体经纪人的活动情况和为其服务的情况。
单字义务词与主语或事项与履行记录
-/
def check_4aaf1f404228_10 : Rule :=
  ⟨"经纪人服务企业", .subject, "应定期向工商行政管理部门报送个体经纪人的活动情况和为其服务的情况"⟩
theorem rule_4aaf1f404228_10 (e : Evidence) :
    review check_4aaf1f404228_10 e = .supports ↔ e.scope check_4aaf1f404228_10.lead = .yes ∧
      e.subject check_4aaf1f404228_10.lead = .yes ∧ frameMatches check_4aaf1f404228_10 e = .yes ∧ e.excepted = .no ∧
      found check_4aaf1f404228_10 e true = true ∧ found check_4aaf1f404228_10 e false = false :=
  support_iff check_4aaf1f404228_10 e
example : tests check_4aaf1f404228_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第十一条（节选）　经纪人需变更登记注册事项或停业的，应到原登记注册部门办理相关手续。
单字义务词与前件与履行记录
-/
def check_4aaf1f404228_11 : Rule :=
  ⟨"经纪人需变更登记注册事项或停业的，", .condition, "应到原登记注册部门办理相关手续"⟩
theorem rule_4aaf1f404228_11 (e : Evidence) :
    review check_4aaf1f404228_11 e = .supports ↔ e.scope check_4aaf1f404228_11.lead = .yes ∧
      e.subject check_4aaf1f404228_11.lead = .yes ∧ frameMatches check_4aaf1f404228_11 e = .yes ∧ e.excepted = .no ∧
      found check_4aaf1f404228_11 e true = true ∧ found check_4aaf1f404228_11 e false = false :=
  support_iff check_4aaf1f404228_11 e
example : tests check_4aaf1f404228_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第四条（节选）　本市各级人民政府及其所属部门和企业事业组织的领导人，应加强对统计工作的领导，支持统计机构和统计人员依法开展工作。
单字义务词与主语或事项与履行记录
-/
def check_96b0e35bfeda_4 : Rule :=
  ⟨"本市各级人民政府及其所属部门和企业事业组织的领导人，", .subject, "应加强对统计工作的领导，支持统计机构和统计人员依法开展工作"⟩
theorem rule_96b0e35bfeda_4 (e : Evidence) :
    review check_96b0e35bfeda_4 e = .supports ↔ e.scope check_96b0e35bfeda_4.lead = .yes ∧
      e.subject check_96b0e35bfeda_4.lead = .yes ∧ frameMatches check_96b0e35bfeda_4 e = .yes ∧ e.excepted = .no ∧
      found check_96b0e35bfeda_4 e true = true ∧ found check_96b0e35bfeda_4 e false = false :=
  support_iff check_96b0e35bfeda_4 e
example : tests check_96b0e35bfeda_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第十七条（节选）　统计调查表确需变更的，应经原批准机关同意，并按制发新表的规定办理审批手续。
单字义务词与前件与履行记录
-/
def check_96b0e35bfeda_17 : Rule :=
  ⟨"统计调查表确需变更的，", .condition, "应经原批准机关同意，并按制发新表的规定办理审批手续"⟩
theorem rule_96b0e35bfeda_17 (e : Evidence) :
    review check_96b0e35bfeda_17 e = .supports ↔ e.scope check_96b0e35bfeda_17.lead = .yes ∧
      e.subject check_96b0e35bfeda_17.lead = .yes ∧ frameMatches check_96b0e35bfeda_17 e = .yes ∧ e.excepted = .no ∧
      found check_96b0e35bfeda_17 e true = true ∧ found check_96b0e35bfeda_17 e false = false :=
  support_iff check_96b0e35bfeda_17 e
example : tests check_96b0e35bfeda_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第二十五条（节选）　市、区、县人民政府所属部门公开发布本系统的统计信息，应与本部门报送同级人民政府统计机构的有关统计资料相一致。
单字义务词与主语或事项与履行记录
-/
def check_96b0e35bfeda_25 : Rule :=
  ⟨"市、区、县人民政府所属部门公开发布本系统的统计信息，", .subject, "应与本部门报送同级人民政府统计机构的有关统计资料相一致"⟩
theorem rule_96b0e35bfeda_25 (e : Evidence) :
    review check_96b0e35bfeda_25 e = .supports ↔ e.scope check_96b0e35bfeda_25.lead = .yes ∧
      e.subject check_96b0e35bfeda_25.lead = .yes ∧ frameMatches check_96b0e35bfeda_25 e = .yes ∧ e.excepted = .no ∧
      found check_96b0e35bfeda_25 e true = true ∧ found check_96b0e35bfeda_25 e false = false :=
  support_iff check_96b0e35bfeda_25 e
example : tests check_96b0e35bfeda_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第二十六条（节选）　市、区、县人民政府及其各部门，进行评比、表彰、奖励所使用的统计资料，应以市、区、县人民政府统计机构提供或核定的统计资料为准。
单字义务词与主语或事项与履行记录
-/
def check_96b0e35bfeda_26 : Rule :=
  ⟨"市、区、县人民政府及其各部门，进行评比、表彰、奖励所使用的统计资料，", .subject, "应以市、区、县人民政府统计机构提供或核定的统计资料为准"⟩
theorem rule_96b0e35bfeda_26 (e : Evidence) :
    review check_96b0e35bfeda_26 e = .supports ↔ e.scope check_96b0e35bfeda_26.lead = .yes ∧
      e.subject check_96b0e35bfeda_26.lead = .yes ∧ frameMatches check_96b0e35bfeda_26 e = .yes ∧ e.excepted = .no ∧
      found check_96b0e35bfeda_26 e true = true ∧ found check_96b0e35bfeda_26 e false = false :=
  support_iff check_96b0e35bfeda_26 e
example : tests check_96b0e35bfeda_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第三十条（节选）　统计检查员执行统计检查任务时应出示《统计检查员证》，并有两个以上人员参加。
单字义务词与办理场合与履行记录
-/
def check_96b0e35bfeda_30 : Rule :=
  ⟨"统计检查员执行统计检查任务时", .event, "应出示《统计检查员证》，并有两个以上人员参加"⟩
theorem rule_96b0e35bfeda_30 (e : Evidence) :
    review check_96b0e35bfeda_30 e = .supports ↔ e.scope check_96b0e35bfeda_30.lead = .yes ∧
      e.subject check_96b0e35bfeda_30.lead = .yes ∧ frameMatches check_96b0e35bfeda_30 e = .yes ∧ e.excepted = .no ∧
      found check_96b0e35bfeda_30 e true = true ∧ found check_96b0e35bfeda_30 e false = false :=
  support_iff check_96b0e35bfeda_30 e
example : tests check_96b0e35bfeda_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第三十三条（节选）　市、区、县人民政府统计机构对有关统计违法行为的揭发、检举，应及时受理，依法查处。
单字义务词与主语或事项与履行记录
-/
def check_96b0e35bfeda_33 : Rule :=
  ⟨"市、区、县人民政府统计机构对有关统计违法行为的揭发、检举，", .subject, "应及时受理，依法查处"⟩
theorem rule_96b0e35bfeda_33 (e : Evidence) :
    review check_96b0e35bfeda_33 e = .supports ↔ e.scope check_96b0e35bfeda_33.lead = .yes ∧
      e.subject check_96b0e35bfeda_33.lead = .yes ∧ frameMatches check_96b0e35bfeda_33 e = .yes ∧ e.excepted = .no ∧
      found check_96b0e35bfeda_33 e true = true ∧ found check_96b0e35bfeda_33 e false = false :=
  support_iff check_96b0e35bfeda_33 e
example : tests check_96b0e35bfeda_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第四十五条（节选）　驾驶人档案应载明安全教育、驾驶证审验及交通违法和交通事故信息；
单字义务词与主语或事项与履行记录
-/
def check_7a974c3dd5b4_45 : Rule :=
  ⟨"驾驶人档案", .subject, "应载明安全教育、驾驶证审验及交通违法和交通事故信息"⟩
theorem rule_7a974c3dd5b4_45 (e : Evidence) :
    review check_7a974c3dd5b4_45 e = .supports ↔ e.scope check_7a974c3dd5b4_45.lead = .yes ∧
      e.subject check_7a974c3dd5b4_45.lead = .yes ∧ frameMatches check_7a974c3dd5b4_45 e = .yes ∧ e.excepted = .no ∧
      found check_7a974c3dd5b4_45 e true = true ∧ found check_7a974c3dd5b4_45 e false = false :=
  support_iff check_7a974c3dd5b4_45 e
example : tests check_7a974c3dd5b4_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
