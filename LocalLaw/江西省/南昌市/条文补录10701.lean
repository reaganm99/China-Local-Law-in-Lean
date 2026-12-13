import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第十四条（节选）　向常务委员会提出的议案，必须用书面形式，写明案由、案据和方案。
主语或事项与履行记录
-/
def check_07f4f70e32f7_14 : Rule :=
  ⟨"向常务委员会提出的议案，", .subject, "必须用书面形式，写明案由、案据和方案"⟩
theorem rule_07f4f70e32f7_14 (e : Evidence) :
    review check_07f4f70e32f7_14 e = .supports ↔ e.scope check_07f4f70e32f7_14.lead = .yes ∧
      e.subject check_07f4f70e32f7_14.lead = .yes ∧ frameMatches check_07f4f70e32f7_14 e = .yes ∧ e.excepted = .no ∧
      found check_07f4f70e32f7_14 e true = true ∧ found check_07f4f70e32f7_14 e false = false :=
  support_iff check_07f4f70e32f7_14 e
example : tests check_07f4f70e32f7_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第十七条（节选）　常务委员会会议审议议案时，提议案机关负责人，应当到会听取意见、回答询问。
办理场合与履行记录
-/
def check_07f4f70e32f7_17 : Rule :=
  ⟨"常务委员会会议审议议案时，提议案机关负责人，", .event, "应当到会听取意见、回答询问"⟩
theorem rule_07f4f70e32f7_17 (e : Evidence) :
    review check_07f4f70e32f7_17 e = .supports ↔ e.scope check_07f4f70e32f7_17.lead = .yes ∧
      e.subject check_07f4f70e32f7_17.lead = .yes ∧ frameMatches check_07f4f70e32f7_17 e = .yes ∧ e.excepted = .no ∧
      found check_07f4f70e32f7_17 e true = true ∧ found check_07f4f70e32f7_17 e false = false :=
  support_iff check_07f4f70e32f7_17 e
example : tests check_07f4f70e32f7_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第二十五条（节选）　常务委员会举行会议时，市人民政府、市中级人民法院、市人民检察院报告工作，应当由市长、院长、检察长或者委托副市长、副院长、副检察长到会报告。
办理场合与履行记录
-/
def check_07f4f70e32f7_25 : Rule :=
  ⟨"常务委员会举行会议时，市人民政府、市中级人民法院、市人民检察院报告工作，", .event, "应当由市长、院长、检察长或者委托副市长、副院长、副检察长到会报告"⟩
theorem rule_07f4f70e32f7_25 (e : Evidence) :
    review check_07f4f70e32f7_25 e = .supports ↔ e.scope check_07f4f70e32f7_25.lead = .yes ∧
      e.subject check_07f4f70e32f7_25.lead = .yes ∧ frameMatches check_07f4f70e32f7_25 e = .yes ∧ e.excepted = .no ∧
      found check_07f4f70e32f7_25 e true = true ∧ found check_07f4f70e32f7_25 e false = false :=
  support_iff check_07f4f70e32f7_25 e
example : tests check_07f4f70e32f7_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第二十八条（节选）　收取的养犬管理费应当全额上缴财政，实行收支两条线管理。
主语或事项与履行记录
-/
def check_9646b249413f_28 : Rule :=
  ⟨"收取的养犬管理费", .subject, "应当全额上缴财政，实行收支两条线管理"⟩
theorem rule_9646b249413f_28 (e : Evidence) :
    review check_9646b249413f_28 e = .supports ↔ e.scope check_9646b249413f_28.lead = .yes ∧
      e.subject check_9646b249413f_28.lead = .yes ∧ frameMatches check_9646b249413f_28 e = .yes ∧ e.excepted = .no ∧
      found check_9646b249413f_28 e true = true ∧ found check_9646b249413f_28 e false = false :=
  support_iff check_9646b249413f_28 e
example : tests check_9646b249413f_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第二十一条（节选）　保护区内水上运输、旅游等活动产生的固体垃圾应当实行袋装，液体垃圾实行桶装，运上岸后送垃圾场统一处理。
主语或事项与履行记录
-/
def check_ec0337586ab5_21 : Rule :=
  ⟨"保护区内水上运输、旅游等活动产生的固体垃圾", .subject, "应当实行袋装，液体垃圾实行桶装，运上岸后送垃圾场统一处理"⟩
theorem rule_ec0337586ab5_21 (e : Evidence) :
    review check_ec0337586ab5_21 e = .supports ↔ e.scope check_ec0337586ab5_21.lead = .yes ∧
      e.subject check_ec0337586ab5_21.lead = .yes ∧ frameMatches check_ec0337586ab5_21 e = .yes ∧ e.excepted = .no ∧
      found check_ec0337586ab5_21 e true = true ∧ found check_ec0337586ab5_21 e false = false :=
  support_iff check_ec0337586ab5_21 e
example : tests check_ec0337586ab5_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市国有企业法定代表人任期经济责任审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128094dc14b36
原文节选
第六条（节选）　国有企业法定代表人任期经济责任审计结果，应当作为考核国有企业法定代表人经营业绩及其任免、奖惩的依据。
主语或事项与履行记录
-/
def check_6ffb79feadb0_6 : Rule :=
  ⟨"国有企业法定代表人任期经济责任审计结果，", .subject, "应当作为考核国有企业法定代表人经营业绩及其任免、奖惩的依据"⟩
theorem rule_6ffb79feadb0_6 (e : Evidence) :
    review check_6ffb79feadb0_6 e = .supports ↔ e.scope check_6ffb79feadb0_6.lead = .yes ∧
      e.subject check_6ffb79feadb0_6.lead = .yes ∧ frameMatches check_6ffb79feadb0_6 e = .yes ∧ e.excepted = .no ∧
      found check_6ffb79feadb0_6 e true = true ∧ found check_6ffb79feadb0_6 e false = false :=
  support_iff check_6ffb79feadb0_6 e
example : tests check_6ffb79feadb0_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0169498714a3
原文节选
第十八条（节选）　城建档案馆提供社会利用的城建档案，应当逐步实现以缩微品和其他复制形式代替原件。
主语或事项与履行记录
-/
def check_0749bcf5a78d_18 : Rule :=
  ⟨"城建档案馆提供社会利用的城建档案，", .subject, "应当逐步实现以缩微品和其他复制形式代替原件"⟩
theorem rule_0749bcf5a78d_18 (e : Evidence) :
    review check_0749bcf5a78d_18 e = .supports ↔ e.scope check_0749bcf5a78d_18.lead = .yes ∧
      e.subject check_0749bcf5a78d_18.lead = .yes ∧ frameMatches check_0749bcf5a78d_18 e = .yes ∧ e.excepted = .no ∧
      found check_0749bcf5a78d_18 e true = true ∧ found check_0749bcf5a78d_18 e false = false :=
  support_iff check_0749bcf5a78d_18 e
example : tests check_0749bcf5a78d_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第十五条（节选）　鼓励动员市民参与各项城市管理志愿活动，市、区人民政府应当为志愿活动提供必要的支持。
主语或事项与履行记录
-/
def check_9618c25b6bd6_15 : Rule :=
  ⟨"鼓励动员市民参与各项城市管理志愿活动，市、区人民政府", .subject, "应当为志愿活动提供必要的支持"⟩
theorem rule_9618c25b6bd6_15 (e : Evidence) :
    review check_9618c25b6bd6_15 e = .supports ↔ e.scope check_9618c25b6bd6_15.lead = .yes ∧
      e.subject check_9618c25b6bd6_15.lead = .yes ∧ frameMatches check_9618c25b6bd6_15 e = .yes ∧ e.excepted = .no ∧
      found check_9618c25b6bd6_15 e true = true ∧ found check_9618c25b6bd6_15 e false = false :=
  support_iff check_9618c25b6bd6_15 e
example : tests check_9618c25b6bd6_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第四十七条（节选）　城市市容环境卫生、市政设施、园林绿化等行业的养护作业应当逐步引入市场竞争机制，采取招投标等方式确定养护责任单位和责任人，明确权利和义务。
主语或事项与履行记录
-/
def check_9618c25b6bd6_47 : Rule :=
  ⟨"城市市容环境卫生、市政设施、园林绿化等行业的养护作业", .subject, "应当逐步引入市场竞争机制，采取招投标等方式确定养护责任单位和责任人，明确权利和义务"⟩
theorem rule_9618c25b6bd6_47 (e : Evidence) :
    review check_9618c25b6bd6_47 e = .supports ↔ e.scope check_9618c25b6bd6_47.lead = .yes ∧
      e.subject check_9618c25b6bd6_47.lead = .yes ∧ frameMatches check_9618c25b6bd6_47 e = .yes ∧ e.excepted = .no ∧
      found check_9618c25b6bd6_47 e true = true ∧ found check_9618c25b6bd6_47 e false = false :=
  support_iff check_9618c25b6bd6_47 e
example : tests check_9618c25b6bd6_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第二十一条（节选）　城市绿化应当统一规划，因地制宜，突出科学性和艺术性，体现民族风格和地方特色，以植树选景为主，选用结合本市自然条件的树木花草，并适当配置泉、石、雕塑等景物。
主语或事项与履行记录
-/
def check_a6ecceefda9d_21 : Rule :=
  ⟨"城市绿化", .subject, "应当统一规划，因地制宜，突出科学性和艺术性，体现民族风格和地方特色，以植树选景为主，选用结合本市自然条件的树木花草，并适当配置泉、石、雕塑等景物"⟩
theorem rule_a6ecceefda9d_21 (e : Evidence) :
    review check_a6ecceefda9d_21 e = .supports ↔ e.scope check_a6ecceefda9d_21.lead = .yes ∧
      e.subject check_a6ecceefda9d_21.lead = .yes ∧ frameMatches check_a6ecceefda9d_21 e = .yes ∧ e.excepted = .no ∧
      found check_a6ecceefda9d_21 e true = true ∧ found check_a6ecceefda9d_21 e false = false :=
  support_iff check_a6ecceefda9d_21 e
example : tests check_a6ecceefda9d_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第十六条（节选）　对重点污染物排放总量超过市、县人民政府下达的总量控制指标或者已无环境承载力的工业园区，应当削减污染物排放量，生态环境主管部门暂停审批新增排放污染物的建设项目。
主语或事项与履行记录
-/
def check_6c695ef1562d_16 : Rule :=
  ⟨"对重点污染物排放总量超过市、县人民政府下达的总量控制指标或者已无环境承载力的工业园区，", .subject, "应当削减污染物排放量，生态环境主管部门暂停审批新增排放污染物的建设项目"⟩
theorem rule_6c695ef1562d_16 (e : Evidence) :
    review check_6c695ef1562d_16 e = .supports ↔ e.scope check_6c695ef1562d_16.lead = .yes ∧
      e.subject check_6c695ef1562d_16.lead = .yes ∧ frameMatches check_6c695ef1562d_16 e = .yes ∧ e.excepted = .no ∧
      found check_6c695ef1562d_16 e true = true ∧ found check_6c695ef1562d_16 e false = false :=
  support_iff check_6c695ef1562d_16 e
example : tests check_6c695ef1562d_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第十四条（节选）　基层工会聘任的工会劳动法律监督员应当在职工中民主推选产生，并报上一级工会备案。
主语或事项与履行记录
-/
def check_e02a24ca1f51_14 : Rule :=
  ⟨"基层工会聘任的工会劳动法律监督员", .subject, "应当在职工中民主推选产生，并报上一级工会备案"⟩
theorem rule_e02a24ca1f51_14 (e : Evidence) :
    review check_e02a24ca1f51_14 e = .supports ↔ e.scope check_e02a24ca1f51_14.lead = .yes ∧
      e.subject check_e02a24ca1f51_14.lead = .yes ∧ frameMatches check_e02a24ca1f51_14 e = .yes ∧ e.excepted = .no ∧
      found check_e02a24ca1f51_14 e true = true ∧ found check_e02a24ca1f51_14 e false = false :=
  support_iff check_e02a24ca1f51_14 e
example : tests check_e02a24ca1f51_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第十五条（节选）　工会劳动法律监督员应当熟悉劳动法律、法规和规章，具有履行职责所需的政策水平和工作能力，热心维护职工合法权益。
主语或事项与履行记录
-/
def check_e02a24ca1f51_15 : Rule :=
  ⟨"工会劳动法律监督员", .subject, "应当熟悉劳动法律、法规和规章，具有履行职责所需的政策水平和工作能力，热心维护职工合法权益"⟩
theorem rule_e02a24ca1f51_15 (e : Evidence) :
    review check_e02a24ca1f51_15 e = .supports ↔ e.scope check_e02a24ca1f51_15.lead = .yes ∧
      e.subject check_e02a24ca1f51_15.lead = .yes ∧ frameMatches check_e02a24ca1f51_15 e = .yes ∧ e.excepted = .no ∧
      found check_e02a24ca1f51_15 e true = true ∧ found check_e02a24ca1f51_15 e false = false :=
  support_iff check_e02a24ca1f51_15 e
example : tests check_e02a24ca1f51_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第六条（节选）　预拌混凝土、预拌砂浆和水泥制品生产企业生产预拌混凝土、预拌砂浆和水泥制品，应当使用散装水泥。
主语或事项与履行记录
-/
def check_1f655f44a267_6 : Rule :=
  ⟨"预拌混凝土、预拌砂浆和水泥制品生产企业生产预拌混凝土、预拌砂浆和水泥制品，", .subject, "应当使用散装水泥"⟩
theorem rule_1f655f44a267_6 (e : Evidence) :
    review check_1f655f44a267_6 e = .supports ↔ e.scope check_1f655f44a267_6.lead = .yes ∧
      e.subject check_1f655f44a267_6.lead = .yes ∧ frameMatches check_1f655f44a267_6 e = .yes ∧ e.excepted = .no ∧
      found check_1f655f44a267_6 e true = true ∧ found check_1f655f44a267_6 e false = false :=
  support_iff check_1f655f44a267_6 e
example : tests check_1f655f44a267_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第二十五条（节选）　驾驶、乘坐电动自行车应当佩戴安全头盔。
主语或事项与履行记录
-/
def check_fc47150c1b83_25 : Rule :=
  ⟨"驾驶、乘坐电动自行车", .subject, "应当佩戴安全头盔"⟩
theorem rule_fc47150c1b83_25 (e : Evidence) :
    review check_fc47150c1b83_25 e = .supports ↔ e.scope check_fc47150c1b83_25.lead = .yes ∧
      e.subject check_fc47150c1b83_25.lead = .yes ∧ frameMatches check_fc47150c1b83_25 e = .yes ∧ e.excepted = .no ∧
      found check_fc47150c1b83_25 e true = true ∧ found check_fc47150c1b83_25 e false = false :=
  support_iff check_fc47150c1b83_25 e
example : tests check_fc47150c1b83_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第二十条（节选）　运输粉煤灰的车辆、船舶应当配置防止扬尘、流失、渗漏以及其他符合环境保护和市容管理的设施。
主语或事项与履行记录
-/
def check_9c8449e245f8_20 : Rule :=
  ⟨"运输粉煤灰的车辆、船舶", .subject, "应当配置防止扬尘、流失、渗漏以及其他符合环境保护和市容管理的设施"⟩
theorem rule_9c8449e245f8_20 (e : Evidence) :
    review check_9c8449e245f8_20 e = .supports ↔ e.scope check_9c8449e245f8_20.lead = .yes ∧
      e.subject check_9c8449e245f8_20.lead = .yes ∧ frameMatches check_9c8449e245f8_20 e = .yes ∧ e.excepted = .no ∧
      found check_9c8449e245f8_20 e true = true ∧ found check_9c8449e245f8_20 e false = false :=
  support_iff check_9c8449e245f8_20 e
example : tests check_9c8449e245f8_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
