import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第九条（节选）　自治区人民政府有关部门和北部湾经济区各设区的市人民政府起草以自治区人民政府名义发布涉及北部湾经济区的规章、规划、政策以及办理重大事项等，应当会同自治区北部湾经济区规划建设管理机构联合上报。
主语或事项与履行记录
-/
def check_2448ebc1a6ee_9 : Rule :=
  ⟨"自治区人民政府有关部门和北部湾经济区各设区的市人民政府起草以自治区人民政府名义发布涉及北部湾经济区的规章、规划、政策以及办理重大事项等，", .subject, "应当会同自治区北部湾经济区规划建设管理机构联合上报"⟩
theorem rule_2448ebc1a6ee_9 (e : Evidence) :
    review check_2448ebc1a6ee_9 e = .supports ↔ e.scope check_2448ebc1a6ee_9.lead = .yes ∧
      e.subject check_2448ebc1a6ee_9.lead = .yes ∧ frameMatches check_2448ebc1a6ee_9 e = .yes ∧ e.excepted = .no ∧
      found check_2448ebc1a6ee_9 e true = true ∧ found check_2448ebc1a6ee_9 e false = false :=
  support_iff check_2448ebc1a6ee_9 e
example : tests check_2448ebc1a6ee_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第十四条（节选）　北部湾经济区应当建立完善区域协同发展机制，打破行政壁垒，避免同质化竞争，按照区域功能组团，实施强首府战略，推进北海、钦州、防城港一体化发展，强化玉林、崇左等联动发展。
主语或事项与履行记录
-/
def check_2448ebc1a6ee_14 : Rule :=
  ⟨"北部湾经济区", .subject, "应当建立完善区域协同发展机制，打破行政壁垒，避免同质化竞争，按照区域功能组团，实施强首府战略，推进北海、钦州、防城港一体化发展，强化玉林、崇左等联动发展"⟩
theorem rule_2448ebc1a6ee_14 (e : Evidence) :
    review check_2448ebc1a6ee_14 e = .supports ↔ e.scope check_2448ebc1a6ee_14.lead = .yes ∧
      e.subject check_2448ebc1a6ee_14.lead = .yes ∧ frameMatches check_2448ebc1a6ee_14 e = .yes ∧ e.excepted = .no ∧
      found check_2448ebc1a6ee_14 e true = true ∧ found check_2448ebc1a6ee_14 e false = false :=
  support_iff check_2448ebc1a6ee_14 e
example : tests check_2448ebc1a6ee_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第二十二条（节选）　请求专利管理部门处理专利侵权纠纷的，应当提交请求书，并提交所涉及专利权的专利登记簿副本及其复印件和有关侵权证据，按照被请求人的数量提交请求书副本。
前件与履行记录
-/
def check_eff5ff5e8164_22 : Rule :=
  ⟨"请求专利管理部门处理专利侵权纠纷的，", .condition, "应当提交请求书，并提交所涉及专利权的专利登记簿副本及其复印件和有关侵权证据，按照被请求人的数量提交请求书副本"⟩
theorem rule_eff5ff5e8164_22 (e : Evidence) :
    review check_eff5ff5e8164_22 e = .supports ↔ e.scope check_eff5ff5e8164_22.lead = .yes ∧
      e.subject check_eff5ff5e8164_22.lead = .yes ∧ frameMatches check_eff5ff5e8164_22 e = .yes ∧ e.excepted = .no ∧
      found check_eff5ff5e8164_22 e true = true ∧ found check_eff5ff5e8164_22 e false = false :=
  support_iff check_eff5ff5e8164_22 e
example : tests check_eff5ff5e8164_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第五条（节选）　乡、民族乡、镇人民代表大会及其主席团实行民主集中制原则，应当充分发扬民主，集体行使职权。
主语或事项与履行记录
-/
def check_d4a1151fe19d_5 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会及其主席团实行民主集中制原则，", .subject, "应当充分发扬民主，集体行使职权"⟩
theorem rule_d4a1151fe19d_5 (e : Evidence) :
    review check_d4a1151fe19d_5 e = .supports ↔ e.scope check_d4a1151fe19d_5.lead = .yes ∧
      e.subject check_d4a1151fe19d_5.lead = .yes ∧ frameMatches check_d4a1151fe19d_5 e = .yes ∧ e.excepted = .no ∧
      found check_d4a1151fe19d_5 e true = true ∧ found check_d4a1151fe19d_5 e false = false :=
  support_iff check_d4a1151fe19d_5 e
example : tests check_d4a1151fe19d_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第二十八条（节选）　乡、民族乡、镇人民代表大会举行会议，应当合理安排会期和会议日程，提高议事质量和效率。
主语或事项与履行记录
-/
def check_d4a1151fe19d_28 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会举行会议，", .subject, "应当合理安排会期和会议日程，提高议事质量和效率"⟩
theorem rule_d4a1151fe19d_28 (e : Evidence) :
    review check_d4a1151fe19d_28 e = .supports ↔ e.scope check_d4a1151fe19d_28.lead = .yes ∧
      e.subject check_d4a1151fe19d_28.lead = .yes ∧ frameMatches check_d4a1151fe19d_28 e = .yes ∧ e.excepted = .no ∧
      found check_d4a1151fe19d_28 e true = true ∧ found check_d4a1151fe19d_28 e false = false :=
  support_iff check_d4a1151fe19d_28 e
example : tests check_d4a1151fe19d_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第三条（节选）　促进乡村振兴应当坚持中国共产党的领导，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，贯彻新发展理念，统筹解决地区差距、城乡差距、收入差距，推进农村经济建设、政治建设、文化建设、社会建设、生态文明建设和党的建设，遵循农业农村优先发展、农民主体地位、人与自然和谐共生、改革创新，以及因地制宜、规划先行、循序渐进的原则。
主语或事项与履行记录
-/
def check_0abd633ae6c7_3 : Rule :=
  ⟨"促进乡村振兴", .subject, "应当坚持中国共产党的领导，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，贯彻新发展理念，统筹解决地区差距、城乡差距、收入差距，推进农村经济建设、政治建设、文化建设、社会建设、生态文明建设和党的建设，遵循农业农村优先发展、农民主体地位、人与自然和谐共生、改革创新，以及因地制宜、规划先行、循序渐进的原则"⟩
theorem rule_0abd633ae6c7_3 (e : Evidence) :
    review check_0abd633ae6c7_3 e = .supports ↔ e.scope check_0abd633ae6c7_3.lead = .yes ∧
      e.subject check_0abd633ae6c7_3.lead = .yes ∧ frameMatches check_0abd633ae6c7_3 e = .yes ∧ e.excepted = .no ∧
      found check_0abd633ae6c7_3 e true = true ∧ found check_0abd633ae6c7_3 e false = false :=
  support_iff check_0abd633ae6c7_3 e
set_option maxRecDepth 4096 in
example : tests check_0abd633ae6c7_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第四条（节选）　乡村规划建设管理，应当坚持以民为本、统筹兼顾，科学规划、合理布局，因地制宜、节约资源的原则,保持地方特色、民族特色和传统风貌，保护生态环境和文化资源，实现经济效益、社会效益和生态效益的统一。
主语或事项与履行记录
-/
def check_0506156c8070_4 : Rule :=
  ⟨"乡村规划建设管理，", .subject, "应当坚持以民为本、统筹兼顾，科学规划、合理布局，因地制宜、节约资源的原则,保持地方特色、民族特色和传统风貌，保护生态环境和文化资源，实现经济效益、社会效益和生态效益的统一"⟩
theorem rule_0506156c8070_4 (e : Evidence) :
    review check_0506156c8070_4 e = .supports ↔ e.scope check_0506156c8070_4.lead = .yes ∧
      e.subject check_0506156c8070_4.lead = .yes ∧ frameMatches check_0506156c8070_4 e = .yes ∧ e.excepted = .no ∧
      found check_0506156c8070_4 e true = true ∧ found check_0506156c8070_4 e false = false :=
  support_iff check_0506156c8070_4 e
example : tests check_0506156c8070_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第二十条（节选）　用进口散件组装或者分装的产品，应当在产品或者包装上用中文注明原产地、组装或者分装企业的名称、地址。
主语或事项与履行记录
-/
def check_b689571f0aea_20 : Rule :=
  ⟨"用进口散件组装或者分装的产品，", .subject, "应当在产品或者包装上用中文注明原产地、组装或者分装企业的名称、地址"⟩
theorem rule_b689571f0aea_20 (e : Evidence) :
    review check_b689571f0aea_20 e = .supports ↔ e.scope check_b689571f0aea_20.lead = .yes ∧
      e.subject check_b689571f0aea_20.lead = .yes ∧ frameMatches check_b689571f0aea_20 e = .yes ∧ e.excepted = .no ∧
      found check_b689571f0aea_20 e true = true ∧ found check_b689571f0aea_20 e false = false :=
  support_iff check_b689571f0aea_20 e
example : tests check_b689571f0aea_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第七条（节选）　代表联名提出罢免案、关于组织特定问题的调查委员会等议案，应当符合《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的相关规定。
主语或事项与履行记录
-/
def check_e269e9779c04_7 : Rule :=
  ⟨"代表联名提出罢免案、关于组织特定问题的调查委员会等议案，", .subject, "应当符合《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的相关规定"⟩
theorem rule_e269e9779c04_7 (e : Evidence) :
    review check_e269e9779c04_7 e = .supports ↔ e.scope check_e269e9779c04_7.lead = .yes ∧
      e.subject check_e269e9779c04_7.lead = .yes ∧ frameMatches check_e269e9779c04_7 e = .yes ∧ e.excepted = .no ∧
      found check_e269e9779c04_7 e true = true ∧ found check_e269e9779c04_7 e false = false :=
  support_iff check_e269e9779c04_7 e
example : tests check_e269e9779c04_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第十条（节选）　代表应当通过视察、专题调研、执法检查等活动，深入调查研究，在充分准备的基础上提出议案。
主语或事项与履行记录
-/
def check_e269e9779c04_10 : Rule :=
  ⟨"代表", .subject, "应当通过视察、专题调研、执法检查等活动，深入调查研究，在充分准备的基础上提出议案"⟩
theorem rule_e269e9779c04_10 (e : Evidence) :
    review check_e269e9779c04_10 e = .supports ↔ e.scope check_e269e9779c04_10.lead = .yes ∧
      e.subject check_e269e9779c04_10.lead = .yes ∧ frameMatches check_e269e9779c04_10 e = .yes ∧ e.excepted = .no ∧
      found check_e269e9779c04_10 e true = true ∧ found check_e269e9779c04_10 e false = false :=
  support_iff check_e269e9779c04_10 e
example : tests check_e269e9779c04_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第六条（节选）　常委会举行会议，应当合理安排会期、议程和日程，提高议事质量和效率。
主语或事项与履行记录
-/
def check_20a0ab9dc7a3_6 : Rule :=
  ⟨"常委会举行会议，", .subject, "应当合理安排会期、议程和日程，提高议事质量和效率"⟩
theorem rule_20a0ab9dc7a3_6 (e : Evidence) :
    review check_20a0ab9dc7a3_6 e = .supports ↔ e.scope check_20a0ab9dc7a3_6.lead = .yes ∧
      e.subject check_20a0ab9dc7a3_6.lead = .yes ∧ frameMatches check_20a0ab9dc7a3_6 e = .yes ∧ e.excepted = .no ∧
      found check_20a0ab9dc7a3_6 e true = true ∧ found check_20a0ab9dc7a3_6 e false = false :=
  support_iff check_20a0ab9dc7a3_6 e
example : tests check_20a0ab9dc7a3_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第四十条（节选）　常委会听取的各项报告，常委会的审议意见和作出的决议、决定，自治区有关机关对审议意见研究处理情况或者执行决议、决定情况的报告，应当向自治区人民代表大会代表通报，并向社会公布。
主语或事项与履行记录
-/
def check_20a0ab9dc7a3_40 : Rule :=
  ⟨"常委会听取的各项报告，常委会的审议意见和作出的决议、决定，自治区有关机关对审议意见研究处理情况或者执行决议、决定情况的报告，", .subject, "应当向自治区人民代表大会代表通报，并向社会公布"⟩
theorem rule_20a0ab9dc7a3_40 (e : Evidence) :
    review check_20a0ab9dc7a3_40 e = .supports ↔ e.scope check_20a0ab9dc7a3_40.lead = .yes ∧
      e.subject check_20a0ab9dc7a3_40.lead = .yes ∧ frameMatches check_20a0ab9dc7a3_40 e = .yes ∧ e.excepted = .no ∧
      found check_20a0ab9dc7a3_40 e true = true ∧ found check_20a0ab9dc7a3_40 e false = false :=
  support_iff check_20a0ab9dc7a3_40 e
example : tests check_20a0ab9dc7a3_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第四十六条（节选）　职工董事、职工监事的变更、罢免，应当由职工（代表）大会依照法定程序进行。
主语或事项与履行记录
-/
def check_b25e711425e5_46 : Rule :=
  ⟨"职工董事、职工监事的变更、罢免，", .subject, "应当由职工（代表）大会依照法定程序进行"⟩
theorem rule_b25e711425e5_46 (e : Evidence) :
    review check_b25e711425e5_46 e = .supports ↔ e.scope check_b25e711425e5_46.lead = .yes ∧
      e.subject check_b25e711425e5_46.lead = .yes ∧ frameMatches check_b25e711425e5_46 e = .yes ∧ e.excepted = .no ∧
      found check_b25e711425e5_46 e true = true ∧ found check_b25e711425e5_46 e false = false :=
  support_iff check_b25e711425e5_46 e
example : tests check_b25e711425e5_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第十五条（节选）　预拌混凝土生产企业、预拌砂浆生产企业、水泥制品（构件）生产企业生产，应当全部使用散装水泥。
主语或事项与履行记录
-/
def check_bb61ac1fccbc_15 : Rule :=
  ⟨"预拌混凝土生产企业、预拌砂浆生产企业、水泥制品（构件）生产企业生产，", .subject, "应当全部使用散装水泥"⟩
theorem rule_bb61ac1fccbc_15 (e : Evidence) :
    review check_bb61ac1fccbc_15 e = .supports ↔ e.scope check_bb61ac1fccbc_15.lead = .yes ∧
      e.subject check_bb61ac1fccbc_15.lead = .yes ∧ frameMatches check_bb61ac1fccbc_15 e = .yes ∧ e.excepted = .no ∧
      found check_bb61ac1fccbc_15 e true = true ∧ found check_bb61ac1fccbc_15 e false = false :=
  support_iff check_bb61ac1fccbc_15 e
example : tests check_bb61ac1fccbc_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第二十九条（节选）　在粮食、糖料蔗等大宗农产品生产集中区域应当按照合理布局的原则，扶持建设规模化育秧（苗）场所、粮食烘干场所和高性能大型农业机械集中停放场所、区域性维修保养场所等农业机械化基础设施。
主语或事项与履行记录
-/
def check_b059cde410f3_29 : Rule :=
  ⟨"在粮食、糖料蔗等大宗农产品生产集中区域", .subject, "应当按照合理布局的原则，扶持建设规模化育秧（苗）场所、粮食烘干场所和高性能大型农业机械集中停放场所、区域性维修保养场所等农业机械化基础设施"⟩
theorem rule_b059cde410f3_29 (e : Evidence) :
    review check_b059cde410f3_29 e = .supports ↔ e.scope check_b059cde410f3_29.lead = .yes ∧
      e.subject check_b059cde410f3_29.lead = .yes ∧ frameMatches check_b059cde410f3_29 e = .yes ∧ e.excepted = .no ∧
      found check_b059cde410f3_29 e true = true ∧ found check_b059cde410f3_29 e false = false :=
  support_iff check_b059cde410f3_29 e
example : tests check_b059cde410f3_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第十七条（节选）　向农田提供的城市垃圾、污泥，必须符合国家有关标准。
主语或事项与履行记录
-/
def check_38c2bb4ab0e1_17 : Rule :=
  ⟨"向农田提供的城市垃圾、污泥，", .subject, "必须符合国家有关标准"⟩
theorem rule_38c2bb4ab0e1_17 (e : Evidence) :
    review check_38c2bb4ab0e1_17 e = .supports ↔ e.scope check_38c2bb4ab0e1_17.lead = .yes ∧
      e.subject check_38c2bb4ab0e1_17.lead = .yes ∧ frameMatches check_38c2bb4ab0e1_17 e = .yes ∧ e.excepted = .no ∧
      found check_38c2bb4ab0e1_17 e true = true ∧ found check_38c2bb4ab0e1_17 e false = false :=
  support_iff check_38c2bb4ab0e1_17 e
example : tests check_38c2bb4ab0e1_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第二十七条（节选）　农村集体经济组织管理机构及其经营单位主要负责人离任、农村集体经济组织的年终收益分配，应当由乡（镇）农村经济经营管理机构对集体资产进行审计。
主语或事项与履行记录
-/
def check_7fdd8cbc6f7a_27 : Rule :=
  ⟨"农村集体经济组织管理机构及其经营单位主要负责人离任、农村集体经济组织的年终收益分配，", .subject, "应当由乡（镇）农村经济经营管理机构对集体资产进行审计"⟩
theorem rule_7fdd8cbc6f7a_27 (e : Evidence) :
    review check_7fdd8cbc6f7a_27 e = .supports ↔ e.scope check_7fdd8cbc6f7a_27.lead = .yes ∧
      e.subject check_7fdd8cbc6f7a_27.lead = .yes ∧ frameMatches check_7fdd8cbc6f7a_27 e = .yes ∧ e.excepted = .no ∧
      found check_7fdd8cbc6f7a_27 e true = true ∧ found check_7fdd8cbc6f7a_27 e false = false :=
  support_iff check_7fdd8cbc6f7a_27 e
example : tests check_7fdd8cbc6f7a_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第七条（节选）　司法鉴定机构和司法鉴定人从事司法鉴定业务，实行司法鉴定人负责制度，应当遵守法律、法规，恪守职业道德和执业纪律，执行科学统一的司法鉴定程序、技术标准和操作规范，接受社会监督。
主语或事项与履行记录
-/
def check_31a6894971ec_7 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人从事司法鉴定业务，实行司法鉴定人负责制度，", .subject, "应当遵守法律、法规，恪守职业道德和执业纪律，执行科学统一的司法鉴定程序、技术标准和操作规范，接受社会监督"⟩
theorem rule_31a6894971ec_7 (e : Evidence) :
    review check_31a6894971ec_7 e = .supports ↔ e.scope check_31a6894971ec_7.lead = .yes ∧
      e.subject check_31a6894971ec_7.lead = .yes ∧ frameMatches check_31a6894971ec_7 e = .yes ∧ e.excepted = .no ∧
      found check_31a6894971ec_7 e true = true ∧ found check_31a6894971ec_7 e false = false :=
  support_iff check_31a6894971ec_7 e
example : tests check_31a6894971ec_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第二十五条（节选）　委托人委托司法鉴定机构进行司法鉴定，应当出具司法鉴定委托书，向司法鉴定机构提供司法鉴定材料，并对司法鉴定材料的合法性、完整性、真实性负责。
主语或事项与履行记录
-/
def check_31a6894971ec_25 : Rule :=
  ⟨"委托人委托司法鉴定机构进行司法鉴定，", .subject, "应当出具司法鉴定委托书，向司法鉴定机构提供司法鉴定材料，并对司法鉴定材料的合法性、完整性、真实性负责"⟩
theorem rule_31a6894971ec_25 (e : Evidence) :
    review check_31a6894971ec_25 e = .supports ↔ e.scope check_31a6894971ec_25.lead = .yes ∧
      e.subject check_31a6894971ec_25.lead = .yes ∧ frameMatches check_31a6894971ec_25 e = .yes ∧ e.excepted = .no ∧
      found check_31a6894971ec_25 e true = true ∧ found check_31a6894971ec_25 e false = false :=
  support_iff check_31a6894971ec_25 e
example : tests check_31a6894971ec_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第三条（节选）　常委会听取和审议专项工作报告，应当遵循监督法规定的原则。
主语或事项与履行记录
-/
def check_4bcaa70420bf_3 : Rule :=
  ⟨"常委会听取和审议专项工作报告，", .subject, "应当遵循监督法规定的原则"⟩
theorem rule_4bcaa70420bf_3 (e : Evidence) :
    review check_4bcaa70420bf_3 e = .supports ↔ e.scope check_4bcaa70420bf_3.lead = .yes ∧
      e.subject check_4bcaa70420bf_3.lead = .yes ∧ frameMatches check_4bcaa70420bf_3 e = .yes ∧ e.excepted = .no ∧
      found check_4bcaa70420bf_3 e true = true ∧ found check_4bcaa70420bf_3 e false = false :=
  support_iff check_4bcaa70420bf_3 e
example : tests check_4bcaa70420bf_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第三条（节选）　常委会开展执法检查，应当对照法律、行政法规、地方性法规或者相关法律法规制度规定的职责，遵循监督法规定的原则。
主语或事项与履行记录
-/
def check_8472b5f24357_3 : Rule :=
  ⟨"常委会开展执法检查，", .subject, "应当对照法律、行政法规、地方性法规或者相关法律法规制度规定的职责，遵循监督法规定的原则"⟩
theorem rule_8472b5f24357_3 (e : Evidence) :
    review check_8472b5f24357_3 e = .supports ↔ e.scope check_8472b5f24357_3.lead = .yes ∧
      e.subject check_8472b5f24357_3.lead = .yes ∧ frameMatches check_8472b5f24357_3 e = .yes ∧ e.excepted = .no ∧
      found check_8472b5f24357_3 e true = true ∧ found check_8472b5f24357_3 e false = false :=
  support_iff check_8472b5f24357_3 e
example : tests check_8472b5f24357_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第四条（节选）　常委会应当根据本行政区域的实际，依照监督法的规定，围绕法律、行政法规、地方性法规或者相关法律法规制度在本行政区域实施中涉及改革发展稳定大局和人民群众切身利益、社会普遍关注的重大问题，有计划地对相关的法律、行政法规、地方性法规或者法律法规制度的实施情况组织执法检查。
主语或事项与履行记录
-/
def check_8472b5f24357_4 : Rule :=
  ⟨"常委会", .subject, "应当根据本行政区域的实际，依照监督法的规定，围绕法律、行政法规、地方性法规或者相关法律法规制度在本行政区域实施中涉及改革发展稳定大局和人民群众切身利益、社会普遍关注的重大问题，有计划地对相关的法律、行政法规、地方性法规或者法律法规制度的实施情况组织执法检查"⟩
theorem rule_8472b5f24357_4 (e : Evidence) :
    review check_8472b5f24357_4 e = .supports ↔ e.scope check_8472b5f24357_4.lead = .yes ∧
      e.subject check_8472b5f24357_4.lead = .yes ∧ frameMatches check_8472b5f24357_4 e = .yes ∧ e.excepted = .no ∧
      found check_8472b5f24357_4 e true = true ∧ found check_8472b5f24357_4 e false = false :=
  support_iff check_8472b5f24357_4 e
set_option maxRecDepth 4096 in
example : tests check_8472b5f24357_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第六条（节选）　县级以上人民政府作出重大决策，应当在出台前向本级人民代表大会常务委员会报告。
主语或事项与履行记录
-/
def check_d16c39584e59_6 : Rule :=
  ⟨"县级以上人民政府作出重大决策，", .subject, "应当在出台前向本级人民代表大会常务委员会报告"⟩
theorem rule_d16c39584e59_6 (e : Evidence) :
    review check_d16c39584e59_6 e = .supports ↔ e.scope check_d16c39584e59_6.lead = .yes ∧
      e.subject check_d16c39584e59_6.lead = .yes ∧ frameMatches check_d16c39584e59_6 e = .yes ∧ e.excepted = .no ∧
      found check_d16c39584e59_6 e true = true ∧ found check_d16c39584e59_6 e false = false :=
  support_iff check_d16c39584e59_6 e
example : tests check_d16c39584e59_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第八条（节选）　解决土地山林水利权属纠纷应当通过说服、疏导等方法，引导权属纠纷当事人互谅互让，在兼顾各方利益的基础上，自行达成和解或者达成调解协议。
主语或事项与履行记录
-/
def check_edea94233596_8 : Rule :=
  ⟨"解决土地山林水利权属纠纷", .subject, "应当通过说服、疏导等方法，引导权属纠纷当事人互谅互让，在兼顾各方利益的基础上，自行达成和解或者达成调解协议"⟩
theorem rule_edea94233596_8 (e : Evidence) :
    review check_edea94233596_8 e = .supports ↔ e.scope check_edea94233596_8.lead = .yes ∧
      e.subject check_edea94233596_8.lead = .yes ∧ frameMatches check_edea94233596_8 e = .yes ∧ e.excepted = .no ∧
      found check_edea94233596_8 e true = true ∧ found check_edea94233596_8 e false = false :=
  support_iff check_edea94233596_8 e
example : tests check_edea94233596_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第十二条（节选）　各级人民政府处理土地山林水利权属纠纷，应当先行调解，调解贯穿于受理、办理、决定全过程。
主语或事项与履行记录
-/
def check_edea94233596_12 : Rule :=
  ⟨"各级人民政府处理土地山林水利权属纠纷，", .subject, "应当先行调解，调解贯穿于受理、办理、决定全过程"⟩
theorem rule_edea94233596_12 (e : Evidence) :
    review check_edea94233596_12 e = .supports ↔ e.scope check_edea94233596_12.lead = .yes ∧
      e.subject check_edea94233596_12.lead = .yes ∧ frameMatches check_edea94233596_12 e = .yes ∧ e.excepted = .no ∧
      found check_edea94233596_12 e true = true ∧ found check_edea94233596_12 e false = false :=
  support_iff check_edea94233596_12 e
example : tests check_edea94233596_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第二十六条（节选）　调处工作人员进行土地山林水利权属纠纷现场实地调查、勘验，应当邀请当地基层组织代表参加，通知权属纠纷当事人到场。
主语或事项与履行记录
-/
def check_edea94233596_26 : Rule :=
  ⟨"调处工作人员进行土地山林水利权属纠纷现场实地调查、勘验，", .subject, "应当邀请当地基层组织代表参加，通知权属纠纷当事人到场"⟩
theorem rule_edea94233596_26 (e : Evidence) :
    review check_edea94233596_26 e = .supports ↔ e.scope check_edea94233596_26.lead = .yes ∧
      e.subject check_edea94233596_26.lead = .yes ∧ frameMatches check_edea94233596_26 e = .yes ∧ e.excepted = .no ∧
      found check_edea94233596_26 e true = true ∧ found check_edea94233596_26 e false = false :=
  support_iff check_edea94233596_26 e
example : tests check_edea94233596_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第二十二条（节选）　耕地应当优先用于粮食和油、糖、蔬菜等农产品生产。
主语或事项与履行记录
-/
def check_0cca74435909_22 : Rule :=
  ⟨"耕地", .subject, "应当优先用于粮食和油、糖、蔬菜等农产品生产"⟩
theorem rule_0cca74435909_22 (e : Evidence) :
    review check_0cca74435909_22 e = .supports ↔ e.scope check_0cca74435909_22.lead = .yes ∧
      e.subject check_0cca74435909_22.lead = .yes ∧ frameMatches check_0cca74435909_22 e = .yes ∧ e.excepted = .no ∧
      found check_0cca74435909_22 e true = true ∧ found check_0cca74435909_22 e false = false :=
  support_iff check_0cca74435909_22 e
example : tests check_0cca74435909_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第三十一条（节选）　外商投资企业工会的活动，一般应当在业余时间进行。
主语或事项与履行记录
-/
def check_56290dbb403d_31 : Rule :=
  ⟨"外商投资企业工会的活动，一般", .subject, "应当在业余时间进行"⟩
theorem rule_56290dbb403d_31 (e : Evidence) :
    review check_56290dbb403d_31 e = .supports ↔ e.scope check_56290dbb403d_31.lead = .yes ∧
      e.subject check_56290dbb403d_31.lead = .yes ∧ frameMatches check_56290dbb403d_31 e = .yes ∧ e.excepted = .no ∧
      found check_56290dbb403d_31 e true = true ∧ found check_56290dbb403d_31 e false = false :=
  support_iff check_56290dbb403d_31 e
example : tests check_56290dbb403d_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第三十七条（节选）　各化解矛盾纠纷责任主体应当通过法定途径分类处理信访事项，理顺信访与行政裁决、行政复议、仲裁和诉讼等制度的关系，畅通信访渠道，跟踪、协调和督促相关信访事项的办理。
主语或事项与履行记录
-/
def check_e482dc81a3c5_37 : Rule :=
  ⟨"各化解矛盾纠纷责任主体", .subject, "应当通过法定途径分类处理信访事项，理顺信访与行政裁决、行政复议、仲裁和诉讼等制度的关系，畅通信访渠道，跟踪、协调和督促相关信访事项的办理"⟩
theorem rule_e482dc81a3c5_37 (e : Evidence) :
    review check_e482dc81a3c5_37 e = .supports ↔ e.scope check_e482dc81a3c5_37.lead = .yes ∧
      e.subject check_e482dc81a3c5_37.lead = .yes ∧ frameMatches check_e482dc81a3c5_37 e = .yes ∧ e.excepted = .no ∧
      found check_e482dc81a3c5_37 e true = true ∧ found check_e482dc81a3c5_37 e false = false :=
  support_iff check_e482dc81a3c5_37 e
example : tests check_e482dc81a3c5_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第四十三条（节选）　各化解矛盾纠纷责任主体应当加强信息化建设，运用互联网、大数据、人工智能等技术手段，增强矛盾纠纷的预测、筛选和排查，完善信息共享平台，开展在线协商、在线调解等工作，实现在线办理、咨询、监督以及联网核查，通过线上线下联动为当事人提供一站式化解矛盾纠纷服务。
主语或事项与履行记录
-/
def check_e482dc81a3c5_43 : Rule :=
  ⟨"各化解矛盾纠纷责任主体", .subject, "应当加强信息化建设，运用互联网、大数据、人工智能等技术手段，增强矛盾纠纷的预测、筛选和排查，完善信息共享平台，开展在线协商、在线调解等工作，实现在线办理、咨询、监督以及联网核查，通过线上线下联动为当事人提供一站式化解矛盾纠纷服务"⟩
theorem rule_e482dc81a3c5_43 (e : Evidence) :
    review check_e482dc81a3c5_43 e = .supports ↔ e.scope check_e482dc81a3c5_43.lead = .yes ∧
      e.subject check_e482dc81a3c5_43.lead = .yes ∧ frameMatches check_e482dc81a3c5_43 e = .yes ∧ e.excepted = .no ∧
      found check_e482dc81a3c5_43 e true = true ∧ found check_e482dc81a3c5_43 e false = false :=
  support_iff check_e482dc81a3c5_43 e
set_option maxRecDepth 4096 in
example : tests check_e482dc81a3c5_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第二十三条（节选）　自治区人民政府制定、调整义务教育阶段学校学生人均公用经费标准，必须满足教育教学基本需要，并根据经济和社会发展状况适时调整，逐步提高学校学生人均公用经费保障水平。
主语或事项与履行记录
-/
def check_ef1d1c65a24d_23 : Rule :=
  ⟨"自治区人民政府制定、调整义务教育阶段学校学生人均公用经费标准，", .subject, "必须满足教育教学基本需要，并根据经济和社会发展状况适时调整，逐步提高学校学生人均公用经费保障水平"⟩
theorem rule_ef1d1c65a24d_23 (e : Evidence) :
    review check_ef1d1c65a24d_23 e = .supports ↔ e.scope check_ef1d1c65a24d_23.lead = .yes ∧
      e.subject check_ef1d1c65a24d_23.lead = .yes ∧ frameMatches check_ef1d1c65a24d_23 e = .yes ∧ e.excepted = .no ∧
      found check_ef1d1c65a24d_23 e true = true ∧ found check_ef1d1c65a24d_23 e false = false :=
  support_iff check_ef1d1c65a24d_23 e
example : tests check_ef1d1c65a24d_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第二十一条（节选）　执行机关提请本级人民代表大会主席团或者常务委员会许可执行限制代表人身自由措施应当书面报告。
主语或事项与履行记录
-/
def check_ffa403c61c12_21 : Rule :=
  ⟨"执行机关提请本级人民代表大会主席团或者常务委员会许可执行限制代表人身自由措施", .subject, "应当书面报告"⟩
theorem rule_ffa403c61c12_21 (e : Evidence) :
    review check_ffa403c61c12_21 e = .supports ↔ e.scope check_ffa403c61c12_21.lead = .yes ∧
      e.subject check_ffa403c61c12_21.lead = .yes ∧ frameMatches check_ffa403c61c12_21 e = .yes ∧ e.excepted = .no ∧
      found check_ffa403c61c12_21 e true = true ∧ found check_ffa403c61c12_21 e false = false :=
  support_iff check_ffa403c61c12_21 e
example : tests check_ffa403c61c12_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第二十七条（节选）　收费公路在收费期间的小修、中修、大修、改善工程等公路养护所发生的费用，应当在收取的车辆通行费中列支。
主语或事项与履行记录
-/
def check_88f858509487_27 : Rule :=
  ⟨"收费公路在收费期间的小修、中修、大修、改善工程等公路养护所发生的费用，", .subject, "应当在收取的车辆通行费中列支"⟩
theorem rule_88f858509487_27 (e : Evidence) :
    review check_88f858509487_27 e = .supports ↔ e.scope check_88f858509487_27.lead = .yes ∧
      e.subject check_88f858509487_27.lead = .yes ∧ frameMatches check_88f858509487_27 e = .yes ∧ e.excepted = .no ∧
      found check_88f858509487_27 e true = true ∧ found check_88f858509487_27 e false = false :=
  support_iff check_88f858509487_27 e
example : tests check_88f858509487_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第二十条（节选）　居民委员会决定问题，应当坚持群众路线，充分发扬民主，实行少数服从多数的民主决策机制和公开透明的工作原则。
主语或事项与履行记录
-/
def check_f322ead241b9_20 : Rule :=
  ⟨"居民委员会决定问题，", .subject, "应当坚持群众路线，充分发扬民主，实行少数服从多数的民主决策机制和公开透明的工作原则"⟩
theorem rule_f322ead241b9_20 (e : Evidence) :
    review check_f322ead241b9_20 e = .supports ↔ e.scope check_f322ead241b9_20.lead = .yes ∧
      e.subject check_f322ead241b9_20.lead = .yes ∧ frameMatches check_f322ead241b9_20 e = .yes ∧ e.excepted = .no ∧
      found check_f322ead241b9_20 e true = true ∧ found check_f322ead241b9_20 e false = false :=
  support_iff check_f322ead241b9_20 e
example : tests check_f322ead241b9_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第四条（节选）　自治区人民代表大会和归侨、侨眷人数较多地方的人民代表大会，应当有适当名额的归侨、侨眷代表。
主语或事项与履行记录
-/
def check_fc59ea3c9b87_4 : Rule :=
  ⟨"自治区人民代表大会和归侨、侨眷人数较多地方的人民代表大会，", .subject, "应当有适当名额的归侨、侨眷代表"⟩
theorem rule_fc59ea3c9b87_4 (e : Evidence) :
    review check_fc59ea3c9b87_4 e = .supports ↔ e.scope check_fc59ea3c9b87_4.lead = .yes ∧
      e.subject check_fc59ea3c9b87_4.lead = .yes ∧ frameMatches check_fc59ea3c9b87_4 e = .yes ∧ e.excepted = .no ∧
      found check_fc59ea3c9b87_4 e true = true ∧ found check_fc59ea3c9b87_4 e false = false :=
  support_iff check_fc59ea3c9b87_4 e
example : tests check_fc59ea3c9b87_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第二十条（节选）　需由村民会议或者村民代表会议决定的重要事项，应当先经村党组织研究讨论。
主语或事项与履行记录
-/
def check_3eb5c590b56d_20 : Rule :=
  ⟨"需由村民会议或者村民代表会议决定的重要事项，", .subject, "应当先经村党组织研究讨论"⟩
theorem rule_3eb5c590b56d_20 (e : Evidence) :
    review check_3eb5c590b56d_20 e = .supports ↔ e.scope check_3eb5c590b56d_20.lead = .yes ∧
      e.subject check_3eb5c590b56d_20.lead = .yes ∧ frameMatches check_3eb5c590b56d_20 e = .yes ∧ e.excepted = .no ∧
      found check_3eb5c590b56d_20 e true = true ∧ found check_3eb5c590b56d_20 e false = false :=
  support_iff check_3eb5c590b56d_20 e
example : tests check_3eb5c590b56d_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第二十八条（节选）　采伐森林、林木的单位或者个人，应当采取有效水土保持措施，防止水土流失。
主语或事项与履行记录
-/
def check_62b6d113b4d1_28 : Rule :=
  ⟨"采伐森林、林木的单位或者个人，", .subject, "应当采取有效水土保持措施，防止水土流失"⟩
theorem rule_62b6d113b4d1_28 (e : Evidence) :
    review check_62b6d113b4d1_28 e = .supports ↔ e.scope check_62b6d113b4d1_28.lead = .yes ∧
      e.subject check_62b6d113b4d1_28.lead = .yes ∧ frameMatches check_62b6d113b4d1_28 e = .yes ∧ e.excepted = .no ∧
      found check_62b6d113b4d1_28 e true = true ∧ found check_62b6d113b4d1_28 e false = false :=
  support_iff check_62b6d113b4d1_28 e
example : tests check_62b6d113b4d1_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第三十四条（节选）　农村居民销售个人所有的零星木材，应当持有村民委员会出具的证明。
主语或事项与履行记录
-/
def check_62b6d113b4d1_34 : Rule :=
  ⟨"农村居民销售个人所有的零星木材，", .subject, "应当持有村民委员会出具的证明"⟩
theorem rule_62b6d113b4d1_34 (e : Evidence) :
    review check_62b6d113b4d1_34 e = .supports ↔ e.scope check_62b6d113b4d1_34.lead = .yes ∧
      e.subject check_62b6d113b4d1_34.lead = .yes ∧ frameMatches check_62b6d113b4d1_34 e = .yes ∧ e.excepted = .no ∧
      found check_62b6d113b4d1_34 e true = true ∧ found check_62b6d113b4d1_34 e false = false :=
  support_iff check_62b6d113b4d1_34 e
example : tests check_62b6d113b4d1_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第十四条（节选）　在江河、湖泊、水库、渠道、运河上新建、改建或者扩大排污口的建设单位或者个人应当编制排污口的设置方案、该项目的环境影响报告书（表），报有审批权的生态环境主管部门审批。
主语或事项与履行记录
-/
def check_1082d7ebd9a5_14 : Rule :=
  ⟨"在江河、湖泊、水库、渠道、运河上新建、改建或者扩大排污口的建设单位或者个人", .subject, "应当编制排污口的设置方案、该项目的环境影响报告书（表），报有审批权的生态环境主管部门审批"⟩
theorem rule_1082d7ebd9a5_14 (e : Evidence) :
    review check_1082d7ebd9a5_14 e = .supports ↔ e.scope check_1082d7ebd9a5_14.lead = .yes ∧
      e.subject check_1082d7ebd9a5_14.lead = .yes ∧ frameMatches check_1082d7ebd9a5_14 e = .yes ∧ e.excepted = .no ∧
      found check_1082d7ebd9a5_14 e true = true ∧ found check_1082d7ebd9a5_14 e false = false :=
  support_iff check_1082d7ebd9a5_14 e
example : tests check_1082d7ebd9a5_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第十六条（节选）　开采地下水，必须在水资源调查评价的基础上，实行统一规划，加强监督管理，维持采补平衡。
主语或事项与履行记录
-/
def check_1082d7ebd9a5_16 : Rule :=
  ⟨"开采地下水，", .subject, "必须在水资源调查评价的基础上，实行统一规划，加强监督管理，维持采补平衡"⟩
theorem rule_1082d7ebd9a5_16 (e : Evidence) :
    review check_1082d7ebd9a5_16 e = .supports ↔ e.scope check_1082d7ebd9a5_16.lead = .yes ∧
      e.subject check_1082d7ebd9a5_16.lead = .yes ∧ frameMatches check_1082d7ebd9a5_16 e = .yes ∧ e.excepted = .no ∧
      found check_1082d7ebd9a5_16 e true = true ∧ found check_1082d7ebd9a5_16 e false = false :=
  support_iff check_1082d7ebd9a5_16 e
example : tests check_1082d7ebd9a5_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第二十二条（节选）　学校、广场、绿地、体育场馆、公园、人防工程等适宜场所应当确定为紧急疏散场所。
主语或事项与履行记录
-/
def check_1f21668d2bba_22 : Rule :=
  ⟨"学校、广场、绿地、体育场馆、公园、人防工程等适宜场所", .subject, "应当确定为紧急疏散场所"⟩
theorem rule_1f21668d2bba_22 (e : Evidence) :
    review check_1f21668d2bba_22 e = .supports ↔ e.scope check_1f21668d2bba_22.lead = .yes ∧
      e.subject check_1f21668d2bba_22.lead = .yes ∧ frameMatches check_1f21668d2bba_22 e = .yes ∧ e.excepted = .no ∧
      found check_1f21668d2bba_22 e true = true ∧ found check_1f21668d2bba_22 e false = false :=
  support_iff check_1f21668d2bba_22 e
example : tests check_1f21668d2bba_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第四十四条（节选）　财政支持的各类公园、博物馆、美术馆、科技馆、纪念馆、公共图书馆、文化馆等公共文化服务设施和体育场馆，应当向老年人免费开放。
主语或事项与履行记录
-/
def check_d3d3cafba063_44 : Rule :=
  ⟨"财政支持的各类公园、博物馆、美术馆、科技馆、纪念馆、公共图书馆、文化馆等公共文化服务设施和体育场馆，", .subject, "应当向老年人免费开放"⟩
theorem rule_d3d3cafba063_44 (e : Evidence) :
    review check_d3d3cafba063_44 e = .supports ↔ e.scope check_d3d3cafba063_44.lead = .yes ∧
      e.subject check_d3d3cafba063_44.lead = .yes ∧ frameMatches check_d3d3cafba063_44 e = .yes ∧ e.excepted = .no ∧
      found check_d3d3cafba063_44 e true = true ∧ found check_d3d3cafba063_44 e false = false :=
  support_iff check_d3d3cafba063_44 e
example : tests check_d3d3cafba063_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第五十一条（节选）　老年公寓等专门为老年人设计的居住建筑，应当符合老年人居住建筑设计标准，满足老年人对居住场所的安全、卫生、便利、舒适等基本要求。
主语或事项与履行记录
-/
def check_d3d3cafba063_51 : Rule :=
  ⟨"老年公寓等专门为老年人设计的居住建筑，", .subject, "应当符合老年人居住建筑设计标准，满足老年人对居住场所的安全、卫生、便利、舒适等基本要求"⟩
theorem rule_d3d3cafba063_51 (e : Evidence) :
    review check_d3d3cafba063_51 e = .supports ↔ e.scope check_d3d3cafba063_51.lead = .yes ∧
      e.subject check_d3d3cafba063_51.lead = .yes ∧ frameMatches check_d3d3cafba063_51 e = .yes ∧ e.excepted = .no ∧
      found check_d3d3cafba063_51 e true = true ∧ found check_d3d3cafba063_51 e false = false :=
  support_iff check_d3d3cafba063_51 e
example : tests check_d3d3cafba063_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3a50e6917a1f
原文节选
第二条（节选）　本自治区各级人民代表大会选举或者通过、县级以上各级人民代表大会常务委员会任命或者决定任命的国家工作人员，以及各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
办理场合与履行记录
-/
def check_4bc314b5ed1b_2 : Rule :=
  ⟨"本自治区各级人民代表大会选举或者通过、县级以上各级人民代表大会常务委员会任命或者决定任命的国家工作人员，以及各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时", .event, "应当公开进行宪法宣誓"⟩
theorem rule_4bc314b5ed1b_2 (e : Evidence) :
    review check_4bc314b5ed1b_2 e = .supports ↔ e.scope check_4bc314b5ed1b_2.lead = .yes ∧
      e.subject check_4bc314b5ed1b_2.lead = .yes ∧ frameMatches check_4bc314b5ed1b_2 e = .yes ∧ e.excepted = .no ∧
      found check_4bc314b5ed1b_2 e true = true ∧ found check_4bc314b5ed1b_2 e false = false :=
  support_iff check_4bc314b5ed1b_2 e
example : tests check_4bc314b5ed1b_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第六十条（节选）　巴马盘阳河流域生态环境保护范围内的居民和游客，应当保护生态环境，爱护旅游资源和设施，遵守旅游秩序和安全、卫生管理规定。
主语或事项与履行记录
-/
def check_43f787d9297f_60 : Rule :=
  ⟨"巴马盘阳河流域生态环境保护范围内的居民和游客，", .subject, "应当保护生态环境，爱护旅游资源和设施，遵守旅游秩序和安全、卫生管理规定"⟩
theorem rule_43f787d9297f_60 (e : Evidence) :
    review check_43f787d9297f_60 e = .supports ↔ e.scope check_43f787d9297f_60.lead = .yes ∧
      e.subject check_43f787d9297f_60.lead = .yes ∧ frameMatches check_43f787d9297f_60 e = .yes ∧ e.excepted = .no ∧
      found check_43f787d9297f_60 e true = true ∧ found check_43f787d9297f_60 e false = false :=
  support_iff check_43f787d9297f_60 e
example : tests check_43f787d9297f_60 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第三条（节选）　广播电视事业应当坚持为人民服务、为社会主义服务的方向，坚持正确的舆论导向，不断满足人民群众日益增长的精神文化需求。
主语或事项与履行记录
-/
def check_8980488282e3_3 : Rule :=
  ⟨"广播电视事业", .subject, "应当坚持为人民服务、为社会主义服务的方向，坚持正确的舆论导向，不断满足人民群众日益增长的精神文化需求"⟩
theorem rule_8980488282e3_3 (e : Evidence) :
    review check_8980488282e3_3 e = .supports ↔ e.scope check_8980488282e3_3.lead = .yes ∧
      e.subject check_8980488282e3_3.lead = .yes ∧ frameMatches check_8980488282e3_3 e = .yes ∧ e.excepted = .no ∧
      found check_8980488282e3_3 e true = true ∧ found check_8980488282e3_3 e false = false :=
  support_iff check_8980488282e3_3 e
example : tests check_8980488282e3_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第三条（节选）　在本自治区行政区域内从事建设工程经营活动的单位和个人必须遵守本条例。
主语或事项与履行记录
-/
def check_6dcfe50c32d3_3 : Rule :=
  ⟨"在本自治区行政区域内从事建设工程经营活动的单位和个人", .subject, "必须遵守本条例"⟩
theorem rule_6dcfe50c32d3_3 (e : Evidence) :
    review check_6dcfe50c32d3_3 e = .supports ↔ e.scope check_6dcfe50c32d3_3.lead = .yes ∧
      e.subject check_6dcfe50c32d3_3.lead = .yes ∧ frameMatches check_6dcfe50c32d3_3 e = .yes ∧ e.excepted = .no ∧
      found check_6dcfe50c32d3_3 e true = true ∧ found check_6dcfe50c32d3_3 e false = false :=
  support_iff check_6dcfe50c32d3_3 e
example : tests check_6dcfe50c32d3_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第二十八条（节选）　签订建设工程总包、承包、分包合同，必须严格执行国家和自治区有关工期、造价、质量、安全的规定，合理确定工期，合理计价，明确质量和安全要求。
主语或事项与履行记录
-/
def check_6dcfe50c32d3_28 : Rule :=
  ⟨"签订建设工程总包、承包、分包合同，", .subject, "必须严格执行国家和自治区有关工期、造价、质量、安全的规定，合理确定工期，合理计价，明确质量和安全要求"⟩
theorem rule_6dcfe50c32d3_28 (e : Evidence) :
    review check_6dcfe50c32d3_28 e = .supports ↔ e.scope check_6dcfe50c32d3_28.lead = .yes ∧
      e.subject check_6dcfe50c32d3_28.lead = .yes ∧ frameMatches check_6dcfe50c32d3_28 e = .yes ∧ e.excepted = .no ∧
      found check_6dcfe50c32d3_28 e true = true ∧ found check_6dcfe50c32d3_28 e false = false :=
  support_iff check_6dcfe50c32d3_28 e
example : tests check_6dcfe50c32d3_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第十一条（节选）　业主与勘察、设计、施工、监理和材料供应等单位签订的合同，应当明确质量要求。
主语或事项与履行记录
-/
def check_e8d6f1c2289c_11 : Rule :=
  ⟨"业主与勘察、设计、施工、监理和材料供应等单位签订的合同，", .subject, "应当明确质量要求"⟩
theorem rule_e8d6f1c2289c_11 (e : Evidence) :
    review check_e8d6f1c2289c_11 e = .supports ↔ e.scope check_e8d6f1c2289c_11.lead = .yes ∧
      e.subject check_e8d6f1c2289c_11.lead = .yes ∧ frameMatches check_e8d6f1c2289c_11 e = .yes ∧ e.excepted = .no ∧
      found check_e8d6f1c2289c_11 e true = true ∧ found check_e8d6f1c2289c_11 e false = false :=
  support_iff check_e8d6f1c2289c_11 e
example : tests check_e8d6f1c2289c_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第十四条（节选）　开发区的设立、升级、规划面积或者区位调整，应当符合国土空间规划和自治区开发区总体发展规划要求，具备国家和自治区规定的条件。
主语或事项与履行记录
-/
def check_be749c895b3d_14 : Rule :=
  ⟨"开发区的设立、升级、规划面积或者区位调整，", .subject, "应当符合国土空间规划和自治区开发区总体发展规划要求，具备国家和自治区规定的条件"⟩
theorem rule_be749c895b3d_14 (e : Evidence) :
    review check_be749c895b3d_14 e = .supports ↔ e.scope check_be749c895b3d_14.lead = .yes ∧
      e.subject check_be749c895b3d_14.lead = .yes ∧ frameMatches check_be749c895b3d_14 e = .yes ∧ e.excepted = .no ∧
      found check_be749c895b3d_14 e true = true ∧ found check_be749c895b3d_14 e false = false :=
  support_iff check_be749c895b3d_14 e
example : tests check_be749c895b3d_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第十三条（节选）　扶贫对象的精准识别和脱贫认定，应当严格按照国家和自治区确定的识别认定标准，坚持客观公正、公开透明、程序规范、群众认可、社会认同的原则。
主语或事项与履行记录
-/
def check_cc06983fe49c_13 : Rule :=
  ⟨"扶贫对象的精准识别和脱贫认定，", .subject, "应当严格按照国家和自治区确定的识别认定标准，坚持客观公正、公开透明、程序规范、群众认可、社会认同的原则"⟩
theorem rule_cc06983fe49c_13 (e : Evidence) :
    review check_cc06983fe49c_13 e = .supports ↔ e.scope check_cc06983fe49c_13.lead = .yes ∧
      e.subject check_cc06983fe49c_13.lead = .yes ∧ frameMatches check_cc06983fe49c_13 e = .yes ∧ e.excepted = .no ∧
      found check_cc06983fe49c_13 e true = true ∧ found check_cc06983fe49c_13 e false = false :=
  support_iff check_cc06983fe49c_13 e
example : tests check_cc06983fe49c_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第十二条（节选）　国家机关、社会团体、事业单位接受赞助、捐赠和政府授权收取的资金、基金、附加、集资等各项收入，必须使用专用收据。
主语或事项与履行记录
-/
def check_a4b86dedb239_12 : Rule :=
  ⟨"国家机关、社会团体、事业单位接受赞助、捐赠和政府授权收取的资金、基金、附加、集资等各项收入，", .subject, "必须使用专用收据"⟩
theorem rule_a4b86dedb239_12 (e : Evidence) :
    review check_a4b86dedb239_12 e = .supports ↔ e.scope check_a4b86dedb239_12.lead = .yes ∧
      e.subject check_a4b86dedb239_12.lead = .yes ∧ frameMatches check_a4b86dedb239_12 e = .yes ∧ e.excepted = .no ∧
      found check_a4b86dedb239_12 e true = true ∧ found check_a4b86dedb239_12 e false = false :=
  support_iff check_a4b86dedb239_12 e
example : tests check_a4b86dedb239_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第十三条（节选）　国家机关、社会团体、事业单位之间往来款，必须使用行政事业单位的一般收款收据。
主语或事项与履行记录
-/
def check_a4b86dedb239_13 : Rule :=
  ⟨"国家机关、社会团体、事业单位之间往来款，", .subject, "必须使用行政事业单位的一般收款收据"⟩
theorem rule_a4b86dedb239_13 (e : Evidence) :
    review check_a4b86dedb239_13 e = .supports ↔ e.scope check_a4b86dedb239_13.lead = .yes ∧
      e.subject check_a4b86dedb239_13.lead = .yes ∧ frameMatches check_a4b86dedb239_13 e = .yes ∧ e.excepted = .no ∧
      found check_a4b86dedb239_13 e true = true ∧ found check_a4b86dedb239_13 e false = false :=
  support_iff check_a4b86dedb239_13 e
example : tests check_a4b86dedb239_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第十五条（节选）　本办法第十二条、第十三条、第十四条规定外的其他收费收入，必须分别使用行政性收费收据、事业性收费收据。
主语或事项与履行记录
-/
def check_a4b86dedb239_15 : Rule :=
  ⟨"本办法第十二条、第十三条、第十四条规定外的其他收费收入，", .subject, "必须分别使用行政性收费收据、事业性收费收据"⟩
theorem rule_a4b86dedb239_15 (e : Evidence) :
    review check_a4b86dedb239_15 e = .supports ↔ e.scope check_a4b86dedb239_15.lead = .yes ∧
      e.subject check_a4b86dedb239_15.lead = .yes ∧ frameMatches check_a4b86dedb239_15 e = .yes ∧ e.excepted = .no ∧
      found check_a4b86dedb239_15 e true = true ∧ found check_a4b86dedb239_15 e false = false :=
  support_iff check_a4b86dedb239_15 e
example : tests check_a4b86dedb239_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第二十五条（节选）　开发旅游资源和建设旅游设施，应当符合土地利用总体规划、城乡规划、旅游发展规划和旅游专项规划，遵守有关环境和资源保护等法律、法规的规定，严格控制在环境容量和资源承载力范围内。
主语或事项与履行记录
-/
def check_568236a136d9_25 : Rule :=
  ⟨"开发旅游资源和建设旅游设施，", .subject, "应当符合土地利用总体规划、城乡规划、旅游发展规划和旅游专项规划，遵守有关环境和资源保护等法律、法规的规定，严格控制在环境容量和资源承载力范围内"⟩
theorem rule_568236a136d9_25 (e : Evidence) :
    review check_568236a136d9_25 e = .supports ↔ e.scope check_568236a136d9_25.lead = .yes ∧
      e.subject check_568236a136d9_25.lead = .yes ∧ frameMatches check_568236a136d9_25 e = .yes ∧ e.excepted = .no ∧
      found check_568236a136d9_25 e true = true ∧ found check_568236a136d9_25 e false = false :=
  support_iff check_568236a136d9_25 e
example : tests check_568236a136d9_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第二十六条（节选）　对周边生产、生活可能产生较大影响的旅游项目，审批机关或者项目所在地县级人民政府在项目立项审批前应当通过组织召开听证会等多种途径，征求有关部门、专家学者、周边居民和社会公众的意见，进行多方案比较和论证。
主语或事项与履行记录
-/
def check_568236a136d9_26 : Rule :=
  ⟨"对周边生产、生活可能产生较大影响的旅游项目，审批机关或者项目所在地县级人民政府在项目立项审批前", .subject, "应当通过组织召开听证会等多种途径，征求有关部门、专家学者、周边居民和社会公众的意见，进行多方案比较和论证"⟩
theorem rule_568236a136d9_26 (e : Evidence) :
    review check_568236a136d9_26 e = .supports ↔ e.scope check_568236a136d9_26.lead = .yes ∧
      e.subject check_568236a136d9_26.lead = .yes ∧ frameMatches check_568236a136d9_26 e = .yes ∧ e.excepted = .no ∧
      found check_568236a136d9_26 e true = true ∧ found check_568236a136d9_26 e false = false :=
  support_iff check_568236a136d9_26 e
example : tests check_568236a136d9_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第十三条（节选）　异地公民在火葬区死亡的应当就地火化。
主语或事项与履行记录
-/
def check_357a4e09601b_13 : Rule :=
  ⟨"异地公民在火葬区死亡的", .subject, "应当就地火化"⟩
theorem rule_357a4e09601b_13 (e : Evidence) :
    review check_357a4e09601b_13 e = .supports ↔ e.scope check_357a4e09601b_13.lead = .yes ∧
      e.subject check_357a4e09601b_13.lead = .yes ∧ frameMatches check_357a4e09601b_13 e = .yes ∧ e.excepted = .no ∧
      found check_357a4e09601b_13 e true = true ∧ found check_357a4e09601b_13 e false = false :=
  support_iff check_357a4e09601b_13 e
example : tests check_357a4e09601b_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第二十五条（节选）　信教群众在丧事活动中举行的宗教仪式，必须在宗教活动场所内进行。
主语或事项与履行记录
-/
def check_357a4e09601b_25 : Rule :=
  ⟨"信教群众在丧事活动中举行的宗教仪式，", .subject, "必须在宗教活动场所内进行"⟩
theorem rule_357a4e09601b_25 (e : Evidence) :
    review check_357a4e09601b_25 e = .supports ↔ e.scope check_357a4e09601b_25.lead = .yes ∧
      e.subject check_357a4e09601b_25.lead = .yes ∧ frameMatches check_357a4e09601b_25 e = .yes ∧ e.excepted = .no ∧
      found check_357a4e09601b_25 e true = true ∧ found check_357a4e09601b_25 e false = false :=
  support_iff check_357a4e09601b_25 e
example : tests check_357a4e09601b_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第三十六条（节选）　采用集中空调系统且有稳定热水需求、建筑面积在二万平方米以上的新建（含改建、扩建）公共建筑，应当配套设计和建设空调余热回收利用装置。
主语或事项与履行记录
-/
def check_bc71b5b9cbe7_36 : Rule :=
  ⟨"采用集中空调系统且有稳定热水需求、建筑面积在二万平方米以上的新建（含改建、扩建）公共建筑，", .subject, "应当配套设计和建设空调余热回收利用装置"⟩
theorem rule_bc71b5b9cbe7_36 (e : Evidence) :
    review check_bc71b5b9cbe7_36 e = .supports ↔ e.scope check_bc71b5b9cbe7_36.lead = .yes ∧
      e.subject check_bc71b5b9cbe7_36.lead = .yes ∧ frameMatches check_bc71b5b9cbe7_36 e = .yes ∧ e.excepted = .no ∧
      found check_bc71b5b9cbe7_36 e true = true ∧ found check_bc71b5b9cbe7_36 e false = false :=
  support_iff check_bc71b5b9cbe7_36 e
example : tests check_bc71b5b9cbe7_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第二十二条（节选）　县级以上人民政府水行政主管部门或者其委托的水文机构，应当组织开展对本区域的水资源进行调查评价。
主语或事项与履行记录
-/
def check_11b53b821def_22 : Rule :=
  ⟨"县级以上人民政府水行政主管部门或者其委托的水文机构，", .subject, "应当组织开展对本区域的水资源进行调查评价"⟩
theorem rule_11b53b821def_22 (e : Evidence) :
    review check_11b53b821def_22 e = .supports ↔ e.scope check_11b53b821def_22.lead = .yes ∧
      e.subject check_11b53b821def_22.lead = .yes ∧ frameMatches check_11b53b821def_22 e = .yes ∧ e.excepted = .no ∧
      found check_11b53b821def_22 e true = true ∧ found check_11b53b821def_22 e false = false :=
  support_iff check_11b53b821def_22 e
example : tests check_11b53b821def_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第二十六条（节选）　水能资源开发利用项目业主和其委托的经营者，应当服从县级以上人民政府有关行政主管部门和流域管理机构对水资源的统一配置，按照已批复下泄流量的要求生产运行，确保下游居民和单位的生活、生产以及生态和航运的用水流量和用水安全。
主语或事项与履行记录
-/
def check_dcc5af0d7460_26 : Rule :=
  ⟨"水能资源开发利用项目业主和其委托的经营者，", .subject, "应当服从县级以上人民政府有关行政主管部门和流域管理机构对水资源的统一配置，按照已批复下泄流量的要求生产运行，确保下游居民和单位的生活、生产以及生态和航运的用水流量和用水安全"⟩
theorem rule_dcc5af0d7460_26 (e : Evidence) :
    review check_dcc5af0d7460_26 e = .supports ↔ e.scope check_dcc5af0d7460_26.lead = .yes ∧
      e.subject check_dcc5af0d7460_26.lead = .yes ∧ frameMatches check_dcc5af0d7460_26 e = .yes ∧ e.excepted = .no ∧
      found check_dcc5af0d7460_26 e true = true ∧ found check_dcc5af0d7460_26 e false = false :=
  support_iff check_dcc5af0d7460_26 e
example : tests check_dcc5af0d7460_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第十四条（节选）　河道的整治与建设，应当服从流域综合规划，符合国家和自治区规划的防洪、排涝、防潮、通航标准和其他有关技术要求，维护堤防河岸安全，保持河势稳定和行洪、航道畅通。
主语或事项与履行记录
-/
def check_43bbf5a33ccd_14 : Rule :=
  ⟨"河道的整治与建设，", .subject, "应当服从流域综合规划，符合国家和自治区规划的防洪、排涝、防潮、通航标准和其他有关技术要求，维护堤防河岸安全，保持河势稳定和行洪、航道畅通"⟩
theorem rule_43bbf5a33ccd_14 (e : Evidence) :
    review check_43bbf5a33ccd_14 e = .supports ↔ e.scope check_43bbf5a33ccd_14.lead = .yes ∧
      e.subject check_43bbf5a33ccd_14.lead = .yes ∧ frameMatches check_43bbf5a33ccd_14 e = .yes ∧ e.excepted = .no ∧
      found check_43bbf5a33ccd_14 e true = true ∧ found check_43bbf5a33ccd_14 e false = false :=
  support_iff check_43bbf5a33ccd_14 e
example : tests check_43bbf5a33ccd_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第十一条（节选）　乡（镇）、街道司法所应当明确专人负责本辖区内的法治宣传教育工作。
主语或事项与履行记录
-/
def check_577d70d66d58_11 : Rule :=
  ⟨"乡（镇）、街道司法所", .subject, "应当明确专人负责本辖区内的法治宣传教育工作"⟩
theorem rule_577d70d66d58_11 (e : Evidence) :
    review check_577d70d66d58_11 e = .supports ↔ e.scope check_577d70d66d58_11.lead = .yes ∧
      e.subject check_577d70d66d58_11.lead = .yes ∧ frameMatches check_577d70d66d58_11 e = .yes ∧ e.excepted = .no ∧
      found check_577d70d66d58_11 e true = true ∧ found check_577d70d66d58_11 e false = false :=
  support_iff check_577d70d66d58_11 e
example : tests check_577d70d66d58_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第三十五条（节选）　新建、改建、扩建海岸工程和海洋工程，应当符合海洋主体功能区规划、海洋功能区划、海洋环境保护规划和国家有关环境保护标准，依法进行环境影响评价。
主语或事项与履行记录
-/
def check_14f0bb271a82_35 : Rule :=
  ⟨"新建、改建、扩建海岸工程和海洋工程，", .subject, "应当符合海洋主体功能区规划、海洋功能区划、海洋环境保护规划和国家有关环境保护标准，依法进行环境影响评价"⟩
theorem rule_14f0bb271a82_35 (e : Evidence) :
    review check_14f0bb271a82_35 e = .supports ↔ e.scope check_14f0bb271a82_35.lead = .yes ∧
      e.subject check_14f0bb271a82_35.lead = .yes ∧ frameMatches check_14f0bb271a82_35 e = .yes ∧ e.excepted = .no ∧
      found check_14f0bb271a82_35 e true = true ∧ found check_14f0bb271a82_35 e false = false :=
  support_iff check_14f0bb271a82_35 e
example : tests check_14f0bb271a82_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第四条（节选）　以渔为主、兼为水路运输提供服务的港口，在提出渔港认定方案时应当征求交通运输行政主管部门的意见。
办理场合与履行记录
-/
def check_ea0fab5e7bb2_4 : Rule :=
  ⟨"以渔为主、兼为水路运输提供服务的港口，在提出渔港认定方案时", .event, "应当征求交通运输行政主管部门的意见"⟩
theorem rule_ea0fab5e7bb2_4 (e : Evidence) :
    review check_ea0fab5e7bb2_4 e = .supports ↔ e.scope check_ea0fab5e7bb2_4.lead = .yes ∧
      e.subject check_ea0fab5e7bb2_4.lead = .yes ∧ frameMatches check_ea0fab5e7bb2_4 e = .yes ∧ e.excepted = .no ∧
      found check_ea0fab5e7bb2_4 e true = true ∧ found check_ea0fab5e7bb2_4 e false = false :=
  support_iff check_ea0fab5e7bb2_4 e
example : tests check_ea0fab5e7bb2_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第二十四条（节选）　更改渔业船舶船名、船号、船籍港，必须经原核准登记机构核准登记。
主语或事项与履行记录
-/
def check_ea0fab5e7bb2_24 : Rule :=
  ⟨"更改渔业船舶船名、船号、船籍港，", .subject, "必须经原核准登记机构核准登记"⟩
theorem rule_ea0fab5e7bb2_24 (e : Evidence) :
    review check_ea0fab5e7bb2_24 e = .supports ↔ e.scope check_ea0fab5e7bb2_24.lead = .yes ∧
      e.subject check_ea0fab5e7bb2_24.lead = .yes ∧ frameMatches check_ea0fab5e7bb2_24 e = .yes ∧ e.excepted = .no ∧
      found check_ea0fab5e7bb2_24 e true = true ∧ found check_ea0fab5e7bb2_24 e false = false :=
  support_iff check_ea0fab5e7bb2_24 e
example : tests check_ea0fab5e7bb2_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第十三条（节选）　自治区人民政府组织编制自治区城镇体系规划的内容，应当包括保护漓江流域生态环境需要严格控制的区域。
主语或事项与履行记录
-/
def check_7f50d9566151_13 : Rule :=
  ⟨"自治区人民政府组织编制自治区城镇体系规划的内容，", .subject, "应当包括保护漓江流域生态环境需要严格控制的区域"⟩
theorem rule_7f50d9566151_13 (e : Evidence) :
    review check_7f50d9566151_13 e = .supports ↔ e.scope check_7f50d9566151_13.lead = .yes ∧
      e.subject check_7f50d9566151_13.lead = .yes ∧ frameMatches check_7f50d9566151_13 e = .yes ∧ e.excepted = .no ∧
      found check_7f50d9566151_13 e true = true ∧ found check_7f50d9566151_13 e false = false :=
  support_iff check_7f50d9566151_13 e
example : tests check_7f50d9566151_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第四十八条（节选）　开发利用漓江流域生态环境保护范围内的水、土地、森林、溶洞、山岭、洲岛、湿地、滩涂等自然资源，应当符合漓江流域生态环境保护规划。
主语或事项与履行记录
-/
def check_7f50d9566151_48 : Rule :=
  ⟨"开发利用漓江流域生态环境保护范围内的水、土地、森林、溶洞、山岭、洲岛、湿地、滩涂等自然资源，", .subject, "应当符合漓江流域生态环境保护规划"⟩
theorem rule_7f50d9566151_48 (e : Evidence) :
    review check_7f50d9566151_48 e = .supports ↔ e.scope check_7f50d9566151_48.lead = .yes ∧
      e.subject check_7f50d9566151_48.lead = .yes ∧ frameMatches check_7f50d9566151_48 e = .yes ∧ e.excepted = .no ∧
      found check_7f50d9566151_48 e true = true ∧ found check_7f50d9566151_48 e false = false :=
  support_iff check_7f50d9566151_48 e
example : tests check_7f50d9566151_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第七条（节选）　烟草制品生产企业的设立，应当依法报经国务院烟草专卖行政主管部门批准，取得生产企业许可证。
主语或事项与履行记录
-/
def check_4d61dcf6cbba_7 : Rule :=
  ⟨"烟草制品生产企业的设立，", .subject, "应当依法报经国务院烟草专卖行政主管部门批准，取得生产企业许可证"⟩
theorem rule_4d61dcf6cbba_7 (e : Evidence) :
    review check_4d61dcf6cbba_7 e = .supports ↔ e.scope check_4d61dcf6cbba_7.lead = .yes ∧
      e.subject check_4d61dcf6cbba_7.lead = .yes ∧ frameMatches check_4d61dcf6cbba_7 e = .yes ∧ e.excepted = .no ∧
      found check_4d61dcf6cbba_7 e true = true ∧ found check_4d61dcf6cbba_7 e false = false :=
  support_iff check_4d61dcf6cbba_7 e
example : tests check_4d61dcf6cbba_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第三十六条（节选）　具备管道燃气供气条件的高层民用建筑，应当采用管道燃气供气。
主语或事项与履行记录
-/
def check_b298f7706940_36 : Rule :=
  ⟨"具备管道燃气供气条件的高层民用建筑，", .subject, "应当采用管道燃气供气"⟩
theorem rule_b298f7706940_36 (e : Evidence) :
    review check_b298f7706940_36 e = .supports ↔ e.scope check_b298f7706940_36.lead = .yes ∧
      e.subject check_b298f7706940_36.lead = .yes ∧ frameMatches check_b298f7706940_36 e = .yes ∧ e.excepted = .no ∧
      found check_b298f7706940_36 e true = true ∧ found check_b298f7706940_36 e false = false :=
  support_iff check_b298f7706940_36 e
example : tests check_b298f7706940_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第四条（节选）　县级以上人民政府制定国民经济和社会发展规划及经济、产业和技术政策，进行资源开发、区域国土整治、城乡建设等活动，应当充分考虑对环境的影响，听取有关部门、专家、公众等方面的意见，进行环境与发展综合决策。
主语或事项与履行记录
-/
def check_bb557d6e4999_4 : Rule :=
  ⟨"县级以上人民政府制定国民经济和社会发展规划及经济、产业和技术政策，进行资源开发、区域国土整治、城乡建设等活动，", .subject, "应当充分考虑对环境的影响，听取有关部门、专家、公众等方面的意见，进行环境与发展综合决策"⟩
theorem rule_bb557d6e4999_4 (e : Evidence) :
    review check_bb557d6e4999_4 e = .supports ↔ e.scope check_bb557d6e4999_4.lead = .yes ∧
      e.subject check_bb557d6e4999_4.lead = .yes ∧ frameMatches check_bb557d6e4999_4 e = .yes ∧ e.excepted = .no ∧
      found check_bb557d6e4999_4 e true = true ∧ found check_bb557d6e4999_4 e false = false :=
  support_iff check_bb557d6e4999_4 e
example : tests check_bb557d6e4999_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第二十四条（节选）　政府全额投资建设的公共场所、公共设施以及公共机构办公场所的产权人或者管理者，应当为电信设施建设和维护免费提供必要的场地和便利。
主语或事项与履行记录
-/
def check_26eca55bd551_24 : Rule :=
  ⟨"政府全额投资建设的公共场所、公共设施以及公共机构办公场所的产权人或者管理者，", .subject, "应当为电信设施建设和维护免费提供必要的场地和便利"⟩
theorem rule_26eca55bd551_24 (e : Evidence) :
    review check_26eca55bd551_24 e = .supports ↔ e.scope check_26eca55bd551_24.lead = .yes ∧
      e.subject check_26eca55bd551_24.lead = .yes ∧ frameMatches check_26eca55bd551_24 e = .yes ∧ e.excepted = .no ∧
      found check_26eca55bd551_24 e true = true ∧ found check_26eca55bd551_24 e false = false :=
  support_iff check_26eca55bd551_24 e
example : tests check_26eca55bd551_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第十九条（节选）　开采矿产资源，必须统筹规划，优先保证国家和自治区经济发展的需要。
主语或事项与履行记录
-/
def check_965f39e06827_19 : Rule :=
  ⟨"开采矿产资源，", .subject, "必须统筹规划，优先保证国家和自治区经济发展的需要"⟩
theorem rule_965f39e06827_19 (e : Evidence) :
    review check_965f39e06827_19 e = .supports ↔ e.scope check_965f39e06827_19.lead = .yes ∧
      e.subject check_965f39e06827_19.lead = .yes ∧ frameMatches check_965f39e06827_19 e = .yes ∧ e.excepted = .no ∧
      found check_965f39e06827_19 e true = true ∧ found check_965f39e06827_19 e false = false :=
  support_iff check_965f39e06827_19 e
example : tests check_965f39e06827_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第四条（节选）　社会科学普及是公益事业，应当坚持政府主导、社会支持、公众参与、资源共享、服务大众的原则。
主语或事项与履行记录
-/
def check_9bac753f9712_4 : Rule :=
  ⟨"社会科学普及是公益事业，", .subject, "应当坚持政府主导、社会支持、公众参与、资源共享、服务大众的原则"⟩
theorem rule_9bac753f9712_4 (e : Evidence) :
    review check_9bac753f9712_4 e = .supports ↔ e.scope check_9bac753f9712_4.lead = .yes ∧
      e.subject check_9bac753f9712_4.lead = .yes ∧ frameMatches check_9bac753f9712_4 e = .yes ∧ e.excepted = .no ∧
      found check_9bac753f9712_4 e true = true ∧ found check_9bac753f9712_4 e false = false :=
  support_iff check_9bac753f9712_4 e
example : tests check_9bac753f9712_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第十八条（节选）　科研项目管理部门和承担单位应当优化科研经费管理，按照规定下放预算调剂权，探索开展并扩大科研经费包干制和项目经费负面清单管理范围，赋予科研人员更大的科研经费使用权。
主语或事项与履行记录
-/
def check_54b7a84fb807_18 : Rule :=
  ⟨"科研项目管理部门和承担单位", .subject, "应当优化科研经费管理，按照规定下放预算调剂权，探索开展并扩大科研经费包干制和项目经费负面清单管理范围，赋予科研人员更大的科研经费使用权"⟩
theorem rule_54b7a84fb807_18 (e : Evidence) :
    review check_54b7a84fb807_18 e = .supports ↔ e.scope check_54b7a84fb807_18.lead = .yes ∧
      e.subject check_54b7a84fb807_18.lead = .yes ∧ frameMatches check_54b7a84fb807_18 e = .yes ∧ e.excepted = .no ∧
      found check_54b7a84fb807_18 e true = true ∧ found check_54b7a84fb807_18 e false = false :=
  support_iff check_54b7a84fb807_18 e
example : tests check_54b7a84fb807_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第二十四条（节选）　对自然保护地外的红树林资源，红树林资源所在地设区的市、县级人民政府林业主管部门应当和村（居）民委员会订立保护公约，落实保护人员，组织群众保护红树林资源。
主语或事项与履行记录
-/
def check_22f85990662f_24 : Rule :=
  ⟨"对自然保护地外的红树林资源，红树林资源所在地设区的市、县级人民政府林业主管部门", .subject, "应当和村（居）民委员会订立保护公约，落实保护人员，组织群众保护红树林资源"⟩
theorem rule_22f85990662f_24 (e : Evidence) :
    review check_22f85990662f_24 e = .supports ↔ e.scope check_22f85990662f_24.lead = .yes ∧
      e.subject check_22f85990662f_24.lead = .yes ∧ frameMatches check_22f85990662f_24 e = .yes ∧ e.excepted = .no ∧
      found check_22f85990662f_24 e true = true ∧ found check_22f85990662f_24 e false = false :=
  support_iff check_22f85990662f_24 e
example : tests check_22f85990662f_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第三十二条（节选）　具备开放条件的列入红色资源名录的遗址、旧址、纪念设施或者场所，应当按照国家有关规定，免费或者优惠向社会公众开放。
主语或事项与履行记录
-/
def check_0e52eec342f2_32 : Rule :=
  ⟨"具备开放条件的列入红色资源名录的遗址、旧址、纪念设施或者场所，", .subject, "应当按照国家有关规定，免费或者优惠向社会公众开放"⟩
theorem rule_0e52eec342f2_32 (e : Evidence) :
    review check_0e52eec342f2_32 e = .supports ↔ e.scope check_0e52eec342f2_32.lead = .yes ∧
      e.subject check_0e52eec342f2_32.lead = .yes ∧ frameMatches check_0e52eec342f2_32 e = .yes ∧ e.excepted = .no ∧
      found check_0e52eec342f2_32 e true = true ∧ found check_0e52eec342f2_32 e false = false :=
  support_iff check_0e52eec342f2_32 e
example : tests check_0e52eec342f2_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第三十四条（节选）　红色资源的主题创作、传播交流、展览展示、影视拍摄等，应当防止过度商业化、娱乐化，杜绝低俗化、庸俗化。
主语或事项与履行记录
-/
def check_0e52eec342f2_34 : Rule :=
  ⟨"红色资源的主题创作、传播交流、展览展示、影视拍摄等，", .subject, "应当防止过度商业化、娱乐化，杜绝低俗化、庸俗化"⟩
theorem rule_0e52eec342f2_34 (e : Evidence) :
    review check_0e52eec342f2_34 e = .supports ↔ e.scope check_0e52eec342f2_34.lead = .yes ∧
      e.subject check_0e52eec342f2_34.lead = .yes ∧ frameMatches check_0e52eec342f2_34 e = .yes ∧ e.excepted = .no ∧
      found check_0e52eec342f2_34 e true = true ∧ found check_0e52eec342f2_34 e false = false :=
  support_iff check_0e52eec342f2_34 e
example : tests check_0e52eec342f2_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第十条（节选）　新建航道以及为改善通航条件而进行的航道工程建设，应当遵守法律、法规关于建设工程质量管理、安全管理和生态环境保护等规定，符合航道规划，执行有关的国家标准、行业标准和技术规范，依法办理相关手续。
主语或事项与履行记录
-/
def check_d04208e346a6_10 : Rule :=
  ⟨"新建航道以及为改善通航条件而进行的航道工程建设，", .subject, "应当遵守法律、法规关于建设工程质量管理、安全管理和生态环境保护等规定，符合航道规划，执行有关的国家标准、行业标准和技术规范，依法办理相关手续"⟩
theorem rule_d04208e346a6_10 (e : Evidence) :
    review check_d04208e346a6_10 e = .supports ↔ e.scope check_d04208e346a6_10.lead = .yes ∧
      e.subject check_d04208e346a6_10.lead = .yes ∧ frameMatches check_d04208e346a6_10 e = .yes ∧ e.excepted = .no ∧
      found check_d04208e346a6_10 e true = true ∧ found check_d04208e346a6_10 e false = false :=
  support_iff check_d04208e346a6_10 e
example : tests check_d04208e346a6_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第二条（节选）　凡在本行政区域内的行政事业性收费，都必须遵守本条例。
主语或事项与履行记录
-/
def check_78251c3ff5b0_2 : Rule :=
  ⟨"凡在本行政区域内的行政事业性收费，都", .subject, "必须遵守本条例"⟩
theorem rule_78251c3ff5b0_2 (e : Evidence) :
    review check_78251c3ff5b0_2 e = .supports ↔ e.scope check_78251c3ff5b0_2.lead = .yes ∧
      e.subject check_78251c3ff5b0_2.lead = .yes ∧ frameMatches check_78251c3ff5b0_2 e = .yes ∧ e.excepted = .no ∧
      found check_78251c3ff5b0_2 e true = true ∧ found check_78251c3ff5b0_2 e false = false :=
  support_iff check_78251c3ff5b0_2 e
example : tests check_78251c3ff5b0_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第十条（节选）　行政事业性收费的审定，应当以国家法律、行政法规、地方性法规和有关行政规章为依据。
主语或事项与履行记录
-/
def check_78251c3ff5b0_10 : Rule :=
  ⟨"行政事业性收费的审定，", .subject, "应当以国家法律、行政法规、地方性法规和有关行政规章为依据"⟩
theorem rule_78251c3ff5b0_10 (e : Evidence) :
    review check_78251c3ff5b0_10 e = .supports ↔ e.scope check_78251c3ff5b0_10.lead = .yes ∧
      e.subject check_78251c3ff5b0_10.lead = .yes ∧ frameMatches check_78251c3ff5b0_10 e = .yes ∧ e.excepted = .no ∧
      found check_78251c3ff5b0_10 e true = true ∧ found check_78251c3ff5b0_10 e false = false :=
  support_iff check_78251c3ff5b0_10 e
example : tests check_78251c3ff5b0_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第十一条（节选）　行政性收费，应当根据行政管理行为的合理费用或者其他实际需要以及社会承受能力来确定。
主语或事项与履行记录
-/
def check_78251c3ff5b0_11 : Rule :=
  ⟨"行政性收费，", .subject, "应当根据行政管理行为的合理费用或者其他实际需要以及社会承受能力来确定"⟩
theorem rule_78251c3ff5b0_11 (e : Evidence) :
    review check_78251c3ff5b0_11 e = .supports ↔ e.scope check_78251c3ff5b0_11.lead = .yes ∧
      e.subject check_78251c3ff5b0_11.lead = .yes ∧ frameMatches check_78251c3ff5b0_11 e = .yes ∧ e.excepted = .no ∧
      found check_78251c3ff5b0_11 e true = true ∧ found check_78251c3ff5b0_11 e false = false :=
  support_iff check_78251c3ff5b0_11 e
example : tests check_78251c3ff5b0_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第十二条（节选）　事业性收费，应当根据提供服务成本的合理耗费、服务质量和数量以及财政投入的不同情况和社会承受能力来确定。
主语或事项与履行记录
-/
def check_78251c3ff5b0_12 : Rule :=
  ⟨"事业性收费，", .subject, "应当根据提供服务成本的合理耗费、服务质量和数量以及财政投入的不同情况和社会承受能力来确定"⟩
theorem rule_78251c3ff5b0_12 (e : Evidence) :
    review check_78251c3ff5b0_12 e = .supports ↔ e.scope check_78251c3ff5b0_12.lead = .yes ∧
      e.subject check_78251c3ff5b0_12.lead = .yes ∧ frameMatches check_78251c3ff5b0_12 e = .yes ∧ e.excepted = .no ∧
      found check_78251c3ff5b0_12 e true = true ∧ found check_78251c3ff5b0_12 e false = false :=
  support_iff check_78251c3ff5b0_12 e
example : tests check_78251c3ff5b0_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第十九条（节选）　定量包装的商品生产者，必须在商品出厂前将商品标识报当地市、县质量技术监督行政部门备案。
主语或事项与履行记录
-/
def check_0e9ac936dafa_19 : Rule :=
  ⟨"定量包装的商品生产者，", .subject, "必须在商品出厂前将商品标识报当地市、县质量技术监督行政部门备案"⟩
theorem rule_0e9ac936dafa_19 (e : Evidence) :
    review check_0e9ac936dafa_19 e = .supports ↔ e.scope check_0e9ac936dafa_19.lead = .yes ∧
      e.subject check_0e9ac936dafa_19.lead = .yes ∧ frameMatches check_0e9ac936dafa_19 e = .yes ∧ e.excepted = .no ∧
      found check_0e9ac936dafa_19 e true = true ∧ found check_0e9ac936dafa_19 e false = false :=
  support_iff check_0e9ac936dafa_19 e
example : tests check_0e9ac936dafa_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第二十四条（节选）　计量监督行政执法人员执行公务时必须有二人以上参加并佩戴执法标志，出示质量技术监督行政执法证件。
办理场合与履行记录
-/
def check_0e9ac936dafa_24 : Rule :=
  ⟨"计量监督行政执法人员执行公务时", .event, "必须有二人以上参加并佩戴执法标志，出示质量技术监督行政执法证件"⟩
theorem rule_0e9ac936dafa_24 (e : Evidence) :
    review check_0e9ac936dafa_24 e = .supports ↔ e.scope check_0e9ac936dafa_24.lead = .yes ∧
      e.subject check_0e9ac936dafa_24.lead = .yes ∧ frameMatches check_0e9ac936dafa_24 e = .yes ∧ e.excepted = .no ∧
      found check_0e9ac936dafa_24 e true = true ∧ found check_0e9ac936dafa_24 e false = false :=
  support_iff check_0e9ac936dafa_24 e
example : tests check_0e9ac936dafa_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第三条（节选）　行政执法机关、司法机关办理案件中价格难以确定或者对价格有争议的赃物，以及需要变卖的赃物，应当由物价主管部门进行估价。
主语或事项与履行记录
-/
def check_fb53560c8771_3 : Rule :=
  ⟨"行政执法机关、司法机关办理案件中价格难以确定或者对价格有争议的赃物，以及需要变卖的赃物，", .subject, "应当由物价主管部门进行估价"⟩
theorem rule_fb53560c8771_3 (e : Evidence) :
    review check_fb53560c8771_3 e = .supports ↔ e.scope check_fb53560c8771_3.lead = .yes ∧
      e.subject check_fb53560c8771_3.lead = .yes ∧ frameMatches check_fb53560c8771_3 e = .yes ∧ e.excepted = .no ∧
      found check_fb53560c8771_3 e true = true ∧ found check_fb53560c8771_3 e false = false :=
  support_iff check_fb53560c8771_3 e
example : tests check_fb53560c8771_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第十六条（节选）　物价主管部门工作人员，应当客观公正地估定赃物价格。
主语或事项与履行记录
-/
def check_fb53560c8771_16 : Rule :=
  ⟨"物价主管部门工作人员，", .subject, "应当客观公正地估定赃物价格"⟩
theorem rule_fb53560c8771_16 (e : Evidence) :
    review check_fb53560c8771_16 e = .supports ↔ e.scope check_fb53560c8771_16.lead = .yes ∧
      e.subject check_fb53560c8771_16.lead = .yes ∧ frameMatches check_fb53560c8771_16 e = .yes ∧ e.excepted = .no ∧
      found check_fb53560c8771_16 e true = true ∧ found check_fb53560c8771_16 e false = false :=
  support_iff check_fb53560c8771_16 e
example : tests check_fb53560c8771_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第二条（节选）　本自治区行政区域内的车辆驾驶人、行人、乘车人、车辆所有人、车辆管理人以及与道路交通活动有关的单位和个人，应当遵守本条例。
主语或事项与履行记录
-/
def check_2ae4e0e4396f_2 : Rule :=
  ⟨"本自治区行政区域内的车辆驾驶人、行人、乘车人、车辆所有人、车辆管理人以及与道路交通活动有关的单位和个人，", .subject, "应当遵守本条例"⟩
theorem rule_2ae4e0e4396f_2 (e : Evidence) :
    review check_2ae4e0e4396f_2 e = .supports ↔ e.scope check_2ae4e0e4396f_2.lead = .yes ∧
      e.subject check_2ae4e0e4396f_2.lead = .yes ∧ frameMatches check_2ae4e0e4396f_2 e = .yes ∧ e.excepted = .no ∧
      found check_2ae4e0e4396f_2 e true = true ∧ found check_2ae4e0e4396f_2 e false = false :=
  support_iff check_2ae4e0e4396f_2 e
example : tests check_2ae4e0e4396f_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第二十条（节选）　国际道路运输经营者，应当持国际道路运输经营许可证件及有关文件到外事、海关、边防检查等部门办理出入境手续。
主语或事项与履行记录
-/
def check_80f6237fcd7d_20 : Rule :=
  ⟨"国际道路运输经营者，", .subject, "应当持国际道路运输经营许可证件及有关文件到外事、海关、边防检查等部门办理出入境手续"⟩
theorem rule_80f6237fcd7d_20 (e : Evidence) :
    review check_80f6237fcd7d_20 e = .supports ↔ e.scope check_80f6237fcd7d_20.lead = .yes ∧
      e.subject check_80f6237fcd7d_20.lead = .yes ∧ frameMatches check_80f6237fcd7d_20 e = .yes ∧ e.excepted = .no ∧
      found check_80f6237fcd7d_20 e true = true ∧ found check_80f6237fcd7d_20 e false = false :=
  support_iff check_80f6237fcd7d_20 e
example : tests check_80f6237fcd7d_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第二十九条（节选）　快递服务组织受理快递业务，应当使用符合国家标准的快递封套、包装袋、包装箱等快递封装用品。
主语或事项与履行记录
-/
def check_395b168e7eb3_29 : Rule :=
  ⟨"快递服务组织受理快递业务，", .subject, "应当使用符合国家标准的快递封套、包装袋、包装箱等快递封装用品"⟩
theorem rule_395b168e7eb3_29 (e : Evidence) :
    review check_395b168e7eb3_29 e = .supports ↔ e.scope check_395b168e7eb3_29.lead = .yes ∧
      e.subject check_395b168e7eb3_29.lead = .yes ∧ frameMatches check_395b168e7eb3_29 e = .yes ∧ e.excepted = .no ∧
      found check_395b168e7eb3_29 e true = true ∧ found check_395b168e7eb3_29 e false = false :=
  support_iff check_395b168e7eb3_29 e
example : tests check_395b168e7eb3_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第三十九条（节选）　驾驶机动车通过上跨铁路桥梁或者下穿铁路桥梁、涵洞的道路，应当遵守限载、限高、限宽、限长、限速等规定。
主语或事项与履行记录
-/
def check_2defe9659d0d_39 : Rule :=
  ⟨"驾驶机动车通过上跨铁路桥梁或者下穿铁路桥梁、涵洞的道路，", .subject, "应当遵守限载、限高、限宽、限长、限速等规定"⟩
theorem rule_2defe9659d0d_39 (e : Evidence) :
    review check_2defe9659d0d_39 e = .supports ↔ e.scope check_2defe9659d0d_39.lead = .yes ∧
      e.subject check_2defe9659d0d_39.lead = .yes ∧ frameMatches check_2defe9659d0d_39 e = .yes ∧ e.excepted = .no ∧
      found check_2defe9659d0d_39 e true = true ∧ found check_2defe9659d0d_39 e false = false :=
  support_iff check_2defe9659d0d_39 e
example : tests check_2defe9659d0d_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第二十八条（节选）　进入或者居住在风景名胜区的个人，应当保护风景名胜资源，爱护区内各项公共设施，维护区内环境卫生和公共秩序。
主语或事项与履行记录
-/
def check_ad85c9b891b0_28 : Rule :=
  ⟨"进入或者居住在风景名胜区的个人，", .subject, "应当保护风景名胜资源，爱护区内各项公共设施，维护区内环境卫生和公共秩序"⟩
theorem rule_ad85c9b891b0_28 (e : Evidence) :
    review check_ad85c9b891b0_28 e = .supports ↔ e.scope check_ad85c9b891b0_28.lead = .yes ∧
      e.subject check_ad85c9b891b0_28.lead = .yes ∧ frameMatches check_ad85c9b891b0_28 e = .yes ∧ e.excepted = .no ∧
      found check_ad85c9b891b0_28 e true = true ∧ found check_ad85c9b891b0_28 e false = false :=
  support_iff check_ad85c9b891b0_28 e
example : tests check_ad85c9b891b0_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第十六条（节选）　食品小作坊生产加工的简易包装食品，应当在食品包装上如实标明食品名称、成份或者配料、生产日期、保质期、贮存条件和食品小作坊名称、地址、登记证号码、联系方式以及其他需要标示的内容。
主语或事项与履行记录
-/
def check_a5651f64cedf_16 : Rule :=
  ⟨"食品小作坊生产加工的简易包装食品，", .subject, "应当在食品包装上如实标明食品名称、成份或者配料、生产日期、保质期、贮存条件和食品小作坊名称、地址、登记证号码、联系方式以及其他需要标示的内容"⟩
theorem rule_a5651f64cedf_16 (e : Evidence) :
    review check_a5651f64cedf_16 e = .supports ↔ e.scope check_a5651f64cedf_16.lead = .yes ∧
      e.subject check_a5651f64cedf_16.lead = .yes ∧ frameMatches check_a5651f64cedf_16 e = .yes ∧ e.excepted = .no ∧
      found check_a5651f64cedf_16 e true = true ∧ found check_a5651f64cedf_16 e false = false :=
  support_iff check_a5651f64cedf_16 e
example : tests check_a5651f64cedf_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第三十一条（节选）　高速公路弯道内侧的建筑控制区范围，应当按照保障公路运行安全和节约用地的原则并根据安全视距等要求确定。
主语或事项与履行记录
-/
def check_a940fc36abe8_31 : Rule :=
  ⟨"高速公路弯道内侧的建筑控制区范围，", .subject, "应当按照保障公路运行安全和节约用地的原则并根据安全视距等要求确定"⟩
theorem rule_a940fc36abe8_31 (e : Evidence) :
    review check_a940fc36abe8_31 e = .supports ↔ e.scope check_a940fc36abe8_31.lead = .yes ∧
      e.subject check_a940fc36abe8_31.lead = .yes ∧ frameMatches check_a940fc36abe8_31 e = .yes ∧ e.excepted = .no ∧
      found check_a940fc36abe8_31 e true = true ∧ found check_a940fc36abe8_31 e false = false :=
  support_iff check_a940fc36abe8_31 e
example : tests check_a940fc36abe8_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
