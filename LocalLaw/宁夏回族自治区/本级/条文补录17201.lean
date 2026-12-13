import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第十七条（节选）　县级以上人民政府应当加强社区卫生服务中心、乡镇卫生院、社区卫生服务站和村卫生室的中医药专业技术人员配备和中医药设备配置，提升基层医疗机构的中医药服务能力。
明确要求的主语或事项与履行记录
-/
def check_76a53ed93c63_17 : Rule :=
  ⟨"县级以上人民政府", .subject, "应当加强社区卫生服务中心、乡镇卫生院、社区卫生服务站和村卫生室的中医药专业技术人员配备和中医药设备配置，提升基层医疗机构的中医药服务能力"⟩
theorem rule_76a53ed93c63_17 (e : Evidence) :
    review check_76a53ed93c63_17 e = .supports ↔ e.scope check_76a53ed93c63_17.lead = .yes ∧
      e.subject check_76a53ed93c63_17.lead = .yes ∧ frameMatches check_76a53ed93c63_17 e = .yes ∧ e.excepted = .no ∧
      found check_76a53ed93c63_17 e true = true ∧ found check_76a53ed93c63_17 e false = false :=
  support_iff check_76a53ed93c63_17 e
example : tests check_76a53ed93c63_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第十九条（节选）　县级以上人民政府应当加强中医医院的康复科室建设，推动其他医疗机构设置中医药康复科室，配备中医药康复专业技术人员和设备，推广中医药康复适宜技术。
明确要求的主语或事项与履行记录
-/
def check_76a53ed93c63_19 : Rule :=
  ⟨"县级以上人民政府", .subject, "应当加强中医医院的康复科室建设，推动其他医疗机构设置中医药康复科室，配备中医药康复专业技术人员和设备，推广中医药康复适宜技术"⟩
theorem rule_76a53ed93c63_19 (e : Evidence) :
    review check_76a53ed93c63_19 e = .supports ↔ e.scope check_76a53ed93c63_19.lead = .yes ∧
      e.subject check_76a53ed93c63_19.lead = .yes ∧ frameMatches check_76a53ed93c63_19 e = .yes ∧ e.excepted = .no ∧
      found check_76a53ed93c63_19 e true = true ∧ found check_76a53ed93c63_19 e false = false :=
  support_iff check_76a53ed93c63_19 e
example : tests check_76a53ed93c63_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第四十四条（节选）　县级以上人民政府中医药主管部门应当加强中医药传统知识、技术的保护和挖掘，组织开展中医药古籍文献、名老中医药专家学术经验的普查、研究、利用，以及民间中医药验方、秘方、诊疗技术、典型医案和传统炮制技艺的整理、保存工作，推广应用确有独特疗效的中医诊疗技术。
明确要求的主语或事项与履行记录
-/
def check_76a53ed93c63_44 : Rule :=
  ⟨"县级以上人民政府中医药主管部门", .subject, "应当加强中医药传统知识、技术的保护和挖掘，组织开展中医药古籍文献、名老中医药专家学术经验的普查、研究、利用，以及民间中医药验方、秘方、诊疗技术、典型医案和传统炮制技艺的整理、保存工作，推广应用确有独特疗效的中医诊疗技术"⟩
theorem rule_76a53ed93c63_44 (e : Evidence) :
    review check_76a53ed93c63_44 e = .supports ↔ e.scope check_76a53ed93c63_44.lead = .yes ∧
      e.subject check_76a53ed93c63_44.lead = .yes ∧ frameMatches check_76a53ed93c63_44 e = .yes ∧ e.excepted = .no ∧
      found check_76a53ed93c63_44 e true = true ∧ found check_76a53ed93c63_44 e false = false :=
  support_iff check_76a53ed93c63_44 e
set_option maxRecDepth 4096 in
example : tests check_76a53ed93c63_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第四十一条（节选）　自治区人民政府及其有关部门应当优化电子商务发展环境，推进跨境电子商务综合试验区建设，推动外贸进出口协调发展。
明确要求的主语或事项与履行记录
-/
def check_5c38f80eb4a8_41 : Rule :=
  ⟨"自治区人民政府及其有关部门", .subject, "应当优化电子商务发展环境，推进跨境电子商务综合试验区建设，推动外贸进出口协调发展"⟩
theorem rule_5c38f80eb4a8_41 (e : Evidence) :
    review check_5c38f80eb4a8_41 e = .supports ↔ e.scope check_5c38f80eb4a8_41.lead = .yes ∧
      e.subject check_5c38f80eb4a8_41.lead = .yes ∧ frameMatches check_5c38f80eb4a8_41 e = .yes ∧ e.excepted = .no ∧
      found check_5c38f80eb4a8_41 e true = true ∧ found check_5c38f80eb4a8_41 e false = false :=
  support_iff check_5c38f80eb4a8_41 e
example : tests check_5c38f80eb4a8_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第二十条（节选）　公证员应当遵纪守法，恪守职业道德，依法履行公证职责，保守在执业活动中知悉的国家秘密、商业秘密或者个人隐私。
明确要求的主语或事项与履行记录
-/
def check_84a55c1379d8_20 : Rule :=
  ⟨"公证员", .subject, "应当遵纪守法，恪守职业道德，依法履行公证职责，保守在执业活动中知悉的国家秘密、商业秘密或者个人隐私"⟩
theorem rule_84a55c1379d8_20 (e : Evidence) :
    review check_84a55c1379d8_20 e = .supports ↔ e.scope check_84a55c1379d8_20.lead = .yes ∧
      e.subject check_84a55c1379d8_20.lead = .yes ∧ frameMatches check_84a55c1379d8_20 e = .yes ∧ e.excepted = .no ∧
      found check_84a55c1379d8_20 e true = true ∧ found check_84a55c1379d8_20 e false = false :=
  support_iff check_84a55c1379d8_20 e
example : tests check_84a55c1379d8_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第十条（节选）　推广农业机械新产品、新技术，应当按照引进、试验、示范、推广的程序进行。
明确要求的主语或事项与履行记录
-/
def check_7e82613b92be_10 : Rule :=
  ⟨"推广农业机械新产品、新技术，", .subject, "应当按照引进、试验、示范、推广的程序进行"⟩
theorem rule_7e82613b92be_10 (e : Evidence) :
    review check_7e82613b92be_10 e = .supports ↔ e.scope check_7e82613b92be_10.lead = .yes ∧
      e.subject check_7e82613b92be_10.lead = .yes ∧ frameMatches check_7e82613b92be_10 e = .yes ∧ e.excepted = .no ∧
      found check_7e82613b92be_10 e true = true ∧ found check_7e82613b92be_10 e false = false :=
  support_iff check_7e82613b92be_10 e
example : tests check_7e82613b92be_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第二十四条（节选）　县级以上人民政府农业机械行政主管部门所属的农业机械化技术推广机构应当以试验示范基地为依托，为农民和农业生产经营组织无偿提供公益性农业机械技术推广和咨询、培训服务。
明确要求的主语或事项与履行记录
-/
def check_7e82613b92be_24 : Rule :=
  ⟨"县级以上人民政府农业机械行政主管部门所属的农业机械化技术推广机构", .subject, "应当以试验示范基地为依托，为农民和农业生产经营组织无偿提供公益性农业机械技术推广和咨询、培训服务"⟩
theorem rule_7e82613b92be_24 (e : Evidence) :
    review check_7e82613b92be_24 e = .supports ↔ e.scope check_7e82613b92be_24.lead = .yes ∧
      e.subject check_7e82613b92be_24.lead = .yes ∧ frameMatches check_7e82613b92be_24 e = .yes ∧ e.excepted = .no ∧
      found check_7e82613b92be_24 e true = true ∧ found check_7e82613b92be_24 e false = false :=
  support_iff check_7e82613b92be_24 e
example : tests check_7e82613b92be_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第三十四条（节选）　从自治区外引进种用、乳用动物到达输入地后，货主应当按照国家规定对引进的种用、乳用动物进行隔离观察。
明确要求的办理场合与履行记录
-/
def check_4a2c796ccf81_34 : Rule :=
  ⟨"从自治区外引进种用、乳用动物到达输入地后，货主", .event, "应当按照国家规定对引进的种用、乳用动物进行隔离观察"⟩
theorem rule_4a2c796ccf81_34 (e : Evidence) :
    review check_4a2c796ccf81_34 e = .supports ↔ e.scope check_4a2c796ccf81_34.lead = .yes ∧
      e.subject check_4a2c796ccf81_34.lead = .yes ∧ frameMatches check_4a2c796ccf81_34 e = .yes ∧ e.excepted = .no ∧
      found check_4a2c796ccf81_34 e true = true ∧ found check_4a2c796ccf81_34 e false = false :=
  support_iff check_4a2c796ccf81_34 e
example : tests check_4a2c796ccf81_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第二十条（节选）　从事焦化、煤焦油加工、粗苯加工等涉及多环芳烃、酚类化合物、总石油烃、硝基苯等有毒有害有机污染物排放的单位和个人，应当通过定期巡查、现场检查和自动监测等方式，及时发现并处理有毒有害有机污染物渗漏、流失、扬散等问题，避免土壤受到污染。
明确要求的主语或事项与履行记录
-/
def check_92d345c53998_20 : Rule :=
  ⟨"从事焦化、煤焦油加工、粗苯加工等涉及多环芳烃、酚类化合物、总石油烃、硝基苯等有毒有害有机污染物排放的单位和个人，", .subject, "应当通过定期巡查、现场检查和自动监测等方式，及时发现并处理有毒有害有机污染物渗漏、流失、扬散等问题，避免土壤受到污染"⟩
theorem rule_92d345c53998_20 (e : Evidence) :
    review check_92d345c53998_20 e = .supports ↔ e.scope check_92d345c53998_20.lead = .yes ∧
      e.subject check_92d345c53998_20.lead = .yes ∧ frameMatches check_92d345c53998_20 e = .yes ∧ e.excepted = .no ∧
      found check_92d345c53998_20 e true = true ∧ found check_92d345c53998_20 e false = false :=
  support_iff check_92d345c53998_20 e
example : tests check_92d345c53998_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第十八条（节选）　造成有关设施损坏的，应当立即停工并及时通知有关单位抢修，发生的费用由责任单位承担；
明确要求的前件与履行记录
-/
def check_fbf0b50c0bdb_18 : Rule :=
  ⟨"造成有关设施损坏的，", .condition, "应当立即停工并及时通知有关单位抢修，发生的费用由责任单位承担"⟩
theorem rule_fbf0b50c0bdb_18 (e : Evidence) :
    review check_fbf0b50c0bdb_18 e = .supports ↔ e.scope check_fbf0b50c0bdb_18.lead = .yes ∧
      e.subject check_fbf0b50c0bdb_18.lead = .yes ∧ frameMatches check_fbf0b50c0bdb_18 e = .yes ∧ e.excepted = .no ∧
      found check_fbf0b50c0bdb_18 e true = true ∧ found check_fbf0b50c0bdb_18 e false = false :=
  support_iff check_fbf0b50c0bdb_18 e
example : tests check_fbf0b50c0bdb_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第三十六条（节选）　向大气排放工业废气或者有毒有害大气污染物的企业事业单位、集中供热设施的燃煤热源生产运营单位，以及其他依照法律、行政法规规定实行排污许可管理的企业事业单位和其他生产经营者，应当依法取得排污许可证，并按照许可证的规定排放污染物。
明确要求的主语或事项与履行记录
-/
def check_693667c12bda_36 : Rule :=
  ⟨"向大气排放工业废气或者有毒有害大气污染物的企业事业单位、集中供热设施的燃煤热源生产运营单位，以及其他依照法律、行政法规规定实行排污许可管理的企业事业单位和其他生产经营者，", .subject, "应当依法取得排污许可证，并按照许可证的规定排放污染物"⟩
theorem rule_693667c12bda_36 (e : Evidence) :
    review check_693667c12bda_36 e = .supports ↔ e.scope check_693667c12bda_36.lead = .yes ∧
      e.subject check_693667c12bda_36.lead = .yes ∧ frameMatches check_693667c12bda_36 e = .yes ∧ e.excepted = .no ∧
      found check_693667c12bda_36 e true = true ∧ found check_693667c12bda_36 e false = false :=
  support_iff check_693667c12bda_36 e
example : tests check_693667c12bda_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第五十三条（节选）　县级以上人民政府应当加强生产安全事故应急能力建设，根据本行政区域生产安全事故的特点和危害，制定生产安全事故应急救援预案，建立健全安全生产应急救援体系，完善应急救援机制，在重点行业、领域建立应急救援基地、救援队伍，储备必要的应急救援装备和物资。
明确要求的主语或事项与履行记录
-/
def check_8f7023be3ad0_53 : Rule :=
  ⟨"县级以上人民政府", .subject, "应当加强生产安全事故应急能力建设，根据本行政区域生产安全事故的特点和危害，制定生产安全事故应急救援预案，建立健全安全生产应急救援体系，完善应急救援机制，在重点行业、领域建立应急救援基地、救援队伍，储备必要的应急救援装备和物资"⟩
theorem rule_8f7023be3ad0_53 (e : Evidence) :
    review check_8f7023be3ad0_53 e = .supports ↔ e.scope check_8f7023be3ad0_53.lead = .yes ∧
      e.subject check_8f7023be3ad0_53.lead = .yes ∧ frameMatches check_8f7023be3ad0_53 e = .yes ∧ e.excepted = .no ∧
      found check_8f7023be3ad0_53 e true = true ∧ found check_8f7023be3ad0_53 e false = false :=
  support_iff check_8f7023be3ad0_53 e
set_option maxRecDepth 4096 in
example : tests check_8f7023be3ad0_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第五十四条（节选）　生产经营单位应当根据本单位风险辨识评估、应急资源调查等情况，制定本单位生产安全事故应急救援预案，并定期开展应急救援预案演练和人员避险自救培训。
明确要求的主语或事项与履行记录
-/
def check_8f7023be3ad0_54 : Rule :=
  ⟨"生产经营单位", .subject, "应当根据本单位风险辨识评估、应急资源调查等情况，制定本单位生产安全事故应急救援预案，并定期开展应急救援预案演练和人员避险自救培训"⟩
theorem rule_8f7023be3ad0_54 (e : Evidence) :
    review check_8f7023be3ad0_54 e = .supports ↔ e.scope check_8f7023be3ad0_54.lead = .yes ∧
      e.subject check_8f7023be3ad0_54.lead = .yes ∧ frameMatches check_8f7023be3ad0_54 e = .yes ∧ e.excepted = .no ∧
      found check_8f7023be3ad0_54 e true = true ∧ found check_8f7023be3ad0_54 e false = false :=
  support_iff check_8f7023be3ad0_54 e
example : tests check_8f7023be3ad0_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第五十五条（节选）　应急救援队伍接到有关人民政府及其部门的救援命令或者签有应急救援协议的生产经营单位的救援请求后，应当立即参加生产安全事故应急救援。
明确要求的办理场合与履行记录
-/
def check_8f7023be3ad0_55 : Rule :=
  ⟨"应急救援队伍接到有关人民政府及其部门的救援命令或者签有应急救援协议的生产经营单位的救援请求后，", .event, "应当立即参加生产安全事故应急救援"⟩
theorem rule_8f7023be3ad0_55 (e : Evidence) :
    review check_8f7023be3ad0_55 e = .supports ↔ e.scope check_8f7023be3ad0_55.lead = .yes ∧
      e.subject check_8f7023be3ad0_55.lead = .yes ∧ frameMatches check_8f7023be3ad0_55 e = .yes ∧ e.excepted = .no ∧
      found check_8f7023be3ad0_55 e true = true ∧ found check_8f7023be3ad0_55 e false = false :=
  support_iff check_8f7023be3ad0_55 e
example : tests check_8f7023be3ad0_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第三条（节选）　农业技术推广应当遵循《农业技术推广法》规定的各项原则，严格按照试验、示范、推广的程序进行。
明确要求的主语或事项与履行记录
-/
def check_70da0b228b39_3 : Rule :=
  ⟨"农业技术推广", .subject, "应当遵循《农业技术推广法》规定的各项原则，严格按照试验、示范、推广的程序进行"⟩
theorem rule_70da0b228b39_3 (e : Evidence) :
    review check_70da0b228b39_3 e = .supports ↔ e.scope check_70da0b228b39_3.lead = .yes ∧
      e.subject check_70da0b228b39_3.lead = .yes ∧ frameMatches check_70da0b228b39_3 e = .yes ∧ e.excepted = .no ∧
      found check_70da0b228b39_3 e true = true ∧ found check_70da0b228b39_3 e false = false :=
  support_iff check_70da0b228b39_3 e
example : tests check_70da0b228b39_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第十八条（节选）　推广农业技术必须严格按照选择项目、制定计划、试验示范推广、总结验收的程序进行。
明确要求的主语或事项与履行记录
-/
def check_70da0b228b39_18 : Rule :=
  ⟨"推广农业技术", .subject, "必须严格按照选择项目、制定计划、试验示范推广、总结验收的程序进行"⟩
theorem rule_70da0b228b39_18 (e : Evidence) :
    review check_70da0b228b39_18 e = .supports ↔ e.scope check_70da0b228b39_18.lead = .yes ∧
      e.subject check_70da0b228b39_18.lead = .yes ∧ frameMatches check_70da0b228b39_18 e = .yes ∧ e.excepted = .no ∧
      found check_70da0b228b39_18 e true = true ∧ found check_70da0b228b39_18 e false = false :=
  support_iff check_70da0b228b39_18 e
example : tests check_70da0b228b39_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第四条（节选）　家庭、学校、政府、社会应当对未成年人开展食品、交通、禁毒、使用网络、防溺水、防欺凌、防诈骗、防拐卖、防性侵、防性骚扰等安全教育，引导未成年人增强自我保护意识和风险识别能力，帮助未成年人掌握安全知识和技能。
明确要求的主语或事项与履行记录
-/
def check_8c3e7e9b926d_4 : Rule :=
  ⟨"家庭、学校、政府、社会", .subject, "应当对未成年人开展食品、交通、禁毒、使用网络、防溺水、防欺凌、防诈骗、防拐卖、防性侵、防性骚扰等安全教育，引导未成年人增强自我保护意识和风险识别能力，帮助未成年人掌握安全知识和技能"⟩
theorem rule_8c3e7e9b926d_4 (e : Evidence) :
    review check_8c3e7e9b926d_4 e = .supports ↔ e.scope check_8c3e7e9b926d_4.lead = .yes ∧
      e.subject check_8c3e7e9b926d_4.lead = .yes ∧ frameMatches check_8c3e7e9b926d_4 e = .yes ∧ e.excepted = .no ∧
      found check_8c3e7e9b926d_4 e true = true ∧ found check_8c3e7e9b926d_4 e false = false :=
  support_iff check_8c3e7e9b926d_4 e
example : tests check_8c3e7e9b926d_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第七条（节选）　制定标准应当遵守法律、法规的规定，符合技术先进、经济合理的原则，有利于保障人体健康、人身、财产的安全，保护消费者的合法权益；
明确要求的主语或事项与履行记录
-/
def check_f50ca03f939c_7 : Rule :=
  ⟨"制定标准", .subject, "应当遵守法律、法规的规定，符合技术先进、经济合理的原则，有利于保障人体健康、人身、财产的安全，保护消费者的合法权益"⟩
theorem rule_f50ca03f939c_7 (e : Evidence) :
    review check_f50ca03f939c_7 e = .supports ↔ e.scope check_f50ca03f939c_7.lead = .yes ∧
      e.subject check_f50ca03f939c_7.lead = .yes ∧ frameMatches check_f50ca03f939c_7 e = .yes ∧ e.excepted = .no ∧
      found check_f50ca03f939c_7 e true = true ∧ found check_f50ca03f939c_7 e false = false :=
  support_iff check_f50ca03f939c_7 e
example : tests check_f50ca03f939c_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第十四条（节选）　施工单位应当建立健全施工现场消防安全管理制度，落实消防责任，严格管理火源、电源以及易燃、易爆和可燃物品。
明确要求的主语或事项与履行记录
-/
def check_c603a37ff111_14 : Rule :=
  ⟨"施工单位", .subject, "应当建立健全施工现场消防安全管理制度，落实消防责任，严格管理火源、电源以及易燃、易爆和可燃物品"⟩
theorem rule_c603a37ff111_14 (e : Evidence) :
    review check_c603a37ff111_14 e = .supports ↔ e.scope check_c603a37ff111_14.lead = .yes ∧
      e.subject check_c603a37ff111_14.lead = .yes ∧ frameMatches check_c603a37ff111_14 e = .yes ∧ e.excepted = .no ∧
      found check_c603a37ff111_14 e true = true ∧ found check_c603a37ff111_14 e false = false :=
  support_iff check_c603a37ff111_14 e
example : tests check_c603a37ff111_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第十八条（节选）　对人员密集场所、易燃易爆危险场所、储存可燃物资仓库的电气设备、线路和导除静电、雷电的设施，应当每年至少进行一次消防安全技术检测。
明确要求的主语或事项与履行记录
-/
def check_c603a37ff111_18 : Rule :=
  ⟨"对人员密集场所、易燃易爆危险场所、储存可燃物资仓库的电气设备、线路和导除静电、雷电的设施，", .subject, "应当每年至少进行一次消防安全技术检测"⟩
theorem rule_c603a37ff111_18 (e : Evidence) :
    review check_c603a37ff111_18 e = .supports ↔ e.scope check_c603a37ff111_18.lead = .yes ∧
      e.subject check_c603a37ff111_18.lead = .yes ∧ frameMatches check_c603a37ff111_18 e = .yes ∧ e.excepted = .no ∧
      found check_c603a37ff111_18 e true = true ∧ found check_c603a37ff111_18 e false = false :=
  support_iff check_c603a37ff111_18 e
example : tests check_c603a37ff111_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第四十一条（节选）　发生事故的企业及其主管部门应当根据事故调查组的调查报告提出事故处理报告书，经矿山安全行政主管部门按照国家和自治区规定的权限审核批复结案。
明确要求的主语或事项与履行记录
-/
def check_0e915245e41b_41 : Rule :=
  ⟨"发生事故的企业及其主管部门", .subject, "应当根据事故调查组的调查报告提出事故处理报告书，经矿山安全行政主管部门按照国家和自治区规定的权限审核批复结案"⟩
theorem rule_0e915245e41b_41 (e : Evidence) :
    review check_0e915245e41b_41 e = .supports ↔ e.scope check_0e915245e41b_41.lead = .yes ∧
      e.subject check_0e915245e41b_41.lead = .yes ∧ frameMatches check_0e915245e41b_41 e = .yes ∧ e.excepted = .no ∧
      found check_0e915245e41b_41 e true = true ∧ found check_0e915245e41b_41 e false = false :=
  support_iff check_0e915245e41b_41 e
example : tests check_0e915245e41b_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第八条（节选）　县级以上红十字会应当建立健全红十字应急救援体系，制定应急预案，储备应急物资，建设和管理应急设施，提高应急救援能力。
明确要求的主语或事项与履行记录
-/
def check_e27477af83f1_8 : Rule :=
  ⟨"县级以上红十字会", .subject, "应当建立健全红十字应急救援体系，制定应急预案，储备应急物资，建设和管理应急设施，提高应急救援能力"⟩
theorem rule_e27477af83f1_8 (e : Evidence) :
    review check_e27477af83f1_8 e = .supports ↔ e.scope check_e27477af83f1_8.lead = .yes ∧
      e.subject check_e27477af83f1_8.lead = .yes ∧ frameMatches check_e27477af83f1_8 e = .yes ∧ e.excepted = .no ∧
      found check_e27477af83f1_8 e true = true ∧ found check_e27477af83f1_8 e false = false :=
  support_iff check_e27477af83f1_8 e
example : tests check_e27477af83f1_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第九条（节选）　县级以上红十字会应当建立健全应急救护培训体系，推动红十字会基层组织开展应急救护、防灾避险、卫生健康知识普及和相应技能培训，组织志愿者参与救护。
明确要求的主语或事项与履行记录
-/
def check_e27477af83f1_9 : Rule :=
  ⟨"县级以上红十字会", .subject, "应当建立健全应急救护培训体系，推动红十字会基层组织开展应急救护、防灾避险、卫生健康知识普及和相应技能培训，组织志愿者参与救护"⟩
theorem rule_e27477af83f1_9 (e : Evidence) :
    review check_e27477af83f1_9 e = .supports ↔ e.scope check_e27477af83f1_9.lead = .yes ∧
      e.subject check_e27477af83f1_9.lead = .yes ∧ frameMatches check_e27477af83f1_9 e = .yes ∧ e.excepted = .no ∧
      found check_e27477af83f1_9 e true = true ∧ found check_e27477af83f1_9 e false = false :=
  support_iff check_e27477af83f1_9 e
example : tests check_e27477af83f1_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第十五条（节选）　发生破坏、损毁或者可能破坏、损毁引黄古灌区遗产事件的，应当及时启动应急预案，采取应急处置措施，并向本级人民政府报告。
明确要求的前件与履行记录
-/
def check_12ea20c4d814_15 : Rule :=
  ⟨"发生破坏、损毁或者可能破坏、损毁引黄古灌区遗产事件的，", .condition, "应当及时启动应急预案，采取应急处置措施，并向本级人民政府报告"⟩
theorem rule_12ea20c4d814_15 (e : Evidence) :
    review check_12ea20c4d814_15 e = .supports ↔ e.scope check_12ea20c4d814_15.lead = .yes ∧
      e.subject check_12ea20c4d814_15.lead = .yes ∧ frameMatches check_12ea20c4d814_15 e = .yes ∧ e.excepted = .no ∧
      found check_12ea20c4d814_15 e true = true ∧ found check_12ea20c4d814_15 e false = false :=
  support_iff check_12ea20c4d814_15 e
example : tests check_12ea20c4d814_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第十九条（节选）　志愿者参与应急救援、大型公益活动等可能发生人身危险的志愿服务活动，志愿服务组织或者大型活动举办者应当为志愿者购买相应的人身意外伤害保险。
明确要求的主语或事项与履行记录
-/
def check_2ee503995010_19 : Rule :=
  ⟨"志愿者参与应急救援、大型公益活动等可能发生人身危险的志愿服务活动，志愿服务组织或者大型活动举办者", .subject, "应当为志愿者购买相应的人身意外伤害保险"⟩
theorem rule_2ee503995010_19 (e : Evidence) :
    review check_2ee503995010_19 e = .supports ↔ e.scope check_2ee503995010_19.lead = .yes ∧
      e.subject check_2ee503995010_19.lead = .yes ∧ frameMatches check_2ee503995010_19 e = .yes ∧ e.excepted = .no ∧
      found check_2ee503995010_19 e true = true ∧ found check_2ee503995010_19 e false = false :=
  support_iff check_2ee503995010_19 e
example : tests check_2ee503995010_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第四十条（节选）　为应对重大突发事件开展公开募捐的，应当及时分配或者使用募得款物，在应急处置与救援阶段至少每五日公开一次捐赠方、捐赠时间以及募得款物的接收情况，及时公开分配、使用情况，接受政府有关部门监督检查和社会公众、媒体监督。
明确要求的前件与履行记录
-/
def check_7d1cdf90eea6_40 : Rule :=
  ⟨"为应对重大突发事件开展公开募捐的，", .condition, "应当及时分配或者使用募得款物，在应急处置与救援阶段至少每五日公开一次捐赠方、捐赠时间以及募得款物的接收情况，及时公开分配、使用情况，接受政府有关部门监督检查和社会公众、媒体监督"⟩
theorem rule_7d1cdf90eea6_40 (e : Evidence) :
    review check_7d1cdf90eea6_40 e = .supports ↔ e.scope check_7d1cdf90eea6_40.lead = .yes ∧
      e.subject check_7d1cdf90eea6_40.lead = .yes ∧ frameMatches check_7d1cdf90eea6_40 e = .yes ∧ e.excepted = .no ∧
      found check_7d1cdf90eea6_40 e true = true ∧ found check_7d1cdf90eea6_40 e false = false :=
  support_iff check_7d1cdf90eea6_40 e
example : tests check_7d1cdf90eea6_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第二十五条（节选）　气象主管机构及其所属气象台站应当提高气象灾害预报、警报的准确性、时效性和有效性，做好灾害性、关键性、转折性天气预报、警报和灾害趋势气候预测，及时向本级人民政府报告，并通报相关防灾减灾机构和部门。
明确要求的主语或事项与履行记录
-/
def check_3041c040a94d_25 : Rule :=
  ⟨"气象主管机构及其所属气象台站", .subject, "应当提高气象灾害预报、警报的准确性、时效性和有效性，做好灾害性、关键性、转折性天气预报、警报和灾害趋势气候预测，及时向本级人民政府报告，并通报相关防灾减灾机构和部门"⟩
theorem rule_3041c040a94d_25 (e : Evidence) :
    review check_3041c040a94d_25 e = .supports ↔ e.scope check_3041c040a94d_25.lead = .yes ∧
      e.subject check_3041c040a94d_25.lead = .yes ∧ frameMatches check_3041c040a94d_25 e = .yes ∧ e.excepted = .no ∧
      found check_3041c040a94d_25 e true = true ∧ found check_3041c040a94d_25 e false = false :=
  support_iff check_3041c040a94d_25 e
example : tests check_3041c040a94d_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第二十六条（节选）　广播、电视、报纸、电信、信息网络等媒体单位,应当及时、准确、无偿向公众传播公共气象预报、灾害性天气预报、警报和预警信号，并及时增播、插播或者补充、订正；
明确要求的主语或事项与履行记录
-/
def check_3041c040a94d_26 : Rule :=
  ⟨"广播、电视、报纸、电信、信息网络等媒体单位,", .subject, "应当及时、准确、无偿向公众传播公共气象预报、灾害性天气预报、警报和预警信号，并及时增播、插播或者补充、订正"⟩
theorem rule_3041c040a94d_26 (e : Evidence) :
    review check_3041c040a94d_26 e = .supports ↔ e.scope check_3041c040a94d_26.lead = .yes ∧
      e.subject check_3041c040a94d_26.lead = .yes ∧ frameMatches check_3041c040a94d_26 e = .yes ∧ e.excepted = .no ∧
      found check_3041c040a94d_26 e true = true ∧ found check_3041c040a94d_26 e false = false :=
  support_iff check_3041c040a94d_26 e
example : tests check_3041c040a94d_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第十八条（节选）　可能发生水污染事件的企业事业单位、工业园区等应当制定有关水污染事件的应急预案，做好应急处置工作。
明确要求的主语或事项与履行记录
-/
def check_6c459d7cdb52_18 : Rule :=
  ⟨"可能发生水污染事件的企业事业单位、工业园区等", .subject, "应当制定有关水污染事件的应急预案，做好应急处置工作"⟩
theorem rule_6c459d7cdb52_18 (e : Evidence) :
    review check_6c459d7cdb52_18 e = .supports ↔ e.scope check_6c459d7cdb52_18.lead = .yes ∧
      e.subject check_6c459d7cdb52_18.lead = .yes ∧ frameMatches check_6c459d7cdb52_18 e = .yes ∧ e.excepted = .no ∧
      found check_6c459d7cdb52_18 e true = true ∧ found check_6c459d7cdb52_18 e false = false :=
  support_iff check_6c459d7cdb52_18 e
example : tests check_6c459d7cdb52_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第二十五条（节选）　基础测绘成果和国家、自治区投资完成的其他测绘成果，用于政府决策、国防建设和公共服务的，应当无偿提供。
明确要求的前件与履行记录
-/
def check_2ddb56b6a1aa_25 : Rule :=
  ⟨"基础测绘成果和国家、自治区投资完成的其他测绘成果，用于政府决策、国防建设和公共服务的，", .condition, "应当无偿提供"⟩
theorem rule_2ddb56b6a1aa_25 (e : Evidence) :
    review check_2ddb56b6a1aa_25 e = .supports ↔ e.scope check_2ddb56b6a1aa_25.lead = .yes ∧
      e.subject check_2ddb56b6a1aa_25.lead = .yes ∧ frameMatches check_2ddb56b6a1aa_25 e = .yes ∧ e.excepted = .no ∧
      found check_2ddb56b6a1aa_25 e true = true ∧ found check_2ddb56b6a1aa_25 e false = false :=
  support_iff check_2ddb56b6a1aa_25 e
example : tests check_2ddb56b6a1aa_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第三条（节选）　河流、湖泊等的湿地保护、利用及相关管理活动还应当适用《中华人民共和国黄河保护法》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国水污染防治法》、《中华人民共和国渔业法》等有关法律的规定。
明确要求的主语或事项与履行记录
-/
def check_d54ad78be947_3 : Rule :=
  ⟨"河流、湖泊等的湿地保护、利用及相关管理活动还", .subject, "应当适用《中华人民共和国黄河保护法》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国水污染防治法》、《中华人民共和国渔业法》等有关法律的规定"⟩
theorem rule_d54ad78be947_3 (e : Evidence) :
    review check_d54ad78be947_3 e = .supports ↔ e.scope check_d54ad78be947_3.lead = .yes ∧
      e.subject check_d54ad78be947_3.lead = .yes ∧ frameMatches check_d54ad78be947_3 e = .yes ∧ e.excepted = .no ∧
      found check_d54ad78be947_3 e true = true ∧ found check_d54ad78be947_3 e false = false :=
  support_iff check_d54ad78be947_3 e
example : tests check_d54ad78be947_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第二十四条（节选）　县级以上人民政府应当依法编制饮用水安全突发事件应急预案，建设应急备用水源，建立应急救援组织，配备应急设备器材，组织开展应急演练，提高应急处置能力。
明确要求的主语或事项与履行记录
-/
def check_ab2880f1a728_24 : Rule :=
  ⟨"县级以上人民政府", .subject, "应当依法编制饮用水安全突发事件应急预案，建设应急备用水源，建立应急救援组织，配备应急设备器材，组织开展应急演练，提高应急处置能力"⟩
theorem rule_ab2880f1a728_24 (e : Evidence) :
    review check_ab2880f1a728_24 e = .supports ↔ e.scope check_ab2880f1a728_24.lead = .yes ∧
      e.subject check_ab2880f1a728_24.lead = .yes ∧ frameMatches check_ab2880f1a728_24 e = .yes ∧ e.excepted = .no ∧
      found check_ab2880f1a728_24 e true = true ∧ found check_ab2880f1a728_24 e false = false :=
  support_iff check_ab2880f1a728_24 e
example : tests check_ab2880f1a728_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第十九条（节选）　对不听劝阻、制止的，应当及时向消防救援机构、公安派出所或者乡镇人民政府、街道办事处报告并协助处理。
明确要求的前件与履行记录
-/
def check_780393bb079a_19 : Rule :=
  ⟨"对不听劝阻、制止的，", .condition, "应当及时向消防救援机构、公安派出所或者乡镇人民政府、街道办事处报告并协助处理"⟩
theorem rule_780393bb079a_19 (e : Evidence) :
    review check_780393bb079a_19 e = .supports ↔ e.scope check_780393bb079a_19.lead = .yes ∧
      e.subject check_780393bb079a_19.lead = .yes ∧ frameMatches check_780393bb079a_19 e = .yes ∧ e.excepted = .no ∧
      found check_780393bb079a_19 e true = true ∧ found check_780393bb079a_19 e false = false :=
  support_iff check_780393bb079a_19 e
example : tests check_780393bb079a_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第九条（节选）　畜禽定点屠宰厂（场）的选址，应当远离居民聚居区、生活饮用水源保护区，避开产生有害物质的工业企业以及垃圾场、污水沟等污染源。
明确要求的主语或事项与履行记录
-/
def check_1c587638c036_9 : Rule :=
  ⟨"畜禽定点屠宰厂（场）的选址，", .subject, "应当远离居民聚居区、生活饮用水源保护区，避开产生有害物质的工业企业以及垃圾场、污水沟等污染源"⟩
theorem rule_1c587638c036_9 (e : Evidence) :
    review check_1c587638c036_9 e = .supports ↔ e.scope check_1c587638c036_9.lead = .yes ∧
      e.subject check_1c587638c036_9.lead = .yes ∧ frameMatches check_1c587638c036_9 e = .yes ∧ e.excepted = .no ∧
      found check_1c587638c036_9 e true = true ∧ found check_1c587638c036_9 e false = false :=
  support_iff check_1c587638c036_9 e
example : tests check_1c587638c036_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第十条（节选）　用于清真食品的牛羊、家禽定点屠宰厂（场）的设立，还应当符合《宁夏回族自治区清真食品管理条例》的规定。
明确要求的主语或事项与履行记录
-/
def check_1c587638c036_10 : Rule :=
  ⟨"用于清真食品的牛羊、家禽定点屠宰厂（场）的设立，还", .subject, "应当符合《宁夏回族自治区清真食品管理条例》的规定"⟩
theorem rule_1c587638c036_10 (e : Evidence) :
    review check_1c587638c036_10 e = .supports ↔ e.scope check_1c587638c036_10.lead = .yes ∧
      e.subject check_1c587638c036_10.lead = .yes ∧ frameMatches check_1c587638c036_10 e = .yes ∧ e.excepted = .no ∧
      found check_1c587638c036_10 e true = true ∧ found check_1c587638c036_10 e false = false :=
  support_iff check_1c587638c036_10 e
example : tests check_1c587638c036_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第十三条（节选）　畜禽定点屠宰厂（场）变更生产地址的，应当依照本条例的规定办理变更手续。
明确要求的前件与履行记录
-/
def check_1c587638c036_13 : Rule :=
  ⟨"畜禽定点屠宰厂（场）变更生产地址的，", .condition, "应当依照本条例的规定办理变更手续"⟩
theorem rule_1c587638c036_13 (e : Evidence) :
    review check_1c587638c036_13 e = .supports ↔ e.scope check_1c587638c036_13.lead = .yes ∧
      e.subject check_1c587638c036_13.lead = .yes ∧ frameMatches check_1c587638c036_13 e = .yes ∧ e.excepted = .no ∧
      found check_1c587638c036_13 e true = true ∧ found check_1c587638c036_13 e false = false :=
  support_iff check_1c587638c036_13 e
example : tests check_1c587638c036_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第十四条（节选）　有效期届满，继续从事畜禽定点屠宰活动的，畜禽屠宰厂（场）应当在有效期届满九十日前向设区的市人民政府申请延续。
明确要求的前件与履行记录
-/
def check_1c587638c036_14 : Rule :=
  ⟨"有效期届满，继续从事畜禽定点屠宰活动的，畜禽屠宰厂（场）", .condition, "应当在有效期届满九十日前向设区的市人民政府申请延续"⟩
theorem rule_1c587638c036_14 (e : Evidence) :
    review check_1c587638c036_14 e = .supports ↔ e.scope check_1c587638c036_14.lead = .yes ∧
      e.subject check_1c587638c036_14.lead = .yes ∧ frameMatches check_1c587638c036_14 e = .yes ∧ e.excepted = .no ∧
      found check_1c587638c036_14 e true = true ∧ found check_1c587638c036_14 e false = false :=
  support_iff check_1c587638c036_14 e
example : tests check_1c587638c036_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第十五条（节选）　畜禽定点屠宰厂（场）应当将畜禽定点屠宰标志牌悬挂于厂（场）区的显著位置。
明确要求的主语或事项与履行记录
-/
def check_1c587638c036_15 : Rule :=
  ⟨"畜禽定点屠宰厂（场）", .subject, "应当将畜禽定点屠宰标志牌悬挂于厂（场）区的显著位置"⟩
theorem rule_1c587638c036_15 (e : Evidence) :
    review check_1c587638c036_15 e = .supports ↔ e.scope check_1c587638c036_15.lead = .yes ∧
      e.subject check_1c587638c036_15.lead = .yes ∧ frameMatches check_1c587638c036_15 e = .yes ∧ e.excepted = .no ∧
      found check_1c587638c036_15 e true = true ∧ found check_1c587638c036_15 e false = false :=
  support_iff check_1c587638c036_15 e
example : tests check_1c587638c036_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第十六条（节选）　设区的市人民政府应当将畜禽定点屠宰厂（场）名单和地址及时向社会公布，并报自治区人民政府备案。
明确要求的主语或事项与履行记录
-/
def check_1c587638c036_16 : Rule :=
  ⟨"设区的市人民政府", .subject, "应当将畜禽定点屠宰厂（场）名单和地址及时向社会公布，并报自治区人民政府备案"⟩
theorem rule_1c587638c036_16 (e : Evidence) :
    review check_1c587638c036_16 e = .supports ↔ e.scope check_1c587638c036_16.lead = .yes ∧
      e.subject check_1c587638c036_16.lead = .yes ∧ frameMatches check_1c587638c036_16 e = .yes ∧ e.excepted = .no ∧
      found check_1c587638c036_16 e true = true ∧ found check_1c587638c036_16 e false = false :=
  support_iff check_1c587638c036_16 e
example : tests check_1c587638c036_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第十七条（节选）　畜禽定点屠宰厂（场）应当对经其检验的畜禽产品的质量安全负责。
明确要求的主语或事项与履行记录
-/
def check_1c587638c036_17 : Rule :=
  ⟨"畜禽定点屠宰厂（场）", .subject, "应当对经其检验的畜禽产品的质量安全负责"⟩
theorem rule_1c587638c036_17 (e : Evidence) :
    review check_1c587638c036_17 e = .supports ↔ e.scope check_1c587638c036_17.lead = .yes ∧
      e.subject check_1c587638c036_17.lead = .yes ∧ frameMatches check_1c587638c036_17 e = .yes ∧ e.excepted = .no ∧
      found check_1c587638c036_17 e true = true ∧ found check_1c587638c036_17 e false = false :=
  support_iff check_1c587638c036_17 e
example : tests check_1c587638c036_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第十九条（节选）　畜禽定点屠宰厂（场）接受委托从事代宰加工的，应当与委托者签订委托代宰加工协议。
明确要求的前件与履行记录
-/
def check_1c587638c036_19 : Rule :=
  ⟨"畜禽定点屠宰厂（场）接受委托从事代宰加工的，", .condition, "应当与委托者签订委托代宰加工协议"⟩
theorem rule_1c587638c036_19 (e : Evidence) :
    review check_1c587638c036_19 e = .supports ↔ e.scope check_1c587638c036_19.lead = .yes ∧
      e.subject check_1c587638c036_19.lead = .yes ∧ frameMatches check_1c587638c036_19 e = .yes ∧ e.excepted = .no ∧
      found check_1c587638c036_19 e true = true ∧ found check_1c587638c036_19 e false = false :=
  support_iff check_1c587638c036_19 e
example : tests check_1c587638c036_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第二十三条（节选）　畜禽定点屠宰厂（场）屠宰的种猪、晚阉猪、种公羊、种公牛、淘汰奶牛等肉品出厂（场）时，应当加盖专用检验标识，并在检验合格标志上标明相关信息。
明确要求的办理场合与履行记录
-/
def check_1c587638c036_23 : Rule :=
  ⟨"畜禽定点屠宰厂（场）屠宰的种猪、晚阉猪、种公羊、种公牛、淘汰奶牛等肉品出厂（场）时，", .event, "应当加盖专用检验标识，并在检验合格标志上标明相关信息"⟩
theorem rule_1c587638c036_23 (e : Evidence) :
    review check_1c587638c036_23 e = .supports ↔ e.scope check_1c587638c036_23.lead = .yes ∧
      e.subject check_1c587638c036_23.lead = .yes ∧ frameMatches check_1c587638c036_23 e = .yes ∧ e.excepted = .no ∧
      found check_1c587638c036_23 e true = true ∧ found check_1c587638c036_23 e false = false :=
  support_iff check_1c587638c036_23 e
example : tests check_1c587638c036_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第三十条（节选）　畜禽定点屠宰厂（场）对未及时销售或者未及时出厂（场）的畜禽产品，应当采取冷冻或者冷藏等措施储存。
明确要求的主语或事项与履行记录
-/
def check_1c587638c036_30 : Rule :=
  ⟨"畜禽定点屠宰厂（场）对未及时销售或者未及时出厂（场）的畜禽产品，", .subject, "应当采取冷冻或者冷藏等措施储存"⟩
theorem rule_1c587638c036_30 (e : Evidence) :
    review check_1c587638c036_30 e = .supports ↔ e.scope check_1c587638c036_30.lead = .yes ∧
      e.subject check_1c587638c036_30.lead = .yes ∧ frameMatches check_1c587638c036_30 e = .yes ∧ e.excepted = .no ∧
      found check_1c587638c036_30 e true = true ∧ found check_1c587638c036_30 e false = false :=
  support_iff check_1c587638c036_30 e
example : tests check_1c587638c036_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第十条（节选）　报刊、广播、电视等媒体应当开展多种形式的禁毒宣传，安排专门时段、版面免费刊登、播放禁毒公益广告。
明确要求的主语或事项与履行记录
-/
def check_031f7a523a6c_10 : Rule :=
  ⟨"报刊、广播、电视等媒体", .subject, "应当开展多种形式的禁毒宣传，安排专门时段、版面免费刊登、播放禁毒公益广告"⟩
theorem rule_031f7a523a6c_10 (e : Evidence) :
    review check_031f7a523a6c_10 e = .supports ↔ e.scope check_031f7a523a6c_10.lead = .yes ∧
      e.subject check_031f7a523a6c_10.lead = .yes ∧ frameMatches check_031f7a523a6c_10 e = .yes ∧ e.excepted = .no ∧
      found check_031f7a523a6c_10 e true = true ∧ found check_031f7a523a6c_10 e false = false :=
  support_iff check_031f7a523a6c_10 e
example : tests check_031f7a523a6c_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第十一条（节选）　运输、物流、邮政、快递企业应当在其经营场所的显著位置设置禁毒警示标识。
明确要求的主语或事项与履行记录
-/
def check_031f7a523a6c_11 : Rule :=
  ⟨"运输、物流、邮政、快递企业", .subject, "应当在其经营场所的显著位置设置禁毒警示标识"⟩
theorem rule_031f7a523a6c_11 (e : Evidence) :
    review check_031f7a523a6c_11 e = .supports ↔ e.scope check_031f7a523a6c_11.lead = .yes ∧
      e.subject check_031f7a523a6c_11.lead = .yes ∧ frameMatches check_031f7a523a6c_11 e = .yes ∧ e.excepted = .no ∧
      found check_031f7a523a6c_11 e true = true ∧ found check_031f7a523a6c_11 e false = false :=
  support_iff check_031f7a523a6c_11 e
example : tests check_031f7a523a6c_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第二十三条（节选）　戒毒医疗机构应当与自愿戒毒人员或者其监护人签订自愿戒毒协议。
明确要求的主语或事项与履行记录
-/
def check_031f7a523a6c_23 : Rule :=
  ⟨"戒毒医疗机构", .subject, "应当与自愿戒毒人员或者其监护人签订自愿戒毒协议"⟩
theorem rule_031f7a523a6c_23 (e : Evidence) :
    review check_031f7a523a6c_23 e = .supports ↔ e.scope check_031f7a523a6c_23.lead = .yes ∧
      e.subject check_031f7a523a6c_23.lead = .yes ∧ frameMatches check_031f7a523a6c_23 e = .yes ∧ e.excepted = .no ∧
      found check_031f7a523a6c_23 e true = true ∧ found check_031f7a523a6c_23 e false = false :=
  support_iff check_031f7a523a6c_23 e
example : tests check_031f7a523a6c_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第二十四条（节选）　卫生健康主管部门和公安机关指定的医疗机构应当按照相关规范技术开展戒毒治疗、心理咨询辅导、行为干预、吸毒成瘾认定等戒毒治疗服务工作。
明确要求的主语或事项与履行记录
-/
def check_031f7a523a6c_24 : Rule :=
  ⟨"卫生健康主管部门和公安机关指定的医疗机构", .subject, "应当按照相关规范技术开展戒毒治疗、心理咨询辅导、行为干预、吸毒成瘾认定等戒毒治疗服务工作"⟩
theorem rule_031f7a523a6c_24 (e : Evidence) :
    review check_031f7a523a6c_24 e = .supports ↔ e.scope check_031f7a523a6c_24.lead = .yes ∧
      e.subject check_031f7a523a6c_24.lead = .yes ∧ frameMatches check_031f7a523a6c_24 e = .yes ∧ e.excepted = .no ∧
      found check_031f7a523a6c_24 e true = true ∧ found check_031f7a523a6c_24 e false = false :=
  support_iff check_031f7a523a6c_24 e
example : tests check_031f7a523a6c_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第三十条（节选）　戒毒人员家属应当配合公安机关和强制隔离戒毒所接回戒毒人员。
明确要求的主语或事项与履行记录
-/
def check_031f7a523a6c_30 : Rule :=
  ⟨"戒毒人员家属", .subject, "应当配合公安机关和强制隔离戒毒所接回戒毒人员"⟩
theorem rule_031f7a523a6c_30 (e : Evidence) :
    review check_031f7a523a6c_30 e = .supports ↔ e.scope check_031f7a523a6c_30.lead = .yes ∧
      e.subject check_031f7a523a6c_30.lead = .yes ∧ frameMatches check_031f7a523a6c_30 e = .yes ∧ e.excepted = .no ∧
      found check_031f7a523a6c_30 e true = true ∧ found check_031f7a523a6c_30 e false = false :=
  support_iff check_031f7a523a6c_30 e
example : tests check_031f7a523a6c_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第三十二条（节选）　卫生健康主管部门应当协调指导社会医疗机构为强制隔离戒毒场所派驻医护人员，开展医疗服务。
明确要求的主语或事项与履行记录
-/
def check_031f7a523a6c_32 : Rule :=
  ⟨"卫生健康主管部门", .subject, "应当协调指导社会医疗机构为强制隔离戒毒场所派驻医护人员，开展医疗服务"⟩
theorem rule_031f7a523a6c_32 (e : Evidence) :
    review check_031f7a523a6c_32 e = .supports ↔ e.scope check_031f7a523a6c_32.lead = .yes ∧
      e.subject check_031f7a523a6c_32.lead = .yes ∧ frameMatches check_031f7a523a6c_32 e = .yes ∧ e.excepted = .no ∧
      found check_031f7a523a6c_32 e true = true ∧ found check_031f7a523a6c_32 e false = false :=
  support_iff check_031f7a523a6c_32 e
example : tests check_031f7a523a6c_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第三十九条（节选）　强制隔离戒毒场所组织戒毒人员参加生产劳动的，应当支付劳动报酬。
明确要求的前件与履行记录
-/
def check_031f7a523a6c_39 : Rule :=
  ⟨"强制隔离戒毒场所组织戒毒人员参加生产劳动的，", .condition, "应当支付劳动报酬"⟩
theorem rule_031f7a523a6c_39 (e : Evidence) :
    review check_031f7a523a6c_39 e = .supports ↔ e.scope check_031f7a523a6c_39.lead = .yes ∧
      e.subject check_031f7a523a6c_39.lead = .yes ∧ frameMatches check_031f7a523a6c_39 e = .yes ∧ e.excepted = .no ∧
      found check_031f7a523a6c_39 e true = true ∧ found check_031f7a523a6c_39 e false = false :=
  support_iff check_031f7a523a6c_39 e
example : tests check_031f7a523a6c_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第十七条（节选）　精神障碍的诊断、治疗应当遵循维护患者合法权益、尊重患者人格尊严的原则，严格按照精神障碍诊断标准和治疗规范，保障患者在现有条件下获得良好的精神卫生服务。
明确要求的主语或事项与履行记录
-/
def check_375cf2a653a3_17 : Rule :=
  ⟨"精神障碍的诊断、治疗", .subject, "应当遵循维护患者合法权益、尊重患者人格尊严的原则，严格按照精神障碍诊断标准和治疗规范，保障患者在现有条件下获得良好的精神卫生服务"⟩
theorem rule_375cf2a653a3_17 (e : Evidence) :
    review check_375cf2a653a3_17 e = .supports ↔ e.scope check_375cf2a653a3_17.lead = .yes ∧
      e.subject check_375cf2a653a3_17.lead = .yes ∧ frameMatches check_375cf2a653a3_17 e = .yes ∧ e.excepted = .no ∧
      found check_375cf2a653a3_17 e true = true ∧ found check_375cf2a653a3_17 e false = false :=
  support_iff check_375cf2a653a3_17 e
example : tests check_375cf2a653a3_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第十九条（节选）　疑似精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全的危险的，其近亲属、所在单位、当地公安机关应当立即采取措施予以制止，并将其送往医疗机构进行精神障碍诊断。
明确要求的前件与履行记录
-/
def check_375cf2a653a3_19 : Rule :=
  ⟨"疑似精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全的危险的，其近亲属、所在单位、当地公安机关", .condition, "应当立即采取措施予以制止，并将其送往医疗机构进行精神障碍诊断"⟩
theorem rule_375cf2a653a3_19 (e : Evidence) :
    review check_375cf2a653a3_19 e = .supports ↔ e.scope check_375cf2a653a3_19.lead = .yes ∧
      e.subject check_375cf2a653a3_19.lead = .yes ∧ frameMatches check_375cf2a653a3_19 e = .yes ∧ e.excepted = .no ∧
      found check_375cf2a653a3_19 e true = true ∧ found check_375cf2a653a3_19 e false = false :=
  support_iff check_375cf2a653a3_19 e
example : tests check_375cf2a653a3_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第十三条（节选）　重大灾情或者其他重大情况的调查，应当报自治区人民政府批准；
明确要求的主语或事项与履行记录
-/
def check_08ed4e88bc27_13 : Rule :=
  ⟨"重大灾情或者其他重大情况的调查，", .subject, "应当报自治区人民政府批准"⟩
theorem rule_08ed4e88bc27_13 (e : Evidence) :
    review check_08ed4e88bc27_13 e = .supports ↔ e.scope check_08ed4e88bc27_13.lead = .yes ∧
      e.subject check_08ed4e88bc27_13.lead = .yes ∧ frameMatches check_08ed4e88bc27_13 e = .yes ∧ e.excepted = .no ∧
      found check_08ed4e88bc27_13 e true = true ∧ found check_08ed4e88bc27_13 e false = false :=
  support_iff check_08ed4e88bc27_13 e
example : tests check_08ed4e88bc27_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第二十条（节选）　卫生健康、医疗保障等部门应当按照国家和自治区有关规定，逐步扩大老年人药品、诊疗项目和医疗服务设施范围、医用耗材基本医疗保险支付范围，完善农村和社区用药政策，满足老年人常见病、慢性病用药需求，并纳入基本医疗保险结算。
明确要求的主语或事项与履行记录
-/
def check_3a8c87355fcf_20 : Rule :=
  ⟨"卫生健康、医疗保障等部门", .subject, "应当按照国家和自治区有关规定，逐步扩大老年人药品、诊疗项目和医疗服务设施范围、医用耗材基本医疗保险支付范围，完善农村和社区用药政策，满足老年人常见病、慢性病用药需求，并纳入基本医疗保险结算"⟩
theorem rule_3a8c87355fcf_20 (e : Evidence) :
    review check_3a8c87355fcf_20 e = .supports ↔ e.scope check_3a8c87355fcf_20.lead = .yes ∧
      e.subject check_3a8c87355fcf_20.lead = .yes ∧ frameMatches check_3a8c87355fcf_20 e = .yes ∧ e.excepted = .no ∧
      found check_3a8c87355fcf_20 e true = true ∧ found check_3a8c87355fcf_20 e false = false :=
  support_iff check_3a8c87355fcf_20 e
example : tests check_3a8c87355fcf_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第十九条（节选）　对急危重症的，应当畅通绿色通道，及时救治。
明确要求的前件与履行记录
-/
def check_d13b2347e786_19 : Rule :=
  ⟨"对急危重症的，", .condition, "应当畅通绿色通道，及时救治"⟩
theorem rule_d13b2347e786_19 (e : Evidence) :
    review check_d13b2347e786_19 e = .supports ↔ e.scope check_d13b2347e786_19.lead = .yes ∧
      e.subject check_d13b2347e786_19.lead = .yes ∧ frameMatches check_d13b2347e786_19 e = .yes ∧ e.excepted = .no ∧
      found check_d13b2347e786_19 e true = true ∧ found check_d13b2347e786_19 e false = false :=
  support_iff check_d13b2347e786_19 e
example : tests check_d13b2347e786_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第二十二条（节选）　经宁夏商检机构检验出证的出口商品，外方提出索赔的，发货人应当及时向宁夏商检机构报告。
明确要求的前件与履行记录
-/
def check_f48e19602511_22 : Rule :=
  ⟨"经宁夏商检机构检验出证的出口商品，外方提出索赔的，发货人", .condition, "应当及时向宁夏商检机构报告"⟩
theorem rule_f48e19602511_22 (e : Evidence) :
    review check_f48e19602511_22 e = .supports ↔ e.scope check_f48e19602511_22.lead = .yes ∧
      e.subject check_f48e19602511_22.lead = .yes ∧ frameMatches check_f48e19602511_22 e = .yes ∧ e.excepted = .no ∧
      found check_f48e19602511_22 e true = true ∧ found check_f48e19602511_22 e false = false :=
  support_iff check_f48e19602511_22 e
example : tests check_f48e19602511_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第十四条（节选）　从事运营的，还应当喷涂经营单位名称；
明确要求的前件与履行记录
-/
def check_50e39f718b2e_14 : Rule :=
  ⟨"从事运营的，还", .condition, "应当喷涂经营单位名称"⟩
theorem rule_50e39f718b2e_14 (e : Evidence) :
    review check_50e39f718b2e_14 e = .supports ↔ e.scope check_50e39f718b2e_14.lead = .yes ∧
      e.subject check_50e39f718b2e_14.lead = .yes ∧ frameMatches check_50e39f718b2e_14 e = .yes ∧ e.excepted = .no ∧
      found check_50e39f718b2e_14 e true = true ∧ found check_50e39f718b2e_14 e false = false :=
  support_iff check_50e39f718b2e_14 e
example : tests check_50e39f718b2e_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第二十二条（节选）　机动车驾驶人应当自觉学习遵守道路交通安全法律、法规，接受公安机关交通管理部门或者其委托的组织举办的道路交通安全法律、法规、应急处置、交通事故案例警示教育等相关知识学习教育。
明确要求的主语或事项与履行记录
-/
def check_50e39f718b2e_22 : Rule :=
  ⟨"机动车驾驶人", .subject, "应当自觉学习遵守道路交通安全法律、法规，接受公安机关交通管理部门或者其委托的组织举办的道路交通安全法律、法规、应急处置、交通事故案例警示教育等相关知识学习教育"⟩
theorem rule_50e39f718b2e_22 (e : Evidence) :
    review check_50e39f718b2e_22 e = .supports ↔ e.scope check_50e39f718b2e_22.lead = .yes ∧
      e.subject check_50e39f718b2e_22.lead = .yes ∧ frameMatches check_50e39f718b2e_22 e = .yes ∧ e.excepted = .no ∧
      found check_50e39f718b2e_22 e true = true ∧ found check_50e39f718b2e_22 e false = false :=
  support_iff check_50e39f718b2e_22 e
example : tests check_50e39f718b2e_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第三十七条（节选）　车辆应当减速或者避让借道通行的行人；
明确要求的主语或事项与履行记录
-/
def check_50e39f718b2e_37 : Rule :=
  ⟨"车辆", .subject, "应当减速或者避让借道通行的行人"⟩
theorem rule_50e39f718b2e_37 (e : Evidence) :
    review check_50e39f718b2e_37 e = .supports ↔ e.scope check_50e39f718b2e_37.lead = .yes ∧
      e.subject check_50e39f718b2e_37.lead = .yes ∧ frameMatches check_50e39f718b2e_37 e = .yes ∧ e.excepted = .no ∧
      found check_50e39f718b2e_37 e true = true ∧ found check_50e39f718b2e_37 e false = false :=
  support_iff check_50e39f718b2e_37 e
example : tests check_50e39f718b2e_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第四条（节选）　非物质文化遗产保护、保存工作应当以社会主义核心价值观为引领，坚持保护为主、抢救第一、合理利用、传承发展的原则，注重非物质文化遗产的真实性、整体性和传承性，有利于增强中华民族的文化认同，有利于维护国家统一和民族团结，有利于促进社会和谐和高质量发展。
明确要求的主语或事项与履行记录
-/
def check_a37e4e8b3cfc_4 : Rule :=
  ⟨"非物质文化遗产保护、保存工作", .subject, "应当以社会主义核心价值观为引领，坚持保护为主、抢救第一、合理利用、传承发展的原则，注重非物质文化遗产的真实性、整体性和传承性，有利于增强中华民族的文化认同，有利于维护国家统一和民族团结，有利于促进社会和谐和高质量发展"⟩
theorem rule_a37e4e8b3cfc_4 (e : Evidence) :
    review check_a37e4e8b3cfc_4 e = .supports ↔ e.scope check_a37e4e8b3cfc_4.lead = .yes ∧
      e.subject check_a37e4e8b3cfc_4.lead = .yes ∧ frameMatches check_a37e4e8b3cfc_4 e = .yes ∧ e.excepted = .no ∧
      found check_a37e4e8b3cfc_4 e true = true ∧ found check_a37e4e8b3cfc_4 e false = false :=
  support_iff check_a37e4e8b3cfc_4 e
set_option maxRecDepth 4096 in
example : tests check_a37e4e8b3cfc_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第二十八条（节选）　食品安全风险监测结果表明可能存在食品安全隐患的，县级以上人民政府卫生健康部门应当及时将相关信息通报同级食品安全监督管理等部门，并报告本级人民政府和上级卫生健康部门。
明确要求的前件与履行记录
-/
def check_a1ca83c44c25_28 : Rule :=
  ⟨"食品安全风险监测结果表明可能存在食品安全隐患的，县级以上人民政府卫生健康部门", .condition, "应当及时将相关信息通报同级食品安全监督管理等部门，并报告本级人民政府和上级卫生健康部门"⟩
theorem rule_a1ca83c44c25_28 (e : Evidence) :
    review check_a1ca83c44c25_28 e = .supports ↔ e.scope check_a1ca83c44c25_28.lead = .yes ∧
      e.subject check_a1ca83c44c25_28.lead = .yes ∧ frameMatches check_a1ca83c44c25_28 e = .yes ∧ e.excepted = .no ∧
      found check_a1ca83c44c25_28 e true = true ∧ found check_a1ca83c44c25_28 e false = false :=
  support_iff check_a1ca83c44c25_28 e
example : tests check_a1ca83c44c25_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
