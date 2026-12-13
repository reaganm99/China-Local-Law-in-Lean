import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第五十六条（节选）　自贸试验区应当参与建设本地区连接中亚、欧洲的铁水联运大通道，发挥中欧班列国际运输功能，提升其运营规模、效率和质量。
主语或事项与履行记录
-/
def check_9698b9dfea35_56 : Rule :=
  ⟨"自贸试验区", .subject, "应当参与建设本地区连接中亚、欧洲的铁水联运大通道，发挥中欧班列国际运输功能，提升其运营规模、效率和质量"⟩
theorem rule_9698b9dfea35_56 (e : Evidence) :
    review check_9698b9dfea35_56 e = .supports ↔ e.scope check_9698b9dfea35_56.lead = .yes ∧
      e.subject check_9698b9dfea35_56.lead = .yes ∧ frameMatches check_9698b9dfea35_56 e = .yes ∧ e.excepted = .no ∧
      found check_9698b9dfea35_56 e true = true ∧ found check_9698b9dfea35_56 e false = false :=
  support_iff check_9698b9dfea35_56 e
example : tests check_9698b9dfea35_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第五十八条（节选）　自贸试验区应当最大限度精简审批事项、评估事项和下放审批权限，优化审批流程，提高审批效率，提供高效优质服务。
主语或事项与履行记录
-/
def check_9698b9dfea35_58 : Rule :=
  ⟨"自贸试验区", .subject, "应当最大限度精简审批事项、评估事项和下放审批权限，优化审批流程，提高审批效率，提供高效优质服务"⟩
theorem rule_9698b9dfea35_58 (e : Evidence) :
    review check_9698b9dfea35_58 e = .supports ↔ e.scope check_9698b9dfea35_58.lead = .yes ∧
      e.subject check_9698b9dfea35_58.lead = .yes ∧ frameMatches check_9698b9dfea35_58 e = .yes ∧ e.excepted = .no ∧
      found check_9698b9dfea35_58 e true = true ∧ found check_9698b9dfea35_58 e false = false :=
  support_iff check_9698b9dfea35_58 e
example : tests check_9698b9dfea35_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第三条（节选）　风景区内的寺庙、园林、古民居、石雕、石刻等文物古迹、人文景物及其所处的环境和地形、地貌、山体、岩石、溶洞、瀑布、泉流、河溪及其他水体、林木植被、野生动植物、地质景观等自然景物，均属风景名胜资源，应当依法加强保护。
主语或事项与履行记录
-/
def check_e398a73395eb_3 : Rule :=
  ⟨"风景区内的寺庙、园林、古民居、石雕、石刻等文物古迹、人文景物及其所处的环境和地形、地貌、山体、岩石、溶洞、瀑布、泉流、河溪及其他水体、林木植被、野生动植物、地质景观等自然景物，均属风景名胜资源，", .subject, "应当依法加强保护"⟩
theorem rule_e398a73395eb_3 (e : Evidence) :
    review check_e398a73395eb_3 e = .supports ↔ e.scope check_e398a73395eb_3.lead = .yes ∧
      e.subject check_e398a73395eb_3.lead = .yes ∧ frameMatches check_e398a73395eb_3 e = .yes ∧ e.excepted = .no ∧
      found check_e398a73395eb_3 e true = true ∧ found check_e398a73395eb_3 e false = false :=
  support_iff check_e398a73395eb_3 e
example : tests check_e398a73395eb_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第九条（节选）　风景区内的地形、地貌应当严格保护。
主语或事项与履行记录
-/
def check_e398a73395eb_9 : Rule :=
  ⟨"风景区内的地形、地貌", .subject, "应当严格保护"⟩
theorem rule_e398a73395eb_9 (e : Evidence) :
    review check_e398a73395eb_9 e = .supports ↔ e.scope check_e398a73395eb_9.lead = .yes ∧
      e.subject check_e398a73395eb_9.lead = .yes ∧ frameMatches check_e398a73395eb_9 e = .yes ∧ e.excepted = .no ∧
      found check_e398a73395eb_9 e true = true ∧ found check_e398a73395eb_9 e false = false :=
  support_iff check_e398a73395eb_9 e
example : tests check_e398a73395eb_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第十一条（节选）　风景区内的寺庙和古民居、园林、石刻、奇峰、异石、名树、名泉、名瀑等，应当建立档案，设置标牌，严格保护。
主语或事项与履行记录
-/
def check_e398a73395eb_11 : Rule :=
  ⟨"风景区内的寺庙和古民居、园林、石刻、奇峰、异石、名树、名泉、名瀑等，", .subject, "应当建立档案，设置标牌，严格保护"⟩
theorem rule_e398a73395eb_11 (e : Evidence) :
    review check_e398a73395eb_11 e = .supports ↔ e.scope check_e398a73395eb_11.lead = .yes ∧
      e.subject check_e398a73395eb_11.lead = .yes ∧ frameMatches check_e398a73395eb_11 e = .yes ∧ e.excepted = .no ∧
      found check_e398a73395eb_11 e true = true ∧ found check_e398a73395eb_11 e false = false :=
  support_iff check_e398a73395eb_11 e
example : tests check_e398a73395eb_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第二十二条（节选）　风景区内一切宗教活动，应当遵守法律、法规。
主语或事项与履行记录
-/
def check_e398a73395eb_22 : Rule :=
  ⟨"风景区内一切宗教活动，", .subject, "应当遵守法律、法规"⟩
theorem rule_e398a73395eb_22 (e : Evidence) :
    review check_e398a73395eb_22 e = .supports ↔ e.scope check_e398a73395eb_22.lead = .yes ∧
      e.subject check_e398a73395eb_22.lead = .yes ∧ frameMatches check_e398a73395eb_22 e = .yes ∧ e.excepted = .no ∧
      found check_e398a73395eb_22 e true = true ∧ found check_e398a73395eb_22 e false = false :=
  support_iff check_e398a73395eb_22 e
example : tests check_e398a73395eb_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第二十一条（节选）　主席应当提名为上一级人民代表大会代表候选人。
主语或事项与履行记录
-/
def check_c2c6ff74b783_21 : Rule :=
  ⟨"主席", .subject, "应当提名为上一级人民代表大会代表候选人"⟩
theorem rule_c2c6ff74b783_21 (e : Evidence) :
    review check_c2c6ff74b783_21 e = .supports ↔ e.scope check_c2c6ff74b783_21.lead = .yes ∧
      e.subject check_c2c6ff74b783_21.lead = .yes ∧ frameMatches check_c2c6ff74b783_21 e = .yes ∧ e.excepted = .no ∧
      found check_c2c6ff74b783_21 e true = true ∧ found check_c2c6ff74b783_21 e false = false :=
  support_iff check_c2c6ff74b783_21 e
example : tests check_c2c6ff74b783_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第五十三条（节选）　省人民代表大会常务委员会法制工作委员会审查报请批准的法规，应当邀请有关专门委员会或者工作委员会参加讨论、研究。
主语或事项与履行记录
-/
def check_f6f074ff7291_53 : Rule :=
  ⟨"省人民代表大会常务委员会法制工作委员会审查报请批准的法规，", .subject, "应当邀请有关专门委员会或者工作委员会参加讨论、研究"⟩
theorem rule_f6f074ff7291_53 (e : Evidence) :
    review check_f6f074ff7291_53 e = .supports ↔ e.scope check_f6f074ff7291_53.lead = .yes ∧
      e.subject check_f6f074ff7291_53.lead = .yes ∧ frameMatches check_f6f074ff7291_53 e = .yes ∧ e.excepted = .no ∧
      found check_f6f074ff7291_53 e true = true ∧ found check_f6f074ff7291_53 e false = false :=
  support_iff check_f6f074ff7291_53 e
example : tests check_f6f074ff7291_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第八条（节选）　省人民代表大会专门委员会或者常务委员会工作机构在专题询问前应当与被询问单位沟通，组织召开专题询问协调会，落实专题询问的具体事项。
主语或事项与履行记录
-/
def check_02df75c25954_8 : Rule :=
  ⟨"省人民代表大会专门委员会或者常务委员会工作机构在专题询问前", .subject, "应当与被询问单位沟通，组织召开专题询问协调会，落实专题询问的具体事项"⟩
theorem rule_02df75c25954_8 (e : Evidence) :
    review check_02df75c25954_8 e = .supports ↔ e.scope check_02df75c25954_8.lead = .yes ∧
      e.subject check_02df75c25954_8.lead = .yes ∧ frameMatches check_02df75c25954_8 e = .yes ∧ e.excepted = .no ∧
      found check_02df75c25954_8 e true = true ∧ found check_02df75c25954_8 e false = false :=
  support_iff check_02df75c25954_8 e
example : tests check_02df75c25954_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第十二条（节选）　被询问人回答的内容针对性不强、关联度不高的，主持人应当予以制止。
前件与履行记录
-/
def check_02df75c25954_12 : Rule :=
  ⟨"被询问人回答的内容针对性不强、关联度不高的，主持人", .condition, "应当予以制止"⟩
theorem rule_02df75c25954_12 (e : Evidence) :
    review check_02df75c25954_12 e = .supports ↔ e.scope check_02df75c25954_12.lead = .yes ∧
      e.subject check_02df75c25954_12.lead = .yes ∧ frameMatches check_02df75c25954_12 e = .yes ∧ e.excepted = .no ∧
      found check_02df75c25954_12 e true = true ∧ found check_02df75c25954_12 e false = false :=
  support_iff check_02df75c25954_12 e
example : tests check_02df75c25954_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第二条（节选）　省人大常委会讨论、决定重大事项，应当坚持党的领导、人民当家作主、依法治国有机统一，坚持科学决策、民主决策、依法决策，使党的主张通过法定程序成为国家意志，支持行政机关、审判机关、检察机关依法有序开展工作。
主语或事项与履行记录
-/
def check_5e3c62c7c5ba_2 : Rule :=
  ⟨"省人大常委会讨论、决定重大事项，", .subject, "应当坚持党的领导、人民当家作主、依法治国有机统一，坚持科学决策、民主决策、依法决策，使党的主张通过法定程序成为国家意志，支持行政机关、审判机关、检察机关依法有序开展工作"⟩
theorem rule_5e3c62c7c5ba_2 (e : Evidence) :
    review check_5e3c62c7c5ba_2 e = .supports ↔ e.scope check_5e3c62c7c5ba_2.lead = .yes ∧
      e.subject check_5e3c62c7c5ba_2.lead = .yes ∧ frameMatches check_5e3c62c7c5ba_2 e = .yes ∧ e.excepted = .no ∧
      found check_5e3c62c7c5ba_2 e true = true ∧ found check_5e3c62c7c5ba_2 e false = false :=
  support_iff check_5e3c62c7c5ba_2 e
example : tests check_5e3c62c7c5ba_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第四条（节选）　省人民代表大会行使职权，应当维护和贯彻宪法规定、宪法原则、宪法精神，依照法定权限，遵循法定程序。
主语或事项与履行记录
-/
def check_718df954bca4_4 : Rule :=
  ⟨"省人民代表大会行使职权，", .subject, "应当维护和贯彻宪法规定、宪法原则、宪法精神，依照法定权限，遵循法定程序"⟩
theorem rule_718df954bca4_4 (e : Evidence) :
    review check_718df954bca4_4 e = .supports ↔ e.scope check_718df954bca4_4.lead = .yes ∧
      e.subject check_718df954bca4_4.lead = .yes ∧ frameMatches check_718df954bca4_4 e = .yes ∧ e.excepted = .no ∧
      found check_718df954bca4_4 e true = true ∧ found check_718df954bca4_4 e false = false :=
  support_iff check_718df954bca4_4 e
example : tests check_718df954bca4_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第三十三条（节选）　向省人民代表大会提出议案，应当以书面形式，写明案由、案据和方案。
主语或事项与履行记录
-/
def check_718df954bca4_33 : Rule :=
  ⟨"向省人民代表大会提出议案，", .subject, "应当以书面形式，写明案由、案据和方案"⟩
theorem rule_718df954bca4_33 (e : Evidence) :
    review check_718df954bca4_33 e = .supports ↔ e.scope check_718df954bca4_33.lead = .yes ∧
      e.subject check_718df954bca4_33.lead = .yes ∧ frameMatches check_718df954bca4_33 e = .yes ∧ e.excepted = .no ∧
      found check_718df954bca4_33 e true = true ∧ found check_718df954bca4_33 e false = false :=
  support_iff check_718df954bca4_33 e
example : tests check_718df954bca4_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第七十四条（节选）　代表在省人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_718df954bca4_74 : Rule :=
  ⟨"代表在省人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_718df954bca4_74 (e : Evidence) :
    review check_718df954bca4_74 e = .supports ↔ e.scope check_718df954bca4_74.lead = .yes ∧
      e.subject check_718df954bca4_74.lead = .yes ∧ frameMatches check_718df954bca4_74 e = .yes ∧ e.excepted = .no ∧
      found check_718df954bca4_74 e true = true ∧ found check_718df954bca4_74 e false = false :=
  support_iff check_718df954bca4_74 e
example : tests check_718df954bca4_74 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第二十条（节选）　人民调解委员会调解民间纠纷，应当了解纠纷当事人的要求及其理由，根据需要核实纠纷事实。
主语或事项与履行记录
-/
def check_d4b4f63cb8ab_20 : Rule :=
  ⟨"人民调解委员会调解民间纠纷，", .subject, "应当了解纠纷当事人的要求及其理由，根据需要核实纠纷事实"⟩
theorem rule_d4b4f63cb8ab_20 (e : Evidence) :
    review check_d4b4f63cb8ab_20 e = .supports ↔ e.scope check_d4b4f63cb8ab_20.lead = .yes ∧
      e.subject check_d4b4f63cb8ab_20.lead = .yes ∧ frameMatches check_d4b4f63cb8ab_20 e = .yes ∧ e.excepted = .no ∧
      found check_d4b4f63cb8ab_20 e true = true ∧ found check_d4b4f63cb8ab_20 e false = false :=
  support_iff check_d4b4f63cb8ab_20 e
example : tests check_d4b4f63cb8ab_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第三十八条（节选）　设立人民调解委员会的乡（镇）、街道、村（居）民委员会，应当为人民调解委员会开展工作提供必要的条件。
主语或事项与履行记录
-/
def check_d4b4f63cb8ab_38 : Rule :=
  ⟨"设立人民调解委员会的乡（镇）、街道、村（居）民委员会，", .subject, "应当为人民调解委员会开展工作提供必要的条件"⟩
theorem rule_d4b4f63cb8ab_38 (e : Evidence) :
    review check_d4b4f63cb8ab_38 e = .supports ↔ e.scope check_d4b4f63cb8ab_38.lead = .yes ∧
      e.subject check_d4b4f63cb8ab_38.lead = .yes ∧ frameMatches check_d4b4f63cb8ab_38 e = .yes ∧ e.excepted = .no ∧
      found check_d4b4f63cb8ab_38 e true = true ∧ found check_d4b4f63cb8ab_38 e false = false :=
  support_iff check_d4b4f63cb8ab_38 e
example : tests check_d4b4f63cb8ab_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第二十六条（节选）　每个企业至少应当有两名职工代表。
主语或事项与履行记录
-/
def check_a57eea822575_26 : Rule :=
  ⟨"每个企业至少", .subject, "应当有两名职工代表"⟩
theorem rule_a57eea822575_26 (e : Evidence) :
    review check_a57eea822575_26 e = .supports ↔ e.scope check_a57eea822575_26.lead = .yes ∧
      e.subject check_a57eea822575_26.lead = .yes ∧ frameMatches check_a57eea822575_26 e = .yes ∧ e.excepted = .no ∧
      found check_a57eea822575_26 e true = true ∧ found check_a57eea822575_26 e false = false :=
  support_iff check_a57eea822575_26 e
example : tests check_a57eea822575_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第二十九条（节选）　传统村落的传承利用应当在有效保护的前提下，统筹利用传统建筑、历史环境要素、非物质文化遗产及其他传统文化资源，发挥其经济价值、社会价值、文化价值和生态价值，提升现代化水平，改善群众生活条件，实现村庄可持续发展。
主语或事项与履行记录
-/
def check_83b51928d353_29 : Rule :=
  ⟨"传统村落的传承利用", .subject, "应当在有效保护的前提下，统筹利用传统建筑、历史环境要素、非物质文化遗产及其他传统文化资源，发挥其经济价值、社会价值、文化价值和生态价值，提升现代化水平，改善群众生活条件，实现村庄可持续发展"⟩
theorem rule_83b51928d353_29 (e : Evidence) :
    review check_83b51928d353_29 e = .supports ↔ e.scope check_83b51928d353_29.lead = .yes ∧
      e.subject check_83b51928d353_29.lead = .yes ∧ frameMatches check_83b51928d353_29 e = .yes ∧ e.excepted = .no ∧
      found check_83b51928d353_29 e true = true ∧ found check_83b51928d353_29 e false = false :=
  support_iff check_83b51928d353_29 e
example : tests check_83b51928d353_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第十五条（节选）　县级以上人民政府散装水泥行政主管部门和其他有关部门，对水泥散装率达百分之八十以上的水泥生产企业申报有关节能减排专项资金使用项目，应当予以优先支持。
主语或事项与履行记录
-/
def check_ac211aa3058c_15 : Rule :=
  ⟨"县级以上人民政府散装水泥行政主管部门和其他有关部门，对水泥散装率达百分之八十以上的水泥生产企业申报有关节能减排专项资金使用项目，", .subject, "应当予以优先支持"⟩
theorem rule_ac211aa3058c_15 (e : Evidence) :
    review check_ac211aa3058c_15 e = .supports ↔ e.scope check_ac211aa3058c_15.lead = .yes ∧
      e.subject check_ac211aa3058c_15.lead = .yes ∧ frameMatches check_ac211aa3058c_15 e = .yes ∧ e.excepted = .no ∧
      found check_ac211aa3058c_15 e true = true ∧ found check_ac211aa3058c_15 e false = false :=
  support_iff check_ac211aa3058c_15 e
example : tests check_ac211aa3058c_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第二十八条（节选）　农村公路的建设、养护应当建立政府投入为主、多渠道筹资为辅的资金筹集机制。
主语或事项与履行记录
-/
def check_77511b143c63_28 : Rule :=
  ⟨"农村公路的建设、养护", .subject, "应当建立政府投入为主、多渠道筹资为辅的资金筹集机制"⟩
theorem rule_77511b143c63_28 (e : Evidence) :
    review check_77511b143c63_28 e = .supports ↔ e.scope check_77511b143c63_28.lead = .yes ∧
      e.subject check_77511b143c63_28.lead = .yes ∧ frameMatches check_77511b143c63_28 e = .yes ∧ e.excepted = .no ∧
      found check_77511b143c63_28 e true = true ∧ found check_77511b143c63_28 e false = false :=
  support_iff check_77511b143c63_28 e
example : tests check_77511b143c63_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第十八条（节选）　凌家滩遗址的旅游开发，应当在遗址保护的基础上发掘其文化内涵，突出特色，促进文化旅游融合发展。
主语或事项与履行记录
-/
def check_a3468dc7078a_18 : Rule :=
  ⟨"凌家滩遗址的旅游开发，", .subject, "应当在遗址保护的基础上发掘其文化内涵，突出特色，促进文化旅游融合发展"⟩
theorem rule_a3468dc7078a_18 (e : Evidence) :
    review check_a3468dc7078a_18 e = .supports ↔ e.scope check_a3468dc7078a_18.lead = .yes ∧
      e.subject check_a3468dc7078a_18.lead = .yes ∧ frameMatches check_a3468dc7078a_18 e = .yes ∧ e.excepted = .no ∧
      found check_a3468dc7078a_18 e true = true ∧ found check_a3468dc7078a_18 e false = false :=
  support_iff check_a3468dc7078a_18 e
example : tests check_a3468dc7078a_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第九条（节选）　各级计划、经济综合管理部门编制国民经济和社会发展规划和计划，应当有劳动保护内容，统筹安排劳动保护措施项目。
主语或事项与履行记录
-/
def check_4c8391f57392_9 : Rule :=
  ⟨"各级计划、经济综合管理部门编制国民经济和社会发展规划和计划，", .subject, "应当有劳动保护内容，统筹安排劳动保护措施项目"⟩
theorem rule_4c8391f57392_9 (e : Evidence) :
    review check_4c8391f57392_9 e = .supports ↔ e.scope check_4c8391f57392_9.lead = .yes ∧
      e.subject check_4c8391f57392_9.lead = .yes ∧ frameMatches check_4c8391f57392_9 e = .yes ∧ e.excepted = .no ∧
      found check_4c8391f57392_9 e true = true ∧ found check_4c8391f57392_9 e false = false :=
  support_iff check_4c8391f57392_9 e
example : tests check_4c8391f57392_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第二十一条（节选）　司法鉴定人应当在一个司法鉴定机构中从事司法鉴定业务。
主语或事项与履行记录
-/
def check_f750bbe7913a_21 : Rule :=
  ⟨"司法鉴定人", .subject, "应当在一个司法鉴定机构中从事司法鉴定业务"⟩
theorem rule_f750bbe7913a_21 (e : Evidence) :
    review check_f750bbe7913a_21 e = .supports ↔ e.scope check_f750bbe7913a_21.lead = .yes ∧
      e.subject check_f750bbe7913a_21.lead = .yes ∧ frameMatches check_f750bbe7913a_21 e = .yes ∧ e.excepted = .no ∧
      found check_f750bbe7913a_21 e true = true ∧ found check_f750bbe7913a_21 e false = false :=
  support_iff check_f750bbe7913a_21 e
example : tests check_f750bbe7913a_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第三十八条（节选）　本级人民政府及其有关部门、监察委员会、人民法院或者人民检察院的负责人应当到会，听取意见，回答询问。
主语或事项与履行记录
-/
def check_4c700194e7f5_38 : Rule :=
  ⟨"本级人民政府及其有关部门、监察委员会、人民法院或者人民检察院的负责人", .subject, "应当到会，听取意见，回答询问"⟩
theorem rule_4c700194e7f5_38 (e : Evidence) :
    review check_4c700194e7f5_38 e = .supports ↔ e.scope check_4c700194e7f5_38.lead = .yes ∧
      e.subject check_4c700194e7f5_38.lead = .yes ∧ frameMatches check_4c700194e7f5_38 e = .yes ∧ e.excepted = .no ∧
      found check_4c700194e7f5_38 e true = true ∧ found check_4c700194e7f5_38 e false = false :=
  support_iff check_4c700194e7f5_38 e
example : tests check_4c700194e7f5_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第二十一条（节选）　对规范性文件审查，发现规范性文件存在与党中央重大决策部署不相符或者与国家重大改革方向不一致问题，应当提出意见。
主语或事项与履行记录
-/
def check_b59bc37483d7_21 : Rule :=
  ⟨"对规范性文件审查，发现规范性文件存在与党中央重大决策部署不相符或者与国家重大改革方向不一致问题，", .subject, "应当提出意见"⟩
theorem rule_b59bc37483d7_21 (e : Evidence) :
    review check_b59bc37483d7_21 e = .supports ↔ e.scope check_b59bc37483d7_21.lead = .yes ∧
      e.subject check_b59bc37483d7_21.lead = .yes ∧ frameMatches check_b59bc37483d7_21 e = .yes ∧ e.excepted = .no ∧
      found check_b59bc37483d7_21 e true = true ∧ found check_b59bc37483d7_21 e false = false :=
  support_iff check_b59bc37483d7_21 e
example : tests check_b59bc37483d7_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第十九条（节选）　工商联应当培育和发展以非公有制经济为主体的商会组织，在同业企业较集中、产业特色较明显的地区，指导重点领域和行业开展商会组建工作。
主语或事项与履行记录
-/
def check_9a2f85d84462_19 : Rule :=
  ⟨"工商联", .subject, "应当培育和发展以非公有制经济为主体的商会组织，在同业企业较集中、产业特色较明显的地区，指导重点领域和行业开展商会组建工作"⟩
theorem rule_9a2f85d84462_19 (e : Evidence) :
    review check_9a2f85d84462_19 e = .supports ↔ e.scope check_9a2f85d84462_19.lead = .yes ∧
      e.subject check_9a2f85d84462_19.lead = .yes ∧ frameMatches check_9a2f85d84462_19 e = .yes ∧ e.excepted = .no ∧
      found check_9a2f85d84462_19 e true = true ∧ found check_9a2f85d84462_19 e false = false :=
  support_iff check_9a2f85d84462_19 e
example : tests check_9a2f85d84462_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第四条（节选）　编纂地方志应当统一规划，科学规范，全面客观，存真求实，确保质量。
主语或事项与履行记录
-/
def check_bb83bd2a6dde_4 : Rule :=
  ⟨"编纂地方志", .subject, "应当统一规划，科学规范，全面客观，存真求实，确保质量"⟩
theorem rule_bb83bd2a6dde_4 (e : Evidence) :
    review check_bb83bd2a6dde_4 e = .supports ↔ e.scope check_bb83bd2a6dde_4.lead = .yes ∧
      e.subject check_bb83bd2a6dde_4.lead = .yes ∧ frameMatches check_bb83bd2a6dde_4 e = .yes ∧ e.excepted = .no ∧
      found check_bb83bd2a6dde_4 e true = true ∧ found check_bb83bd2a6dde_4 e false = false :=
  support_iff check_bb83bd2a6dde_4 e
example : tests check_bb83bd2a6dde_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第十四条（节选）　国家机关、社会团体、企业事业单位以及其他社会组织和个人需要查询地方志有关内容的，县级以上人民政府地方志工作机构、收藏地方志书的国家档案馆和公共图书馆、方志馆，应当通过网络公布、志书借阅等多种方式提供便利。
前件与履行记录
-/
def check_bb83bd2a6dde_14 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位以及其他社会组织和个人需要查询地方志有关内容的，县级以上人民政府地方志工作机构、收藏地方志书的国家档案馆和公共图书馆、方志馆，", .condition, "应当通过网络公布、志书借阅等多种方式提供便利"⟩
theorem rule_bb83bd2a6dde_14 (e : Evidence) :
    review check_bb83bd2a6dde_14 e = .supports ↔ e.scope check_bb83bd2a6dde_14.lead = .yes ∧
      e.subject check_bb83bd2a6dde_14.lead = .yes ∧ frameMatches check_bb83bd2a6dde_14 e = .yes ∧ e.excepted = .no ∧
      found check_bb83bd2a6dde_14 e true = true ∧ found check_bb83bd2a6dde_14 e false = false :=
  support_iff check_bb83bd2a6dde_14 e
example : tests check_bb83bd2a6dde_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第十四条（节选）　提名推荐居民委员会成员候选人，应当从全体居民利益出发，推荐拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益，具有一定文化水平、工作能力和正常履行职责身体条件的人为候选人。
主语或事项与履行记录
-/
def check_3dc27f4d1066_14 : Rule :=
  ⟨"提名推荐居民委员会成员候选人，", .subject, "应当从全体居民利益出发，推荐拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益，具有一定文化水平、工作能力和正常履行职责身体条件的人为候选人"⟩
theorem rule_3dc27f4d1066_14 (e : Evidence) :
    review check_3dc27f4d1066_14 e = .supports ↔ e.scope check_3dc27f4d1066_14.lead = .yes ∧
      e.subject check_3dc27f4d1066_14.lead = .yes ∧ frameMatches check_3dc27f4d1066_14 e = .yes ∧ e.excepted = .no ∧
      found check_3dc27f4d1066_14 e true = true ∧ found check_3dc27f4d1066_14 e false = false :=
  support_iff check_3dc27f4d1066_14 e
example : tests check_3dc27f4d1066_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第十五条（节选）　提名居民委员会成员候选人应当有适当的妇女名额。
主语或事项与履行记录
-/
def check_3dc27f4d1066_15 : Rule :=
  ⟨"提名居民委员会成员候选人", .subject, "应当有适当的妇女名额"⟩
theorem rule_3dc27f4d1066_15 (e : Evidence) :
    review check_3dc27f4d1066_15 e = .supports ↔ e.scope check_3dc27f4d1066_15.lead = .yes ∧
      e.subject check_3dc27f4d1066_15.lead = .yes ∧ frameMatches check_3dc27f4d1066_15 e = .yes ∧ e.excepted = .no ∧
      found check_3dc27f4d1066_15 e true = true ∧ found check_3dc27f4d1066_15 e false = false :=
  support_iff check_3dc27f4d1066_15 e
example : tests check_3dc27f4d1066_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第十六条（节选）　居民委员会实行差额选举，居民委员会主任、副主任和委员候选人人数应当分别比应选人数多一至二人。
主语或事项与履行记录
-/
def check_3dc27f4d1066_16 : Rule :=
  ⟨"居民委员会实行差额选举，居民委员会主任、副主任和委员候选人人数", .subject, "应当分别比应选人数多一至二人"⟩
theorem rule_3dc27f4d1066_16 (e : Evidence) :
    review check_3dc27f4d1066_16 e = .supports ↔ e.scope check_3dc27f4d1066_16.lead = .yes ∧
      e.subject check_3dc27f4d1066_16.lead = .yes ∧ frameMatches check_3dc27f4d1066_16 e = .yes ∧ e.excepted = .no ∧
      found check_3dc27f4d1066_16 e true = true ∧ found check_3dc27f4d1066_16 e false = false :=
  support_iff check_3dc27f4d1066_16 e
example : tests check_3dc27f4d1066_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第三十三条（节选）　辖有社区的乡、民族乡、镇人民政府，在居民委员会选举中履行本办法规定的应当由街道办事处履行的职责。
主语或事项与履行记录
-/
def check_3dc27f4d1066_33 : Rule :=
  ⟨"辖有社区的乡、民族乡、镇人民政府，在居民委员会选举中履行本办法规定的", .subject, "应当由街道办事处履行的职责"⟩
theorem rule_3dc27f4d1066_33 (e : Evidence) :
    review check_3dc27f4d1066_33 e = .supports ↔ e.scope check_3dc27f4d1066_33.lead = .yes ∧
      e.subject check_3dc27f4d1066_33.lead = .yes ∧ frameMatches check_3dc27f4d1066_33 e = .yes ∧ e.excepted = .no ∧
      found check_3dc27f4d1066_33 e true = true ∧ found check_3dc27f4d1066_33 e false = false :=
  support_iff check_3dc27f4d1066_33 e
example : tests check_3dc27f4d1066_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第十七条（节选）　新建居民住宅的二次供水设施，应当移交供水单位管理和维护。
主语或事项与履行记录
-/
def check_d8df6690cc69_17 : Rule :=
  ⟨"新建居民住宅的二次供水设施，", .subject, "应当移交供水单位管理和维护"⟩
theorem rule_d8df6690cc69_17 (e : Evidence) :
    review check_d8df6690cc69_17 e = .supports ↔ e.scope check_d8df6690cc69_17.lead = .yes ∧
      e.subject check_d8df6690cc69_17.lead = .yes ∧ frameMatches check_d8df6690cc69_17 e = .yes ∧ e.excepted = .no ∧
      found check_d8df6690cc69_17 e true = true ∧ found check_d8df6690cc69_17 e false = false :=
  support_iff check_d8df6690cc69_17 e
example : tests check_d8df6690cc69_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第三十六条（节选）　信访工作机构收到涉法涉诉信访事项，应当告知信访人向有关调解组织、仲裁机构、行政机关或者司法机关申请处理。
主语或事项与履行记录
-/
def check_45e59abc919f_36 : Rule :=
  ⟨"信访工作机构收到涉法涉诉信访事项，", .subject, "应当告知信访人向有关调解组织、仲裁机构、行政机关或者司法机关申请处理"⟩
theorem rule_45e59abc919f_36 (e : Evidence) :
    review check_45e59abc919f_36 e = .supports ↔ e.scope check_45e59abc919f_36.lead = .yes ∧
      e.subject check_45e59abc919f_36.lead = .yes ∧ frameMatches check_45e59abc919f_36 e = .yes ∧ e.excepted = .no ∧
      found check_45e59abc919f_36 e true = true ∧ found check_45e59abc919f_36 e false = false :=
  support_iff check_45e59abc919f_36 e
example : tests check_45e59abc919f_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第十一条（节选）　重要经济目标适合地下工作环境的关键部位和核心设施，应当建在地下或者有地下备份系统。
主语或事项与履行记录
-/
def check_13a30ea78c84_11 : Rule :=
  ⟨"重要经济目标适合地下工作环境的关键部位和核心设施，", .subject, "应当建在地下或者有地下备份系统"⟩
theorem rule_13a30ea78c84_11 (e : Evidence) :
    review check_13a30ea78c84_11 e = .supports ↔ e.scope check_13a30ea78c84_11.lead = .yes ∧
      e.subject check_13a30ea78c84_11.lead = .yes ∧ frameMatches check_13a30ea78c84_11 e = .yes ∧ e.excepted = .no ∧
      found check_13a30ea78c84_11 e true = true ∧ found check_13a30ea78c84_11 e false = false :=
  support_iff check_13a30ea78c84_11 e
example : tests check_13a30ea78c84_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第三十九条（节选）　从事畜禽饲养、屠宰加工的单位，应当配置利用、处置固体废物设施或者委托具备利用、处置能力的单位，及时收集、贮存、利用或者处置生产、加工过程中产生的固体废物。
主语或事项与履行记录
-/
def check_0f9032ecef29_39 : Rule :=
  ⟨"从事畜禽饲养、屠宰加工的单位，", .subject, "应当配置利用、处置固体废物设施或者委托具备利用、处置能力的单位，及时收集、贮存、利用或者处置生产、加工过程中产生的固体废物"⟩
theorem rule_0f9032ecef29_39 (e : Evidence) :
    review check_0f9032ecef29_39 e = .supports ↔ e.scope check_0f9032ecef29_39.lead = .yes ∧
      e.subject check_0f9032ecef29_39.lead = .yes ∧ frameMatches check_0f9032ecef29_39 e = .yes ∧ e.excepted = .no ∧
      found check_0f9032ecef29_39 e true = true ∧ found check_0f9032ecef29_39 e false = false :=
  support_iff check_0f9032ecef29_39 e
example : tests check_0f9032ecef29_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第二十二条（节选）　国家机关、企业事业单位、社会团体分配职工住房，应当照顾教师家庭。
主语或事项与履行记录
-/
def check_1c27c6e89571_22 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体分配职工住房，", .subject, "应当照顾教师家庭"⟩
theorem rule_1c27c6e89571_22 (e : Evidence) :
    review check_1c27c6e89571_22 e = .supports ↔ e.scope check_1c27c6e89571_22.lead = .yes ∧
      e.subject check_1c27c6e89571_22.lead = .yes ∧ frameMatches check_1c27c6e89571_22 e = .yes ∧ e.excepted = .no ∧
      found check_1c27c6e89571_22 e true = true ∧ found check_1c27c6e89571_22 e false = false :=
  support_iff check_1c27c6e89571_22 e
example : tests check_1c27c6e89571_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第四十五条（节选）　各级行政执法部门依法对民营经济组织实施行政检查，应当统筹规范行政检查行为，实行涉企检查事项清单管理，统一检查标准，合理确定检查比例和频次，并向社会公布。
主语或事项与履行记录
-/
def check_3156a40e9e32_45 : Rule :=
  ⟨"各级行政执法部门依法对民营经济组织实施行政检查，", .subject, "应当统筹规范行政检查行为，实行涉企检查事项清单管理，统一检查标准，合理确定检查比例和频次，并向社会公布"⟩
theorem rule_3156a40e9e32_45 (e : Evidence) :
    review check_3156a40e9e32_45 e = .supports ↔ e.scope check_3156a40e9e32_45.lead = .yes ∧
      e.subject check_3156a40e9e32_45.lead = .yes ∧ frameMatches check_3156a40e9e32_45 e = .yes ∧ e.excepted = .no ∧
      found check_3156a40e9e32_45 e true = true ∧ found check_3156a40e9e32_45 e false = false :=
  support_iff check_3156a40e9e32_45 e
example : tests check_3156a40e9e32_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第十条（节选）　编制国土空间总体规划和区域流域的建设、开发利用规划以及专项规划中的指导性规划，应当在规划编制过程中组织进行环境影响评价，编写环境影响篇章或者说明。
主语或事项与履行记录
-/
def check_ae52862f7280_10 : Rule :=
  ⟨"编制国土空间总体规划和区域流域的建设、开发利用规划以及专项规划中的指导性规划，", .subject, "应当在规划编制过程中组织进行环境影响评价，编写环境影响篇章或者说明"⟩
theorem rule_ae52862f7280_10 (e : Evidence) :
    review check_ae52862f7280_10 e = .supports ↔ e.scope check_ae52862f7280_10.lead = .yes ∧
      e.subject check_ae52862f7280_10.lead = .yes ∧ frameMatches check_ae52862f7280_10 e = .yes ∧ e.excepted = .no ∧
      found check_ae52862f7280_10 e true = true ∧ found check_ae52862f7280_10 e false = false :=
  support_iff check_ae52862f7280_10 e
example : tests check_ae52862f7280_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第二十条（节选）　建设项目的环境影响评价，应当避免与规划的环境影响评价相重复。
主语或事项与履行记录
-/
def check_ae52862f7280_20 : Rule :=
  ⟨"建设项目的环境影响评价，", .subject, "应当避免与规划的环境影响评价相重复"⟩
theorem rule_ae52862f7280_20 (e : Evidence) :
    review check_ae52862f7280_20 e = .supports ↔ e.scope check_ae52862f7280_20.lead = .yes ∧
      e.subject check_ae52862f7280_20.lead = .yes ∧ frameMatches check_ae52862f7280_20 e = .yes ∧ e.excepted = .no ∧
      found check_ae52862f7280_20 e true = true ∧ found check_ae52862f7280_20 e false = false :=
  support_iff check_ae52862f7280_20 e
example : tests check_ae52862f7280_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第十四条（节选）　变电站、发电厂取水管线等占地较多工程建设，应当依法征收土地。
主语或事项与履行记录
-/
def check_b06286f3bb1d_14 : Rule :=
  ⟨"变电站、发电厂取水管线等占地较多工程建设，", .subject, "应当依法征收土地"⟩
theorem rule_b06286f3bb1d_14 (e : Evidence) :
    review check_b06286f3bb1d_14 e = .supports ↔ e.scope check_b06286f3bb1d_14.lead = .yes ∧
      e.subject check_b06286f3bb1d_14.lead = .yes ∧ frameMatches check_b06286f3bb1d_14 e = .yes ∧ e.excepted = .no ∧
      found check_b06286f3bb1d_14 e true = true ∧ found check_b06286f3bb1d_14 e false = false :=
  support_iff check_b06286f3bb1d_14 e
example : tests check_b06286f3bb1d_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第九条（节选）　老年人应当遵纪守法，履行法律、法规规定的义务，维护社会公德。
主语或事项与履行记录
-/
def check_c7d8836680aa_9 : Rule :=
  ⟨"老年人", .subject, "应当遵纪守法，履行法律、法规规定的义务，维护社会公德"⟩
theorem rule_c7d8836680aa_9 (e : Evidence) :
    review check_c7d8836680aa_9 e = .supports ↔ e.scope check_c7d8836680aa_9.lead = .yes ∧
      e.subject check_c7d8836680aa_9.lead = .yes ∧ frameMatches check_c7d8836680aa_9 e = .yes ∧ e.excepted = .no ∧
      found check_c7d8836680aa_9 e true = true ∧ found check_c7d8836680aa_9 e false = false :=
  support_iff check_c7d8836680aa_9 e
example : tests check_c7d8836680aa_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第二十五条（节选）　新建防洪工程设施，应当在工程立项时明确工程管理机构和管理体制，确定运行经费来源，以保证工程设施正常运行。
主语或事项与履行记录
-/
def check_e15fc4cfeab0_25 : Rule :=
  ⟨"新建防洪工程设施，", .subject, "应当在工程立项时明确工程管理机构和管理体制，确定运行经费来源，以保证工程设施正常运行"⟩
theorem rule_e15fc4cfeab0_25 (e : Evidence) :
    review check_e15fc4cfeab0_25 e = .supports ↔ e.scope check_e15fc4cfeab0_25.lead = .yes ∧
      e.subject check_e15fc4cfeab0_25.lead = .yes ∧ frameMatches check_e15fc4cfeab0_25 e = .yes ∧ e.excepted = .no ∧
      found check_e15fc4cfeab0_25 e true = true ∧ found check_e15fc4cfeab0_25 e false = false :=
  support_iff check_e15fc4cfeab0_25 e
example : tests check_e15fc4cfeab0_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第十五条（节选）　省人民政府以及国家和省设立的创新型试验区、示范区、工业园区所在地人民政府，应当整合创新资源，培育创新型企业，建设创新载体，聚集创新人才，提高创新能力，建立和完善创新体系。
主语或事项与履行记录
-/
def check_0eb8de38e23c_15 : Rule :=
  ⟨"省人民政府以及国家和省设立的创新型试验区、示范区、工业园区所在地人民政府，", .subject, "应当整合创新资源，培育创新型企业，建设创新载体，聚集创新人才，提高创新能力，建立和完善创新体系"⟩
theorem rule_0eb8de38e23c_15 (e : Evidence) :
    review check_0eb8de38e23c_15 e = .supports ↔ e.scope check_0eb8de38e23c_15.lead = .yes ∧
      e.subject check_0eb8de38e23c_15.lead = .yes ∧ frameMatches check_0eb8de38e23c_15 e = .yes ∧ e.excepted = .no ∧
      found check_0eb8de38e23c_15 e true = true ∧ found check_0eb8de38e23c_15 e false = false :=
  support_iff check_0eb8de38e23c_15 e
example : tests check_0eb8de38e23c_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第二十五条（节选）　市政设施养护、维修作业应当尽量避开交通高峰时间，采用低噪声、防扬尘的施工设备和绿色施工工艺，防治环境污染。
主语或事项与履行记录
-/
def check_e721475e534e_25 : Rule :=
  ⟨"市政设施养护、维修作业", .subject, "应当尽量避开交通高峰时间，采用低噪声、防扬尘的施工设备和绿色施工工艺，防治环境污染"⟩
theorem rule_e721475e534e_25 (e : Evidence) :
    review check_e721475e534e_25 e = .supports ↔ e.scope check_e721475e534e_25.lead = .yes ∧
      e.subject check_e721475e534e_25.lead = .yes ∧ frameMatches check_e721475e534e_25 e = .yes ∧ e.excepted = .no ∧
      found check_e721475e534e_25 e true = true ∧ found check_e721475e534e_25 e false = false :=
  support_iff check_e721475e534e_25 e
example : tests check_e721475e534e_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第三十二条（节选）　中国（安徽）自由贸易试验区应当发挥制度创新优势，服务新能源汽车开放发展。
主语或事项与履行记录
-/
def check_935fed87757d_32 : Rule :=
  ⟨"中国（安徽）自由贸易试验区", .subject, "应当发挥制度创新优势，服务新能源汽车开放发展"⟩
theorem rule_935fed87757d_32 (e : Evidence) :
    review check_935fed87757d_32 e = .supports ↔ e.scope check_935fed87757d_32.lead = .yes ∧
      e.subject check_935fed87757d_32.lead = .yes ∧ frameMatches check_935fed87757d_32 e = .yes ∧ e.excepted = .no ∧
      found check_935fed87757d_32 e true = true ∧ found check_935fed87757d_32 e false = false :=
  support_iff check_935fed87757d_32 e
example : tests check_935fed87757d_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第四十六条（节选）　景区应当在售票窗口明示享受门票优惠的条件和其他相关信息。
主语或事项与履行记录
-/
def check_950f5ebbbdd9_46 : Rule :=
  ⟨"景区", .subject, "应当在售票窗口明示享受门票优惠的条件和其他相关信息"⟩
theorem rule_950f5ebbbdd9_46 (e : Evidence) :
    review check_950f5ebbbdd9_46 e = .supports ↔ e.scope check_950f5ebbbdd9_46.lead = .yes ∧
      e.subject check_950f5ebbbdd9_46.lead = .yes ∧ frameMatches check_950f5ebbbdd9_46 e = .yes ∧ e.excepted = .no ∧
      found check_950f5ebbbdd9_46 e true = true ∧ found check_950f5ebbbdd9_46 e false = false :=
  support_iff check_950f5ebbbdd9_46 e
example : tests check_950f5ebbbdd9_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第十四条（节选）　提名推荐村民委员会成员候选人，应当从全体村民利益出发，推荐拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益，具有一定文化水平、工作能力和正常履行职责身体条件的村民为候选人。
主语或事项与履行记录
-/
def check_c9e3feb27a86_14 : Rule :=
  ⟨"提名推荐村民委员会成员候选人，", .subject, "应当从全体村民利益出发，推荐拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益，具有一定文化水平、工作能力和正常履行职责身体条件的村民为候选人"⟩
theorem rule_c9e3feb27a86_14 (e : Evidence) :
    review check_c9e3feb27a86_14 e = .supports ↔ e.scope check_c9e3feb27a86_14.lead = .yes ∧
      e.subject check_c9e3feb27a86_14.lead = .yes ∧ frameMatches check_c9e3feb27a86_14 e = .yes ∧ e.excepted = .no ∧
      found check_c9e3feb27a86_14 e true = true ∧ found check_c9e3feb27a86_14 e false = false :=
  support_iff check_c9e3feb27a86_14 e
example : tests check_c9e3feb27a86_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第十六条（节选）　村民委员会实行差额选举，村民委员会主任、副主任和委员候选人人数应当分别比应选人数多一至二人。
主语或事项与履行记录
-/
def check_c9e3feb27a86_16 : Rule :=
  ⟨"村民委员会实行差额选举，村民委员会主任、副主任和委员候选人人数", .subject, "应当分别比应选人数多一至二人"⟩
theorem rule_c9e3feb27a86_16 (e : Evidence) :
    review check_c9e3feb27a86_16 e = .supports ↔ e.scope check_c9e3feb27a86_16.lead = .yes ∧
      e.subject check_c9e3feb27a86_16.lead = .yes ∧ frameMatches check_c9e3feb27a86_16 e = .yes ∧ e.excepted = .no ∧
      found check_c9e3feb27a86_16 e true = true ∧ found check_c9e3feb27a86_16 e false = false :=
  support_iff check_c9e3feb27a86_16 e
example : tests check_c9e3feb27a86_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第三十三条（节选）　辖有村的街道办事处，在村民委员会选举中履行本办法规定的应当由乡、民族乡、镇人民政府履行的职责。
主语或事项与履行记录
-/
def check_c9e3feb27a86_33 : Rule :=
  ⟨"辖有村的街道办事处，在村民委员会选举中履行本办法规定的", .subject, "应当由乡、民族乡、镇人民政府履行的职责"⟩
theorem rule_c9e3feb27a86_33 (e : Evidence) :
    review check_c9e3feb27a86_33 e = .supports ↔ e.scope check_c9e3feb27a86_33.lead = .yes ∧
      e.subject check_c9e3feb27a86_33.lead = .yes ∧ frameMatches check_c9e3feb27a86_33 e = .yes ∧ e.excepted = .no ∧
      found check_c9e3feb27a86_33 e true = true ∧ found check_c9e3feb27a86_33 e false = false :=
  support_iff check_c9e3feb27a86_33 e
example : tests check_c9e3feb27a86_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文节选
第三条（节选）　实施林长制应当坚持山水林田湖草沙系统治理，遵循生态优先、保护为主，尊重自然、尊重科学，绿色发展、生态惠民，问题导向、因地制宜的原则，实行党委领导、政府主导、部门联动、社会参与的工作机制。
主语或事项与履行记录
-/
def check_9cdf638a6ef6_3 : Rule :=
  ⟨"实施林长制", .subject, "应当坚持山水林田湖草沙系统治理，遵循生态优先、保护为主，尊重自然、尊重科学，绿色发展、生态惠民，问题导向、因地制宜的原则，实行党委领导、政府主导、部门联动、社会参与的工作机制"⟩
theorem rule_9cdf638a6ef6_3 (e : Evidence) :
    review check_9cdf638a6ef6_3 e = .supports ↔ e.scope check_9cdf638a6ef6_3.lead = .yes ∧
      e.subject check_9cdf638a6ef6_3.lead = .yes ∧ frameMatches check_9cdf638a6ef6_3 e = .yes ∧ e.excepted = .no ∧
      found check_9cdf638a6ef6_3 e true = true ∧ found check_9cdf638a6ef6_3 e false = false :=
  support_iff check_9cdf638a6ef6_3 e
example : tests check_9cdf638a6ef6_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第二十五条（节选）　船舶、浮动设施遇险，应当采取措施自救，并迅速将遇险时间、遇险地点、遇险状况、遇险原因和救助要求，向遇险地海事管理机构和船舶、浮动设施所有人、经营人报告。
主语或事项与履行记录
-/
def check_43af8a84b3e8_25 : Rule :=
  ⟨"船舶、浮动设施遇险，", .subject, "应当采取措施自救，并迅速将遇险时间、遇险地点、遇险状况、遇险原因和救助要求，向遇险地海事管理机构和船舶、浮动设施所有人、经营人报告"⟩
theorem rule_43af8a84b3e8_25 (e : Evidence) :
    review check_43af8a84b3e8_25 e = .supports ↔ e.scope check_43af8a84b3e8_25.lead = .yes ∧
      e.subject check_43af8a84b3e8_25.lead = .yes ∧ frameMatches check_43af8a84b3e8_25 e = .yes ∧ e.excepted = .no ∧
      found check_43af8a84b3e8_25 e true = true ∧ found check_43af8a84b3e8_25 e false = false :=
  support_iff check_43af8a84b3e8_25 e
example : tests check_43af8a84b3e8_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第十六条（节选）　法官、检察官、行政执法人员、仲裁员、律师、公证员、基层法律服务工作者等，应当事人诉求对所办理案件涉及的法律问题，向有关单位或者个人进行说明解释，宣传法律知识。
主语或事项与履行记录
-/
def check_2c3c4f340eb3_16 : Rule :=
  ⟨"法官、检察官、行政执法人员、仲裁员、律师、公证员、基层法律服务工作者等，", .subject, "应当事人诉求对所办理案件涉及的法律问题，向有关单位或者个人进行说明解释，宣传法律知识"⟩
theorem rule_2c3c4f340eb3_16 (e : Evidence) :
    review check_2c3c4f340eb3_16 e = .supports ↔ e.scope check_2c3c4f340eb3_16.lead = .yes ∧
      e.subject check_2c3c4f340eb3_16.lead = .yes ∧ frameMatches check_2c3c4f340eb3_16 e = .yes ∧ e.excepted = .no ∧
      found check_2c3c4f340eb3_16 e true = true ∧ found check_2c3c4f340eb3_16 e false = false :=
  support_iff check_2c3c4f340eb3_16 e
example : tests check_2c3c4f340eb3_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第九条（节选）　列入保护名录的湖泊，应当根据湖泊的资源状况、功能等实际情况，按照城乡规划、流域综合规划、水资源综合规划的总体要求，编制湖泊保护规划，并与相关专项规划相衔接。
主语或事项与履行记录
-/
def check_859254ef0180_9 : Rule :=
  ⟨"列入保护名录的湖泊，", .subject, "应当根据湖泊的资源状况、功能等实际情况，按照城乡规划、流域综合规划、水资源综合规划的总体要求，编制湖泊保护规划，并与相关专项规划相衔接"⟩
theorem rule_859254ef0180_9 (e : Evidence) :
    review check_859254ef0180_9 e = .supports ↔ e.scope check_859254ef0180_9.lead = .yes ∧
      e.subject check_859254ef0180_9.lead = .yes ∧ frameMatches check_859254ef0180_9 e = .yes ∧ e.excepted = .no ∧
      found check_859254ef0180_9 e true = true ∧ found check_859254ef0180_9 e false = false :=
  support_iff check_859254ef0180_9 e
example : tests check_859254ef0180_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第六条（节选）　单位、家庭和个人应当践行绿色低碳生活方式，减少生活垃圾产生，依法履行生活垃圾分类投放义务，按照垃圾分类的有关规定和要求，主动开展生活垃圾分类活动，养成生活垃圾分类习惯。
主语或事项与履行记录
-/
def check_10eb88f5813f_6 : Rule :=
  ⟨"单位、家庭和个人", .subject, "应当践行绿色低碳生活方式，减少生活垃圾产生，依法履行生活垃圾分类投放义务，按照垃圾分类的有关规定和要求，主动开展生活垃圾分类活动，养成生活垃圾分类习惯"⟩
theorem rule_10eb88f5813f_6 (e : Evidence) :
    review check_10eb88f5813f_6 e = .supports ↔ e.scope check_10eb88f5813f_6.lead = .yes ∧
      e.subject check_10eb88f5813f_6.lead = .yes ∧ frameMatches check_10eb88f5813f_6 e = .yes ∧ e.excepted = .no ∧
      found check_10eb88f5813f_6 e true = true ∧ found check_10eb88f5813f_6 e false = false :=
  support_iff check_10eb88f5813f_6 e
example : tests check_10eb88f5813f_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第二十四条（节选）　农村应当分类设置厨余垃圾、其他垃圾的收集容器，根据需要集中设置可回收物、有害垃圾的收集容器。
主语或事项与履行记录
-/
def check_10eb88f5813f_24 : Rule :=
  ⟨"农村", .subject, "应当分类设置厨余垃圾、其他垃圾的收集容器，根据需要集中设置可回收物、有害垃圾的收集容器"⟩
theorem rule_10eb88f5813f_24 (e : Evidence) :
    review check_10eb88f5813f_24 e = .supports ↔ e.scope check_10eb88f5813f_24.lead = .yes ∧
      e.subject check_10eb88f5813f_24.lead = .yes ∧ frameMatches check_10eb88f5813f_24 e = .yes ∧ e.excepted = .no ∧
      found check_10eb88f5813f_24 e true = true ∧ found check_10eb88f5813f_24 e false = false :=
  support_iff check_10eb88f5813f_24 e
example : tests check_10eb88f5813f_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第二十条（节选）　驾驶电动自行车上道路行驶，应当保持电动自行车的制动、鸣号、灯光和夜间反光装置等符合安全技术要求。
主语或事项与履行记录
-/
def check_8b0b2a698710_20 : Rule :=
  ⟨"驾驶电动自行车上道路行驶，", .subject, "应当保持电动自行车的制动、鸣号、灯光和夜间反光装置等符合安全技术要求"⟩
theorem rule_8b0b2a698710_20 (e : Evidence) :
    review check_8b0b2a698710_20 e = .supports ↔ e.scope check_8b0b2a698710_20.lead = .yes ∧
      e.subject check_8b0b2a698710_20.lead = .yes ∧ frameMatches check_8b0b2a698710_20 e = .yes ∧ e.excepted = .no ∧
      found check_8b0b2a698710_20 e true = true ∧ found check_8b0b2a698710_20 e false = false :=
  support_iff check_8b0b2a698710_20 e
example : tests check_8b0b2a698710_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第六条（节选）　科协应当团结和组织科学技术工作者，贯彻执行科学技术法律、法规和基本工作方针，倡导献身、创新、求实、协作的精神。
主语或事项与履行记录
-/
def check_ac090430a75e_6 : Rule :=
  ⟨"科协", .subject, "应当团结和组织科学技术工作者，贯彻执行科学技术法律、法规和基本工作方针，倡导献身、创新、求实、协作的精神"⟩
theorem rule_ac090430a75e_6 (e : Evidence) :
    review check_ac090430a75e_6 e = .supports ↔ e.scope check_ac090430a75e_6.lead = .yes ∧
      e.subject check_ac090430a75e_6.lead = .yes ∧ frameMatches check_ac090430a75e_6 e = .yes ∧ e.excepted = .no ∧
      found check_ac090430a75e_6 e true = true ∧ found check_ac090430a75e_6 e false = false :=
  support_iff check_ac090430a75e_6 e
example : tests check_ac090430a75e_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第十三条（节选）　科协依法维护科学技术工作者的合法权益，对侵害科学技术工作者合法权益的行为，应当积极向有关部门和单位反映，并对科学技术工作者维护自身合法权益的行为，提供支持和帮助。
主语或事项与履行记录
-/
def check_ac090430a75e_13 : Rule :=
  ⟨"科协依法维护科学技术工作者的合法权益，对侵害科学技术工作者合法权益的行为，", .subject, "应当积极向有关部门和单位反映，并对科学技术工作者维护自身合法权益的行为，提供支持和帮助"⟩
theorem rule_ac090430a75e_13 (e : Evidence) :
    review check_ac090430a75e_13 e = .supports ↔ e.scope check_ac090430a75e_13.lead = .yes ∧
      e.subject check_ac090430a75e_13.lead = .yes ∧ frameMatches check_ac090430a75e_13 e = .yes ∧ e.excepted = .no ∧
      found check_ac090430a75e_13 e true = true ∧ found check_ac090430a75e_13 e false = false :=
  support_iff check_ac090430a75e_13 e
example : tests check_ac090430a75e_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第二十条（节选）　社会各界应当组织、参加、支持科普活动。
主语或事项与履行记录
-/
def check_253f3f6f4997_20 : Rule :=
  ⟨"社会各界", .subject, "应当组织、参加、支持科普活动"⟩
theorem rule_253f3f6f4997_20 (e : Evidence) :
    review check_253f3f6f4997_20 e = .supports ↔ e.scope check_253f3f6f4997_20.lead = .yes ∧
      e.subject check_253f3f6f4997_20.lead = .yes ∧ frameMatches check_253f3f6f4997_20 e = .yes ∧ e.excepted = .no ∧
      found check_253f3f6f4997_20 e true = true ∧ found check_253f3f6f4997_20 e false = false :=
  support_iff check_253f3f6f4997_20 e
example : tests check_253f3f6f4997_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第十五条（节选）　县级以上人民政府编制国土空间、环境保护、文化旅游发展以及历史文化名城名镇名村、风景名胜区、传统村落等规划，应当体现红色资源保护和传承的要求，发挥教育传播功能。
主语或事项与履行记录
-/
def check_e62c607305a7_15 : Rule :=
  ⟨"县级以上人民政府编制国土空间、环境保护、文化旅游发展以及历史文化名城名镇名村、风景名胜区、传统村落等规划，", .subject, "应当体现红色资源保护和传承的要求，发挥教育传播功能"⟩
theorem rule_e62c607305a7_15 (e : Evidence) :
    review check_e62c607305a7_15 e = .supports ↔ e.scope check_e62c607305a7_15.lead = .yes ∧
      e.subject check_e62c607305a7_15.lead = .yes ∧ frameMatches check_e62c607305a7_15 e = .yes ∧ e.excepted = .no ∧
      found check_e62c607305a7_15 e true = true ∧ found check_e62c607305a7_15 e false = false :=
  support_iff check_e62c607305a7_15 e
example : tests check_e62c607305a7_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第三条（节选）　老年教育是国家教育事业和老龄事业的重要组成部分，应当坚持党委领导、政府主导、社会参与、面向基层、因地制宜、按需施教的原则，推动多元、特色发展，实现老有所教、老有所学、老有所为、老有所乐、老有所安。
主语或事项与履行记录
-/
def check_43e4e6395104_3 : Rule :=
  ⟨"老年教育是国家教育事业和老龄事业的重要组成部分，", .subject, "应当坚持党委领导、政府主导、社会参与、面向基层、因地制宜、按需施教的原则，推动多元、特色发展，实现老有所教、老有所学、老有所为、老有所乐、老有所安"⟩
theorem rule_43e4e6395104_3 (e : Evidence) :
    review check_43e4e6395104_3 e = .supports ↔ e.scope check_43e4e6395104_3.lead = .yes ∧
      e.subject check_43e4e6395104_3.lead = .yes ∧ frameMatches check_43e4e6395104_3 e = .yes ∧ e.excepted = .no ∧
      found check_43e4e6395104_3 e true = true ∧ found check_43e4e6395104_3 e false = false :=
  support_iff check_43e4e6395104_3 e
example : tests check_43e4e6395104_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第九条（节选）　用水应当坚持节水优先。
主语或事项与履行记录
-/
def check_bbd6fd231906_9 : Rule :=
  ⟨"用水", .subject, "应当坚持节水优先"⟩
theorem rule_bbd6fd231906_9 (e : Evidence) :
    review check_bbd6fd231906_9 e = .supports ↔ e.scope check_bbd6fd231906_9.lead = .yes ∧
      e.subject check_bbd6fd231906_9.lead = .yes ∧ frameMatches check_bbd6fd231906_9 e = .yes ∧ e.excepted = .no ∧
      found check_bbd6fd231906_9 e true = true ∧ found check_bbd6fd231906_9 e false = false :=
  support_iff check_bbd6fd231906_9 e
example : tests check_bbd6fd231906_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第二十八条（节选）　制造计量器具，应当在计量器具或者包装物上如实标注许可证标志及编号、厂名、厂址。
主语或事项与履行记录
-/
def check_e8ba5ef856ed_28 : Rule :=
  ⟨"制造计量器具，", .subject, "应当在计量器具或者包装物上如实标注许可证标志及编号、厂名、厂址"⟩
theorem rule_e8ba5ef856ed_28 (e : Evidence) :
    review check_e8ba5ef856ed_28 e = .supports ↔ e.scope check_e8ba5ef856ed_28.lead = .yes ∧
      e.subject check_e8ba5ef856ed_28.lead = .yes ∧ frameMatches check_e8ba5ef856ed_28 e = .yes ∧ e.excepted = .no ∧
      found check_e8ba5ef856ed_28 e true = true ∧ found check_e8ba5ef856ed_28 e false = false :=
  support_iff check_e8ba5ef856ed_28 e
example : tests check_e8ba5ef856ed_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第四条（节选）　从事道路运输经营和道路运输相关业务，应当依法经营、诚实信用、公平竞争，为服务对象提供安全、便捷、优质的服务。
主语或事项与履行记录
-/
def check_36842c2a0965_4 : Rule :=
  ⟨"从事道路运输经营和道路运输相关业务，", .subject, "应当依法经营、诚实信用、公平竞争，为服务对象提供安全、便捷、优质的服务"⟩
theorem rule_36842c2a0965_4 (e : Evidence) :
    review check_36842c2a0965_4 e = .supports ↔ e.scope check_36842c2a0965_4.lead = .yes ∧
      e.subject check_36842c2a0965_4.lead = .yes ∧ frameMatches check_36842c2a0965_4 e = .yes ∧ e.excepted = .no ∧
      found check_36842c2a0965_4 e true = true ∧ found check_36842c2a0965_4 e false = false :=
  support_iff check_36842c2a0965_4 e
example : tests check_36842c2a0965_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第三十四条（节选）　用户交寄邮件、快件应当综合考虑寄递物品的性质、状态、路程、运输方式等因素，使用符合国家标准的封装用品，妥善包装，满足安全寄递的需要。
主语或事项与履行记录
-/
def check_38ca8aab94c8_34 : Rule :=
  ⟨"用户交寄邮件、快件", .subject, "应当综合考虑寄递物品的性质、状态、路程、运输方式等因素，使用符合国家标准的封装用品，妥善包装，满足安全寄递的需要"⟩
theorem rule_38ca8aab94c8_34 (e : Evidence) :
    review check_38ca8aab94c8_34 e = .supports ↔ e.scope check_38ca8aab94c8_34.lead = .yes ∧
      e.subject check_38ca8aab94c8_34.lead = .yes ∧ frameMatches check_38ca8aab94c8_34 e = .yes ∧ e.excepted = .no ∧
      found check_38ca8aab94c8_34 e true = true ∧ found check_38ca8aab94c8_34 e false = false :=
  support_iff check_38ca8aab94c8_34 e
example : tests check_38ca8aab94c8_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第四十六条（节选）　省人民政府应当与本省长江水域相邻省（市）人民政府建立船舶污染防治协调机制，协商解决船舶污染防治重大事项，推进长三角区域船舶污染防治一体化和其他毗邻区域协作。
主语或事项与履行记录
-/
def check_a0207cd7bf41_46 : Rule :=
  ⟨"省人民政府", .subject, "应当与本省长江水域相邻省（市）人民政府建立船舶污染防治协调机制，协商解决船舶污染防治重大事项，推进长三角区域船舶污染防治一体化和其他毗邻区域协作"⟩
theorem rule_a0207cd7bf41_46 (e : Evidence) :
    review check_a0207cd7bf41_46 e = .supports ↔ e.scope check_a0207cd7bf41_46.lead = .yes ∧
      e.subject check_a0207cd7bf41_46.lead = .yes ∧ frameMatches check_a0207cd7bf41_46 e = .yes ∧ e.excepted = .no ∧
      found check_a0207cd7bf41_46 e true = true ∧ found check_a0207cd7bf41_46 e false = false :=
  support_iff check_a0207cd7bf41_46 e
example : tests check_a0207cd7bf41_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第二十四条（节选）　文化馆、图书馆、博物馆、美术馆、纪念馆、科技馆等公共文化机构，非物质文化遗产学术研究机构和保护工作机构，以及利用财政性资金举办的文艺表演团体等，应当根据各自业务范围，开展非物质文化遗产的传播活动。
主语或事项与履行记录
-/
def check_68013b865e6c_24 : Rule :=
  ⟨"文化馆、图书馆、博物馆、美术馆、纪念馆、科技馆等公共文化机构，非物质文化遗产学术研究机构和保护工作机构，以及利用财政性资金举办的文艺表演团体等，", .subject, "应当根据各自业务范围，开展非物质文化遗产的传播活动"⟩
theorem rule_68013b865e6c_24 (e : Evidence) :
    review check_68013b865e6c_24 e = .supports ↔ e.scope check_68013b865e6c_24.lead = .yes ∧
      e.subject check_68013b865e6c_24.lead = .yes ∧ frameMatches check_68013b865e6c_24 e = .yes ∧ e.excepted = .no ∧
      found check_68013b865e6c_24 e true = true ∧ found check_68013b865e6c_24 e false = false :=
  support_iff check_68013b865e6c_24 e
example : tests check_68013b865e6c_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第七条（节选）　行政事业性收费项目的设立，应当依据法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规和国务院、省人民政府及其财政、价格部门的规定执行。
主语或事项与履行记录
-/
def check_375558b297a5_7 : Rule :=
  ⟨"行政事业性收费项目的设立，", .subject, "应当依据法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规和国务院、省人民政府及其财政、价格部门的规定执行"⟩
theorem rule_375558b297a5_7 (e : Evidence) :
    review check_375558b297a5_7 e = .supports ↔ e.scope check_375558b297a5_7.lead = .yes ∧
      e.subject check_375558b297a5_7.lead = .yes ∧ frameMatches check_375558b297a5_7 e = .yes ∧ e.excepted = .no ∧
      found check_375558b297a5_7 e true = true ∧ found check_375558b297a5_7 e false = false :=
  support_iff check_375558b297a5_7 e
example : tests check_375558b297a5_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第十条（节选）　国有资产有偿使用收入、国有资本收益，应当依据法律、法规或者由拥有国有资产、国有资本产权的人民政府及其财政部门按照国有资产、国有资本收益管理规定设立。
主语或事项与履行记录
-/
def check_375558b297a5_10 : Rule :=
  ⟨"国有资产有偿使用收入、国有资本收益，", .subject, "应当依据法律、法规或者由拥有国有资产、国有资本产权的人民政府及其财政部门按照国有资产、国有资本收益管理规定设立"⟩
theorem rule_375558b297a5_10 (e : Evidence) :
    review check_375558b297a5_10 e = .supports ↔ e.scope check_375558b297a5_10.lead = .yes ∧
      e.subject check_375558b297a5_10.lead = .yes ∧ frameMatches check_375558b297a5_10 e = .yes ∧ e.excepted = .no ∧
      found check_375558b297a5_10 e true = true ∧ found check_375558b297a5_10 e false = false :=
  support_iff check_375558b297a5_10 e
example : tests check_375558b297a5_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第二十一条（节选）　各级人民代表大会批准预算的决议和财政经济委员会或者预算委员会审查结果的报告，应当一并公布。
主语或事项与履行记录
-/
def check_b59635758246_21 : Rule :=
  ⟨"各级人民代表大会批准预算的决议和财政经济委员会或者预算委员会审查结果的报告，", .subject, "应当一并公布"⟩
theorem rule_b59635758246_21 (e : Evidence) :
    review check_b59635758246_21 e = .supports ↔ e.scope check_b59635758246_21.lead = .yes ∧
      e.subject check_b59635758246_21.lead = .yes ∧ frameMatches check_b59635758246_21 e = .yes ∧ e.excepted = .no ∧
      found check_b59635758246_21 e true = true ∧ found check_b59635758246_21 e false = false :=
  support_iff check_b59635758246_21 e
example : tests check_b59635758246_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第四条（节选）　风景名胜区的地形地貌、山体、岩石、土壤、冰川遗迹、瀑布、名泉、河溪、林木植被、野生动植物、特殊地质环境等自然景物和文物古迹、园林建筑、石雕石刻等人文景物及其所处的环境，均属风景名胜资源，应当严格加以保护。
主语或事项与履行记录
-/
def check_f60178427837_4 : Rule :=
  ⟨"风景名胜区的地形地貌、山体、岩石、土壤、冰川遗迹、瀑布、名泉、河溪、林木植被、野生动植物、特殊地质环境等自然景物和文物古迹、园林建筑、石雕石刻等人文景物及其所处的环境，均属风景名胜资源，", .subject, "应当严格加以保护"⟩
theorem rule_f60178427837_4 (e : Evidence) :
    review check_f60178427837_4 e = .supports ↔ e.scope check_f60178427837_4.lead = .yes ∧
      e.subject check_f60178427837_4.lead = .yes ∧ frameMatches check_f60178427837_4 e = .yes ∧ e.excepted = .no ∧
      found check_f60178427837_4 e true = true ∧ found check_f60178427837_4 e false = false :=
  support_iff check_f60178427837_4 e
example : tests check_f60178427837_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
