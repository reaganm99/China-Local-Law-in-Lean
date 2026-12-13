import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第十一条（节选）　在主任会议举行的三天前，办公厅应将会议议题、开会日期和地点通知主任会议组成人员，并将会议文件提前送达主任会议组成人员。
单字义务词与办理场合与履行记录
-/
def check_b6d160302ee2_11 : Rule :=
  ⟨"在主任会议举行的三天前，办公厅", .event, "应将会议议题、开会日期和地点通知主任会议组成人员，并将会议文件提前送达主任会议组成人员"⟩
theorem rule_b6d160302ee2_11 (e : Evidence) :
    review check_b6d160302ee2_11 e = .supports ↔ e.scope check_b6d160302ee2_11.lead = .yes ∧
      e.subject check_b6d160302ee2_11.lead = .yes ∧ frameMatches check_b6d160302ee2_11 e = .yes ∧ e.excepted = .no ∧
      found check_b6d160302ee2_11 e true = true ∧ found check_b6d160302ee2_11 e false = false :=
  support_iff check_b6d160302ee2_11 e
example : tests check_b6d160302ee2_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第十六条（节选）　水闸应根据需要建造过鱼设施，或适时开闸纳苗，以利鱼、蟹洄游。
单字义务词与主语或事项与履行记录
-/
def check_9902f1bb7bab_16 : Rule :=
  ⟨"水闸", .subject, "应根据需要建造过鱼设施，或适时开闸纳苗，以利鱼、蟹洄游"⟩
theorem rule_9902f1bb7bab_16 (e : Evidence) :
    review check_9902f1bb7bab_16 e = .supports ↔ e.scope check_9902f1bb7bab_16.lead = .yes ∧
      e.subject check_9902f1bb7bab_16.lead = .yes ∧ frameMatches check_9902f1bb7bab_16 e = .yes ∧ e.excepted = .no ∧
      found check_9902f1bb7bab_16 e true = true ∧ found check_9902f1bb7bab_16 e false = false :=
  support_iff check_9902f1bb7bab_16 e
example : tests check_9902f1bb7bab_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第十二条（节选）　本市有关部门和单位应为开发区提供并不断完善供电、供水、排水、供气、通信、道路养护、仓储、运输、生活服务等设施。
单字义务词与主语或事项与履行记录
-/
def check_572b20767c6d_12 : Rule :=
  ⟨"本市有关部门和单位", .subject, "应为开发区提供并不断完善供电、供水、排水、供气、通信、道路养护、仓储、运输、生活服务等设施"⟩
theorem rule_572b20767c6d_12 (e : Evidence) :
    review check_572b20767c6d_12 e = .supports ↔ e.scope check_572b20767c6d_12.lead = .yes ∧
      e.subject check_572b20767c6d_12.lead = .yes ∧ frameMatches check_572b20767c6d_12 e = .yes ∧ e.excepted = .no ∧
      found check_572b20767c6d_12 e true = true ∧ found check_572b20767c6d_12 e false = false :=
  support_iff check_572b20767c6d_12 e
example : tests check_572b20767c6d_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第三条（节选）　开发区应按照上海市经济发展战略和城市总体规划的要求，以吸收外资发展新兴技术和新兴产业，举办先进技术企业和产品出口企业为主。
单字义务词与主语或事项与履行记录
-/
def check_7e9c7fa3b794_3 : Rule :=
  ⟨"开发区", .subject, "应按照上海市经济发展战略和城市总体规划的要求，以吸收外资发展新兴技术和新兴产业，举办先进技术企业和产品出口企业为主"⟩
theorem rule_7e9c7fa3b794_3 (e : Evidence) :
    review check_7e9c7fa3b794_3 e = .supports ↔ e.scope check_7e9c7fa3b794_3.lead = .yes ∧
      e.subject check_7e9c7fa3b794_3.lead = .yes ∧ frameMatches check_7e9c7fa3b794_3 e = .yes ∧ e.excepted = .no ∧
      found check_7e9c7fa3b794_3 e true = true ∧ found check_7e9c7fa3b794_3 e false = false :=
  support_iff check_7e9c7fa3b794_3 e
example : tests check_7e9c7fa3b794_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第四条（节选）　本市有关部门和单位应为开发区投资者提供良好的生产、经营条件，不断完善供水、供电、供煤气、排水、通信、道路、仓储运输、生活服务等基础设施和服务设施。
单字义务词与主语或事项与履行记录
-/
def check_7e9c7fa3b794_4 : Rule :=
  ⟨"本市有关部门和单位", .subject, "应为开发区投资者提供良好的生产、经营条件，不断完善供水、供电、供煤气、排水、通信、道路、仓储运输、生活服务等基础设施和服务设施"⟩
theorem rule_7e9c7fa3b794_4 (e : Evidence) :
    review check_7e9c7fa3b794_4 e = .supports ↔ e.scope check_7e9c7fa3b794_4.lead = .yes ∧
      e.subject check_7e9c7fa3b794_4.lead = .yes ∧ frameMatches check_7e9c7fa3b794_4 e = .yes ∧ e.excepted = .no ∧
      found check_7e9c7fa3b794_4 e true = true ∧ found check_7e9c7fa3b794_4 e false = false :=
  support_iff check_7e9c7fa3b794_4 e
example : tests check_7e9c7fa3b794_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第十四条（节选）　开发区内的企业应在注册登记部门核准的经营范围内经营。
单字义务词与主语或事项与履行记录
-/
def check_7e9c7fa3b794_14 : Rule :=
  ⟨"开发区内的企业", .subject, "应在注册登记部门核准的经营范围内经营"⟩
theorem rule_7e9c7fa3b794_14 (e : Evidence) :
    review check_7e9c7fa3b794_14 e = .supports ↔ e.scope check_7e9c7fa3b794_14.lead = .yes ∧
      e.subject check_7e9c7fa3b794_14.lead = .yes ∧ frameMatches check_7e9c7fa3b794_14 e = .yes ∧ e.excepted = .no ∧
      found check_7e9c7fa3b794_14 e true = true ∧ found check_7e9c7fa3b794_14 e false = false :=
  support_iff check_7e9c7fa3b794_14 e
example : tests check_7e9c7fa3b794_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第十九条（节选）　开发区内的企业停业解散，应向原审批部门申报理由，按规定办理手续。
单字义务词与主语或事项与履行记录
-/
def check_7e9c7fa3b794_19 : Rule :=
  ⟨"开发区内的企业停业解散，", .subject, "应向原审批部门申报理由，按规定办理手续"⟩
theorem rule_7e9c7fa3b794_19 (e : Evidence) :
    review check_7e9c7fa3b794_19 e = .supports ↔ e.scope check_7e9c7fa3b794_19.lead = .yes ∧
      e.subject check_7e9c7fa3b794_19.lead = .yes ∧ frameMatches check_7e9c7fa3b794_19 e = .yes ∧ e.excepted = .no ∧
      found check_7e9c7fa3b794_19 e true = true ∧ found check_7e9c7fa3b794_19 e false = false :=
  support_iff check_7e9c7fa3b794_19 e
example : tests check_7e9c7fa3b794_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第二十四条（节选）　开发区内的外商投资企业在生产和流通过程中需要借贷的短期周转资金，经开户银行或者其他金融机构审核同意后，应确保贷放；
单字义务词与办理场合与履行记录
-/
def check_7e9c7fa3b794_24 : Rule :=
  ⟨"开发区内的外商投资企业在生产和流通过程中需要借贷的短期周转资金，经开户银行或者其他金融机构审核同意后，", .event, "应确保贷放"⟩
theorem rule_7e9c7fa3b794_24 (e : Evidence) :
    review check_7e9c7fa3b794_24 e = .supports ↔ e.scope check_7e9c7fa3b794_24.lead = .yes ∧
      e.subject check_7e9c7fa3b794_24.lead = .yes ∧ frameMatches check_7e9c7fa3b794_24 e = .yes ∧ e.excepted = .no ∧
      found check_7e9c7fa3b794_24 e true = true ∧ found check_7e9c7fa3b794_24 e false = false :=
  support_iff check_7e9c7fa3b794_24 e
example : tests check_7e9c7fa3b794_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第三十七条（节选）　进口须经口岸检验的罕见病药品，口岸药品检验机构按照国家规定优化检验样品的用量。
单字义务词与主语或事项与履行记录
-/
def check_0b9a2e7e1cb4_37 : Rule :=
  ⟨"进口", .subject, "须经口岸检验的罕见病药品，口岸药品检验机构按照国家规定优化检验样品的用量"⟩
theorem rule_0b9a2e7e1cb4_37 (e : Evidence) :
    review check_0b9a2e7e1cb4_37 e = .supports ↔ e.scope check_0b9a2e7e1cb4_37.lead = .yes ∧
      e.subject check_0b9a2e7e1cb4_37.lead = .yes ∧ frameMatches check_0b9a2e7e1cb4_37 e = .yes ∧ e.excepted = .no ∧
      found check_0b9a2e7e1cb4_37 e true = true ∧ found check_0b9a2e7e1cb4_37 e false = false :=
  support_iff check_0b9a2e7e1cb4_37 e
example : tests check_0b9a2e7e1cb4_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
