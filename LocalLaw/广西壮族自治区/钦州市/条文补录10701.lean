import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第八条（节选）　编制城市绿地系统规划，应当按照园林城市、森林城市、海绵城市、宜居城市要求，结合江、海、湖、山、林、岛等自然条件和岭南古城、坭兴陶都、英雄故里、海豚之乡的人文历史元素，合理布局各类绿地，形成具有岭南特色、滨海风情的生态园林绿地系统。
主语或事项与履行记录
-/
def check_e36e2f459f74_8 : Rule :=
  ⟨"编制城市绿地系统规划，", .subject, "应当按照园林城市、森林城市、海绵城市、宜居城市要求，结合江、海、湖、山、林、岛等自然条件和岭南古城、坭兴陶都、英雄故里、海豚之乡的人文历史元素，合理布局各类绿地，形成具有岭南特色、滨海风情的生态园林绿地系统"⟩
theorem rule_e36e2f459f74_8 (e : Evidence) :
    review check_e36e2f459f74_8 e = .supports ↔ e.scope check_e36e2f459f74_8.lead = .yes ∧
      e.subject check_e36e2f459f74_8.lead = .yes ∧ frameMatches check_e36e2f459f74_8 e = .yes ∧ e.excepted = .no ∧
      found check_e36e2f459f74_8 e true = true ∧ found check_e36e2f459f74_8 e false = false :=
  support_iff check_e36e2f459f74_8 e
example : tests check_e36e2f459f74_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第十七条（节选）　建设公共停车场、专用停车场应当结合新能源车辆发展需求、停车场规模以及用地条件，按照有关标准和要求建设新能源车辆专用充能停车泊位、充能设施或者预留建设安装条件。
主语或事项与履行记录
-/
def check_4110ab6fce75_17 : Rule :=
  ⟨"建设公共停车场、专用停车场", .subject, "应当结合新能源车辆发展需求、停车场规模以及用地条件，按照有关标准和要求建设新能源车辆专用充能停车泊位、充能设施或者预留建设安装条件"⟩
theorem rule_4110ab6fce75_17 (e : Evidence) :
    review check_4110ab6fce75_17 e = .supports ↔ e.scope check_4110ab6fce75_17.lead = .yes ∧
      e.subject check_4110ab6fce75_17.lead = .yes ∧ frameMatches check_4110ab6fce75_17 e = .yes ∧ e.excepted = .no ∧
      found check_4110ab6fce75_17 e true = true ∧ found check_4110ab6fce75_17 e false = false :=
  support_iff check_4110ab6fce75_17 e
example : tests check_4110ab6fce75_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第十条（节选）　历史文化街区应当整体保护，保持和延续其传统格局、街巷肌理、空间尺度、历史风貌，保护与之相联系的建筑物、构筑物等物质形态和环境要素。
主语或事项与履行记录
-/
def check_c2d1111a3d47_10 : Rule :=
  ⟨"历史文化街区", .subject, "应当整体保护，保持和延续其传统格局、街巷肌理、空间尺度、历史风貌，保护与之相联系的建筑物、构筑物等物质形态和环境要素"⟩
theorem rule_c2d1111a3d47_10 (e : Evidence) :
    review check_c2d1111a3d47_10 e = .supports ↔ e.scope check_c2d1111a3d47_10.lead = .yes ∧
      e.subject check_c2d1111a3d47_10.lead = .yes ∧ frameMatches check_c2d1111a3d47_10 e = .yes ∧ e.excepted = .no ∧
      found check_c2d1111a3d47_10 e true = true ∧ found check_c2d1111a3d47_10 e false = false :=
  support_iff check_c2d1111a3d47_10 e
example : tests check_c2d1111a3d47_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第三十一条（节选）　犬只在道路或者其他公共场所产生的粪便，饲养人或者管理人应当即时清除。
主语或事项与履行记录
-/
def check_b837ab368e97_31 : Rule :=
  ⟨"犬只在道路或者其他公共场所产生的粪便，饲养人或者管理人", .subject, "应当即时清除"⟩
theorem rule_b837ab368e97_31 (e : Evidence) :
    review check_b837ab368e97_31 e = .supports ↔ e.scope check_b837ab368e97_31.lead = .yes ∧
      e.subject check_b837ab368e97_31.lead = .yes ∧ frameMatches check_b837ab368e97_31 e = .yes ∧ e.excepted = .no ∧
      found check_b837ab368e97_31 e true = true ∧ found check_b837ab368e97_31 e false = false :=
  support_iff check_b837ab368e97_31 e
example : tests check_b837ab368e97_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第十七条（节选）　常务委员会、主任会议、市人民政府、市人民代表大会有关的专门委员会提出的法规案，应当分别经常务委员会会议、主任会议、市人民政府常务会议或者全体会议、专门委员会会议讨论通过。
主语或事项与履行记录
-/
def check_43791976b6d3_17 : Rule :=
  ⟨"常务委员会、主任会议、市人民政府、市人民代表大会有关的专门委员会提出的法规案，", .subject, "应当分别经常务委员会会议、主任会议、市人民政府常务会议或者全体会议、专门委员会会议讨论通过"⟩
theorem rule_43791976b6d3_17 (e : Evidence) :
    review check_43791976b6d3_17 e = .supports ↔ e.scope check_43791976b6d3_17.lead = .yes ∧
      e.subject check_43791976b6d3_17.lead = .yes ∧ frameMatches check_43791976b6d3_17 e = .yes ∧ e.excepted = .no ∧
      found check_43791976b6d3_17 e true = true ∧ found check_43791976b6d3_17 e false = false :=
  support_iff check_43791976b6d3_17 e
example : tests check_43791976b6d3_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第十五条（节选）　在青年水闸东西干渠管理范围、保护范围内新建、改建、扩建开发水利、防治水害、整治渠道的各类工程设施和修建桥梁、道路、管道、缆线、闸房、取水、排水等工程设施及其附属设施，需要临渠、跨渠、穿堤、破堤、筑坝、围堰的，应当符合青年水闸东西干渠管理利用专项规划以及其他有关的行业技术要求。
前件与履行记录
-/
def check_47ceeebc13d5_15 : Rule :=
  ⟨"在青年水闸东西干渠管理范围、保护范围内新建、改建、扩建开发水利、防治水害、整治渠道的各类工程设施和修建桥梁、道路、管道、缆线、闸房、取水、排水等工程设施及其附属设施，需要临渠、跨渠、穿堤、破堤、筑坝、围堰的，", .condition, "应当符合青年水闸东西干渠管理利用专项规划以及其他有关的行业技术要求"⟩
theorem rule_47ceeebc13d5_15 (e : Evidence) :
    review check_47ceeebc13d5_15 e = .supports ↔ e.scope check_47ceeebc13d5_15.lead = .yes ∧
      e.subject check_47ceeebc13d5_15.lead = .yes ∧ frameMatches check_47ceeebc13d5_15 e = .yes ∧ e.excepted = .no ∧
      found check_47ceeebc13d5_15 e true = true ∧ found check_47ceeebc13d5_15 e false = false :=
  support_iff check_47ceeebc13d5_15 e
example : tests check_47ceeebc13d5_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
