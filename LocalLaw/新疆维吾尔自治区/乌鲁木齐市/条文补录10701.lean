import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市人大常委会讨论、决定重大事项》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f
原文节选
第八条（节选）　市人大常委会讨论、决定重大事项的议案时，提出议案或办理议案的机关的主要负责人必须到会做出说明，回答常委会组成人员的询问。
办理场合与履行记录
-/
def check_f41fe4b5c920_8 : Rule :=
  ⟨"市人大常委会讨论、决定重大事项的议案时，提出议案或办理议案的机关的主要负责人", .event, "必须到会做出说明，回答常委会组成人员的询问"⟩
theorem rule_f41fe4b5c920_8 (e : Evidence) :
    review check_f41fe4b5c920_8 e = .supports ↔ e.scope check_f41fe4b5c920_8.lead = .yes ∧
      e.subject check_f41fe4b5c920_8.lead = .yes ∧ frameMatches check_f41fe4b5c920_8 e = .yes ∧ e.excepted = .no ∧
      found check_f41fe4b5c920_8 e true = true ∧ found check_f41fe4b5c920_8 e false = false :=
  support_iff check_f41fe4b5c920_8 e
example : tests check_f41fe4b5c920_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第六条（节选）　制定地方性法规应当以铸牢中华民族共同体意识为主线，倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，推动社会主义精神文明建设。
主语或事项与履行记录
-/
def check_4fb05441b184_6 : Rule :=
  ⟨"制定地方性法规", .subject, "应当以铸牢中华民族共同体意识为主线，倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，推动社会主义精神文明建设"⟩
theorem rule_4fb05441b184_6 (e : Evidence) :
    review check_4fb05441b184_6 e = .supports ↔ e.scope check_4fb05441b184_6.lead = .yes ∧
      e.subject check_4fb05441b184_6.lead = .yes ∧ frameMatches check_4fb05441b184_6 e = .yes ∧ e.excepted = .no ∧
      found check_4fb05441b184_6 e true = true ∧ found check_4fb05441b184_6 e false = false :=
  support_iff check_4fb05441b184_6 e
example : tests check_4fb05441b184_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第七条（节选）　预算应做到收支平衡，政府的全部收入和支出都应当纳入预算。
主语或事项与履行记录
-/
def check_55f0e797b17b_7 : Rule :=
  ⟨"预算应做到收支平衡，政府的全部收入和支出都", .subject, "应当纳入预算"⟩
theorem rule_55f0e797b17b_7 (e : Evidence) :
    review check_55f0e797b17b_7 e = .supports ↔ e.scope check_55f0e797b17b_7.lead = .yes ∧
      e.subject check_55f0e797b17b_7.lead = .yes ∧ frameMatches check_55f0e797b17b_7 e = .yes ∧ e.excepted = .no ∧
      found check_55f0e797b17b_7 e true = true ∧ found check_55f0e797b17b_7 e false = false :=
  support_iff check_55f0e797b17b_7 e
example : tests check_55f0e797b17b_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第三十六条（节选）　新建、改建、扩建道路、桥梁、隧道等市政工程，管线敷设应当同步规划、同步审批、同步实施、同步验收。
主语或事项与履行记录
-/
def check_4c38efe96492_36 : Rule :=
  ⟨"新建、改建、扩建道路、桥梁、隧道等市政工程，管线敷设", .subject, "应当同步规划、同步审批、同步实施、同步验收"⟩
theorem rule_4c38efe96492_36 (e : Evidence) :
    review check_4c38efe96492_36 e = .supports ↔ e.scope check_4c38efe96492_36.lead = .yes ∧
      e.subject check_4c38efe96492_36.lead = .yes ∧ frameMatches check_4c38efe96492_36 e = .yes ∧ e.excepted = .no ∧
      found check_4c38efe96492_36 e true = true ∧ found check_4c38efe96492_36 e false = false :=
  support_iff check_4c38efe96492_36 e
example : tests check_4c38efe96492_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第十一条（节选）　设置的户外广告应当外型美观，符合市容市貌的规定。
主语或事项与履行记录
-/
def check_c566d4a0ec6d_11 : Rule :=
  ⟨"设置的户外广告", .subject, "应当外型美观，符合市容市貌的规定"⟩
theorem rule_c566d4a0ec6d_11 (e : Evidence) :
    review check_c566d4a0ec6d_11 e = .supports ↔ e.scope check_c566d4a0ec6d_11.lead = .yes ∧
      e.subject check_c566d4a0ec6d_11.lead = .yes ∧ frameMatches check_c566d4a0ec6d_11 e = .yes ∧ e.excepted = .no ∧
      found check_c566d4a0ec6d_11 e true = true ∧ found check_c566d4a0ec6d_11 e false = false :=
  support_iff check_c566d4a0ec6d_11 e
example : tests check_c566d4a0ec6d_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第五十四条（节选）　物业管理用房的用水、用电、用气、用热等有关费用，应当由物业服务企业从物业服务费中支出。
主语或事项与履行记录
-/
def check_5a700e25ed78_54 : Rule :=
  ⟨"物业管理用房的用水、用电、用气、用热等有关费用，", .subject, "应当由物业服务企业从物业服务费中支出"⟩
theorem rule_5a700e25ed78_54 (e : Evidence) :
    review check_5a700e25ed78_54 e = .supports ↔ e.scope check_5a700e25ed78_54.lead = .yes ∧
      e.subject check_5a700e25ed78_54.lead = .yes ∧ frameMatches check_5a700e25ed78_54 e = .yes ∧ e.excepted = .no ∧
      found check_5a700e25ed78_54 e true = true ∧ found check_5a700e25ed78_54 e false = false :=
  support_iff check_5a700e25ed78_54 e
example : tests check_5a700e25ed78_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第三十三条（节选）　新区建设、旧城改造和市政基础设施建设，应当同步配套建设雨（雪）水收集利用、低洼草坪、渗水地面等设施，实行雨（雪）污分流，提高雨（雪）水的资源化利用效率。
主语或事项与履行记录
-/
def check_6ecc7719b904_33 : Rule :=
  ⟨"新区建设、旧城改造和市政基础设施建设，", .subject, "应当同步配套建设雨（雪）水收集利用、低洼草坪、渗水地面等设施，实行雨（雪）污分流，提高雨（雪）水的资源化利用效率"⟩
theorem rule_6ecc7719b904_33 (e : Evidence) :
    review check_6ecc7719b904_33 e = .supports ↔ e.scope check_6ecc7719b904_33.lead = .yes ∧
      e.subject check_6ecc7719b904_33.lead = .yes ∧ frameMatches check_6ecc7719b904_33 e = .yes ∧ e.excepted = .no ∧
      found check_6ecc7719b904_33 e true = true ∧ found check_6ecc7719b904_33 e false = false :=
  support_iff check_6ecc7719b904_33 e
example : tests check_6ecc7719b904_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第七条（节选）　新建、改建、扩建城市社区、开发区、高等院校、大型集贸市场，应当规划和建设配套的提供邮政普遍服务的邮政设施。
主语或事项与履行记录
-/
def check_eb4dafc7cff9_7 : Rule :=
  ⟨"新建、改建、扩建城市社区、开发区、高等院校、大型集贸市场，", .subject, "应当规划和建设配套的提供邮政普遍服务的邮政设施"⟩
theorem rule_eb4dafc7cff9_7 (e : Evidence) :
    review check_eb4dafc7cff9_7 e = .supports ↔ e.scope check_eb4dafc7cff9_7.lead = .yes ∧
      e.subject check_eb4dafc7cff9_7.lead = .yes ∧ frameMatches check_eb4dafc7cff9_7 e = .yes ∧ e.excepted = .no ∧
      found check_eb4dafc7cff9_7 e true = true ∧ found check_eb4dafc7cff9_7 e false = false :=
  support_iff check_eb4dafc7cff9_7 e
example : tests check_eb4dafc7cff9_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《乌鲁木齐经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
原文节选
第十四条（节选）　经开区管委会应当发挥政府投资基金作用，按照市场化原则，设立产业引导基金和专项发展资金。
主语或事项与履行记录
-/
def check_ffcc97c95ed1_14 : Rule :=
  ⟨"经开区管委会", .subject, "应当发挥政府投资基金作用，按照市场化原则，设立产业引导基金和专项发展资金"⟩
theorem rule_ffcc97c95ed1_14 (e : Evidence) :
    review check_ffcc97c95ed1_14 e = .supports ↔ e.scope check_ffcc97c95ed1_14.lead = .yes ∧
      e.subject check_ffcc97c95ed1_14.lead = .yes ∧ frameMatches check_ffcc97c95ed1_14 e = .yes ∧ e.excepted = .no ∧
      found check_ffcc97c95ed1_14 e true = true ∧ found check_ffcc97c95ed1_14 e false = false :=
  support_iff check_ffcc97c95ed1_14 e
example : tests check_ffcc97c95ed1_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
