import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第三条（节选）　全面实施乡村振兴战略，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻新发展理念，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，统筹城乡、山川协调一体化发展，促进共同富裕。
主语或事项与履行记录
-/
def check_c19e42ea53c4_3 : Rule :=
  ⟨"全面实施乡村振兴战略，", .subject, "应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻新发展理念，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，统筹城乡、山川协调一体化发展，促进共同富裕"⟩
theorem rule_c19e42ea53c4_3 (e : Evidence) :
    review check_c19e42ea53c4_3 e = .supports ↔ e.scope check_c19e42ea53c4_3.lead = .yes ∧
      e.subject check_c19e42ea53c4_3.lead = .yes ∧ frameMatches check_c19e42ea53c4_3 e = .yes ∧ e.excepted = .no ∧
      found check_c19e42ea53c4_3 e true = true ∧ found check_c19e42ea53c4_3 e false = false :=
  support_iff check_c19e42ea53c4_3 e
example : tests check_c19e42ea53c4_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第二十条（节选）　乡（镇）人民政府、街道办事处负责本管辖区域内人口与计划生育工作，应当根据辖区人口规模配备人口与计划生育专职管理人员和技术服务人员，具体做好本辖区人口与计划生育工作。
主语或事项与履行记录
-/
def check_d5e54530b5b8_20 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处负责本管辖区域内人口与计划生育工作，", .subject, "应当根据辖区人口规模配备人口与计划生育专职管理人员和技术服务人员，具体做好本辖区人口与计划生育工作"⟩
theorem rule_d5e54530b5b8_20 (e : Evidence) :
    review check_d5e54530b5b8_20 e = .supports ↔ e.scope check_d5e54530b5b8_20.lead = .yes ∧
      e.subject check_d5e54530b5b8_20.lead = .yes ∧ frameMatches check_d5e54530b5b8_20 e = .yes ∧ e.excepted = .no ∧
      found check_d5e54530b5b8_20 e true = true ∧ found check_d5e54530b5b8_20 e false = false :=
  support_iff check_d5e54530b5b8_20 e
example : tests check_d5e54530b5b8_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第五十一条（节选）　乡（镇）人民政府、街道办事处和村（居）民委员会，应当公开生育登记服务、奖励扶助等相关情况，接受社会监督。
主语或事项与履行记录
-/
def check_d5e54530b5b8_51 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处和村（居）民委员会，", .subject, "应当公开生育登记服务、奖励扶助等相关情况，接受社会监督"⟩
theorem rule_d5e54530b5b8_51 (e : Evidence) :
    review check_d5e54530b5b8_51 e = .supports ↔ e.scope check_d5e54530b5b8_51.lead = .yes ∧
      e.subject check_d5e54530b5b8_51.lead = .yes ∧ frameMatches check_d5e54530b5b8_51 e = .yes ∧ e.excepted = .no ∧
      found check_d5e54530b5b8_51 e true = true ∧ found check_d5e54530b5b8_51 e false = false :=
  support_iff check_d5e54530b5b8_51 e
example : tests check_d5e54530b5b8_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第二十三条（节选）　用人单位招聘人才，应当出具营业执照或者其他相关资质证明文件。
主语或事项与履行记录
-/
def check_16809ba9a83b_23 : Rule :=
  ⟨"用人单位招聘人才，", .subject, "应当出具营业执照或者其他相关资质证明文件"⟩
theorem rule_16809ba9a83b_23 (e : Evidence) :
    review check_16809ba9a83b_23 e = .supports ↔ e.scope check_16809ba9a83b_23.lead = .yes ∧
      e.subject check_16809ba9a83b_23.lead = .yes ∧ frameMatches check_16809ba9a83b_23 e = .yes ∧ e.excepted = .no ∧
      found check_16809ba9a83b_23 e true = true ∧ found check_16809ba9a83b_23 e false = false :=
  support_iff check_16809ba9a83b_23 e
example : tests check_16809ba9a83b_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第五条（节选）　政府有关部门、其他国家机关、社会团体、企业事业单位和其他组织以及公民，应当支持人才资源开发工作。
主语或事项与履行记录
-/
def check_6375452b8989_5 : Rule :=
  ⟨"政府有关部门、其他国家机关、社会团体、企业事业单位和其他组织以及公民，", .subject, "应当支持人才资源开发工作"⟩
theorem rule_6375452b8989_5 (e : Evidence) :
    review check_6375452b8989_5 e = .supports ↔ e.scope check_6375452b8989_5.lead = .yes ∧
      e.subject check_6375452b8989_5.lead = .yes ∧ frameMatches check_6375452b8989_5 e = .yes ∧ e.excepted = .no ∧
      found check_6375452b8989_5 e true = true ∧ found check_6375452b8989_5 e false = false :=
  support_iff check_6375452b8989_5 e
example : tests check_6375452b8989_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第二条（节选）　常务委员会组成人员履行职责、开展工作，应当遵守本守则。
主语或事项与履行记录
-/
def check_f1655069e720_2 : Rule :=
  ⟨"常务委员会组成人员履行职责、开展工作，", .subject, "应当遵守本守则"⟩
theorem rule_f1655069e720_2 (e : Evidence) :
    review check_f1655069e720_2 e = .supports ↔ e.scope check_f1655069e720_2.lead = .yes ∧
      e.subject check_f1655069e720_2.lead = .yes ∧ frameMatches check_f1655069e720_2 e = .yes ∧ e.excepted = .no ∧
      found check_f1655069e720_2 e true = true ∧ found check_f1655069e720_2 e false = false :=
  support_iff check_f1655069e720_2 e
example : tests check_f1655069e720_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第十条（节选）　常务委员会组成人员应当持续加强履职学习，认真参加常务委员会安排的专题学习和其他学习，坚持学以致用、学用结合，不断提高履职能力和本领。
主语或事项与履行记录
-/
def check_f1655069e720_10 : Rule :=
  ⟨"常务委员会组成人员", .subject, "应当持续加强履职学习，认真参加常务委员会安排的专题学习和其他学习，坚持学以致用、学用结合，不断提高履职能力和本领"⟩
theorem rule_f1655069e720_10 (e : Evidence) :
    review check_f1655069e720_10 e = .supports ↔ e.scope check_f1655069e720_10.lead = .yes ∧
      e.subject check_f1655069e720_10.lead = .yes ∧ frameMatches check_f1655069e720_10 e = .yes ∧ e.excepted = .no ∧
      found check_f1655069e720_10 e true = true ∧ found check_f1655069e720_10 e false = false :=
  support_iff check_f1655069e720_10 e
example : tests check_f1655069e720_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第十四条（节选）　常务委员会组成人员在常务委员会的各种会议上，应当遵守议事规则和其他有关规定。
主语或事项与履行记录
-/
def check_f1655069e720_14 : Rule :=
  ⟨"常务委员会组成人员在常务委员会的各种会议上，", .subject, "应当遵守议事规则和其他有关规定"⟩
theorem rule_f1655069e720_14 (e : Evidence) :
    review check_f1655069e720_14 e = .supports ↔ e.scope check_f1655069e720_14.lead = .yes ∧
      e.subject check_f1655069e720_14.lead = .yes ∧ frameMatches check_f1655069e720_14 e = .yes ∧ e.excepted = .no ∧
      found check_f1655069e720_14 e true = true ∧ found check_f1655069e720_14 e false = false :=
  support_iff check_f1655069e720_14 e
example : tests check_f1655069e720_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第十六条（节选）　常务委员会组成人员在常务委员会会议的全体会议、联组会议和分组会议上的发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_f1655069e720_16 : Rule :=
  ⟨"常务委员会组成人员在常务委员会会议的全体会议、联组会议和分组会议上的发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_f1655069e720_16 (e : Evidence) :
    review check_f1655069e720_16 e = .supports ↔ e.scope check_f1655069e720_16.lead = .yes ∧
      e.subject check_f1655069e720_16.lead = .yes ∧ frameMatches check_f1655069e720_16 e = .yes ∧ e.excepted = .no ∧
      found check_f1655069e720_16 e true = true ∧ found check_f1655069e720_16 e false = false :=
  support_iff check_f1655069e720_16 e
example : tests check_f1655069e720_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会议日程，提高议事质量和效率。
主语或事项与履行记录
-/
def check_aff1184042ef_5 : Rule :=
  ⟨"常务委员会举行会议，", .subject, "应当合理安排会议日程，提高议事质量和效率"⟩
theorem rule_aff1184042ef_5 (e : Evidence) :
    review check_aff1184042ef_5 e = .supports ↔ e.scope check_aff1184042ef_5.lead = .yes ∧
      e.subject check_aff1184042ef_5.lead = .yes ∧ frameMatches check_aff1184042ef_5 e = .yes ∧ e.excepted = .no ∧
      found check_aff1184042ef_5 e true = true ∧ found check_aff1184042ef_5 e false = false :=
  support_iff check_aff1184042ef_5 e
example : tests check_aff1184042ef_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第二十条（节选）　向常务委员会提出议案，应当以书面形式，一事一案，写明案由、案据和解决方案。
主语或事项与履行记录
-/
def check_aff1184042ef_20 : Rule :=
  ⟨"向常务委员会提出议案，", .subject, "应当以书面形式，一事一案，写明案由、案据和解决方案"⟩
theorem rule_aff1184042ef_20 (e : Evidence) :
    review check_aff1184042ef_20 e = .supports ↔ e.scope check_aff1184042ef_20.lead = .yes ∧
      e.subject check_aff1184042ef_20.lead = .yes ∧ frameMatches check_aff1184042ef_20 e = .yes ∧ e.excepted = .no ∧
      found check_aff1184042ef_20 e true = true ∧ found check_aff1184042ef_20 e false = false :=
  support_iff check_aff1184042ef_20 e
example : tests check_aff1184042ef_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第四十条（节选）　常务委员会组成人员在常务委员会会议上的发言，应当围绕会议审议的议题进行。
主语或事项与履行记录
-/
def check_aff1184042ef_40 : Rule :=
  ⟨"常务委员会组成人员在常务委员会会议上的发言，", .subject, "应当围绕会议审议的议题进行"⟩
theorem rule_aff1184042ef_40 (e : Evidence) :
    review check_aff1184042ef_40 e = .supports ↔ e.scope check_aff1184042ef_40.lead = .yes ∧
      e.subject check_aff1184042ef_40.lead = .yes ∧ frameMatches check_aff1184042ef_40 e = .yes ∧ e.excepted = .no ∧
      found check_aff1184042ef_40 e true = true ∧ found check_aff1184042ef_40 e false = false :=
  support_iff check_aff1184042ef_40 e
example : tests check_aff1184042ef_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第十五条（节选）　专职人民调解员，事业单位和行业性、专业性等人民调解委员会的调解员，一般应当具有相关专业知识或者工作经验。
主语或事项与履行记录
-/
def check_ccf5c4647fde_15 : Rule :=
  ⟨"专职人民调解员，事业单位和行业性、专业性等人民调解委员会的调解员，一般", .subject, "应当具有相关专业知识或者工作经验"⟩
theorem rule_ccf5c4647fde_15 (e : Evidence) :
    review check_ccf5c4647fde_15 e = .supports ↔ e.scope check_ccf5c4647fde_15.lead = .yes ∧
      e.subject check_ccf5c4647fde_15.lead = .yes ∧ frameMatches check_ccf5c4647fde_15 e = .yes ∧ e.excepted = .no ∧
      found check_ccf5c4647fde_15 e true = true ∧ found check_ccf5c4647fde_15 e false = false :=
  support_iff check_ccf5c4647fde_15 e
example : tests check_ccf5c4647fde_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第五十七条（节选）　对同一检查对象的多个检查事项，应当合并或者纳入跨部门联合检查范围。
主语或事项与履行记录
-/
def check_5c38f80eb4a8_57 : Rule :=
  ⟨"对同一检查对象的多个检查事项，", .subject, "应当合并或者纳入跨部门联合检查范围"⟩
theorem rule_5c38f80eb4a8_57 (e : Evidence) :
    review check_5c38f80eb4a8_57 e = .supports ↔ e.scope check_5c38f80eb4a8_57.lead = .yes ∧
      e.subject check_5c38f80eb4a8_57.lead = .yes ∧ frameMatches check_5c38f80eb4a8_57 e = .yes ∧ e.excepted = .no ∧
      found check_5c38f80eb4a8_57 e true = true ∧ found check_5c38f80eb4a8_57 e false = false :=
  support_iff check_5c38f80eb4a8_57 e
example : tests check_5c38f80eb4a8_57 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第四十六条（节选）　新建、改建、扩建居住小区，应当按照国家有关规定，同步规划、设计、建设用于居民日常健身的配套体育场地设施。
主语或事项与履行记录
-/
def check_d998ad322815_46 : Rule :=
  ⟨"新建、改建、扩建居住小区，", .subject, "应当按照国家有关规定，同步规划、设计、建设用于居民日常健身的配套体育场地设施"⟩
theorem rule_d998ad322815_46 (e : Evidence) :
    review check_d998ad322815_46 e = .supports ↔ e.scope check_d998ad322815_46.lead = .yes ∧
      e.subject check_d998ad322815_46.lead = .yes ∧ frameMatches check_d998ad322815_46 e = .yes ∧ e.excepted = .no ∧
      found check_d998ad322815_46 e true = true ∧ found check_d998ad322815_46 e false = false :=
  support_iff check_d998ad322815_46 e
example : tests check_d998ad322815_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第十条（节选）　供热工程的勘察、设计、施工、监理，应当由具有相应资质的单位承担，并执行国家和自治区有关技术标准和规范。
主语或事项与履行记录
-/
def check_99fc5d1f9424_10 : Rule :=
  ⟨"供热工程的勘察、设计、施工、监理，", .subject, "应当由具有相应资质的单位承担，并执行国家和自治区有关技术标准和规范"⟩
theorem rule_99fc5d1f9424_10 (e : Evidence) :
    review check_99fc5d1f9424_10 e = .supports ↔ e.scope check_99fc5d1f9424_10.lead = .yes ∧
      e.subject check_99fc5d1f9424_10.lead = .yes ∧ frameMatches check_99fc5d1f9424_10 e = .yes ∧ e.excepted = .no ∧
      found check_99fc5d1f9424_10 e true = true ∧ found check_99fc5d1f9424_10 e false = false :=
  support_iff check_99fc5d1f9424_10 e
example : tests check_99fc5d1f9424_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第三十三条（节选）　设区的市、县（市、区）人民政府应当推行供热计量收费。
主语或事项与履行记录
-/
def check_99fc5d1f9424_33 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", .subject, "应当推行供热计量收费"⟩
theorem rule_99fc5d1f9424_33 (e : Evidence) :
    review check_99fc5d1f9424_33 e = .supports ↔ e.scope check_99fc5d1f9424_33.lead = .yes ∧
      e.subject check_99fc5d1f9424_33.lead = .yes ∧ frameMatches check_99fc5d1f9424_33 e = .yes ∧ e.excepted = .no ∧
      found check_99fc5d1f9424_33 e true = true ∧ found check_99fc5d1f9424_33 e false = false :=
  support_iff check_99fc5d1f9424_33 e
example : tests check_99fc5d1f9424_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第四十五条（节选）　设区的市、县（市、区）人民政府对享受城镇最低生活保障待遇的居民和其他特殊困难群体，应当给予供热补贴。
主语或事项与履行记录
-/
def check_99fc5d1f9424_45 : Rule :=
  ⟨"设区的市、县（市、区）人民政府对享受城镇最低生活保障待遇的居民和其他特殊困难群体，", .subject, "应当给予供热补贴"⟩
theorem rule_99fc5d1f9424_45 (e : Evidence) :
    review check_99fc5d1f9424_45 e = .supports ↔ e.scope check_99fc5d1f9424_45.lead = .yes ∧
      e.subject check_99fc5d1f9424_45.lead = .yes ∧ frameMatches check_99fc5d1f9424_45 e = .yes ∧ e.excepted = .no ∧
      found check_99fc5d1f9424_45 e true = true ∧ found check_99fc5d1f9424_45 e false = false :=
  support_iff check_99fc5d1f9424_45 e
example : tests check_99fc5d1f9424_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第二十八条（节选）　消费者要求解决消费争议，应当提供购买商品或者接受服务的实物、购货凭证、服务单据或者有关证据。
主语或事项与履行记录
-/
def check_3bcca7453f14_28 : Rule :=
  ⟨"消费者要求解决消费争议，", .subject, "应当提供购买商品或者接受服务的实物、购货凭证、服务单据或者有关证据"⟩
theorem rule_3bcca7453f14_28 (e : Evidence) :
    review check_3bcca7453f14_28 e = .supports ↔ e.scope check_3bcca7453f14_28.lead = .yes ∧
      e.subject check_3bcca7453f14_28.lead = .yes ∧ frameMatches check_3bcca7453f14_28 e = .yes ∧ e.excepted = .no ∧
      found check_3bcca7453f14_28 e true = true ∧ found check_3bcca7453f14_28 e false = false :=
  support_iff check_3bcca7453f14_28 e
example : tests check_3bcca7453f14_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第十八条（节选）　在公路上行驶的车辆的轴载质量应当符合公路工程技术标准要求。
主语或事项与履行记录
-/
def check_1db3dfbe6d54_18 : Rule :=
  ⟨"在公路上行驶的车辆的轴载质量", .subject, "应当符合公路工程技术标准要求"⟩
theorem rule_1db3dfbe6d54_18 (e : Evidence) :
    review check_1db3dfbe6d54_18 e = .supports ↔ e.scope check_1db3dfbe6d54_18.lead = .yes ∧
      e.subject check_1db3dfbe6d54_18.lead = .yes ∧ frameMatches check_1db3dfbe6d54_18 e = .yes ∧ e.excepted = .no ∧
      found check_1db3dfbe6d54_18 e true = true ∧ found check_1db3dfbe6d54_18 e false = false :=
  support_iff check_1db3dfbe6d54_18 e
example : tests check_1db3dfbe6d54_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第二十九条（节选）　农村物流场站设施和信息系统建设，应当与农村公路规划、建设相互衔接，逐步实现多站合一、资源共享。
主语或事项与履行记录
-/
def check_3fc55f51e8dd_29 : Rule :=
  ⟨"农村物流场站设施和信息系统建设，", .subject, "应当与农村公路规划、建设相互衔接，逐步实现多站合一、资源共享"⟩
theorem rule_3fc55f51e8dd_29 (e : Evidence) :
    review check_3fc55f51e8dd_29 e = .supports ↔ e.scope check_3fc55f51e8dd_29.lead = .yes ∧
      e.subject check_3fc55f51e8dd_29.lead = .yes ∧ frameMatches check_3fc55f51e8dd_29 e = .yes ∧ e.excepted = .no ∧
      found check_3fc55f51e8dd_29 e true = true ∧ found check_3fc55f51e8dd_29 e false = false :=
  support_iff check_3fc55f51e8dd_29 e
example : tests check_3fc55f51e8dd_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第四条（节选）　订立承包合同，必须遵守法律、法规和国家有关规定，符合集体经济组织章程或者村民大会、村民代表大会决议，兼顾国家、集体和个人利益，遵守平等互利、协商一致、诚实信用的原则。
主语或事项与履行记录
-/
def check_5a3e4f3f5065_4 : Rule :=
  ⟨"订立承包合同，", .subject, "必须遵守法律、法规和国家有关规定，符合集体经济组织章程或者村民大会、村民代表大会决议，兼顾国家、集体和个人利益，遵守平等互利、协商一致、诚实信用的原则"⟩
theorem rule_5a3e4f3f5065_4 (e : Evidence) :
    review check_5a3e4f3f5065_4 e = .supports ↔ e.scope check_5a3e4f3f5065_4.lead = .yes ∧
      e.subject check_5a3e4f3f5065_4.lead = .yes ∧ frameMatches check_5a3e4f3f5065_4 e = .yes ∧ e.excepted = .no ∧
      found check_5a3e4f3f5065_4 e true = true ∧ found check_5a3e4f3f5065_4 e false = false :=
  support_iff check_5a3e4f3f5065_4 e
example : tests check_5a3e4f3f5065_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第二十四条（节选）　仲裁委员会作出裁决，应当制作仲裁裁决书。
主语或事项与履行记录
-/
def check_5a3e4f3f5065_24 : Rule :=
  ⟨"仲裁委员会作出裁决，", .subject, "应当制作仲裁裁决书"⟩
theorem rule_5a3e4f3f5065_24 (e : Evidence) :
    review check_5a3e4f3f5065_24 e = .supports ↔ e.scope check_5a3e4f3f5065_24.lead = .yes ∧
      e.subject check_5a3e4f3f5065_24.lead = .yes ∧ frameMatches check_5a3e4f3f5065_24 e = .yes ∧ e.excepted = .no ∧
      found check_5a3e4f3f5065_24 e true = true ∧ found check_5a3e4f3f5065_24 e false = false :=
  support_iff check_5a3e4f3f5065_24 e
example : tests check_5a3e4f3f5065_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第二十三条（节选）　产生工业固体废物的单位在确定生产计划时应当综合考虑固体废物综合利用量，逐步消纳工业固体废物历史堆存量，提升工业固体废物综合利用水平，提高资源综合利用效率，达到自治区规定的工业固体废物综合利用目标。
办理场合与履行记录
-/
def check_81eb94a0b204_23 : Rule :=
  ⟨"产生工业固体废物的单位在确定生产计划时", .event, "应当综合考虑固体废物综合利用量，逐步消纳工业固体废物历史堆存量，提升工业固体废物综合利用水平，提高资源综合利用效率，达到自治区规定的工业固体废物综合利用目标"⟩
theorem rule_81eb94a0b204_23 (e : Evidence) :
    review check_81eb94a0b204_23 e = .supports ↔ e.scope check_81eb94a0b204_23.lead = .yes ∧
      e.subject check_81eb94a0b204_23.lead = .yes ∧ frameMatches check_81eb94a0b204_23 e = .yes ∧ e.excepted = .no ∧
      found check_81eb94a0b204_23 e true = true ∧ found check_81eb94a0b204_23 e false = false :=
  support_iff check_81eb94a0b204_23 e
example : tests check_81eb94a0b204_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第十一条（节选）　制定和修改国土空间规划应当坚持生态优先、绿色发展，区域协调、城乡融合，因地制宜、彰显特色的原则，科学划定落实耕地和永久基本农田、生态保护红线、城镇开发边界，统筹布局农业、生态、城镇等功能空间，提升国土空间开发保护质量和效率。
主语或事项与履行记录
-/
def check_2621b1950e60_11 : Rule :=
  ⟨"制定和修改国土空间规划", .subject, "应当坚持生态优先、绿色发展，区域协调、城乡融合，因地制宜、彰显特色的原则，科学划定落实耕地和永久基本农田、生态保护红线、城镇开发边界，统筹布局农业、生态、城镇等功能空间，提升国土空间开发保护质量和效率"⟩
theorem rule_2621b1950e60_11 (e : Evidence) :
    review check_2621b1950e60_11 e = .supports ↔ e.scope check_2621b1950e60_11.lead = .yes ∧
      e.subject check_2621b1950e60_11.lead = .yes ∧ frameMatches check_2621b1950e60_11 e = .yes ∧ e.excepted = .no ∧
      found check_2621b1950e60_11 e true = true ∧ found check_2621b1950e60_11 e false = false :=
  support_iff check_2621b1950e60_11 e
example : tests check_2621b1950e60_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第二十二条（节选）　农业开发用地中的非农业建设用地，应当按照建设用地的审批程序和权限另行报批。
主语或事项与履行记录
-/
def check_ff1f1d0a0ad6_22 : Rule :=
  ⟨"农业开发用地中的非农业建设用地，", .subject, "应当按照建设用地的审批程序和权限另行报批"⟩
theorem rule_ff1f1d0a0ad6_22 (e : Evidence) :
    review check_ff1f1d0a0ad6_22 e = .supports ↔ e.scope check_ff1f1d0a0ad6_22.lead = .yes ∧
      e.subject check_ff1f1d0a0ad6_22.lead = .yes ∧ frameMatches check_ff1f1d0a0ad6_22 e = .yes ∧ e.excepted = .no ∧
      found check_ff1f1d0a0ad6_22 e true = true ∧ found check_ff1f1d0a0ad6_22 e false = false :=
  support_iff check_ff1f1d0a0ad6_22 e
example : tests check_ff1f1d0a0ad6_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第三十三条（节选）　开发利用地下空间，应当符合国土空间规划要求，依法取得地下空间建设用地使用权。
主语或事项与履行记录
-/
def check_ff1f1d0a0ad6_33 : Rule :=
  ⟨"开发利用地下空间，", .subject, "应当符合国土空间规划要求，依法取得地下空间建设用地使用权"⟩
theorem rule_ff1f1d0a0ad6_33 (e : Evidence) :
    review check_ff1f1d0a0ad6_33 e = .supports ↔ e.scope check_ff1f1d0a0ad6_33.lead = .yes ∧
      e.subject check_ff1f1d0a0ad6_33.lead = .yes ∧ frameMatches check_ff1f1d0a0ad6_33 e = .yes ∧ e.excepted = .no ∧
      found check_ff1f1d0a0ad6_33 e true = true ∧ found check_ff1f1d0a0ad6_33 e false = false :=
  support_iff check_ff1f1d0a0ad6_33 e
example : tests check_ff1f1d0a0ad6_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第十七条（节选）　市、县人民政府应当建立房地产开发建设用地收购储备制度。
主语或事项与履行记录
-/
def check_e556c6cd0450_17 : Rule :=
  ⟨"市、县人民政府", .subject, "应当建立房地产开发建设用地收购储备制度"⟩
theorem rule_e556c6cd0450_17 (e : Evidence) :
    review check_e556c6cd0450_17 e = .supports ↔ e.scope check_e556c6cd0450_17.lead = .yes ∧
      e.subject check_e556c6cd0450_17.lead = .yes ∧ frameMatches check_e556c6cd0450_17 e = .yes ∧ e.excepted = .no ∧
      found check_e556c6cd0450_17 e true = true ∧ found check_e556c6cd0450_17 e false = false :=
  support_iff check_e556c6cd0450_17 e
example : tests check_e556c6cd0450_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第十五条（节选）　城市工程建设项目的附属绿化工程，应当由建设单位在工程建设项目主体工程投入使用后的第二个绿化季节内完成。
主语或事项与履行记录
-/
def check_b31bf001f97b_15 : Rule :=
  ⟨"城市工程建设项目的附属绿化工程，", .subject, "应当由建设单位在工程建设项目主体工程投入使用后的第二个绿化季节内完成"⟩
theorem rule_b31bf001f97b_15 (e : Evidence) :
    review check_b31bf001f97b_15 e = .supports ↔ e.scope check_b31bf001f97b_15.lead = .yes ∧
      e.subject check_b31bf001f97b_15.lead = .yes ∧ frameMatches check_b31bf001f97b_15 e = .yes ∧ e.excepted = .no ∧
      found check_b31bf001f97b_15 e true = true ∧ found check_b31bf001f97b_15 e false = false :=
  support_iff check_b31bf001f97b_15 e
example : tests check_b31bf001f97b_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第二十四条（节选）　在城市的公共绿地内开设商业、服务摊点，应当持营业执照，在公共绿地管理单位指定的地点从事经营活动，并遵守公共绿地和市场监督管理的规定。
主语或事项与履行记录
-/
def check_b31bf001f97b_24 : Rule :=
  ⟨"在城市的公共绿地内开设商业、服务摊点，", .subject, "应当持营业执照，在公共绿地管理单位指定的地点从事经营活动，并遵守公共绿地和市场监督管理的规定"⟩
theorem rule_b31bf001f97b_24 (e : Evidence) :
    review check_b31bf001f97b_24 e = .supports ↔ e.scope check_b31bf001f97b_24.lead = .yes ∧
      e.subject check_b31bf001f97b_24.lead = .yes ∧ frameMatches check_b31bf001f97b_24 e = .yes ∧ e.excepted = .no ∧
      found check_b31bf001f97b_24 e true = true ∧ found check_b31bf001f97b_24 e false = false :=
  support_iff check_b31bf001f97b_24 e
example : tests check_b31bf001f97b_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第八条（节选）　地下管线行业主管部门编制的专项规划，应当符合地下管线综合规划和综合管廊建设专项规划。
主语或事项与履行记录
-/
def check_fbf0b50c0bdb_8 : Rule :=
  ⟨"地下管线行业主管部门编制的专项规划，", .subject, "应当符合地下管线综合规划和综合管廊建设专项规划"⟩
theorem rule_fbf0b50c0bdb_8 (e : Evidence) :
    review check_fbf0b50c0bdb_8 e = .supports ↔ e.scope check_fbf0b50c0bdb_8.lead = .yes ∧
      e.subject check_fbf0b50c0bdb_8.lead = .yes ∧ frameMatches check_fbf0b50c0bdb_8 e = .yes ∧ e.excepted = .no ∧
      found check_fbf0b50c0bdb_8 e true = true ∧ found check_fbf0b50c0bdb_8 e false = false :=
  support_iff check_fbf0b50c0bdb_8 e
example : tests check_fbf0b50c0bdb_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第三条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织、其他组织和公民，应当尊重并保障妇女的合法权益。
主语或事项与履行记录
-/
def check_16696bd43dac_3 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织、其他组织和公民，", .subject, "应当尊重并保障妇女的合法权益"⟩
theorem rule_16696bd43dac_3 (e : Evidence) :
    review check_16696bd43dac_3 e = .supports ↔ e.scope check_16696bd43dac_3.lead = .yes ∧
      e.subject check_16696bd43dac_3.lead = .yes ∧ frameMatches check_16696bd43dac_3 e = .yes ∧ e.excepted = .no ∧
      found check_16696bd43dac_3 e true = true ∧ found check_16696bd43dac_3 e false = false :=
  support_iff check_16696bd43dac_3 e
example : tests check_16696bd43dac_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第五条（节选）　各宗教应当坚持中国化方向，以社会主义核心价值观为引领，在保持基本信仰、核心教义的前提下，促进教义教规、管理制度、礼仪习俗、行为规范与中华优秀传统文化相融合、与社会主义社会相适应。
主语或事项与履行记录
-/
def check_cb084507879e_5 : Rule :=
  ⟨"各宗教", .subject, "应当坚持中国化方向，以社会主义核心价值观为引领，在保持基本信仰、核心教义的前提下，促进教义教规、管理制度、礼仪习俗、行为规范与中华优秀传统文化相融合、与社会主义社会相适应"⟩
theorem rule_cb084507879e_5 (e : Evidence) :
    review check_cb084507879e_5 e = .supports ↔ e.scope check_cb084507879e_5.lead = .yes ∧
      e.subject check_cb084507879e_5.lead = .yes ∧ frameMatches check_cb084507879e_5 e = .yes ∧ e.excepted = .no ∧
      found check_cb084507879e_5 e true = true ∧ found check_cb084507879e_5 e false = false :=
  support_iff check_cb084507879e_5 e
example : tests check_cb084507879e_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第六十三条（节选）　宗教团体、宗教院校、宗教活动场所应当按照规定为宗教教职人员办理社会保险登记。
主语或事项与履行记录
-/
def check_cb084507879e_63 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所", .subject, "应当按照规定为宗教教职人员办理社会保险登记"⟩
theorem rule_cb084507879e_63 (e : Evidence) :
    review check_cb084507879e_63 e = .supports ↔ e.scope check_cb084507879e_63.lead = .yes ∧
      e.subject check_cb084507879e_63.lead = .yes ∧ frameMatches check_cb084507879e_63 e = .yes ∧ e.excepted = .no ∧
      found check_cb084507879e_63 e true = true ∧ found check_cb084507879e_63 e false = false :=
  support_iff check_cb084507879e_63 e
example : tests check_cb084507879e_63 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第二十八条（节选）　包装销售农产品的单位或者个人，应当对其销售农产品的包装和标识的内容负责。
主语或事项与履行记录
-/
def check_06422e514f3a_28 : Rule :=
  ⟨"包装销售农产品的单位或者个人，", .subject, "应当对其销售农产品的包装和标识的内容负责"⟩
theorem rule_06422e514f3a_28 (e : Evidence) :
    review check_06422e514f3a_28 e = .supports ↔ e.scope check_06422e514f3a_28.lead = .yes ∧
      e.subject check_06422e514f3a_28.lead = .yes ∧ frameMatches check_06422e514f3a_28 e = .yes ∧ e.excepted = .no ∧
      found check_06422e514f3a_28 e true = true ∧ found check_06422e514f3a_28 e false = false :=
  support_iff check_06422e514f3a_28 e
example : tests check_06422e514f3a_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第三十二条（节选）　通过绿色食品、有机农产品和地理标志等认证或者登记保护的农产品，应当在其产品或者包装上使用相应的标志。
主语或事项与履行记录
-/
def check_06422e514f3a_32 : Rule :=
  ⟨"通过绿色食品、有机农产品和地理标志等认证或者登记保护的农产品，", .subject, "应当在其产品或者包装上使用相应的标志"⟩
theorem rule_06422e514f3a_32 (e : Evidence) :
    review check_06422e514f3a_32 e = .supports ↔ e.scope check_06422e514f3a_32.lead = .yes ∧
      e.subject check_06422e514f3a_32.lead = .yes ∧ frameMatches check_06422e514f3a_32 e = .yes ∧ e.excepted = .no ∧
      found check_06422e514f3a_32 e true = true ∧ found check_06422e514f3a_32 e false = false :=
  support_iff check_06422e514f3a_32 e
example : tests check_06422e514f3a_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第九条（节选）　常务委员会行使监督职权的情况，应当向本级人民代表大会报告，接受监督。
主语或事项与履行记录
-/
def check_b4591d5a5cb1_9 : Rule :=
  ⟨"常务委员会行使监督职权的情况，", .subject, "应当向本级人民代表大会报告，接受监督"⟩
theorem rule_b4591d5a5cb1_9 (e : Evidence) :
    review check_b4591d5a5cb1_9 e = .supports ↔ e.scope check_b4591d5a5cb1_9.lead = .yes ∧
      e.subject check_b4591d5a5cb1_9.lead = .yes ∧ frameMatches check_b4591d5a5cb1_9 e = .yes ∧ e.excepted = .no ∧
      found check_b4591d5a5cb1_9 e true = true ∧ found check_b4591d5a5cb1_9 e false = false :=
  support_iff check_b4591d5a5cb1_9 e
example : tests check_b4591d5a5cb1_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第十六条（节选）　人民政府、监察委员会、人民法院和人民检察院，应当协助、配合视察和专题调查研究活动。
主语或事项与履行记录
-/
def check_b4591d5a5cb1_16 : Rule :=
  ⟨"人民政府、监察委员会、人民法院和人民检察院，", .subject, "应当协助、配合视察和专题调查研究活动"⟩
theorem rule_b4591d5a5cb1_16 (e : Evidence) :
    review check_b4591d5a5cb1_16 e = .supports ↔ e.scope check_b4591d5a5cb1_16.lead = .yes ∧
      e.subject check_b4591d5a5cb1_16.lead = .yes ∧ frameMatches check_b4591d5a5cb1_16 e = .yes ∧ e.excepted = .no ∧
      found check_b4591d5a5cb1_16 e true = true ∧ found check_b4591d5a5cb1_16 e false = false :=
  support_iff check_b4591d5a5cb1_16 e
example : tests check_b4591d5a5cb1_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第十六条（节选）　城市出售的经济适用住房，应当优先优惠出售给住房困难的教师。
主语或事项与履行记录
-/
def check_0b1039559448_16 : Rule :=
  ⟨"城市出售的经济适用住房，", .subject, "应当优先优惠出售给住房困难的教师"⟩
theorem rule_0b1039559448_16 (e : Evidence) :
    review check_0b1039559448_16 e = .supports ↔ e.scope check_0b1039559448_16.lead = .yes ∧
      e.subject check_0b1039559448_16.lead = .yes ∧ frameMatches check_0b1039559448_16 e = .yes ∧ e.excepted = .no ∧
      found check_0b1039559448_16 e true = true ∧ found check_0b1039559448_16 e false = false :=
  support_iff check_0b1039559448_16 e
example : tests check_0b1039559448_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第三十三条（节选）　街道设有村民委员会的，街道办事处履行本办法规定的应当由乡镇人民政府履行的职责。
前件与履行记录
-/
def check_9726ff218fbc_33 : Rule :=
  ⟨"街道设有村民委员会的，街道办事处履行本办法规定的", .condition, "应当由乡镇人民政府履行的职责"⟩
theorem rule_9726ff218fbc_33 (e : Evidence) :
    review check_9726ff218fbc_33 e = .supports ↔ e.scope check_9726ff218fbc_33.lead = .yes ∧
      e.subject check_9726ff218fbc_33.lead = .yes ∧ frameMatches check_9726ff218fbc_33 e = .yes ∧ e.excepted = .no ∧
      found check_9726ff218fbc_33 e true = true ∧ found check_9726ff218fbc_33 e false = false :=
  support_iff check_9726ff218fbc_33 e
example : tests check_9726ff218fbc_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第十七条（节选）　报考高中以上阶段教育的残疾人考生，应当降低一个分数段录取。
主语或事项与履行记录
-/
def check_fba39083c630_17 : Rule :=
  ⟨"报考高中以上阶段教育的残疾人考生，", .subject, "应当降低一个分数段录取"⟩
theorem rule_fba39083c630_17 (e : Evidence) :
    review check_fba39083c630_17 e = .supports ↔ e.scope check_fba39083c630_17.lead = .yes ∧
      e.subject check_fba39083c630_17.lead = .yes ∧ frameMatches check_fba39083c630_17 e = .yes ∧ e.excepted = .no ∧
      found check_fba39083c630_17 e true = true ∧ found check_fba39083c630_17 e false = false :=
  support_iff check_fba39083c630_17 e
example : tests check_fba39083c630_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第十四条（节选）　水土流失治理应当与开发利用水土资源、发展生产相结合，注重生态、经济和社会效益，因地制宜，有计划地对水土流失进行综合治理。
主语或事项与履行记录
-/
def check_3d1da0e2e8d2_14 : Rule :=
  ⟨"水土流失治理", .subject, "应当与开发利用水土资源、发展生产相结合，注重生态、经济和社会效益，因地制宜，有计划地对水土流失进行综合治理"⟩
theorem rule_3d1da0e2e8d2_14 (e : Evidence) :
    review check_3d1da0e2e8d2_14 e = .supports ↔ e.scope check_3d1da0e2e8d2_14.lead = .yes ∧
      e.subject check_3d1da0e2e8d2_14.lead = .yes ∧ frameMatches check_3d1da0e2e8d2_14 e = .yes ∧ e.excepted = .no ∧
      found check_3d1da0e2e8d2_14 e true = true ∧ found check_3d1da0e2e8d2_14 e false = false :=
  support_iff check_3d1da0e2e8d2_14 e
example : tests check_3d1da0e2e8d2_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第十九条（节选）　开发利用地表水应当兼顾地区之间的利益，有计划的建设蓄水工程，充分发挥供水、灌溉、防洪、发电、渔业、航运、旅游和生态等水资源综合效益。
主语或事项与履行记录
-/
def check_0422c44dafe8_19 : Rule :=
  ⟨"开发利用地表水", .subject, "应当兼顾地区之间的利益，有计划的建设蓄水工程，充分发挥供水、灌溉、防洪、发电、渔业、航运、旅游和生态等水资源综合效益"⟩
theorem rule_0422c44dafe8_19 (e : Evidence) :
    review check_0422c44dafe8_19 e = .supports ↔ e.scope check_0422c44dafe8_19.lead = .yes ∧
      e.subject check_0422c44dafe8_19.lead = .yes ∧ frameMatches check_0422c44dafe8_19 e = .yes ∧ e.excepted = .no ∧
      found check_0422c44dafe8_19 e true = true ∧ found check_0422c44dafe8_19 e false = false :=
  support_iff check_0422c44dafe8_19 e
example : tests check_0422c44dafe8_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第二十九条（节选）　经鉴定失去使用价值的水井，井权人应当按照水利工程技术规范的要求，在县级以上人民政府水行政主管部门派人现场监督指导下封填。
主语或事项与履行记录
-/
def check_0422c44dafe8_29 : Rule :=
  ⟨"经鉴定失去使用价值的水井，井权人", .subject, "应当按照水利工程技术规范的要求，在县级以上人民政府水行政主管部门派人现场监督指导下封填"⟩
theorem rule_0422c44dafe8_29 (e : Evidence) :
    review check_0422c44dafe8_29 e = .supports ↔ e.scope check_0422c44dafe8_29.lead = .yes ∧
      e.subject check_0422c44dafe8_29.lead = .yes ∧ frameMatches check_0422c44dafe8_29 e = .yes ∧ e.excepted = .no ∧
      found check_0422c44dafe8_29 e true = true ∧ found check_0422c44dafe8_29 e false = false :=
  support_iff check_0422c44dafe8_29 e
example : tests check_0422c44dafe8_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
原文节选
第三条（节选）　红十字会开展人道主义救助工作，应当遵守有关法律、法规的规定。
主语或事项与履行记录
-/
def check_e27477af83f1_3 : Rule :=
  ⟨"红十字会开展人道主义救助工作，", .subject, "应当遵守有关法律、法规的规定"⟩
theorem rule_e27477af83f1_3 (e : Evidence) :
    review check_e27477af83f1_3 e = .supports ↔ e.scope check_e27477af83f1_3.lead = .yes ∧
      e.subject check_e27477af83f1_3.lead = .yes ∧ frameMatches check_e27477af83f1_3 e = .yes ∧ e.excepted = .no ∧
      found check_e27477af83f1_3 e true = true ∧ found check_e27477af83f1_3 e false = false :=
  support_iff check_e27477af83f1_3 e
example : tests check_e27477af83f1_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第二十六条（节选）　重点用能单位应当制定年度节能计划，建立内部能源审计制度，对能源生产、转换和消费进行检查监督，控制能源消费总量和单位产品能耗限额，完成节能目标。
主语或事项与履行记录
-/
def check_cc38368cd389_26 : Rule :=
  ⟨"重点用能单位", .subject, "应当制定年度节能计划，建立内部能源审计制度，对能源生产、转换和消费进行检查监督，控制能源消费总量和单位产品能耗限额，完成节能目标"⟩
theorem rule_cc38368cd389_26 (e : Evidence) :
    review check_cc38368cd389_26 e = .supports ↔ e.scope check_cc38368cd389_26.lead = .yes ∧
      e.subject check_cc38368cd389_26.lead = .yes ∧ frameMatches check_cc38368cd389_26 e = .yes ∧ e.excepted = .no ∧
      found check_cc38368cd389_26 e true = true ∧ found check_cc38368cd389_26 e false = false :=
  support_iff check_cc38368cd389_26 e
example : tests check_cc38368cd389_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第七条（节选）　举行集会、游行、示威，必须有负责人。
主语或事项与履行记录
-/
def check_a9b58b671801_7 : Rule :=
  ⟨"举行集会、游行、示威，", .subject, "必须有负责人"⟩
theorem rule_a9b58b671801_7 (e : Evidence) :
    review check_a9b58b671801_7 e = .supports ↔ e.scope check_a9b58b671801_7.lead = .yes ∧
      e.subject check_a9b58b671801_7.lead = .yes ∧ frameMatches check_a9b58b671801_7 e = .yes ∧ e.excepted = .no ∧
      found check_a9b58b671801_7 e true = true ∧ found check_a9b58b671801_7 e false = false :=
  support_iff check_a9b58b671801_7 e
example : tests check_a9b58b671801_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b78b4fdb37e1
原文节选
第二条（节选）　自治区各级人民代表大会及县级以上人民代表大会常务委员会选举或者任命的国家工作人员，以及各级人民政府及其部门、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
办理场合与履行记录
-/
def check_8d5af8915134_2 : Rule :=
  ⟨"自治区各级人民代表大会及县级以上人民代表大会常务委员会选举或者任命的国家工作人员，以及各级人民政府及其部门、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时", .event, "应当公开进行宪法宣誓"⟩
theorem rule_8d5af8915134_2 (e : Evidence) :
    review check_8d5af8915134_2 e = .supports ↔ e.scope check_8d5af8915134_2.lead = .yes ∧
      e.subject check_8d5af8915134_2.lead = .yes ∧ frameMatches check_8d5af8915134_2 e = .yes ∧ e.excepted = .no ∧
      found check_8d5af8915134_2 e true = true ∧ found check_8d5af8915134_2 e false = false :=
  support_iff check_8d5af8915134_2 e
example : tests check_8d5af8915134_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第十二条（节选）　审计机关履行职责所必需的经费，应当列入预算予以保证。
主语或事项与履行记录
-/
def check_4fb2fbdb2a09_12 : Rule :=
  ⟨"审计机关履行职责所必需的经费，", .subject, "应当列入预算予以保证"⟩
theorem rule_4fb2fbdb2a09_12 (e : Evidence) :
    review check_4fb2fbdb2a09_12 e = .supports ↔ e.scope check_4fb2fbdb2a09_12.lead = .yes ∧
      e.subject check_4fb2fbdb2a09_12.lead = .yes ∧ frameMatches check_4fb2fbdb2a09_12 e = .yes ∧ e.excepted = .no ∧
      found check_4fb2fbdb2a09_12 e true = true ∧ found check_4fb2fbdb2a09_12 e false = false :=
  support_iff check_4fb2fbdb2a09_12 e
example : tests check_4fb2fbdb2a09_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第四十六条（节选）　住房城乡建设主管部门、有关专业管理部门和工程质量管理机构，必须加强对建筑工程质量管理，监督从事建筑活动的单位和人员依法进行建筑活动，确保建筑工程质量。
主语或事项与履行记录
-/
def check_270a545e5fe5_46 : Rule :=
  ⟨"住房城乡建设主管部门、有关专业管理部门和工程质量管理机构，", .subject, "必须加强对建筑工程质量管理，监督从事建筑活动的单位和人员依法进行建筑活动，确保建筑工程质量"⟩
theorem rule_270a545e5fe5_46 (e : Evidence) :
    review check_270a545e5fe5_46 e = .supports ↔ e.scope check_270a545e5fe5_46.lead = .yes ∧
      e.subject check_270a545e5fe5_46.lead = .yes ∧ frameMatches check_270a545e5fe5_46 e = .yes ∧ e.excepted = .no ∧
      found check_270a545e5fe5_46 e true = true ∧ found check_270a545e5fe5_46 e false = false :=
  support_iff check_270a545e5fe5_46 e
example : tests check_270a545e5fe5_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第二十三条（节选）　全部使用国有资金投资或者国有资金投资占主导地位的建设工程项目招标投标，应当采用工程量清单计价方法计算建设工程造价，并设立招标控制价。
主语或事项与履行记录
-/
def check_dc8ed44634e3_23 : Rule :=
  ⟨"全部使用国有资金投资或者国有资金投资占主导地位的建设工程项目招标投标，", .subject, "应当采用工程量清单计价方法计算建设工程造价，并设立招标控制价"⟩
theorem rule_dc8ed44634e3_23 (e : Evidence) :
    review check_dc8ed44634e3_23 e = .supports ↔ e.scope check_dc8ed44634e3_23.lead = .yes ∧
      e.subject check_dc8ed44634e3_23.lead = .yes ∧ frameMatches check_dc8ed44634e3_23 e = .yes ∧ e.excepted = .no ∧
      found check_dc8ed44634e3_23 e true = true ∧ found check_dc8ed44634e3_23 e false = false :=
  support_iff check_dc8ed44634e3_23 e
example : tests check_dc8ed44634e3_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第二十五条（节选）　志愿服务组织和志愿服务活动经费的筹集、使用和管理，应当遵守法律法规和国家、自治区的有关规定，公开透明，依法接受有关部门和捐赠者、资助者、志愿者以及社会的监督。
主语或事项与履行记录
-/
def check_2ee503995010_25 : Rule :=
  ⟨"志愿服务组织和志愿服务活动经费的筹集、使用和管理，", .subject, "应当遵守法律法规和国家、自治区的有关规定，公开透明，依法接受有关部门和捐赠者、资助者、志愿者以及社会的监督"⟩
theorem rule_2ee503995010_25 (e : Evidence) :
    review check_2ee503995010_25 e = .supports ↔ e.scope check_2ee503995010_25.lead = .yes ∧
      e.subject check_2ee503995010_25.lead = .yes ∧ frameMatches check_2ee503995010_25 e = .yes ∧ e.excepted = .no ∧
      found check_2ee503995010_25 e true = true ∧ found check_2ee503995010_25 e false = false :=
  support_iff check_2ee503995010_25 e
example : tests check_2ee503995010_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第二十条（节选）　慈善组织采取在公共场所设置募捐箱、举办面向社会公众的义演、义赛、义卖、义展、义拍、慈善晚会等方式开展公开募捐活动，应当在慈善组织设立登记、认定时依法确定的区域内进行。
主语或事项与履行记录
-/
def check_7d1cdf90eea6_20 : Rule :=
  ⟨"慈善组织采取在公共场所设置募捐箱、举办面向社会公众的义演、义赛、义卖、义展、义拍、慈善晚会等方式开展公开募捐活动，", .subject, "应当在慈善组织设立登记、认定时依法确定的区域内进行"⟩
theorem rule_7d1cdf90eea6_20 (e : Evidence) :
    review check_7d1cdf90eea6_20 e = .supports ↔ e.scope check_7d1cdf90eea6_20.lead = .yes ∧
      e.subject check_7d1cdf90eea6_20.lead = .yes ∧ frameMatches check_7d1cdf90eea6_20 e = .yes ∧ e.excepted = .no ∧
      found check_7d1cdf90eea6_20 e true = true ∧ found check_7d1cdf90eea6_20 e false = false :=
  support_iff check_7d1cdf90eea6_20 e
example : tests check_7d1cdf90eea6_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第三条（节选）　技术交易活动应当在法律、法规、规章和政策规定的范围内进行。
主语或事项与履行记录
-/
def check_3a00ab540ea8_3 : Rule :=
  ⟨"技术交易活动", .subject, "应当在法律、法规、规章和政策规定的范围内进行"⟩
theorem rule_3a00ab540ea8_3 (e : Evidence) :
    review check_3a00ab540ea8_3 e = .supports ↔ e.scope check_3a00ab540ea8_3.lead = .yes ∧
      e.subject check_3a00ab540ea8_3.lead = .yes ∧ frameMatches check_3a00ab540ea8_3 e = .yes ∧ e.excepted = .no ∧
      found check_3a00ab540ea8_3 e true = true ∧ found check_3a00ab540ea8_3 e false = false :=
  support_iff check_3a00ab540ea8_3 e
example : tests check_3a00ab540ea8_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第二十九条（节选）　档案馆应当根据工作需要和社会需求，加强对档案的研究整理和开发利用，有序组织编辑出版档案史料，设计制作档案文化创意产品等公共产品，促进档案文化交流与传播。
主语或事项与履行记录
-/
def check_ebb54f093d10_29 : Rule :=
  ⟨"档案馆", .subject, "应当根据工作需要和社会需求，加强对档案的研究整理和开发利用，有序组织编辑出版档案史料，设计制作档案文化创意产品等公共产品，促进档案文化交流与传播"⟩
theorem rule_ebb54f093d10_29 (e : Evidence) :
    review check_ebb54f093d10_29 e = .supports ↔ e.scope check_ebb54f093d10_29.lead = .yes ∧
      e.subject check_ebb54f093d10_29.lead = .yes ∧ frameMatches check_ebb54f093d10_29 e = .yes ∧ e.excepted = .no ∧
      found check_ebb54f093d10_29 e true = true ∧ found check_ebb54f093d10_29 e false = false :=
  support_iff check_ebb54f093d10_29 e
example : tests check_ebb54f093d10_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第三条（节选）　铸牢中华民族共同体意识，推进中华民族共同体建设，应当引导各族人民牢固树立休戚与共、荣辱与共、生死与共、命运与共的共同体理念，推动中华民族成为认同度更高、凝聚力更强的命运共同体。
主语或事项与履行记录
-/
def check_486237c3273b_3 : Rule :=
  ⟨"铸牢中华民族共同体意识，推进中华民族共同体建设，", .subject, "应当引导各族人民牢固树立休戚与共、荣辱与共、生死与共、命运与共的共同体理念，推动中华民族成为认同度更高、凝聚力更强的命运共同体"⟩
theorem rule_486237c3273b_3 (e : Evidence) :
    review check_486237c3273b_3 e = .supports ↔ e.scope check_486237c3273b_3.lead = .yes ∧
      e.subject check_486237c3273b_3.lead = .yes ∧ frameMatches check_486237c3273b_3 e = .yes ∧ e.excepted = .no ∧
      found check_486237c3273b_3 e true = true ∧ found check_486237c3273b_3 e false = false :=
  support_iff check_486237c3273b_3 e
example : tests check_486237c3273b_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第八条（节选）　各民族公民有维护国家统一和民族团结的义务，应当维护国家主权、安全、发展利益。
主语或事项与履行记录
-/
def check_486237c3273b_8 : Rule :=
  ⟨"各民族公民有维护国家统一和民族团结的义务，", .subject, "应当维护国家主权、安全、发展利益"⟩
theorem rule_486237c3273b_8 (e : Evidence) :
    review check_486237c3273b_8 e = .supports ↔ e.scope check_486237c3273b_8.lead = .yes ∧
      e.subject check_486237c3273b_8.lead = .yes ∧ frameMatches check_486237c3273b_8 e = .yes ∧ e.excepted = .no ∧
      found check_486237c3273b_8 e true = true ∧ found check_486237c3273b_8 e false = false :=
  support_iff check_486237c3273b_8 e
example : tests check_486237c3273b_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第三十二条（节选）　县级以上人民政府及其有关部门制定和实施经济社会发展领域的规划计划、政策措施，应当有利于铸牢中华民族共同体意识、推进中华民族共同体建设，有利于维护国家统一、反对分裂，有利于改善民生、凝聚人心。
主语或事项与履行记录
-/
def check_486237c3273b_32 : Rule :=
  ⟨"县级以上人民政府及其有关部门制定和实施经济社会发展领域的规划计划、政策措施，", .subject, "应当有利于铸牢中华民族共同体意识、推进中华民族共同体建设，有利于维护国家统一、反对分裂，有利于改善民生、凝聚人心"⟩
theorem rule_486237c3273b_32 (e : Evidence) :
    review check_486237c3273b_32 e = .supports ↔ e.scope check_486237c3273b_32.lead = .yes ∧
      e.subject check_486237c3273b_32.lead = .yes ∧ frameMatches check_486237c3273b_32 e = .yes ∧ e.excepted = .no ∧
      found check_486237c3273b_32 e true = true ∧ found check_486237c3273b_32 e false = false :=
  support_iff check_486237c3273b_32 e
example : tests check_486237c3273b_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第十八条（节选）　城镇新区的开发和建设，应当因地制宜同步规划建设雨水收集和污水处理设施及其配套管网，实行雨水、污水分流。
主语或事项与履行记录
-/
def check_5481e0afd7a1_18 : Rule :=
  ⟨"城镇新区的开发和建设，", .subject, "应当因地制宜同步规划建设雨水收集和污水处理设施及其配套管网，实行雨水、污水分流"⟩
theorem rule_5481e0afd7a1_18 (e : Evidence) :
    review check_5481e0afd7a1_18 e = .supports ↔ e.scope check_5481e0afd7a1_18.lead = .yes ∧
      e.subject check_5481e0afd7a1_18.lead = .yes ∧ frameMatches check_5481e0afd7a1_18 e = .yes ∧ e.excepted = .no ∧
      found check_5481e0afd7a1_18 e true = true ∧ found check_5481e0afd7a1_18 e false = false :=
  support_iff check_5481e0afd7a1_18 e
example : tests check_5481e0afd7a1_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第二十一条（节选）　城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等用水，应当优先使用符合标准要求的再生水。
主语或事项与履行记录
-/
def check_5481e0afd7a1_21 : Rule :=
  ⟨"城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等用水，", .subject, "应当优先使用符合标准要求的再生水"⟩
theorem rule_5481e0afd7a1_21 (e : Evidence) :
    review check_5481e0afd7a1_21 e = .supports ↔ e.scope check_5481e0afd7a1_21.lead = .yes ∧
      e.subject check_5481e0afd7a1_21.lead = .yes ∧ frameMatches check_5481e0afd7a1_21 e = .yes ∧ e.excepted = .no ∧
      found check_5481e0afd7a1_21 e true = true ∧ found check_5481e0afd7a1_21 e false = false :=
  support_iff check_5481e0afd7a1_21 e
example : tests check_5481e0afd7a1_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第十六条（节选）　水资源超载地区县级以上人民政府应当制定水资源超载治理方案，采取产业结构调整、强化节水等措施，实施综合治理。
主语或事项与履行记录
-/
def check_6c459d7cdb52_16 : Rule :=
  ⟨"水资源超载地区县级以上人民政府", .subject, "应当制定水资源超载治理方案，采取产业结构调整、强化节水等措施，实施综合治理"⟩
theorem rule_6c459d7cdb52_16 (e : Evidence) :
    review check_6c459d7cdb52_16 e = .supports ↔ e.scope check_6c459d7cdb52_16.lead = .yes ∧
      e.subject check_6c459d7cdb52_16.lead = .yes ∧ frameMatches check_6c459d7cdb52_16 e = .yes ∧ e.excepted = .no ∧
      found check_6c459d7cdb52_16 e true = true ∧ found check_6c459d7cdb52_16 e false = false :=
  support_iff check_6c459d7cdb52_16 e
example : tests check_6c459d7cdb52_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第二十九条（节选）　自治区人民政府对在法治宣传教育工作中做出显著成绩的组织或者个人，应当给予表彰、奖励。
主语或事项与履行记录
-/
def check_66198c7e8493_29 : Rule :=
  ⟨"自治区人民政府对在法治宣传教育工作中做出显著成绩的组织或者个人，", .subject, "应当给予表彰、奖励"⟩
theorem rule_66198c7e8493_29 (e : Evidence) :
    review check_66198c7e8493_29 e = .supports ↔ e.scope check_66198c7e8493_29.lead = .yes ∧
      e.subject check_66198c7e8493_29.lead = .yes ∧ frameMatches check_66198c7e8493_29 e = .yes ∧ e.excepted = .no ∧
      found check_66198c7e8493_29 e true = true ∧ found check_66198c7e8493_29 e false = false :=
  support_iff check_66198c7e8493_29 e
example : tests check_66198c7e8493_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第十一条（节选）　县级以上人民政府对在爱国卫生工作中做出显著成绩的单位和个人，应当给予表彰、奖励。
主语或事项与履行记录
-/
def check_7927c0488fde_11 : Rule :=
  ⟨"县级以上人民政府对在爱国卫生工作中做出显著成绩的单位和个人，", .subject, "应当给予表彰、奖励"⟩
theorem rule_7927c0488fde_11 (e : Evidence) :
    review check_7927c0488fde_11 e = .supports ↔ e.scope check_7927c0488fde_11.lead = .yes ∧
      e.subject check_7927c0488fde_11.lead = .yes ∧ frameMatches check_7927c0488fde_11 e = .yes ∧ e.excepted = .no ∧
      found check_7927c0488fde_11 e true = true ∧ found check_7927c0488fde_11 e false = false :=
  support_iff check_7927c0488fde_11 e
example : tests check_7927c0488fde_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第十八条（节选）　排放污染物，应当符合污染物排放标准、重点污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求。
主语或事项与履行记录
-/
def check_9caedf8acae3_18 : Rule :=
  ⟨"排放污染物，", .subject, "应当符合污染物排放标准、重点污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求"⟩
theorem rule_9caedf8acae3_18 (e : Evidence) :
    review check_9caedf8acae3_18 e = .supports ↔ e.scope check_9caedf8acae3_18.lead = .yes ∧
      e.subject check_9caedf8acae3_18.lead = .yes ∧ frameMatches check_9caedf8acae3_18 e = .yes ∧ e.excepted = .no ∧
      found check_9caedf8acae3_18 e true = true ∧ found check_9caedf8acae3_18 e false = false :=
  support_iff check_9caedf8acae3_18 e
example : tests check_9caedf8acae3_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第三十三条（节选）　工程施工、建筑拆除、道路运输、园林绿化、清扫保洁等作业，应当采取措施，防治扬尘污染环境。
主语或事项与履行记录
-/
def check_9caedf8acae3_33 : Rule :=
  ⟨"工程施工、建筑拆除、道路运输、园林绿化、清扫保洁等作业，", .subject, "应当采取措施，防治扬尘污染环境"⟩
theorem rule_9caedf8acae3_33 (e : Evidence) :
    review check_9caedf8acae3_33 e = .supports ↔ e.scope check_9caedf8acae3_33.lead = .yes ∧
      e.subject check_9caedf8acae3_33.lead = .yes ∧ frameMatches check_9caedf8acae3_33 e = .yes ∧ e.excepted = .no ∧
      found check_9caedf8acae3_33 e true = true ∧ found check_9caedf8acae3_33 e false = false :=
  support_iff check_9caedf8acae3_33 e
example : tests check_9caedf8acae3_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第三十五条（节选）　公共场所建筑物的室内装修等，应当符合国家室内空气质量标准。
主语或事项与履行记录
-/
def check_9caedf8acae3_35 : Rule :=
  ⟨"公共场所建筑物的室内装修等，", .subject, "应当符合国家室内空气质量标准"⟩
theorem rule_9caedf8acae3_35 (e : Evidence) :
    review check_9caedf8acae3_35 e = .supports ↔ e.scope check_9caedf8acae3_35.lead = .yes ∧
      e.subject check_9caedf8acae3_35.lead = .yes ∧ frameMatches check_9caedf8acae3_35 e = .yes ∧ e.excepted = .no ∧
      found check_9caedf8acae3_35 e true = true ∧ found check_9caedf8acae3_35 e false = false :=
  support_iff check_9caedf8acae3_35 e
example : tests check_9caedf8acae3_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第十二条（节选）　新建、改建、扩建电力设施，应当与周围已有建筑物、构筑物保持符合规定的安全距离。
主语或事项与履行记录
-/
def check_cde6c0e0527e_12 : Rule :=
  ⟨"新建、改建、扩建电力设施，", .subject, "应当与周围已有建筑物、构筑物保持符合规定的安全距离"⟩
theorem rule_cde6c0e0527e_12 (e : Evidence) :
    review check_cde6c0e0527e_12 e = .supports ↔ e.scope check_cde6c0e0527e_12.lead = .yes ∧
      e.subject check_cde6c0e0527e_12.lead = .yes ∧ frameMatches check_cde6c0e0527e_12 e = .yes ∧ e.excepted = .no ∧
      found check_cde6c0e0527e_12 e true = true ∧ found check_cde6c0e0527e_12 e false = false :=
  support_iff check_cde6c0e0527e_12 e
example : tests check_cde6c0e0527e_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第五条（节选）　开采矿产资源，应当依法缴纳资源税。
主语或事项与履行记录
-/
def check_c3bf56cf6a9a_5 : Rule :=
  ⟨"开采矿产资源，", .subject, "应当依法缴纳资源税"⟩
theorem rule_c3bf56cf6a9a_5 (e : Evidence) :
    review check_c3bf56cf6a9a_5 e = .supports ↔ e.scope check_c3bf56cf6a9a_5.lead = .yes ∧
      e.subject check_c3bf56cf6a9a_5.lead = .yes ∧ frameMatches check_c3bf56cf6a9a_5 e = .yes ∧ e.excepted = .no ∧
      found check_c3bf56cf6a9a_5 e true = true ∧ found check_c3bf56cf6a9a_5 e false = false :=
  support_iff check_c3bf56cf6a9a_5 e
example : tests check_c3bf56cf6a9a_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第二十七条（节选）　勘查、开采矿产资源，必须加强环境、资源的保护工作，妥善处理生产中产生的废渣和尾矿。
主语或事项与履行记录
-/
def check_c3bf56cf6a9a_27 : Rule :=
  ⟨"勘查、开采矿产资源，", .subject, "必须加强环境、资源的保护工作，妥善处理生产中产生的废渣和尾矿"⟩
theorem rule_c3bf56cf6a9a_27 (e : Evidence) :
    review check_c3bf56cf6a9a_27 e = .supports ↔ e.scope check_c3bf56cf6a9a_27.lead = .yes ∧
      e.subject check_c3bf56cf6a9a_27.lead = .yes ∧ frameMatches check_c3bf56cf6a9a_27 e = .yes ∧ e.excepted = .no ∧
      found check_c3bf56cf6a9a_27 e true = true ∧ found check_c3bf56cf6a9a_27 e false = false :=
  support_iff check_c3bf56cf6a9a_27 e
example : tests check_c3bf56cf6a9a_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第六条（节选）　县级以上人民政府对在社会科学普及工作中做出突出贡献的单位和个人，应当予以表彰和奖励。
主语或事项与履行记录
-/
def check_5f8f937f020a_6 : Rule :=
  ⟨"县级以上人民政府对在社会科学普及工作中做出突出贡献的单位和个人，", .subject, "应当予以表彰和奖励"⟩
theorem rule_5f8f937f020a_6 (e : Evidence) :
    review check_5f8f937f020a_6 e = .supports ↔ e.scope check_5f8f937f020a_6.lead = .yes ∧
      e.subject check_5f8f937f020a_6.lead = .yes ∧ frameMatches check_5f8f937f020a_6 e = .yes ∧ e.excepted = .no ∧
      found check_5f8f937f020a_6 e true = true ∧ found check_5f8f937f020a_6 e false = false :=
  support_iff check_5f8f937f020a_6 e
example : tests check_5f8f937f020a_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第五十九条（节选）　县级以上人民政府完善科技创新决策咨询机制，制定科学技术发展规划和重大政策，确定科学技术重大项目、与科学技术密切相关的重大项目，应当充分听取科学技术人员的意见，开展科学评估，实行科学决策。
主语或事项与履行记录
-/
def check_898d4aa30c8c_59 : Rule :=
  ⟨"县级以上人民政府完善科技创新决策咨询机制，制定科学技术发展规划和重大政策，确定科学技术重大项目、与科学技术密切相关的重大项目，", .subject, "应当充分听取科学技术人员的意见，开展科学评估，实行科学决策"⟩
theorem rule_898d4aa30c8c_59 (e : Evidence) :
    review check_898d4aa30c8c_59 e = .supports ↔ e.scope check_898d4aa30c8c_59.lead = .yes ∧
      e.subject check_898d4aa30c8c_59.lead = .yes ∧ frameMatches check_898d4aa30c8c_59 e = .yes ∧ e.excepted = .no ∧
      found check_898d4aa30c8c_59 e true = true ∧ found check_898d4aa30c8c_59 e false = false :=
  support_iff check_898d4aa30c8c_59 e
example : tests check_898d4aa30c8c_59 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第三条（节选）　全社会应当尊重、理解、关爱精神障碍患者。
主语或事项与履行记录
-/
def check_375cf2a653a3_3 : Rule :=
  ⟨"全社会", .subject, "应当尊重、理解、关爱精神障碍患者"⟩
theorem rule_375cf2a653a3_3 (e : Evidence) :
    review check_375cf2a653a3_3 e = .supports ↔ e.scope check_375cf2a653a3_3.lead = .yes ∧
      e.subject check_375cf2a653a3_3.lead = .yes ∧ frameMatches check_375cf2a653a3_3 e = .yes ∧ e.excepted = .no ∧
      found check_375cf2a653a3_3 e true = true ∧ found check_375cf2a653a3_3 e false = false :=
  support_iff check_375cf2a653a3_3 e
example : tests check_375cf2a653a3_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第三十五条（节选）　城镇开发边界内新建民用建筑，应当推进土地集约节约利用，积极开发利用地下空间。
主语或事项与履行记录
-/
def check_91cf92da8b5d_35 : Rule :=
  ⟨"城镇开发边界内新建民用建筑，", .subject, "应当推进土地集约节约利用，积极开发利用地下空间"⟩
theorem rule_91cf92da8b5d_35 (e : Evidence) :
    review check_91cf92da8b5d_35 e = .supports ↔ e.scope check_91cf92da8b5d_35.lead = .yes ∧
      e.subject check_91cf92da8b5d_35.lead = .yes ∧ frameMatches check_91cf92da8b5d_35 e = .yes ∧ e.excepted = .no ∧
      found check_91cf92da8b5d_35 e true = true ∧ found check_91cf92da8b5d_35 e false = false :=
  support_iff check_91cf92da8b5d_35 e
example : tests check_91cf92da8b5d_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第三条（节选）　行政复议机关履行行政复议职责，应当遵循合法、公正、公开、高效、便民、为民的原则，坚持有错必纠，保障法律、法规的正确实施。
主语或事项与履行记录
-/
def check_df8f935d28cb_3 : Rule :=
  ⟨"行政复议机关履行行政复议职责，", .subject, "应当遵循合法、公正、公开、高效、便民、为民的原则，坚持有错必纠，保障法律、法规的正确实施"⟩
theorem rule_df8f935d28cb_3 (e : Evidence) :
    review check_df8f935d28cb_3 e = .supports ↔ e.scope check_df8f935d28cb_3.lead = .yes ∧
      e.subject check_df8f935d28cb_3.lead = .yes ∧ frameMatches check_df8f935d28cb_3 e = .yes ∧ e.excepted = .no ∧
      found check_df8f935d28cb_3 e true = true ∧ found check_df8f935d28cb_3 e false = false :=
  support_iff check_df8f935d28cb_3 e
example : tests check_df8f935d28cb_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第四十一条（节选）　行政复议机构应当为申请人、第三人及其委托代理人查阅、复制有关材料提供必要条件。
主语或事项与履行记录
-/
def check_df8f935d28cb_41 : Rule :=
  ⟨"行政复议机构", .subject, "应当为申请人、第三人及其委托代理人查阅、复制有关材料提供必要条件"⟩
theorem rule_df8f935d28cb_41 (e : Evidence) :
    review check_df8f935d28cb_41 e = .supports ↔ e.scope check_df8f935d28cb_41.lead = .yes ∧
      e.subject check_df8f935d28cb_41.lead = .yes ∧ frameMatches check_df8f935d28cb_41 e = .yes ∧ e.excepted = .no ∧
      found check_df8f935d28cb_41 e true = true ∧ found check_df8f935d28cb_41 e false = false :=
  support_iff check_df8f935d28cb_41 e
example : tests check_df8f935d28cb_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第六条（节选）　计算机信息系统涉及国家安全、社会公共利益、重大经济建设信息的，其运营、使用单位或者主管部门应当选择符合法定条件的安全等级测评机构，对计算机信息系统安全等级状况进行测评，准确核定信息系统安全保护等级。
前件与履行记录
-/
def check_9eda0f7342eb_6 : Rule :=
  ⟨"计算机信息系统涉及国家安全、社会公共利益、重大经济建设信息的，其运营、使用单位或者主管部门", .condition, "应当选择符合法定条件的安全等级测评机构，对计算机信息系统安全等级状况进行测评，准确核定信息系统安全保护等级"⟩
theorem rule_9eda0f7342eb_6 (e : Evidence) :
    review check_9eda0f7342eb_6 e = .supports ↔ e.scope check_9eda0f7342eb_6.lead = .yes ∧
      e.subject check_9eda0f7342eb_6.lead = .yes ∧ frameMatches check_9eda0f7342eb_6 e = .yes ∧ e.excepted = .no ∧
      found check_9eda0f7342eb_6 e true = true ∧ found check_9eda0f7342eb_6 e false = false :=
  support_iff check_9eda0f7342eb_6 e
example : tests check_9eda0f7342eb_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第二十八条（节选）　产区内酿酒葡萄的采摘和加工、葡萄酒酿造、灌装以及运输过程中使用的设备、储罐、包装材料和标签等，应当符合法律、法规和国家、自治区有关规定。
主语或事项与履行记录
-/
def check_c53e3c463fea_28 : Rule :=
  ⟨"产区内酿酒葡萄的采摘和加工、葡萄酒酿造、灌装以及运输过程中使用的设备、储罐、包装材料和标签等，", .subject, "应当符合法律、法规和国家、自治区有关规定"⟩
theorem rule_c53e3c463fea_28 (e : Evidence) :
    review check_c53e3c463fea_28 e = .supports ↔ e.scope check_c53e3c463fea_28.lead = .yes ∧
      e.subject check_c53e3c463fea_28.lead = .yes ∧ frameMatches check_c53e3c463fea_28 e = .yes ∧ e.excepted = .no ∧
      found check_c53e3c463fea_28 e true = true ∧ found check_c53e3c463fea_28 e false = false :=
  support_iff check_c53e3c463fea_28 e
example : tests check_c53e3c463fea_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第二条（节选）　自治区行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
主语或事项与履行记录
-/
def check_50e39f718b2e_2 : Rule :=
  ⟨"自治区行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", .subject, "应当遵守本条例"⟩
theorem rule_50e39f718b2e_2 (e : Evidence) :
    review check_50e39f718b2e_2 e = .supports ↔ e.scope check_50e39f718b2e_2.lead = .yes ∧
      e.subject check_50e39f718b2e_2.lead = .yes ∧ frameMatches check_50e39f718b2e_2 e = .yes ∧ e.excepted = .no ∧
      found check_50e39f718b2e_2 e true = true ∧ found check_50e39f718b2e_2 e false = false :=
  support_iff check_50e39f718b2e_2 e
example : tests check_50e39f718b2e_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第十条（节选）　城镇街道、村庄名址牌和单位、住宅区的地址牌，应当标明所在地的邮政编码。
主语或事项与履行记录
-/
def check_4014c059d9c5_10 : Rule :=
  ⟨"城镇街道、村庄名址牌和单位、住宅区的地址牌，", .subject, "应当标明所在地的邮政编码"⟩
theorem rule_4014c059d9c5_10 (e : Evidence) :
    review check_4014c059d9c5_10 e = .supports ↔ e.scope check_4014c059d9c5_10.lead = .yes ∧
      e.subject check_4014c059d9c5_10.lead = .yes ∧ frameMatches check_4014c059d9c5_10 e = .yes ∧ e.excepted = .no ∧
      found check_4014c059d9c5_10 e true = true ∧ found check_4014c059d9c5_10 e false = false :=
  support_iff check_4014c059d9c5_10 e
example : tests check_4014c059d9c5_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第九条（节选）　公民、法人和其他组织开展长城保护公益活动，应当遵守《中华人民共和国文物保护法》《长城保护条例》等相关法律规定。
主语或事项与履行记录
-/
def check_0653c7d0b8f3_9 : Rule :=
  ⟨"公民、法人和其他组织开展长城保护公益活动，", .subject, "应当遵守《中华人民共和国文物保护法》《长城保护条例》等相关法律规定"⟩
theorem rule_0653c7d0b8f3_9 (e : Evidence) :
    review check_0653c7d0b8f3_9 e = .supports ↔ e.scope check_0653c7d0b8f3_9.lead = .yes ∧
      e.subject check_0653c7d0b8f3_9.lead = .yes ∧ frameMatches check_0653c7d0b8f3_9 e = .yes ∧ e.excepted = .no ∧
      found check_0653c7d0b8f3_9 e true = true ∧ found check_0653c7d0b8f3_9 e false = false :=
  support_iff check_0653c7d0b8f3_9 e
example : tests check_0653c7d0b8f3_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第十四条（节选）　县级以上人民政府及其有关部门制定长城保护相关规划、审批与长城有关的建设工程、决定与长城保护有关重大事项，应当听取专家意见。
主语或事项与履行记录
-/
def check_0653c7d0b8f3_14 : Rule :=
  ⟨"县级以上人民政府及其有关部门制定长城保护相关规划、审批与长城有关的建设工程、决定与长城保护有关重大事项，", .subject, "应当听取专家意见"⟩
theorem rule_0653c7d0b8f3_14 (e : Evidence) :
    review check_0653c7d0b8f3_14 e = .supports ↔ e.scope check_0653c7d0b8f3_14.lead = .yes ∧
      e.subject check_0653c7d0b8f3_14.lead = .yes ∧ frameMatches check_0653c7d0b8f3_14 e = .yes ∧ e.excepted = .no ∧
      found check_0653c7d0b8f3_14 e true = true ∧ found check_0653c7d0b8f3_14 e false = false :=
  support_iff check_0653c7d0b8f3_14 e
example : tests check_0653c7d0b8f3_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第十二条（节选）　封禁保护区所在地区县级以上人民政府有关行政管理部门应当在明显位置设立标牌，明示封禁保护区的范围、界限和保护措施。
主语或事项与履行记录
-/
def check_e821804081ee_12 : Rule :=
  ⟨"封禁保护区所在地区县级以上人民政府有关行政管理部门", .subject, "应当在明显位置设立标牌，明示封禁保护区的范围、界限和保护措施"⟩
theorem rule_e821804081ee_12 (e : Evidence) :
    review check_e821804081ee_12 e = .supports ↔ e.scope check_e821804081ee_12.lead = .yes ∧
      e.subject check_e821804081ee_12.lead = .yes ∧ frameMatches check_e821804081ee_12 e = .yes ∧ e.excepted = .no ∧
      found check_e821804081ee_12 e true = true ∧ found check_e821804081ee_12 e false = false :=
  support_iff check_e821804081ee_12 e
example : tests check_e821804081ee_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第三十三条（节选）　沙化土地范围内的生态公益林地的保护费用，应当纳入县级以上人民政府森林生态效益补偿的范围，享受国家森林生态效益补偿。
主语或事项与履行记录
-/
def check_e821804081ee_33 : Rule :=
  ⟨"沙化土地范围内的生态公益林地的保护费用，", .subject, "应当纳入县级以上人民政府森林生态效益补偿的范围，享受国家森林生态效益补偿"⟩
theorem rule_e821804081ee_33 (e : Evidence) :
    review check_e821804081ee_33 e = .supports ↔ e.scope check_e821804081ee_33.lead = .yes ∧
      e.subject check_e821804081ee_33.lead = .yes ∧ frameMatches check_e821804081ee_33 e = .yes ∧ e.excepted = .no ∧
      found check_e821804081ee_33 e true = true ∧ found check_e821804081ee_33 e false = false :=
  support_iff check_e821804081ee_33 e
example : tests check_e821804081ee_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第十二条（节选）　县级以上人民政府文化旅游主管部门和其他有关部门进行非物质文化遗产调查，应当对非物质文化遗产予以认定、记录、建档，妥善保存相关实物和资料，建立健全调查信息共享机制。
主语或事项与履行记录
-/
def check_a37e4e8b3cfc_12 : Rule :=
  ⟨"县级以上人民政府文化旅游主管部门和其他有关部门进行非物质文化遗产调查，", .subject, "应当对非物质文化遗产予以认定、记录、建档，妥善保存相关实物和资料，建立健全调查信息共享机制"⟩
theorem rule_a37e4e8b3cfc_12 (e : Evidence) :
    review check_a37e4e8b3cfc_12 e = .supports ↔ e.scope check_a37e4e8b3cfc_12.lead = .yes ∧
      e.subject check_a37e4e8b3cfc_12.lead = .yes ∧ frameMatches check_a37e4e8b3cfc_12 e = .yes ∧ e.excepted = .no ∧
      found check_a37e4e8b3cfc_12 e true = true ∧ found check_a37e4e8b3cfc_12 e false = false :=
  support_iff check_a37e4e8b3cfc_12 e
example : tests check_a37e4e8b3cfc_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第二条（节选）　自治区行政区域内的食品小作坊、小经营店和食品小摊点从事食品生产经营活动，应当遵守本条例。
主语或事项与履行记录
-/
def check_a1ca83c44c25_2 : Rule :=
  ⟨"自治区行政区域内的食品小作坊、小经营店和食品小摊点从事食品生产经营活动，", .subject, "应当遵守本条例"⟩
theorem rule_a1ca83c44c25_2 (e : Evidence) :
    review check_a1ca83c44c25_2 e = .supports ↔ e.scope check_a1ca83c44c25_2.lead = .yes ∧
      e.subject check_a1ca83c44c25_2.lead = .yes ∧ frameMatches check_a1ca83c44c25_2 e = .yes ∧ e.excepted = .no ∧
      found check_a1ca83c44c25_2 e true = true ∧ found check_a1ca83c44c25_2 e false = false :=
  support_iff check_a1ca83c44c25_2 e
example : tests check_a1ca83c44c25_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第十五条（节选）　食品小作坊销售生产的散装食品，应当在散装食品的容器、外包装上清晰标明食品的名称、生产日期、保质期以及食品小作坊的名称、地址、联系方式等内容。
主语或事项与履行记录
-/
def check_a1ca83c44c25_15 : Rule :=
  ⟨"食品小作坊销售生产的散装食品，", .subject, "应当在散装食品的容器、外包装上清晰标明食品的名称、生产日期、保质期以及食品小作坊的名称、地址、联系方式等内容"⟩
theorem rule_a1ca83c44c25_15 (e : Evidence) :
    review check_a1ca83c44c25_15 e = .supports ↔ e.scope check_a1ca83c44c25_15.lead = .yes ∧
      e.subject check_a1ca83c44c25_15.lead = .yes ∧ frameMatches check_a1ca83c44c25_15 e = .yes ∧ e.excepted = .no ∧
      found check_a1ca83c44c25_15 e true = true ∧ found check_a1ca83c44c25_15 e false = false :=
  support_iff check_a1ca83c44c25_15 e
example : tests check_a1ca83c44c25_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
