import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第三条（节选）　实施乡村振兴战略应当坚持中国共产党对农村工作的全面领导，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，坚持农业农村优先发展，坚持农民主体地位，坚持人与自然和谐共生，坚持改革创新，坚持因地制宜、规划先行、循序渐进。
主语或事项与履行记录
-/
def check_445e192f3103_3 : Rule :=
  ⟨"实施乡村振兴战略", .subject, "应当坚持中国共产党对农村工作的全面领导，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，坚持农业农村优先发展，坚持农民主体地位，坚持人与自然和谐共生，坚持改革创新，坚持因地制宜、规划先行、循序渐进"⟩
theorem rule_445e192f3103_3 (e : Evidence) :
    review check_445e192f3103_3 e = .supports ↔ e.scope check_445e192f3103_3.lead = .yes ∧
      e.subject check_445e192f3103_3.lead = .yes ∧ frameMatches check_445e192f3103_3 e = .yes ∧ e.excepted = .no ∧
      found check_445e192f3103_3 e true = true ∧ found check_445e192f3103_3 e false = false :=
  support_iff check_445e192f3103_3 e
example : tests check_445e192f3103_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第二十三条（节选）　人才引进应当打破户籍、地域、性别、职业、学历、人事关系等制约，促进人才资源合理流动、有效配置。
主语或事项与履行记录
-/
def check_50c38a60dc92_23 : Rule :=
  ⟨"人才引进", .subject, "应当打破户籍、地域、性别、职业、学历、人事关系等制约，促进人才资源合理流动、有效配置"⟩
theorem rule_50c38a60dc92_23 (e : Evidence) :
    review check_50c38a60dc92_23 e = .supports ↔ e.scope check_50c38a60dc92_23.lead = .yes ∧
      e.subject check_50c38a60dc92_23.lead = .yes ∧ frameMatches check_50c38a60dc92_23 e = .yes ∧ e.excepted = .no ∧
      found check_50c38a60dc92_23 e true = true ∧ found check_50c38a60dc92_23 e false = false :=
  support_iff check_50c38a60dc92_23 e
example : tests check_50c38a60dc92_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第二条（节选）　专门委员会应当坚持以习近平新时代中国特色社会主义思想为指导，学习贯彻习近平法治思想、习近平总书记关于坚持和完善人民代表大会制度的重要思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持和发展全过程人民民主，依法组织实施省人民代表大会及其常务委员会有关立法、决定、任免和监督等各项工作。
主语或事项与履行记录
-/
def check_3f7a809d3a08_2 : Rule :=
  ⟨"专门委员会", .subject, "应当坚持以习近平新时代中国特色社会主义思想为指导，学习贯彻习近平法治思想、习近平总书记关于坚持和完善人民代表大会制度的重要思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持和发展全过程人民民主，依法组织实施省人民代表大会及其常务委员会有关立法、决定、任免和监督等各项工作"⟩
theorem rule_3f7a809d3a08_2 (e : Evidence) :
    review check_3f7a809d3a08_2 e = .supports ↔ e.scope check_3f7a809d3a08_2.lead = .yes ∧
      e.subject check_3f7a809d3a08_2.lead = .yes ∧ frameMatches check_3f7a809d3a08_2 e = .yes ∧ e.excepted = .no ∧
      found check_3f7a809d3a08_2 e true = true ∧ found check_3f7a809d3a08_2 e false = false :=
  support_iff check_3f7a809d3a08_2 e
set_option maxRecDepth 4096 in
example : tests check_3f7a809d3a08_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第五条（节选）　主任会议讨论决定事项，应当充分发扬民主，实行民主集中制的原则。
主语或事项与履行记录
-/
def check_896b435b3e96_5 : Rule :=
  ⟨"主任会议讨论决定事项，", .subject, "应当充分发扬民主，实行民主集中制的原则"⟩
theorem rule_896b435b3e96_5 (e : Evidence) :
    review check_896b435b3e96_5 e = .supports ↔ e.scope check_896b435b3e96_5.lead = .yes ∧
      e.subject check_896b435b3e96_5.lead = .yes ∧ frameMatches check_896b435b3e96_5 e = .yes ∧ e.excepted = .no ∧
      found check_896b435b3e96_5 e true = true ∧ found check_896b435b3e96_5 e false = false :=
  support_iff check_896b435b3e96_5 e
example : tests check_896b435b3e96_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第六十五条（节选）　代表在省人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_d63fdf5fb53d_65 : Rule :=
  ⟨"代表在省人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_d63fdf5fb53d_65 (e : Evidence) :
    review check_d63fdf5fb53d_65 e = .supports ↔ e.scope check_d63fdf5fb53d_65.lead = .yes ∧
      e.subject check_d63fdf5fb53d_65.lead = .yes ∧ frameMatches check_d63fdf5fb53d_65 e = .yes ∧ e.excepted = .no ∧
      found check_d63fdf5fb53d_65 e true = true ∧ found check_d63fdf5fb53d_65 e false = false :=
  support_iff check_d63fdf5fb53d_65 e
example : tests check_d63fdf5fb53d_65 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第三十八条（节选）　依法订立的工资集体合同对企业方和职工方具有同等约束力，双方应当全面履行。
主语或事项与履行记录
-/
def check_044effc70ce4_38 : Rule :=
  ⟨"依法订立的工资集体合同对企业方和职工方具有同等约束力，双方", .subject, "应当全面履行"⟩
theorem rule_044effc70ce4_38 (e : Evidence) :
    review check_044effc70ce4_38 e = .supports ↔ e.scope check_044effc70ce4_38.lead = .yes ∧
      e.subject check_044effc70ce4_38.lead = .yes ∧ frameMatches check_044effc70ce4_38 e = .yes ∧ e.excepted = .no ∧
      found check_044effc70ce4_38 e true = true ∧ found check_044effc70ce4_38 e false = false :=
  support_iff check_044effc70ce4_38 e
example : tests check_044effc70ce4_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第四十四条（节选）　区域性、行业性工资集体协商内容应当包括本行业或者本区域的劳动报酬、工资调整幅度、工资支付办法、劳动定额、劳动条件、工作时间等相关事项。
主语或事项与履行记录
-/
def check_044effc70ce4_44 : Rule :=
  ⟨"区域性、行业性工资集体协商内容", .subject, "应当包括本行业或者本区域的劳动报酬、工资调整幅度、工资支付办法、劳动定额、劳动条件、工作时间等相关事项"⟩
theorem rule_044effc70ce4_44 (e : Evidence) :
    review check_044effc70ce4_44 e = .supports ↔ e.scope check_044effc70ce4_44.lead = .yes ∧
      e.subject check_044effc70ce4_44.lead = .yes ∧ frameMatches check_044effc70ce4_44 e = .yes ∧ e.excepted = .no ∧
      found check_044effc70ce4_44 e true = true ∧ found check_044effc70ce4_44 e false = false :=
  support_iff check_044effc70ce4_44 e
example : tests check_044effc70ce4_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第二十四条（节选）　新建、改建、扩建全民健身设施的竣工验收，应当有县级以上人民政府体育主管部门参加。
主语或事项与履行记录
-/
def check_1924b68527be_24 : Rule :=
  ⟨"新建、改建、扩建全民健身设施的竣工验收，", .subject, "应当有县级以上人民政府体育主管部门参加"⟩
theorem rule_1924b68527be_24 (e : Evidence) :
    review check_1924b68527be_24 e = .supports ↔ e.scope check_1924b68527be_24.lead = .yes ∧
      e.subject check_1924b68527be_24.lead = .yes ∧ frameMatches check_1924b68527be_24 e = .yes ∧ e.excepted = .no ∧
      found check_1924b68527be_24 e true = true ∧ found check_1924b68527be_24 e false = false :=
  support_iff check_1924b68527be_24 e
example : tests check_1924b68527be_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第三条（节选）　全民阅读应当坚持以社会主义核心价值观为引领，继承和发展中华优秀传统文化，传播有益于社会文明进步的科学文化知识，提升公民阅读兴趣，培养公民阅读习惯，提高公民阅读能力，引导形成爱读书、读好书、善读书的社会氛围。
主语或事项与履行记录
-/
def check_e2c4a707c4fe_3 : Rule :=
  ⟨"全民阅读", .subject, "应当坚持以社会主义核心价值观为引领，继承和发展中华优秀传统文化，传播有益于社会文明进步的科学文化知识，提升公民阅读兴趣，培养公民阅读习惯，提高公民阅读能力，引导形成爱读书、读好书、善读书的社会氛围"⟩
theorem rule_e2c4a707c4fe_3 (e : Evidence) :
    review check_e2c4a707c4fe_3 e = .supports ↔ e.scope check_e2c4a707c4fe_3.lead = .yes ∧
      e.subject check_e2c4a707c4fe_3.lead = .yes ∧ frameMatches check_e2c4a707c4fe_3 e = .yes ∧ e.excepted = .no ∧
      found check_e2c4a707c4fe_3 e true = true ∧ found check_e2c4a707c4fe_3 e false = false :=
  support_iff check_e2c4a707c4fe_3 e
example : tests check_e2c4a707c4fe_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第二十五条（节选）　集体林地、草地、果园、渔塘等农村土地的承包方式，应当经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意后确定。
主语或事项与履行记录
-/
def check_a225ee1f527c_25 : Rule :=
  ⟨"集体林地、草地、果园、渔塘等农村土地的承包方式，", .subject, "应当经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意后确定"⟩
theorem rule_a225ee1f527c_25 (e : Evidence) :
    review check_a225ee1f527c_25 e = .supports ↔ e.scope check_a225ee1f527c_25.lead = .yes ∧
      e.subject check_a225ee1f527c_25.lead = .yes ∧ frameMatches check_a225ee1f527c_25 e = .yes ∧ e.excepted = .no ∧
      found check_a225ee1f527c_25 e true = true ∧ found check_a225ee1f527c_25 e false = false :=
  support_iff check_a225ee1f527c_25 e
example : tests check_a225ee1f527c_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第二十五条（节选）　证明材料应当有提供者的签名或者盖章。
主语或事项与履行记录
-/
def check_533c0384460f_25 : Rule :=
  ⟨"证明材料", .subject, "应当有提供者的签名或者盖章"⟩
theorem rule_533c0384460f_25 (e : Evidence) :
    review check_533c0384460f_25 e = .supports ↔ e.scope check_533c0384460f_25.lead = .yes ∧
      e.subject check_533c0384460f_25.lead = .yes ∧ frameMatches check_533c0384460f_25 e = .yes ∧ e.excepted = .no ∧
      found check_533c0384460f_25 e true = true ∧ found check_533c0384460f_25 e false = false :=
  support_iff check_533c0384460f_25 e
example : tests check_533c0384460f_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第六条（节选）　农村水利的经营管理，应当增强自我维持和发展能力，逐步实现良性循环。
主语或事项与履行记录
-/
def check_0499cfb75e65_6 : Rule :=
  ⟨"农村水利的经营管理，", .subject, "应当增强自我维持和发展能力，逐步实现良性循环"⟩
theorem rule_0499cfb75e65_6 (e : Evidence) :
    review check_0499cfb75e65_6 e = .supports ↔ e.scope check_0499cfb75e65_6.lead = .yes ∧
      e.subject check_0499cfb75e65_6.lead = .yes ∧ frameMatches check_0499cfb75e65_6 e = .yes ∧ e.excepted = .no ∧
      found check_0499cfb75e65_6 e true = true ∧ found check_0499cfb75e65_6 e false = false :=
  support_iff check_0499cfb75e65_6 e
example : tests check_0499cfb75e65_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第十六条（节选）　制定农村饮水安全工程计划应当以水质严重超标、严重缺水区为重点，统筹兼顾，妥善安排，合理匹配资金，依法计收水费，提高资金使用效果。
主语或事项与履行记录
-/
def check_0499cfb75e65_16 : Rule :=
  ⟨"制定农村饮水安全工程计划", .subject, "应当以水质严重超标、严重缺水区为重点，统筹兼顾，妥善安排，合理匹配资金，依法计收水费，提高资金使用效果"⟩
theorem rule_0499cfb75e65_16 (e : Evidence) :
    review check_0499cfb75e65_16 e = .supports ↔ e.scope check_0499cfb75e65_16.lead = .yes ∧
      e.subject check_0499cfb75e65_16.lead = .yes ∧ frameMatches check_0499cfb75e65_16 e = .yes ∧ e.excepted = .no ∧
      found check_0499cfb75e65_16 e true = true ∧ found check_0499cfb75e65_16 e false = false :=
  support_iff check_0499cfb75e65_16 e
example : tests check_0499cfb75e65_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第十六条（节选）　签订承包合同，应当在集体经济组织的全体成员会议或其代表会议对于拟签入承包合同中的主要内容讨论通过后进行。
主语或事项与履行记录
-/
def check_4d9ebb1a4ac5_16 : Rule :=
  ⟨"签订承包合同，", .subject, "应当在集体经济组织的全体成员会议或其代表会议对于拟签入承包合同中的主要内容讨论通过后进行"⟩
theorem rule_4d9ebb1a4ac5_16 (e : Evidence) :
    review check_4d9ebb1a4ac5_16 e = .supports ↔ e.scope check_4d9ebb1a4ac5_16.lead = .yes ∧
      e.subject check_4d9ebb1a4ac5_16.lead = .yes ∧ frameMatches check_4d9ebb1a4ac5_16 e = .yes ∧ e.excepted = .no ∧
      found check_4d9ebb1a4ac5_16 e true = true ∧ found check_4d9ebb1a4ac5_16 e false = false :=
  support_iff check_4d9ebb1a4ac5_16 e
example : tests check_4d9ebb1a4ac5_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第十条（节选）　农民专业合作社成员的出资情况应当供查阅。
主语或事项与履行记录
-/
def check_9b3e29d2d188_10 : Rule :=
  ⟨"农民专业合作社成员的出资情况", .subject, "应当供查阅"⟩
theorem rule_9b3e29d2d188_10 (e : Evidence) :
    review check_9b3e29d2d188_10 e = .supports ↔ e.scope check_9b3e29d2d188_10.lead = .yes ∧
      e.subject check_9b3e29d2d188_10.lead = .yes ∧ frameMatches check_9b3e29d2d188_10 e = .yes ∧ e.excepted = .no ∧
      found check_9b3e29d2d188_10 e true = true ∧ found check_9b3e29d2d188_10 e false = false :=
  support_iff check_9b3e29d2d188_10 e
example : tests check_9b3e29d2d188_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第二十二条（节选）　凡年满十八周岁的具备选民资格的中华人民共和国公民，都应当进行登记。
主语或事项与履行记录
-/
def check_b609e7393bec_22 : Rule :=
  ⟨"凡年满十八周岁的具备选民资格的中华人民共和国公民，都", .subject, "应当进行登记"⟩
theorem rule_b609e7393bec_22 (e : Evidence) :
    review check_b609e7393bec_22 e = .supports ↔ e.scope check_b609e7393bec_22.lead = .yes ∧
      e.subject check_b609e7393bec_22.lead = .yes ∧ frameMatches check_b609e7393bec_22 e = .yes ∧ e.excepted = .no ∧
      found check_b609e7393bec_22 e true = true ∧ found check_b609e7393bec_22 e false = false :=
  support_iff check_b609e7393bec_22 e
example : tests check_b609e7393bec_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第四条（节选）　哲学社会科学工作主管部门、教育部门、社会科学界联合会以及高等学校、党校（行政学院）、社会主义学院、干部学院等哲学社会科学机构，应当增强哲学社会科学的主体性、原创性，利用重大项目、重点工程、重要平台加快构建中国特色哲学社会科学学科体系、学术体系、话语体系。
主语或事项与履行记录
-/
def check_1496b6826732_4 : Rule :=
  ⟨"哲学社会科学工作主管部门、教育部门、社会科学界联合会以及高等学校、党校（行政学院）、社会主义学院、干部学院等哲学社会科学机构，", .subject, "应当增强哲学社会科学的主体性、原创性，利用重大项目、重点工程、重要平台加快构建中国特色哲学社会科学学科体系、学术体系、话语体系"⟩
theorem rule_1496b6826732_4 (e : Evidence) :
    review check_1496b6826732_4 e = .supports ↔ e.scope check_1496b6826732_4.lead = .yes ∧
      e.subject check_1496b6826732_4.lead = .yes ∧ frameMatches check_1496b6826732_4 e = .yes ∧ e.excepted = .no ∧
      found check_1496b6826732_4 e true = true ∧ found check_1496b6826732_4 e false = false :=
  support_iff check_1496b6826732_4 e
example : tests check_1496b6826732_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第五十四条（节选）　列入常务委员会会议议程的报请批准的地方性法规，应当在会议举行的七日前将有关材料发给常务委员会组成人员。
主语或事项与履行记录
-/
def check_cd18224d19e5_54 : Rule :=
  ⟨"列入常务委员会会议议程的报请批准的地方性法规，", .subject, "应当在会议举行的七日前将有关材料发给常务委员会组成人员"⟩
theorem rule_cd18224d19e5_54 (e : Evidence) :
    review check_cd18224d19e5_54 e = .supports ↔ e.scope check_cd18224d19e5_54.lead = .yes ∧
      e.subject check_cd18224d19e5_54.lead = .yes ∧ frameMatches check_cd18224d19e5_54 e = .yes ∧ e.excepted = .no ∧
      found check_cd18224d19e5_54 e true = true ∧ found check_cd18224d19e5_54 e false = false :=
  support_iff check_cd18224d19e5_54 e
example : tests check_cd18224d19e5_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第九条（节选）　地方铁路管理机构编制地方铁路规划，应当经省人民政府地方铁路主管部门组织有关部门、铁路所在地人民政府和专家论证后报省人民政府批准。
主语或事项与履行记录
-/
def check_3e23d8a78fae_9 : Rule :=
  ⟨"地方铁路管理机构编制地方铁路规划，", .subject, "应当经省人民政府地方铁路主管部门组织有关部门、铁路所在地人民政府和专家论证后报省人民政府批准"⟩
theorem rule_3e23d8a78fae_9 (e : Evidence) :
    review check_3e23d8a78fae_9 e = .supports ↔ e.scope check_3e23d8a78fae_9.lead = .yes ∧
      e.subject check_3e23d8a78fae_9.lead = .yes ∧ frameMatches check_3e23d8a78fae_9 e = .yes ∧ e.excepted = .no ∧
      found check_3e23d8a78fae_9 e true = true ∧ found check_3e23d8a78fae_9 e false = false :=
  support_iff check_3e23d8a78fae_9 e
example : tests check_3e23d8a78fae_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第三十二条（节选）　附着地面建筑进行的地下工程建设，应当与地面建筑同时办理规划审批手续。
主语或事项与履行记录
-/
def check_65f2c8c814b3_32 : Rule :=
  ⟨"附着地面建筑进行的地下工程建设，", .subject, "应当与地面建筑同时办理规划审批手续"⟩
theorem rule_65f2c8c814b3_32 (e : Evidence) :
    review check_65f2c8c814b3_32 e = .supports ↔ e.scope check_65f2c8c814b3_32.lead = .yes ∧
      e.subject check_65f2c8c814b3_32.lead = .yes ∧ frameMatches check_65f2c8c814b3_32 e = .yes ∧ e.excepted = .no ∧
      found check_65f2c8c814b3_32 e true = true ∧ found check_65f2c8c814b3_32 e false = false :=
  support_iff check_65f2c8c814b3_32 e
example : tests check_65f2c8c814b3_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第五十二条（节选）　占用土地独立设置户外广告设施或者改变沿城市道路的房屋外立面等，应当依法向项目所在地市、县人民政府城乡规划主管部门申请办理建设工程规划许可证。
主语或事项与履行记录
-/
def check_65f2c8c814b3_52 : Rule :=
  ⟨"占用土地独立设置户外广告设施或者改变沿城市道路的房屋外立面等，", .subject, "应当依法向项目所在地市、县人民政府城乡规划主管部门申请办理建设工程规划许可证"⟩
theorem rule_65f2c8c814b3_52 (e : Evidence) :
    review check_65f2c8c814b3_52 e = .supports ↔ e.scope check_65f2c8c814b3_52.lead = .yes ∧
      e.subject check_65f2c8c814b3_52.lead = .yes ∧ frameMatches check_65f2c8c814b3_52 e = .yes ∧ e.excepted = .no ∧
      found check_65f2c8c814b3_52 e true = true ∧ found check_65f2c8c814b3_52 e false = false :=
  support_iff check_65f2c8c814b3_52 e
example : tests check_65f2c8c814b3_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第二十三条（节选）　在建筑物、构筑物和其他设施上悬挂、张贴宣传品，利用条幅、旗帜、充气装置、实物造型等载体设置宣传品等，应当经城市市容和环境卫生主管部门批准。
主语或事项与履行记录
-/
def check_fc175734a1ee_23 : Rule :=
  ⟨"在建筑物、构筑物和其他设施上悬挂、张贴宣传品，利用条幅、旗帜、充气装置、实物造型等载体设置宣传品等，", .subject, "应当经城市市容和环境卫生主管部门批准"⟩
theorem rule_fc175734a1ee_23 (e : Evidence) :
    review check_fc175734a1ee_23 e = .supports ↔ e.scope check_fc175734a1ee_23.lead = .yes ∧
      e.subject check_fc175734a1ee_23.lead = .yes ∧ frameMatches check_fc175734a1ee_23 e = .yes ∧ e.excepted = .no ∧
      found check_fc175734a1ee_23 e true = true ∧ found check_fc175734a1ee_23 e false = false :=
  support_iff check_fc175734a1ee_23 e
example : tests check_fc175734a1ee_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第四十一条（节选）　大气环境质量信息应当实时发布。
主语或事项与履行记录
-/
def check_0ca52f429a69_41 : Rule :=
  ⟨"大气环境质量信息", .subject, "应当实时发布"⟩
theorem rule_0ca52f429a69_41 (e : Evidence) :
    review check_0ca52f429a69_41 e = .supports ↔ e.scope check_0ca52f429a69_41.lead = .yes ∧
      e.subject check_0ca52f429a69_41.lead = .yes ∧ frameMatches check_0ca52f429a69_41 e = .yes ∧ e.excepted = .no ∧
      found check_0ca52f429a69_41 e true = true ∧ found check_0ca52f429a69_41 e false = false :=
  support_iff check_0ca52f429a69_41 e
example : tests check_0ca52f429a69_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第十一条（节选）　代表提出询问后，被询问的有关国家机关根据大会秘书处的安排，应当派负责人或负责人员到会听取意见，回答询问。
主语或事项与履行记录
-/
def check_1ff4c66268bc_11 : Rule :=
  ⟨"代表提出询问后，被询问的有关国家机关根据大会秘书处的安排，", .subject, "应当派负责人或负责人员到会听取意见，回答询问"⟩
theorem rule_1ff4c66268bc_11 (e : Evidence) :
    review check_1ff4c66268bc_11 e = .supports ↔ e.scope check_1ff4c66268bc_11.lead = .yes ∧
      e.subject check_1ff4c66268bc_11.lead = .yes ∧ frameMatches check_1ff4c66268bc_11 e = .yes ∧ e.excepted = .no ∧
      found check_1ff4c66268bc_11 e true = true ∧ found check_1ff4c66268bc_11 e false = false :=
  support_iff check_1ff4c66268bc_11 e
example : tests check_1ff4c66268bc_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第八条（节选）　工会、共产主义青年团，应当在各自的工作范围内，做好维护妇女权益的工作。
主语或事项与履行记录
-/
def check_f642563e0525_8 : Rule :=
  ⟨"工会、共产主义青年团，", .subject, "应当在各自的工作范围内，做好维护妇女权益的工作"⟩
theorem rule_f642563e0525_8 (e : Evidence) :
    review check_f642563e0525_8 e = .supports ↔ e.scope check_f642563e0525_8.lead = .yes ∧
      e.subject check_f642563e0525_8.lead = .yes ∧ frameMatches check_f642563e0525_8 e = .yes ∧ e.excepted = .no ∧
      found check_f642563e0525_8 e true = true ∧ found check_f642563e0525_8 e false = false :=
  support_iff check_f642563e0525_8 e
example : tests check_f642563e0525_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第十一条（节选）　县级以上人民代表大会常务委员会组成人员中，应当有适当数量的女性。
主语或事项与履行记录
-/
def check_f642563e0525_11 : Rule :=
  ⟨"县级以上人民代表大会常务委员会组成人员中，", .subject, "应当有适当数量的女性"⟩
theorem rule_f642563e0525_11 (e : Evidence) :
    review check_f642563e0525_11 e = .supports ↔ e.scope check_f642563e0525_11.lead = .yes ∧
      e.subject check_f642563e0525_11.lead = .yes ∧ frameMatches check_f642563e0525_11 e = .yes ∧ e.excepted = .no ∧
      found check_f642563e0525_11 e true = true ∧ found check_f642563e0525_11 e false = false :=
  support_iff check_f642563e0525_11 e
example : tests check_f642563e0525_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第二十九条（节选）　电子档案应当来源可靠、程序规范、要素合规。
主语或事项与履行记录
-/
def check_beb67fa0e75a_29 : Rule :=
  ⟨"电子档案", .subject, "应当来源可靠、程序规范、要素合规"⟩
theorem rule_beb67fa0e75a_29 (e : Evidence) :
    review check_beb67fa0e75a_29 e = .supports ↔ e.scope check_beb67fa0e75a_29.lead = .yes ∧
      e.subject check_beb67fa0e75a_29.lead = .yes ∧ frameMatches check_beb67fa0e75a_29 e = .yes ∧ e.excepted = .no ∧
      found check_beb67fa0e75a_29 e true = true ∧ found check_beb67fa0e75a_29 e false = false :=
  support_iff check_beb67fa0e75a_29 e
example : tests check_beb67fa0e75a_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第七条（节选）　开发、利用、节约、保护水资源和防治水害，应当按照流域、区域统一制定规划。
主语或事项与履行记录
-/
def check_417957edae3a_7 : Rule :=
  ⟨"开发、利用、节约、保护水资源和防治水害，", .subject, "应当按照流域、区域统一制定规划"⟩
theorem rule_417957edae3a_7 (e : Evidence) :
    review check_417957edae3a_7 e = .supports ↔ e.scope check_417957edae3a_7.lead = .yes ∧
      e.subject check_417957edae3a_7.lead = .yes ∧ frameMatches check_417957edae3a_7 e = .yes ∧ e.excepted = .no ∧
      found check_417957edae3a_7 e true = true ∧ found check_417957edae3a_7 e false = false :=
  support_iff check_417957edae3a_7 e
example : tests check_417957edae3a_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第四十二条（节选）　依附于道路的各种管线、杆线等公用设施的建设、维修、养护，应当保证与道路的建设、维修、养护相协调，统筹计划、兼顾实施，减少占用、挖掘道路。
主语或事项与履行记录
-/
def check_cf489207f45e_42 : Rule :=
  ⟨"依附于道路的各种管线、杆线等公用设施的建设、维修、养护，", .subject, "应当保证与道路的建设、维修、养护相协调，统筹计划、兼顾实施，减少占用、挖掘道路"⟩
theorem rule_cf489207f45e_42 (e : Evidence) :
    review check_cf489207f45e_42 e = .supports ↔ e.scope check_cf489207f45e_42.lead = .yes ∧
      e.subject check_cf489207f45e_42.lead = .yes ∧ frameMatches check_cf489207f45e_42 e = .yes ∧ e.excepted = .no ∧
      found check_cf489207f45e_42 e true = true ∧ found check_cf489207f45e_42 e false = false :=
  support_iff check_cf489207f45e_42 e
example : tests check_cf489207f45e_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第五十三条（节选）　机动车转弯、变更车道、超车、掉头、靠路边停车，应当提前100米至30米开启转向灯。
主语或事项与履行记录
-/
def check_cf489207f45e_53 : Rule :=
  ⟨"机动车转弯、变更车道、超车、掉头、靠路边停车，", .subject, "应当提前100米至30米开启转向灯"⟩
theorem rule_cf489207f45e_53 (e : Evidence) :
    review check_cf489207f45e_53 e = .supports ↔ e.scope check_cf489207f45e_53.lead = .yes ∧
      e.subject check_cf489207f45e_53.lead = .yes ∧ frameMatches check_cf489207f45e_53 e = .yes ∧ e.excepted = .no ∧
      found check_cf489207f45e_53 e true = true ∧ found check_cf489207f45e_53 e false = false :=
  support_iff check_cf489207f45e_53 e
example : tests check_cf489207f45e_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第二十三条（节选）　具备条件的中小学校、幼儿园应当在教育部门的指导下，为家庭教育指导服务站点开展公益性家庭教育指导服务活动提供支持。
主语或事项与履行记录
-/
def check_2c2c9f7ed72f_23 : Rule :=
  ⟨"具备条件的中小学校、幼儿园", .subject, "应当在教育部门的指导下，为家庭教育指导服务站点开展公益性家庭教育指导服务活动提供支持"⟩
theorem rule_2c2c9f7ed72f_23 (e : Evidence) :
    review check_2c2c9f7ed72f_23 e = .supports ↔ e.scope check_2c2c9f7ed72f_23.lead = .yes ∧
      e.subject check_2c2c9f7ed72f_23.lead = .yes ∧ frameMatches check_2c2c9f7ed72f_23 e = .yes ∧ e.excepted = .no ∧
      found check_2c2c9f7ed72f_23 e true = true ∧ found check_2c2c9f7ed72f_23 e false = false :=
  support_iff check_2c2c9f7ed72f_23 e
example : tests check_2c2c9f7ed72f_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第十六条（节选）　省属师范院校定向招收的少数民族学生，必须实行定向分配，充实当地少数民族学校的师资队伍。
主语或事项与履行记录
-/
def check_6fad89b6f5e2_16 : Rule :=
  ⟨"省属师范院校定向招收的少数民族学生，", .subject, "必须实行定向分配，充实当地少数民族学校的师资队伍"⟩
theorem rule_6fad89b6f5e2_16 (e : Evidence) :
    review check_6fad89b6f5e2_16 e = .supports ↔ e.scope check_6fad89b6f5e2_16.lead = .yes ∧
      e.subject check_6fad89b6f5e2_16.lead = .yes ∧ frameMatches check_6fad89b6f5e2_16 e = .yes ∧ e.excepted = .no ∧
      found check_6fad89b6f5e2_16 e true = true ∧ found check_6fad89b6f5e2_16 e false = false :=
  support_iff check_6fad89b6f5e2_16 e
example : tests check_6fad89b6f5e2_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第十七条（节选）　少数民族学校的教师配置，应当多于在年级、班数等方面同等规模的其他学校。
主语或事项与履行记录
-/
def check_6fad89b6f5e2_17 : Rule :=
  ⟨"少数民族学校的教师配置，", .subject, "应当多于在年级、班数等方面同等规模的其他学校"⟩
theorem rule_6fad89b6f5e2_17 (e : Evidence) :
    review check_6fad89b6f5e2_17 e = .supports ↔ e.scope check_6fad89b6f5e2_17.lead = .yes ∧
      e.subject check_6fad89b6f5e2_17.lead = .yes ∧ frameMatches check_6fad89b6f5e2_17 e = .yes ∧ e.excepted = .no ∧
      found check_6fad89b6f5e2_17 e true = true ∧ found check_6fad89b6f5e2_17 e false = false :=
  support_iff check_6fad89b6f5e2_17 e
example : tests check_6fad89b6f5e2_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第九条（节选）　建设单位发包建设工程设计业务，应当同时发包与建设工程相配套的设施设备设计。
主语或事项与履行记录
-/
def check_35b941641280_9 : Rule :=
  ⟨"建设单位发包建设工程设计业务，", .subject, "应当同时发包与建设工程相配套的设施设备设计"⟩
theorem rule_35b941641280_9 (e : Evidence) :
    review check_35b941641280_9 e = .supports ↔ e.scope check_35b941641280_9.lead = .yes ∧
      e.subject check_35b941641280_9.lead = .yes ∧ frameMatches check_35b941641280_9 e = .yes ∧ e.excepted = .no ∧
      found check_35b941641280_9 e true = true ∧ found check_35b941641280_9 e false = false :=
  support_iff check_35b941641280_9 e
example : tests check_35b941641280_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第十八条（节选）　编制勘察文件，应当真实准确，满足建设工程规划、选址、设计、岩土治理和施工的需要。
主语或事项与履行记录
-/
def check_35b941641280_18 : Rule :=
  ⟨"编制勘察文件，", .subject, "应当真实准确，满足建设工程规划、选址、设计、岩土治理和施工的需要"⟩
theorem rule_35b941641280_18 (e : Evidence) :
    review check_35b941641280_18 e = .supports ↔ e.scope check_35b941641280_18.lead = .yes ∧
      e.subject check_35b941641280_18.lead = .yes ∧ frameMatches check_35b941641280_18 e = .yes ∧ e.excepted = .no ∧
      found check_35b941641280_18 e true = true ∧ found check_35b941641280_18 e false = false :=
  support_iff check_35b941641280_18 e
example : tests check_35b941641280_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第二十七条（节选）　县级以上人民政府对长期在偏远、贫困的民族乡（镇）工作的机关工作人员、教师、医护人员和科技人员，应当给予优惠待遇。
主语或事项与履行记录
-/
def check_510bd08061f5_27 : Rule :=
  ⟨"县级以上人民政府对长期在偏远、贫困的民族乡（镇）工作的机关工作人员、教师、医护人员和科技人员，", .subject, "应当给予优惠待遇"⟩
theorem rule_510bd08061f5_27 (e : Evidence) :
    review check_510bd08061f5_27 e = .supports ↔ e.scope check_510bd08061f5_27.lead = .yes ∧
      e.subject check_510bd08061f5_27.lead = .yes ∧ frameMatches check_510bd08061f5_27 e = .yes ∧ e.excepted = .no ∧
      found check_510bd08061f5_27 e true = true ∧ found check_510bd08061f5_27 e false = false :=
  support_iff check_510bd08061f5_27 e
example : tests check_510bd08061f5_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第四条（节选）　村民委员会成员中，应当有妇女成员。
主语或事项与履行记录
-/
def check_7844bf58a150_4 : Rule :=
  ⟨"村民委员会成员中，", .subject, "应当有妇女成员"⟩
theorem rule_7844bf58a150_4 (e : Evidence) :
    review check_7844bf58a150_4 e = .supports ↔ e.scope check_7844bf58a150_4.lead = .yes ∧
      e.subject check_7844bf58a150_4.lead = .yes ∧ frameMatches check_7844bf58a150_4 e = .yes ∧ e.excepted = .no ∧
      found check_7844bf58a150_4 e true = true ∧ found check_7844bf58a150_4 e false = false :=
  support_iff check_7844bf58a150_4 e
example : tests check_7844bf58a150_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第十九条（节选）　村民委员会成员候选人的名额应当多于应选名额。
主语或事项与履行记录
-/
def check_7844bf58a150_19 : Rule :=
  ⟨"村民委员会成员候选人的名额", .subject, "应当多于应选名额"⟩
theorem rule_7844bf58a150_19 (e : Evidence) :
    review check_7844bf58a150_19 e = .supports ↔ e.scope check_7844bf58a150_19.lead = .yes ∧
      e.subject check_7844bf58a150_19.lead = .yes ∧ frameMatches check_7844bf58a150_19 e = .yes ∧ e.excepted = .no ∧
      found check_7844bf58a150_19 e true = true ∧ found check_7844bf58a150_19 e false = false :=
  support_iff check_7844bf58a150_19 e
example : tests check_7844bf58a150_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第三十三条（节选）　一年内应当重新组织选举。
主语或事项与履行记录
-/
def check_7844bf58a150_33 : Rule :=
  ⟨"一年内", .subject, "应当重新组织选举"⟩
theorem rule_7844bf58a150_33 (e : Evidence) :
    review check_7844bf58a150_33 e = .supports ↔ e.scope check_7844bf58a150_33.lead = .yes ∧
      e.subject check_7844bf58a150_33.lead = .yes ∧ frameMatches check_7844bf58a150_33 e = .yes ∧ e.excepted = .no ∧
      found check_7844bf58a150_33 e true = true ∧ found check_7844bf58a150_33 e false = false :=
  support_iff check_7844bf58a150_33 e
example : tests check_7844bf58a150_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第十二条（节选）　制定标准应当有利于科学合理利用资源，推广科学技术成果，提高经济效益、社会效益、生态效益，做到技术上先进、经济上合理，突出吉林优势和特色。
主语或事项与履行记录
-/
def check_ba6f621dd53e_12 : Rule :=
  ⟨"制定标准", .subject, "应当有利于科学合理利用资源，推广科学技术成果，提高经济效益、社会效益、生态效益，做到技术上先进、经济上合理，突出吉林优势和特色"⟩
theorem rule_ba6f621dd53e_12 (e : Evidence) :
    review check_ba6f621dd53e_12 e = .supports ↔ e.scope check_ba6f621dd53e_12.lead = .yes ∧
      e.subject check_ba6f621dd53e_12.lead = .yes ∧ frameMatches check_ba6f621dd53e_12 e = .yes ∧ e.excepted = .no ∧
      found check_ba6f621dd53e_12 e true = true ∧ found check_ba6f621dd53e_12 e false = false :=
  support_iff check_ba6f621dd53e_12 e
example : tests check_ba6f621dd53e_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省校园、校舍保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128586ee717c1
原文节选
第五条（节选）　城市规划部门和农村土地管理部门在进行土地利用规划时必须考虑到学校的合理布局和发展的需要。
办理场合与履行记录
-/
def check_de1b0fa35d92_5 : Rule :=
  ⟨"城市规划部门和农村土地管理部门在进行土地利用规划时", .event, "必须考虑到学校的合理布局和发展的需要"⟩
theorem rule_de1b0fa35d92_5 (e : Evidence) :
    review check_de1b0fa35d92_5 e = .supports ↔ e.scope check_de1b0fa35d92_5.lead = .yes ∧
      e.subject check_de1b0fa35d92_5.lead = .yes ∧ frameMatches check_de1b0fa35d92_5 e = .yes ∧ e.excepted = .no ∧
      found check_de1b0fa35d92_5 e true = true ∧ found check_de1b0fa35d92_5 e false = false :=
  support_iff check_de1b0fa35d92_5 e
example : tests check_de1b0fa35d92_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第三十七条（节选）　城乡新建或改建工程的规划设计，必须有绿化设计内容。
主语或事项与履行记录
-/
def check_686679d1da66_37 : Rule :=
  ⟨"城乡新建或改建工程的规划设计，", .subject, "必须有绿化设计内容"⟩
theorem rule_686679d1da66_37 (e : Evidence) :
    review check_686679d1da66_37 e = .supports ↔ e.scope check_686679d1da66_37.lead = .yes ∧
      e.subject check_686679d1da66_37.lead = .yes ∧ frameMatches check_686679d1da66_37 e = .yes ∧ e.excepted = .no ∧
      found check_686679d1da66_37 e true = true ∧ found check_686679d1da66_37 e false = false :=
  support_iff check_686679d1da66_37 e
example : tests check_686679d1da66_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第三十九条（节选）　县级以上人民政府及其有关部门制定和实施经济社会发展领域的规划计划、政策措施，应当有利于铸牢中华民族共同体意识、推进中华民族共同体建设，有利于维护国家统一、反对分裂，有利于改善民生、凝聚人心。
主语或事项与履行记录
-/
def check_a981f432ac65_39 : Rule :=
  ⟨"县级以上人民政府及其有关部门制定和实施经济社会发展领域的规划计划、政策措施，", .subject, "应当有利于铸牢中华民族共同体意识、推进中华民族共同体建设，有利于维护国家统一、反对分裂，有利于改善民生、凝聚人心"⟩
theorem rule_a981f432ac65_39 (e : Evidence) :
    review check_a981f432ac65_39 e = .supports ↔ e.scope check_a981f432ac65_39.lead = .yes ∧
      e.subject check_a981f432ac65_39.lead = .yes ∧ frameMatches check_a981f432ac65_39 e = .yes ∧ e.excepted = .no ∧
      found check_a981f432ac65_39 e true = true ∧ found check_a981f432ac65_39 e false = false :=
  support_iff check_a981f432ac65_39 e
example : tests check_a981f432ac65_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第二十二条（节选）　在机场净空保护区域内新建、改建、扩建建筑物、构筑物，应当符合机场净空保护的相关规定。
主语或事项与履行记录
-/
def check_91b31d7a41ce_22 : Rule :=
  ⟨"在机场净空保护区域内新建、改建、扩建建筑物、构筑物，", .subject, "应当符合机场净空保护的相关规定"⟩
theorem rule_91b31d7a41ce_22 (e : Evidence) :
    review check_91b31d7a41ce_22 e = .supports ↔ e.scope check_91b31d7a41ce_22.lead = .yes ∧
      e.subject check_91b31d7a41ce_22.lead = .yes ∧ frameMatches check_91b31d7a41ce_22 e = .yes ∧ e.excepted = .no ∧
      found check_91b31d7a41ce_22 e true = true ∧ found check_91b31d7a41ce_22 e false = false :=
  support_iff check_91b31d7a41ce_22 e
example : tests check_91b31d7a41ce_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第六条（节选）　民营经济组织及其经营者从事生产经营活动，应当遵守法律法规，遵守社会公德、商业道德，诚实守信、公平竞争，履行社会责任，保障劳动者合法权益，维护国家利益和社会公共利益，接受政府和社会监督。
主语或事项与履行记录
-/
def check_18a634f3a76b_6 : Rule :=
  ⟨"民营经济组织及其经营者从事生产经营活动，", .subject, "应当遵守法律法规，遵守社会公德、商业道德，诚实守信、公平竞争，履行社会责任，保障劳动者合法权益，维护国家利益和社会公共利益，接受政府和社会监督"⟩
theorem rule_18a634f3a76b_6 (e : Evidence) :
    review check_18a634f3a76b_6 e = .supports ↔ e.scope check_18a634f3a76b_6.lead = .yes ∧
      e.subject check_18a634f3a76b_6.lead = .yes ∧ frameMatches check_18a634f3a76b_6 e = .yes ∧ e.excepted = .no ∧
      found check_18a634f3a76b_6 e true = true ∧ found check_18a634f3a76b_6 e false = false :=
  support_iff check_18a634f3a76b_6 e
example : tests check_18a634f3a76b_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第十七条（节选）　气象信息服务单位从事气象信息服务活动，应当通过合法渠道获得气象信息，建立业务规范和管理制度，遵守气象有关技术标准、规范和规程。
主语或事项与履行记录
-/
def check_948b9a0cbd3d_17 : Rule :=
  ⟨"气象信息服务单位从事气象信息服务活动，", .subject, "应当通过合法渠道获得气象信息，建立业务规范和管理制度，遵守气象有关技术标准、规范和规程"⟩
theorem rule_948b9a0cbd3d_17 (e : Evidence) :
    review check_948b9a0cbd3d_17 e = .supports ↔ e.scope check_948b9a0cbd3d_17.lead = .yes ∧
      e.subject check_948b9a0cbd3d_17.lead = .yes ∧ frameMatches check_948b9a0cbd3d_17 e = .yes ∧ e.excepted = .no ∧
      found check_948b9a0cbd3d_17 e true = true ∧ found check_948b9a0cbd3d_17 e false = false :=
  support_iff check_948b9a0cbd3d_17 e
example : tests check_948b9a0cbd3d_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第十三条（节选）　新建水能资源开发利用项目的开发利用权，应当通过招标、拍卖等方式出让，以投标、竞买等方式取得。
主语或事项与履行记录
-/
def check_a85a2dc4d327_13 : Rule :=
  ⟨"新建水能资源开发利用项目的开发利用权，", .subject, "应当通过招标、拍卖等方式出让，以投标、竞买等方式取得"⟩
theorem rule_a85a2dc4d327_13 (e : Evidence) :
    review check_a85a2dc4d327_13 e = .supports ↔ e.scope check_a85a2dc4d327_13.lead = .yes ∧
      e.subject check_a85a2dc4d327_13.lead = .yes ∧ frameMatches check_a85a2dc4d327_13 e = .yes ∧ e.excepted = .no ∧
      found check_a85a2dc4d327_13 e true = true ∧ found check_a85a2dc4d327_13 e false = false :=
  support_iff check_a85a2dc4d327_13 e
example : tests check_a85a2dc4d327_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第五十五条（节选）　消费者投诉，应当有明确的被投诉人，具体的诉求、事实和理由，并向投诉受理单位提供消费者个人的真实信息以及相关证据。
主语或事项与履行记录
-/
def check_e9cd50e8c94a_55 : Rule :=
  ⟨"消费者投诉，", .subject, "应当有明确的被投诉人，具体的诉求、事实和理由，并向投诉受理单位提供消费者个人的真实信息以及相关证据"⟩
theorem rule_e9cd50e8c94a_55 (e : Evidence) :
    review check_e9cd50e8c94a_55 e = .supports ↔ e.scope check_e9cd50e8c94a_55.lead = .yes ∧
      e.subject check_e9cd50e8c94a_55.lead = .yes ∧ frameMatches check_e9cd50e8c94a_55 e = .yes ∧ e.excepted = .no ∧
      found check_e9cd50e8c94a_55 e true = true ∧ found check_e9cd50e8c94a_55 e false = false :=
  support_iff check_e9cd50e8c94a_55 e
example : tests check_e9cd50e8c94a_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第三十四条（节选）　业主大会议事规则应当就业主大会的议事方式、表决程序、业主投票权确定办法、业主委员会的组成和成员任期等事项作出约定。
主语或事项与履行记录
-/
def check_98bb4f2a7df6_34 : Rule :=
  ⟨"业主大会议事规则", .subject, "应当就业主大会的议事方式、表决程序、业主投票权确定办法、业主委员会的组成和成员任期等事项作出约定"⟩
theorem rule_98bb4f2a7df6_34 (e : Evidence) :
    review check_98bb4f2a7df6_34 e = .supports ↔ e.scope check_98bb4f2a7df6_34.lead = .yes ∧
      e.subject check_98bb4f2a7df6_34.lead = .yes ∧ frameMatches check_98bb4f2a7df6_34 e = .yes ∧ e.excepted = .no ∧
      found check_98bb4f2a7df6_34 e true = true ∧ found check_98bb4f2a7df6_34 e false = false :=
  support_iff check_98bb4f2a7df6_34 e
example : tests check_98bb4f2a7df6_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第四十九条（节选）　县级以上人民政府及其有关部门，对其组织编制的国土空间规划和区域、流域的建设、开发利用规划等综合性规划，以及工业、农业、畜牧业、林业、能源、水利、交通、城市建设、旅游、自然资源开发的有关专项规划，应当依法进行环境影响评价。
主语或事项与履行记录
-/
def check_e8d0998cc9fc_49 : Rule :=
  ⟨"县级以上人民政府及其有关部门，对其组织编制的国土空间规划和区域、流域的建设、开发利用规划等综合性规划，以及工业、农业、畜牧业、林业、能源、水利、交通、城市建设、旅游、自然资源开发的有关专项规划，", .subject, "应当依法进行环境影响评价"⟩
theorem rule_e8d0998cc9fc_49 (e : Evidence) :
    review check_e8d0998cc9fc_49 e = .supports ↔ e.scope check_e8d0998cc9fc_49.lead = .yes ∧
      e.subject check_e8d0998cc9fc_49.lead = .yes ∧ frameMatches check_e8d0998cc9fc_49 e = .yes ∧ e.excepted = .no ∧
      found check_e8d0998cc9fc_49 e true = true ∧ found check_e8d0998cc9fc_49 e false = false :=
  support_iff check_e8d0998cc9fc_49 e
example : tests check_e8d0998cc9fc_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第五十八条（节选）　本省应当加强与周边相邻省区区域联防联控和信息共享，对跨区域环境污染和生态损害行为及突发环境事件进行联合排查、联合执法、协同处置。
主语或事项与履行记录
-/
def check_e8d0998cc9fc_58 : Rule :=
  ⟨"本省", .subject, "应当加强与周边相邻省区区域联防联控和信息共享，对跨区域环境污染和生态损害行为及突发环境事件进行联合排查、联合执法、协同处置"⟩
theorem rule_e8d0998cc9fc_58 (e : Evidence) :
    review check_e8d0998cc9fc_58 e = .supports ↔ e.scope check_e8d0998cc9fc_58.lead = .yes ∧
      e.subject check_e8d0998cc9fc_58.lead = .yes ∧ frameMatches check_e8d0998cc9fc_58 e = .yes ∧ e.excepted = .no ∧
      found check_e8d0998cc9fc_58 e true = true ∧ found check_e8d0998cc9fc_58 e false = false :=
  support_iff check_e8d0998cc9fc_58 e
example : tests check_e8d0998cc9fc_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第三十四条（节选）　勘查、开采矿产资源时，发现可能具有重大科学文化价值的罕见的地质现象以及文化古迹，必须加以保护并及时报告地质矿产主管部门和有关主管部门。
办理场合与履行记录
-/
def check_14d6367da2ce_34 : Rule :=
  ⟨"勘查、开采矿产资源时，发现可能具有重大科学文化价值的罕见的地质现象以及文化古迹，", .event, "必须加以保护并及时报告地质矿产主管部门和有关主管部门"⟩
theorem rule_14d6367da2ce_34 (e : Evidence) :
    review check_14d6367da2ce_34 e = .supports ↔ e.scope check_14d6367da2ce_34.lead = .yes ∧
      e.subject check_14d6367da2ce_34.lead = .yes ∧ frameMatches check_14d6367da2ce_34 e = .yes ∧ e.excepted = .no ∧
      found check_14d6367da2ce_34 e true = true ∧ found check_14d6367da2ce_34 e false = false :=
  support_iff check_14d6367da2ce_34 e
example : tests check_14d6367da2ce_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第三条（节选）　科协应当团结和组织广大科学技术工作者，坚持科学技术是第一生产力的思想，促进科学技术的繁荣和发展，促进科学技术的普及和推广，促进科学技术人才的成长和提高，促进科学技术与经济的结合，为社会主义物质文明和精神文明建设服务。
主语或事项与履行记录
-/
def check_574836463789_3 : Rule :=
  ⟨"科协", .subject, "应当团结和组织广大科学技术工作者，坚持科学技术是第一生产力的思想，促进科学技术的繁荣和发展，促进科学技术的普及和推广，促进科学技术人才的成长和提高，促进科学技术与经济的结合，为社会主义物质文明和精神文明建设服务"⟩
theorem rule_574836463789_3 (e : Evidence) :
    review check_574836463789_3 e = .supports ↔ e.scope check_574836463789_3.lead = .yes ∧
      e.subject check_574836463789_3.lead = .yes ∧ frameMatches check_574836463789_3 e = .yes ∧ e.excepted = .no ∧
      found check_574836463789_3 e true = true ∧ found check_574836463789_3 e false = false :=
  support_iff check_574836463789_3 e
example : tests check_574836463789_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第五条（节选）　科协应当在法律、法规规定的范围内，独立自主地开展工作和活动。
主语或事项与履行记录
-/
def check_574836463789_5 : Rule :=
  ⟨"科协", .subject, "应当在法律、法规规定的范围内，独立自主地开展工作和活动"⟩
theorem rule_574836463789_5 (e : Evidence) :
    review check_574836463789_5 e = .supports ↔ e.scope check_574836463789_5.lead = .yes ∧
      e.subject check_574836463789_5.lead = .yes ∧ frameMatches check_574836463789_5 e = .yes ∧ e.excepted = .no ∧
      found check_574836463789_5 e true = true ∧ found check_574836463789_5 e false = false :=
  support_iff check_574836463789_5 e
example : tests check_574836463789_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第十条（节选）　农村各类专业技术研究会、协会和农民技术协会，是农民自愿结合开展科学技术实践活动的群众组织，县、乡（镇）科协应当对其进行指导，发挥其在农村社会化服务中的作用。
主语或事项与履行记录
-/
def check_574836463789_10 : Rule :=
  ⟨"农村各类专业技术研究会、协会和农民技术协会，是农民自愿结合开展科学技术实践活动的群众组织，县、乡（镇）科协", .subject, "应当对其进行指导，发挥其在农村社会化服务中的作用"⟩
theorem rule_574836463789_10 (e : Evidence) :
    review check_574836463789_10 e = .supports ↔ e.scope check_574836463789_10.lead = .yes ∧
      e.subject check_574836463789_10.lead = .yes ∧ frameMatches check_574836463789_10 e = .yes ∧ e.excepted = .no ∧
      found check_574836463789_10 e true = true ∧ found check_574836463789_10 e false = false :=
  support_iff check_574836463789_10 e
example : tests check_574836463789_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第二十五条（节选）　县级以上人民政府对科学技术普及经费的投入应当列入同级人民政府财政预算，并随着经济的发展和财政收入的增加而有所增长，增长幅度不低于发展科学技术经费的增长幅度。
主语或事项与履行记录
-/
def check_574836463789_25 : Rule :=
  ⟨"县级以上人民政府对科学技术普及经费的投入", .subject, "应当列入同级人民政府财政预算，并随着经济的发展和财政收入的增加而有所增长，增长幅度不低于发展科学技术经费的增长幅度"⟩
theorem rule_574836463789_25 (e : Evidence) :
    review check_574836463789_25 e = .supports ↔ e.scope check_574836463789_25.lead = .yes ∧
      e.subject check_574836463789_25.lead = .yes ∧ frameMatches check_574836463789_25 e = .yes ∧ e.excepted = .no ∧
      found check_574836463789_25 e true = true ∧ found check_574836463789_25 e false = false :=
  support_iff check_574836463789_25 e
example : tests check_574836463789_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第三十五条（节选）　省、市（州）人民政府标准化管理部门应当会同有关部门健立和完善粮食相关地方标准，引导粮食行业协会等社会团体制定大米、玉米、杂粮等方面具有地方特色的团体标准，支持企业制定优于国家标准、行业标准相关技术要求的企业标准，鼓励企业公开企业标准。
主语或事项与履行记录
-/
def check_48e77c1b2f4f_35 : Rule :=
  ⟨"省、市（州）人民政府标准化管理部门", .subject, "应当会同有关部门健立和完善粮食相关地方标准，引导粮食行业协会等社会团体制定大米、玉米、杂粮等方面具有地方特色的团体标准，支持企业制定优于国家标准、行业标准相关技术要求的企业标准，鼓励企业公开企业标准"⟩
theorem rule_48e77c1b2f4f_35 (e : Evidence) :
    review check_48e77c1b2f4f_35 e = .supports ↔ e.scope check_48e77c1b2f4f_35.lead = .yes ∧
      e.subject check_48e77c1b2f4f_35.lead = .yes ∧ frameMatches check_48e77c1b2f4f_35 e = .yes ∧ e.excepted = .no ∧
      found check_48e77c1b2f4f_35 e true = true ∧ found check_48e77c1b2f4f_35 e false = false :=
  support_iff check_48e77c1b2f4f_35 e
example : tests check_48e77c1b2f4f_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第二十条（节选）　在建设控制地带内进行工程建设，应当确保建设规模、体量、风格、色调与红色资源的历史风貌相协调。
主语或事项与履行记录
-/
def check_72d025b3457e_20 : Rule :=
  ⟨"在建设控制地带内进行工程建设，", .subject, "应当确保建设规模、体量、风格、色调与红色资源的历史风貌相协调"⟩
theorem rule_72d025b3457e_20 (e : Evidence) :
    review check_72d025b3457e_20 e = .supports ↔ e.scope check_72d025b3457e_20.lead = .yes ∧
      e.subject check_72d025b3457e_20.lead = .yes ∧ frameMatches check_72d025b3457e_20 e = .yes ∧ e.excepted = .no ∧
      found check_72d025b3457e_20 e true = true ∧ found check_72d025b3457e_20 e false = false :=
  support_iff check_72d025b3457e_20 e
example : tests check_72d025b3457e_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第二十条（节选）　各级人民政府每年应当从本级财政预算中安排一定数额的绿化资金，用于当地绿化事业。
主语或事项与履行记录
-/
def check_7d0bac280339_20 : Rule :=
  ⟨"各级人民政府每年", .subject, "应当从本级财政预算中安排一定数额的绿化资金，用于当地绿化事业"⟩
theorem rule_7d0bac280339_20 (e : Evidence) :
    review check_7d0bac280339_20 e = .supports ↔ e.scope check_7d0bac280339_20.lead = .yes ∧
      e.subject check_7d0bac280339_20.lead = .yes ∧ frameMatches check_7d0bac280339_20 e = .yes ∧ e.excepted = .no ∧
      found check_7d0bac280339_20 e true = true ∧ found check_7d0bac280339_20 e false = false :=
  support_iff check_7d0bac280339_20 e
example : tests check_7d0bac280339_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第十二条（节选）　对无收入或者低收入单独居住的老年人，赡养人应当按月或者按约定时间给付赡养费。
主语或事项与履行记录
-/
def check_d20e77ef9e0b_12 : Rule :=
  ⟨"对无收入或者低收入单独居住的老年人，赡养人", .subject, "应当按月或者按约定时间给付赡养费"⟩
theorem rule_d20e77ef9e0b_12 (e : Evidence) :
    review check_d20e77ef9e0b_12 e = .supports ↔ e.scope check_d20e77ef9e0b_12.lead = .yes ∧
      e.subject check_d20e77ef9e0b_12.lead = .yes ∧ frameMatches check_d20e77ef9e0b_12 e = .yes ∧ e.excepted = .no ∧
      found check_d20e77ef9e0b_12 e true = true ∧ found check_d20e77ef9e0b_12 e false = false :=
  support_iff check_d20e77ef9e0b_12 e
example : tests check_d20e77ef9e0b_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第十条（节选）　政府主管部门、行业组织应当举办或者联合举办职业学校、职业培训机构，并对本部门、本行业的职业教育工作负责组织、协调和业务指导，加强管理，推进职业教育改革，保证职业教育质量，培养合格人才。
主语或事项与履行记录
-/
def check_828c7e744b38_10 : Rule :=
  ⟨"政府主管部门、行业组织", .subject, "应当举办或者联合举办职业学校、职业培训机构，并对本部门、本行业的职业教育工作负责组织、协调和业务指导，加强管理，推进职业教育改革，保证职业教育质量，培养合格人才"⟩
theorem rule_828c7e744b38_10 (e : Evidence) :
    review check_828c7e744b38_10 e = .supports ↔ e.scope check_828c7e744b38_10.lead = .yes ∧
      e.subject check_828c7e744b38_10.lead = .yes ∧ frameMatches check_828c7e744b38_10 e = .yes ∧ e.excepted = .no ∧
      found check_828c7e744b38_10 e true = true ∧ found check_828c7e744b38_10 e false = false :=
  support_iff check_828c7e744b38_10 e
example : tests check_828c7e744b38_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第二十一条（节选）　各级人民政府及其有关部门用于举办职业教育的财政性经费应当逐步增长。
主语或事项与履行记录
-/
def check_828c7e744b38_21 : Rule :=
  ⟨"各级人民政府及其有关部门用于举办职业教育的财政性经费", .subject, "应当逐步增长"⟩
theorem rule_828c7e744b38_21 (e : Evidence) :
    review check_828c7e744b38_21 e = .supports ↔ e.scope check_828c7e744b38_21.lead = .yes ∧
      e.subject check_828c7e744b38_21.lead = .yes ∧ frameMatches check_828c7e744b38_21 e = .yes ∧ e.excepted = .no ∧
      found check_828c7e744b38_21 e true = true ∧ found check_828c7e744b38_21 e false = false :=
  support_iff check_828c7e744b38_21 e
example : tests check_828c7e744b38_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第二十五条（节选）　职业学校、职业培训机构的校办企业收入、招生收取的学费及从事社会服务的收入，应当用于发展职业教育。
主语或事项与履行记录
-/
def check_828c7e744b38_25 : Rule :=
  ⟨"职业学校、职业培训机构的校办企业收入、招生收取的学费及从事社会服务的收入，", .subject, "应当用于发展职业教育"⟩
theorem rule_828c7e744b38_25 (e : Evidence) :
    review check_828c7e744b38_25 e = .supports ↔ e.scope check_828c7e744b38_25.lead = .yes ∧
      e.subject check_828c7e744b38_25.lead = .yes ∧ frameMatches check_828c7e744b38_25 e = .yes ∧ e.excepted = .no ∧
      found check_828c7e744b38_25 e true = true ∧ found check_828c7e744b38_25 e false = false :=
  support_iff check_828c7e744b38_25 e
example : tests check_828c7e744b38_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第三十一条（节选）　教育行政部门以及职业学校、职业培训机构的举办者，应当通过多种方式调配、选派、聘请专业技术人员到职业教育机构担任专、兼职教师。
主语或事项与履行记录
-/
def check_828c7e744b38_31 : Rule :=
  ⟨"教育行政部门以及职业学校、职业培训机构的举办者，", .subject, "应当通过多种方式调配、选派、聘请专业技术人员到职业教育机构担任专、兼职教师"⟩
theorem rule_828c7e744b38_31 (e : Evidence) :
    review check_828c7e744b38_31 e = .supports ↔ e.scope check_828c7e744b38_31.lead = .yes ∧
      e.subject check_828c7e744b38_31.lead = .yes ∧ frameMatches check_828c7e744b38_31 e = .yes ∧ e.excepted = .no ∧
      found check_828c7e744b38_31 e true = true ∧ found check_828c7e744b38_31 e false = false :=
  support_iff check_828c7e744b38_31 e
example : tests check_828c7e744b38_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第十四条（节选）　纳入用水计划管理的用水户，应当在每年的11月份向有关节约用水主管部门或者节约用水管理机构报送本年度用水总结和下一年度用水计划申请。
主语或事项与履行记录
-/
def check_79cf5b887d7a_14 : Rule :=
  ⟨"纳入用水计划管理的用水户，", .subject, "应当在每年的11月份向有关节约用水主管部门或者节约用水管理机构报送本年度用水总结和下一年度用水计划申请"⟩
theorem rule_79cf5b887d7a_14 (e : Evidence) :
    review check_79cf5b887d7a_14 e = .supports ↔ e.scope check_79cf5b887d7a_14.lead = .yes ∧
      e.subject check_79cf5b887d7a_14.lead = .yes ∧ frameMatches check_79cf5b887d7a_14 e = .yes ∧ e.excepted = .no ∧
      found check_79cf5b887d7a_14 e true = true ∧ found check_79cf5b887d7a_14 e false = false :=
  support_iff check_79cf5b887d7a_14 e
example : tests check_79cf5b887d7a_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第三条（节选）　加强草原生态保护、建设和合理利用，应当坚持尊重自然、保护优先，系统治理、分区施策，科学利用、绿色发展，政府主导、全民参与的原则。
主语或事项与履行记录
-/
def check_85509be71e2d_3 : Rule :=
  ⟨"加强草原生态保护、建设和合理利用，", .subject, "应当坚持尊重自然、保护优先，系统治理、分区施策，科学利用、绿色发展，政府主导、全民参与的原则"⟩
theorem rule_85509be71e2d_3 (e : Evidence) :
    review check_85509be71e2d_3 e = .supports ↔ e.scope check_85509be71e2d_3.lead = .yes ∧
      e.subject check_85509be71e2d_3.lead = .yes ∧ frameMatches check_85509be71e2d_3 e = .yes ∧ e.excepted = .no ∧
      found check_85509be71e2d_3 e true = true ∧ found check_85509be71e2d_3 e false = false :=
  support_iff check_85509be71e2d_3 e
example : tests check_85509be71e2d_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第十八条（节选）　西部地区应当改造室外厕所和畜禽圈舍，实施垃圾无害化处理，防止水污染。
主语或事项与履行记录
-/
def check_2aea0b61f66b_18 : Rule :=
  ⟨"西部地区", .subject, "应当改造室外厕所和畜禽圈舍，实施垃圾无害化处理，防止水污染"⟩
theorem rule_2aea0b61f66b_18 (e : Evidence) :
    review check_2aea0b61f66b_18 e = .supports ↔ e.scope check_2aea0b61f66b_18.lead = .yes ∧
      e.subject check_2aea0b61f66b_18.lead = .yes ∧ frameMatches check_2aea0b61f66b_18 e = .yes ∧ e.excepted = .no ∧
      found check_2aea0b61f66b_18 e true = true ∧ found check_2aea0b61f66b_18 e false = false :=
  support_iff check_2aea0b61f66b_18 e
example : tests check_2aea0b61f66b_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第二十四条（节选）　通信线路通过或者跨越公路、铁路、河道、林地、草原、湿地、桥梁、涵道、地下通道、城市道路、城市管网、电力管网、城市绿化等设施的，由建设单位与相关单位协商，依法办理相关手续，相关单位应当提供便利。
前件与履行记录
-/
def check_f9868d94c22d_24 : Rule :=
  ⟨"通信线路通过或者跨越公路、铁路、河道、林地、草原、湿地、桥梁、涵道、地下通道、城市道路、城市管网、电力管网、城市绿化等设施的，由建设单位与相关单位协商，依法办理相关手续，相关单位", .condition, "应当提供便利"⟩
theorem rule_f9868d94c22d_24 (e : Evidence) :
    review check_f9868d94c22d_24 e = .supports ↔ e.scope check_f9868d94c22d_24.lead = .yes ∧
      e.subject check_f9868d94c22d_24.lead = .yes ∧ frameMatches check_f9868d94c22d_24 e = .yes ∧ e.excepted = .no ∧
      found check_f9868d94c22d_24 e true = true ∧ found check_f9868d94c22d_24 e false = false :=
  support_iff check_f9868d94c22d_24 e
example : tests check_f9868d94c22d_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第三十六条（节选）　县级以上人民政府有关部门负责人应当到会听取意见，回答询问。
主语或事项与履行记录
-/
def check_18f635aab24a_36 : Rule :=
  ⟨"县级以上人民政府有关部门负责人", .subject, "应当到会听取意见，回答询问"⟩
theorem rule_18f635aab24a_36 (e : Evidence) :
    review check_18f635aab24a_36 e = .supports ↔ e.scope check_18f635aab24a_36.lead = .yes ∧
      e.subject check_18f635aab24a_36.lead = .yes ∧ frameMatches check_18f635aab24a_36 e = .yes ∧ e.excepted = .no ∧
      found check_18f635aab24a_36 e true = true ∧ found check_18f635aab24a_36 e false = false :=
  support_iff check_18f635aab24a_36 e
example : tests check_18f635aab24a_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第十条（节选）　矿泉水勘查单位对矿泉水资源的勘查评价，应当按照《饮用天然矿泉水国家标准》和有关勘查规范进行。
主语或事项与履行记录
-/
def check_c29aecaf7aab_10 : Rule :=
  ⟨"矿泉水勘查单位对矿泉水资源的勘查评价，", .subject, "应当按照《饮用天然矿泉水国家标准》和有关勘查规范进行"⟩
theorem rule_c29aecaf7aab_10 (e : Evidence) :
    review check_c29aecaf7aab_10 e = .supports ↔ e.scope check_c29aecaf7aab_10.lead = .yes ∧
      e.subject check_c29aecaf7aab_10.lead = .yes ∧ frameMatches check_c29aecaf7aab_10 e = .yes ∧ e.excepted = .no ∧
      found check_c29aecaf7aab_10 e true = true ∧ found check_c29aecaf7aab_10 e false = false :=
  support_iff check_c29aecaf7aab_10 e
example : tests check_c29aecaf7aab_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第二十七条（节选）　县级以上人民政府水行政、农业农村等主管部门应当优化水地资源配置，加强大中灌区建设和农田水利设施建设，建立健全农田水利设施的管理制度，完善水田、旱地灌排体系，鼓励使用节水灌溉设施，因地制宜采用水肥一体化等技术。
主语或事项与履行记录
-/
def check_39b7b0810824_27 : Rule :=
  ⟨"县级以上人民政府水行政、农业农村等主管部门", .subject, "应当优化水地资源配置，加强大中灌区建设和农田水利设施建设，建立健全农田水利设施的管理制度，完善水田、旱地灌排体系，鼓励使用节水灌溉设施，因地制宜采用水肥一体化等技术"⟩
theorem rule_39b7b0810824_27 (e : Evidence) :
    review check_39b7b0810824_27 e = .supports ↔ e.scope check_39b7b0810824_27.lead = .yes ∧
      e.subject check_39b7b0810824_27.lead = .yes ∧ frameMatches check_39b7b0810824_27 e = .yes ∧ e.excepted = .no ∧
      found check_39b7b0810824_27 e true = true ∧ found check_39b7b0810824_27 e false = false :=
  support_iff check_39b7b0810824_27 e
example : tests check_39b7b0810824_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第二十六条（节选）　保护区内应当推广使用清洁能源。
主语或事项与履行记录
-/
def check_9c86af92abd7_26 : Rule :=
  ⟨"保护区内", .subject, "应当推广使用清洁能源"⟩
theorem rule_9c86af92abd7_26 (e : Evidence) :
    review check_9c86af92abd7_26 e = .supports ↔ e.scope check_9c86af92abd7_26.lead = .yes ∧
      e.subject check_9c86af92abd7_26.lead = .yes ∧ frameMatches check_9c86af92abd7_26 e = .yes ∧ e.excepted = .no ∧
      found check_9c86af92abd7_26 e true = true ∧ found check_9c86af92abd7_26 e false = false :=
  support_iff check_9c86af92abd7_26 e
example : tests check_9c86af92abd7_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第三十八条（节选）　旅游收入应当提取一定比例用于保护区的保护和管理。
主语或事项与履行记录
-/
def check_9c86af92abd7_38 : Rule :=
  ⟨"旅游收入", .subject, "应当提取一定比例用于保护区的保护和管理"⟩
theorem rule_9c86af92abd7_38 (e : Evidence) :
    review check_9c86af92abd7_38 e = .supports ↔ e.scope check_9c86af92abd7_38.lead = .yes ∧
      e.subject check_9c86af92abd7_38.lead = .yes ∧ frameMatches check_9c86af92abd7_38 e = .yes ∧ e.excepted = .no ∧
      found check_9c86af92abd7_38 e true = true ∧ found check_9c86af92abd7_38 e false = false :=
  support_iff check_9c86af92abd7_38 e
example : tests check_9c86af92abd7_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
