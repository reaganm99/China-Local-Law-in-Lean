import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第七条（节选）　经国务院批准的《总体规划》和依据《总体规划》编制的《详细规划》，是三清山风景名胜区保护、利用和管理的依据，必须严格执行。
主语或事项与履行记录
-/
def check_ecad950d4b36_7 : Rule :=
  ⟨"经国务院批准的《总体规划》和依据《总体规划》编制的《详细规划》，是三清山风景名胜区保护、利用和管理的依据，", .subject, "必须严格执行"⟩
theorem rule_ecad950d4b36_7 (e : Evidence) :
    review check_ecad950d4b36_7 e = .supports ↔ e.scope check_ecad950d4b36_7.lead = .yes ∧
      e.subject check_ecad950d4b36_7.lead = .yes ∧ frameMatches check_ecad950d4b36_7 e = .yes ∧ e.excepted = .no ∧
      found check_ecad950d4b36_7 e true = true ∧ found check_ecad950d4b36_7 e false = false :=
  support_iff check_ecad950d4b36_7 e
example : tests check_ecad950d4b36_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第二十条（节选）　井冈山风景名胜区以及外围保护地带内建设项目的选址、布局和建筑物的造型、色调、规模、组合、高度、体量，以及环境小品、标志标牌等设施，应当与自然景观、历史文化风貌相协调。
主语或事项与履行记录
-/
def check_764ab554921e_20 : Rule :=
  ⟨"井冈山风景名胜区以及外围保护地带内建设项目的选址、布局和建筑物的造型、色调、规模、组合、高度、体量，以及环境小品、标志标牌等设施，", .subject, "应当与自然景观、历史文化风貌相协调"⟩
theorem rule_764ab554921e_20 (e : Evidence) :
    review check_764ab554921e_20 e = .supports ↔ e.scope check_764ab554921e_20.lead = .yes ∧
      e.subject check_764ab554921e_20.lead = .yes ∧ frameMatches check_764ab554921e_20 e = .yes ∧ e.excepted = .no ∧
      found check_764ab554921e_20 e true = true ∧ found check_764ab554921e_20 e false = false :=
  support_iff check_764ab554921e_20 e
example : tests check_764ab554921e_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第八条（节选）　市场监督管理部门和有关主管部门以及消费者权益保护委员会（消费者协会），对日常监督管理工作中发现的以及用户、消费者和有关组织举报、投诉中反映的产品质量问题，应当根据各自的职责及时依法处理。
主语或事项与履行记录
-/
def check_4fa737f7272e_8 : Rule :=
  ⟨"市场监督管理部门和有关主管部门以及消费者权益保护委员会（消费者协会），对日常监督管理工作中发现的以及用户、消费者和有关组织举报、投诉中反映的产品质量问题，", .subject, "应当根据各自的职责及时依法处理"⟩
theorem rule_4fa737f7272e_8 (e : Evidence) :
    review check_4fa737f7272e_8 e = .supports ↔ e.scope check_4fa737f7272e_8.lead = .yes ∧
      e.subject check_4fa737f7272e_8.lead = .yes ∧ frameMatches check_4fa737f7272e_8 e = .yes ∧ e.excepted = .no ∧
      found check_4fa737f7272e_8 e true = true ∧ found check_4fa737f7272e_8 e false = false :=
  support_iff check_4fa737f7272e_8 e
example : tests check_4fa737f7272e_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第二十三条（节选）　常务委员会会议审议工作报告时，报告人及有关负责人应当到会听取意见，回答询问。
办理场合与履行记录
-/
def check_5b9d75f7c1e4_23 : Rule :=
  ⟨"常务委员会会议审议工作报告时，报告人及有关负责人", .event, "应当到会听取意见，回答询问"⟩
theorem rule_5b9d75f7c1e4_23 (e : Evidence) :
    review check_5b9d75f7c1e4_23 e = .supports ↔ e.scope check_5b9d75f7c1e4_23.lead = .yes ∧
      e.subject check_5b9d75f7c1e4_23.lead = .yes ∧ frameMatches check_5b9d75f7c1e4_23 e = .yes ∧ e.excepted = .no ∧
      found check_5b9d75f7c1e4_23 e true = true ∧ found check_5b9d75f7c1e4_23 e false = false :=
  support_iff check_5b9d75f7c1e4_23 e
example : tests check_5b9d75f7c1e4_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第十九条（节选）　企业工会主席人选按照工会基层组织有关规定推荐，应当具有与履行职责相应的文化程度、法律法规和生产经营管理知识，有较强的协调劳动关系和组织活动能力，热心为会员和职工服务。
主语或事项与履行记录
-/
def check_12f2dd1ceadb_19 : Rule :=
  ⟨"企业工会主席人选按照工会基层组织有关规定推荐，", .subject, "应当具有与履行职责相应的文化程度、法律法规和生产经营管理知识，有较强的协调劳动关系和组织活动能力，热心为会员和职工服务"⟩
theorem rule_12f2dd1ceadb_19 (e : Evidence) :
    review check_12f2dd1ceadb_19 e = .supports ↔ e.scope check_12f2dd1ceadb_19.lead = .yes ∧
      e.subject check_12f2dd1ceadb_19.lead = .yes ∧ frameMatches check_12f2dd1ceadb_19 e = .yes ∧ e.excepted = .no ∧
      found check_12f2dd1ceadb_19 e true = true ∧ found check_12f2dd1ceadb_19 e false = false :=
  support_iff check_12f2dd1ceadb_19 e
example : tests check_12f2dd1ceadb_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第二十二条（节选）　传统村落保护范围内的不可移动文物、传统建筑、历史环境要素，应当区分不同情况，采取相应措施，实行分类保护。
主语或事项与履行记录
-/
def check_ec49ceb88006_22 : Rule :=
  ⟨"传统村落保护范围内的不可移动文物、传统建筑、历史环境要素，", .subject, "应当区分不同情况，采取相应措施，实行分类保护"⟩
theorem rule_ec49ceb88006_22 (e : Evidence) :
    review check_ec49ceb88006_22 e = .supports ↔ e.scope check_ec49ceb88006_22.lead = .yes ∧
      e.subject check_ec49ceb88006_22.lead = .yes ∧ frameMatches check_ec49ceb88006_22 e = .yes ∧ e.excepted = .no ∧
      found check_ec49ceb88006_22 e true = true ∧ found check_ec49ceb88006_22 e false = false :=
  support_iff check_ec49ceb88006_22 e
example : tests check_ec49ceb88006_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第三条（节选）　公共文化服务应当坚持中国共产党领导，坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领，按照公益性、基本性、均等性、便利性的要求，建设城乡一体、区域均衡、人群均等的现代公共文化服务体系。
主语或事项与履行记录
-/
def check_4043d8a9983f_3 : Rule :=
  ⟨"公共文化服务", .subject, "应当坚持中国共产党领导，坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领，按照公益性、基本性、均等性、便利性的要求，建设城乡一体、区域均衡、人群均等的现代公共文化服务体系"⟩
theorem rule_4043d8a9983f_3 (e : Evidence) :
    review check_4043d8a9983f_3 e = .supports ↔ e.scope check_4043d8a9983f_3.lead = .yes ∧
      e.subject check_4043d8a9983f_3.lead = .yes ∧ frameMatches check_4043d8a9983f_3 e = .yes ∧ e.excepted = .no ∧
      found check_4043d8a9983f_3 e true = true ∧ found check_4043d8a9983f_3 e false = false :=
  support_iff check_4043d8a9983f_3 e
example : tests check_4043d8a9983f_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第二十九条（节选）　各级人民政府筹集建立的各项农业发展基金和农业技术推广专项资金，应当有一定比例用于农业机械新技术、新产品的推广，专款专用，并接受财政、审计部门的监督和审计。
主语或事项与履行记录
-/
def check_da1a1e9ed21e_29 : Rule :=
  ⟨"各级人民政府筹集建立的各项农业发展基金和农业技术推广专项资金，", .subject, "应当有一定比例用于农业机械新技术、新产品的推广，专款专用，并接受财政、审计部门的监督和审计"⟩
theorem rule_da1a1e9ed21e_29 (e : Evidence) :
    review check_da1a1e9ed21e_29 e = .supports ↔ e.scope check_da1a1e9ed21e_29.lead = .yes ∧
      e.subject check_da1a1e9ed21e_29.lead = .yes ∧ frameMatches check_da1a1e9ed21e_29 e = .yes ∧ e.excepted = .no ∧
      found check_da1a1e9ed21e_29 e true = true ∧ found check_da1a1e9ed21e_29 e false = false :=
  support_iff check_da1a1e9ed21e_29 e
example : tests check_da1a1e9ed21e_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第四十七条（节选）　跨行政区域的农业生态环境污染防治工作，由有关人民政府协商解决，协商不成的应当报共同上一级人民政府协调解决。
主语或事项与履行记录
-/
def check_9daca2d18a89_47 : Rule :=
  ⟨"跨行政区域的农业生态环境污染防治工作，由有关人民政府协商解决，协商不成的", .subject, "应当报共同上一级人民政府协调解决"⟩
theorem rule_9daca2d18a89_47 (e : Evidence) :
    review check_9daca2d18a89_47 e = .supports ↔ e.scope check_9daca2d18a89_47.lead = .yes ∧
      e.subject check_9daca2d18a89_47.lead = .yes ∧ frameMatches check_9daca2d18a89_47 e = .yes ∧ e.excepted = .no ∧
      found check_9daca2d18a89_47 e true = true ∧ found check_9daca2d18a89_47 e false = false :=
  support_iff check_9daca2d18a89_47 e
example : tests check_9daca2d18a89_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第十条（节选）　相邻村村民共同直接受益的筹资筹劳项目，应当由受益村协商、乡镇人民政府协调，按照分村议事、联合申报、分村管理资金和劳务的办法实施。
主语或事项与履行记录
-/
def check_56059db365a8_10 : Rule :=
  ⟨"相邻村村民共同直接受益的筹资筹劳项目，", .subject, "应当由受益村协商、乡镇人民政府协调，按照分村议事、联合申报、分村管理资金和劳务的办法实施"⟩
theorem rule_56059db365a8_10 (e : Evidence) :
    review check_56059db365a8_10 e = .supports ↔ e.scope check_56059db365a8_10.lead = .yes ∧
      e.subject check_56059db365a8_10.lead = .yes ∧ frameMatches check_56059db365a8_10 e = .yes ∧ e.excepted = .no ∧
      found check_56059db365a8_10 e true = true ∧ found check_56059db365a8_10 e false = false :=
  support_iff check_56059db365a8_10 e
example : tests check_56059db365a8_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第十三条（节选）　筹资筹劳事项筹集的资金以及政府的奖励和补助资金，应当单独设立账户、单独核算、专款专用。
主语或事项与履行记录
-/
def check_56059db365a8_13 : Rule :=
  ⟨"筹资筹劳事项筹集的资金以及政府的奖励和补助资金，", .subject, "应当单独设立账户、单独核算、专款专用"⟩
theorem rule_56059db365a8_13 (e : Evidence) :
    review check_56059db365a8_13 e = .supports ↔ e.scope check_56059db365a8_13.lead = .yes ∧
      e.subject check_56059db365a8_13.lead = .yes ∧ frameMatches check_56059db365a8_13 e = .yes ∧ e.excepted = .no ∧
      found check_56059db365a8_13 e true = true ∧ found check_56059db365a8_13 e false = false :=
  support_iff check_56059db365a8_13 e
example : tests check_56059db365a8_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第五条（节选）　从事出版活动，应当将社会效益放在首位，实现社会效益与经济效益相结合。
主语或事项与履行记录
-/
def check_246ea1019564_5 : Rule :=
  ⟨"从事出版活动，", .subject, "应当将社会效益放在首位，实现社会效益与经济效益相结合"⟩
theorem rule_246ea1019564_5 (e : Evidence) :
    review check_246ea1019564_5 e = .supports ↔ e.scope check_246ea1019564_5.lead = .yes ∧
      e.subject check_246ea1019564_5.lead = .yes ∧ frameMatches check_246ea1019564_5 e = .yes ∧ e.excepted = .no ∧
      found check_246ea1019564_5 e true = true ∧ found check_246ea1019564_5 e false = false :=
  support_iff check_246ea1019564_5 e
example : tests check_246ea1019564_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第二十条（节选）　印刷或者复制企业接受委托印刷或者复制出版物，应当按照《印刷业管理条例》《音像制品管理条例》的规定验证委托单位提供的有关文书。
主语或事项与履行记录
-/
def check_246ea1019564_20 : Rule :=
  ⟨"印刷或者复制企业接受委托印刷或者复制出版物，", .subject, "应当按照《印刷业管理条例》《音像制品管理条例》的规定验证委托单位提供的有关文书"⟩
theorem rule_246ea1019564_20 (e : Evidence) :
    review check_246ea1019564_20 e = .supports ↔ e.scope check_246ea1019564_20.lead = .yes ∧
      e.subject check_246ea1019564_20.lead = .yes ∧ frameMatches check_246ea1019564_20 e = .yes ∧ e.excepted = .no ∧
      found check_246ea1019564_20 e true = true ∧ found check_246ea1019564_20 e false = false :=
  support_iff check_246ea1019564_20 e
example : tests check_246ea1019564_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第四十五条（节选）　在诉讼中，医患双方当事人对鉴定意见有异议的，经人民法院依法通知，鉴定人应当出庭作证。
前件与履行记录
-/
def check_6bc161365c4e_45 : Rule :=
  ⟨"在诉讼中，医患双方当事人对鉴定意见有异议的，经人民法院依法通知，鉴定人", .condition, "应当出庭作证"⟩
theorem rule_6bc161365c4e_45 (e : Evidence) :
    review check_6bc161365c4e_45 e = .supports ↔ e.scope check_6bc161365c4e_45.lead = .yes ∧
      e.subject check_6bc161365c4e_45.lead = .yes ∧ frameMatches check_6bc161365c4e_45 e = .yes ∧ e.excepted = .no ∧
      found check_6bc161365c4e_45 e true = true ∧ found check_6bc161365c4e_45 e false = false :=
  support_iff check_6bc161365c4e_45 e
example : tests check_6bc161365c4e_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第二十五条（节选）　向个体工商户、私营企业收费，应当使用省级以上人民政府财政部门统一印制或者监制的收费票据。
主语或事项与履行记录
-/
def check_68b5880eb965_25 : Rule :=
  ⟨"向个体工商户、私营企业收费，", .subject, "应当使用省级以上人民政府财政部门统一印制或者监制的收费票据"⟩
theorem rule_68b5880eb965_25 (e : Evidence) :
    review check_68b5880eb965_25 e = .supports ↔ e.scope check_68b5880eb965_25.lead = .yes ∧
      e.subject check_68b5880eb965_25.lead = .yes ∧ frameMatches check_68b5880eb965_25 e = .yes ∧ e.excepted = .no ∧
      found check_68b5880eb965_25 e true = true ∧ found check_68b5880eb965_25 e false = false :=
  support_iff check_68b5880eb965_25 e
example : tests check_68b5880eb965_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第十六条（节选）　划分选区，应当从实际出发，因地制宜，便于选举的组织工作和选民参加选举活动，便于选民了解代表和代表联系选民。
主语或事项与履行记录
-/
def check_a29e12877af3_16 : Rule :=
  ⟨"划分选区，", .subject, "应当从实际出发，因地制宜，便于选举的组织工作和选民参加选举活动，便于选民了解代表和代表联系选民"⟩
theorem rule_a29e12877af3_16 (e : Evidence) :
    review check_a29e12877af3_16 e = .supports ↔ e.scope check_a29e12877af3_16.lead = .yes ∧
      e.subject check_a29e12877af3_16.lead = .yes ∧ frameMatches check_a29e12877af3_16 e = .yes ∧ e.excepted = .no ∧
      found check_a29e12877af3_16 e true = true ∧ found check_a29e12877af3_16 e false = false :=
  support_iff check_a29e12877af3_16 e
example : tests check_a29e12877af3_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2
原文节选
第三条（节选）　各级人民代表大会常务委员会讨论、决定重大事项，应当坚持中国共产党的领导，充分发扬民主，严格依法办事，维护国家和群众的根本利益。
主语或事项与履行记录
-/
def check_fb2e093ab1c9_3 : Rule :=
  ⟨"各级人民代表大会常务委员会讨论、决定重大事项，", .subject, "应当坚持中国共产党的领导，充分发扬民主，严格依法办事，维护国家和群众的根本利益"⟩
theorem rule_fb2e093ab1c9_3 (e : Evidence) :
    review check_fb2e093ab1c9_3 e = .supports ↔ e.scope check_fb2e093ab1c9_3.lead = .yes ∧
      e.subject check_fb2e093ab1c9_3.lead = .yes ∧ frameMatches check_fb2e093ab1c9_3 e = .yes ∧ e.excepted = .no ∧
      found check_fb2e093ab1c9_3 e true = true ∧ found check_fb2e093ab1c9_3 e false = false :=
  support_iff check_fb2e093ab1c9_3 e
example : tests check_fb2e093ab1c9_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第十六条（节选）　上市商品应当按商品种类划分不同的经营区域。
主语或事项与履行记录
-/
def check_7380a93e5b7d_16 : Rule :=
  ⟨"上市商品", .subject, "应当按商品种类划分不同的经营区域"⟩
theorem rule_7380a93e5b7d_16 (e : Evidence) :
    review check_7380a93e5b7d_16 e = .supports ↔ e.scope check_7380a93e5b7d_16.lead = .yes ∧
      e.subject check_7380a93e5b7d_16.lead = .yes ∧ frameMatches check_7380a93e5b7d_16 e = .yes ∧ e.excepted = .no ∧
      found check_7380a93e5b7d_16 e true = true ∧ found check_7380a93e5b7d_16 e false = false :=
  support_iff check_7380a93e5b7d_16 e
example : tests check_7380a93e5b7d_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第二十五条（节选）　城市和镇控制性详细规划的编制、审批和修改，应当同时适用《江西省城市和镇控制性详细规划管理条例》的规定。
主语或事项与履行记录
-/
def check_e1b3cf9d3cad_25 : Rule :=
  ⟨"城市和镇控制性详细规划的编制、审批和修改，", .subject, "应当同时适用《江西省城市和镇控制性详细规划管理条例》的规定"⟩
theorem rule_e1b3cf9d3cad_25 (e : Evidence) :
    review check_e1b3cf9d3cad_25 e = .supports ↔ e.scope check_e1b3cf9d3cad_25.lead = .yes ∧
      e.subject check_e1b3cf9d3cad_25.lead = .yes ∧ frameMatches check_e1b3cf9d3cad_25 e = .yes ∧ e.excepted = .no ∧
      found check_e1b3cf9d3cad_25 e true = true ∧ found check_e1b3cf9d3cad_25 e false = false :=
  support_iff check_e1b3cf9d3cad_25 e
example : tests check_e1b3cf9d3cad_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第三十二条（节选）　人民政府土地主管部门、房产主管部门在办理土地和房产权属登记发证工作中，应当联合办公，联合调查丈量，统一收费，方便当事人。
主语或事项与履行记录
-/
def check_0a05f7f7fd9a_32 : Rule :=
  ⟨"人民政府土地主管部门、房产主管部门在办理土地和房产权属登记发证工作中，", .subject, "应当联合办公，联合调查丈量，统一收费，方便当事人"⟩
theorem rule_0a05f7f7fd9a_32 (e : Evidence) :
    review check_0a05f7f7fd9a_32 e = .supports ↔ e.scope check_0a05f7f7fd9a_32.lead = .yes ∧
      e.subject check_0a05f7f7fd9a_32.lead = .yes ∧ frameMatches check_0a05f7f7fd9a_32 e = .yes ∧ e.excepted = .no ∧
      found check_0a05f7f7fd9a_32 e true = true ∧ found check_0a05f7f7fd9a_32 e false = false :=
  support_iff check_0a05f7f7fd9a_32 e
example : tests check_0a05f7f7fd9a_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第二十三条（节选）　实施城镇老旧小区改造，应当重点改造燃气、给排水、供电、通信等老化管线管道，支持有条件的楼栋加装电梯，开展节能综合改造，完善小区及周边养老托育服务、绿化、照明、停车充电、体育健身、无障碍环境等设施，健全物业管理机制，推进相邻小区及周边地区联动改造和完整社区建设，加强设施共建共享。
主语或事项与履行记录
-/
def check_17ff11528cde_23 : Rule :=
  ⟨"实施城镇老旧小区改造，", .subject, "应当重点改造燃气、给排水、供电、通信等老化管线管道，支持有条件的楼栋加装电梯，开展节能综合改造，完善小区及周边养老托育服务、绿化、照明、停车充电、体育健身、无障碍环境等设施，健全物业管理机制，推进相邻小区及周边地区联动改造和完整社区建设，加强设施共建共享"⟩
theorem rule_17ff11528cde_23 (e : Evidence) :
    review check_17ff11528cde_23 e = .supports ↔ e.scope check_17ff11528cde_23.lead = .yes ∧
      e.subject check_17ff11528cde_23.lead = .yes ∧ frameMatches check_17ff11528cde_23 e = .yes ∧ e.excepted = .no ∧
      found check_17ff11528cde_23 e true = true ∧ found check_17ff11528cde_23 e false = false :=
  support_iff check_17ff11528cde_23 e
set_option maxRecDepth 4096 in
example : tests check_17ff11528cde_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第三条（节选）　大气污染防治，应当以改善大气环境质量为目标，坚持源头治理、规划先行，突出重点、综合防治，政府主导、全民参与，协同控制、损害担责的原则。
主语或事项与履行记录
-/
def check_22c0a992b1de_3 : Rule :=
  ⟨"大气污染防治，", .subject, "应当以改善大气环境质量为目标，坚持源头治理、规划先行，突出重点、综合防治，政府主导、全民参与，协同控制、损害担责的原则"⟩
theorem rule_22c0a992b1de_3 (e : Evidence) :
    review check_22c0a992b1de_3 e = .supports ↔ e.scope check_22c0a992b1de_3.lead = .yes ∧
      e.subject check_22c0a992b1de_3.lead = .yes ∧ frameMatches check_22c0a992b1de_3 e = .yes ∧ e.excepted = .no ∧
      found check_22c0a992b1de_3 e true = true ∧ found check_22c0a992b1de_3 e false = false :=
  support_iff check_22c0a992b1de_3 e
example : tests check_22c0a992b1de_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第五十五条（节选）　设区的市人民政府应当将重点大气污染物排放总量控制指标分解落实到县（市、区）人民政府。
主语或事项与履行记录
-/
def check_22c0a992b1de_55 : Rule :=
  ⟨"设区的市人民政府", .subject, "应当将重点大气污染物排放总量控制指标分解落实到县（市、区）人民政府"⟩
theorem rule_22c0a992b1de_55 (e : Evidence) :
    review check_22c0a992b1de_55 e = .supports ↔ e.scope check_22c0a992b1de_55.lead = .yes ∧
      e.subject check_22c0a992b1de_55.lead = .yes ∧ frameMatches check_22c0a992b1de_55 e = .yes ∧ e.excepted = .no ∧
      found check_22c0a992b1de_55 e true = true ∧ found check_22c0a992b1de_55 e false = false :=
  support_iff check_22c0a992b1de_55 e
example : tests check_22c0a992b1de_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第十四条（节选）　运动会、博览会、演唱会、庆典活动等的解说，展览馆、博物馆、纪念馆、科技馆等的讲解应当以普通话为基本服务用语。
主语或事项与履行记录
-/
def check_5347b250296c_14 : Rule :=
  ⟨"运动会、博览会、演唱会、庆典活动等的解说，展览馆、博物馆、纪念馆、科技馆等的讲解", .subject, "应当以普通话为基本服务用语"⟩
theorem rule_5347b250296c_14 (e : Evidence) :
    review check_5347b250296c_14 e = .supports ↔ e.scope check_5347b250296c_14.lead = .yes ∧
      e.subject check_5347b250296c_14.lead = .yes ∧ frameMatches check_5347b250296c_14 e = .yes ∧ e.excepted = .no ∧
      found check_5347b250296c_14 e true = true ∧ found check_5347b250296c_14 e false = false :=
  support_iff check_5347b250296c_14 e
example : tests check_5347b250296c_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第十条（节选）　副主任、委员正式候选人数应当比应选人数多一至二人。
主语或事项与履行记录
-/
def check_cd1eb8dfc463_10 : Rule :=
  ⟨"副主任、委员正式候选人数", .subject, "应当比应选人数多一至二人"⟩
theorem rule_cd1eb8dfc463_10 (e : Evidence) :
    review check_cd1eb8dfc463_10 e = .supports ↔ e.scope check_cd1eb8dfc463_10.lead = .yes ∧
      e.subject check_cd1eb8dfc463_10.lead = .yes ∧ frameMatches check_cd1eb8dfc463_10 e = .yes ∧ e.excepted = .no ∧
      found check_cd1eb8dfc463_10 e true = true ∧ found check_cd1eb8dfc463_10 e false = false :=
  support_iff check_cd1eb8dfc463_10 e
example : tests check_cd1eb8dfc463_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第十四条（节选）　妇女联合会应当畅通诉求表达渠道，倾听妇女意见，反映妇女诉求。
主语或事项与履行记录
-/
def check_59500a935225_14 : Rule :=
  ⟨"妇女联合会", .subject, "应当畅通诉求表达渠道，倾听妇女意见，反映妇女诉求"⟩
theorem rule_59500a935225_14 (e : Evidence) :
    review check_59500a935225_14 e = .supports ↔ e.scope check_59500a935225_14.lead = .yes ∧
      e.subject check_59500a935225_14.lead = .yes ∧ frameMatches check_59500a935225_14 e = .yes ∧ e.excepted = .no ∧
      found check_59500a935225_14 e true = true ∧ found check_59500a935225_14 e false = false :=
  support_iff check_59500a935225_14 e
example : tests check_59500a935225_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第二十六条（节选）　公司工会主席、副主席应当分别作为董事会、监事会中职工代表的候选人。
主语或事项与履行记录
-/
def check_3d0fd4af6e80_26 : Rule :=
  ⟨"公司工会主席、副主席", .subject, "应当分别作为董事会、监事会中职工代表的候选人"⟩
theorem rule_3d0fd4af6e80_26 (e : Evidence) :
    review check_3d0fd4af6e80_26 e = .supports ↔ e.scope check_3d0fd4af6e80_26.lead = .yes ∧
      e.subject check_3d0fd4af6e80_26.lead = .yes ∧ frameMatches check_3d0fd4af6e80_26 e = .yes ∧ e.excepted = .no ∧
      found check_3d0fd4af6e80_26 e true = true ∧ found check_3d0fd4af6e80_26 e false = false :=
  support_iff check_3d0fd4af6e80_26 e
example : tests check_3d0fd4af6e80_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第四十六条（节选）　县级以上人民政府民政部门以及乡（镇）人民政府、街道办事处应当依托社会救助站（点）、社区服务中心、慈善超市等设施，推进城乡基层慈善综合服务平台建设，帮助慈善组织等社会力量与困难群众进行对接，为慈善捐赠以及其他慈善活动创造条件。
主语或事项与履行记录
-/
def check_b7594f51f245_46 : Rule :=
  ⟨"县级以上人民政府民政部门以及乡（镇）人民政府、街道办事处", .subject, "应当依托社会救助站（点）、社区服务中心、慈善超市等设施，推进城乡基层慈善综合服务平台建设，帮助慈善组织等社会力量与困难群众进行对接，为慈善捐赠以及其他慈善活动创造条件"⟩
theorem rule_b7594f51f245_46 (e : Evidence) :
    review check_b7594f51f245_46 e = .supports ↔ e.scope check_b7594f51f245_46.lead = .yes ∧
      e.subject check_b7594f51f245_46.lead = .yes ∧ frameMatches check_b7594f51f245_46 e = .yes ∧ e.excepted = .no ∧
      found check_b7594f51f245_46 e true = true ∧ found check_b7594f51f245_46 e false = false :=
  support_iff check_b7594f51f245_46 e
example : tests check_b7594f51f245_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文节选
第十条（节选）　村民会议制定或者修改的村民自治章程、村规民约，应当报乡、民族乡、镇的人民政府备案。
主语或事项与履行记录
-/
def check_a76189e16ff2_10 : Rule :=
  ⟨"村民会议制定或者修改的村民自治章程、村规民约，", .subject, "应当报乡、民族乡、镇的人民政府备案"⟩
theorem rule_a76189e16ff2_10 (e : Evidence) :
    review check_a76189e16ff2_10 e = .supports ↔ e.scope check_a76189e16ff2_10.lead = .yes ∧
      e.subject check_a76189e16ff2_10.lead = .yes ∧ frameMatches check_a76189e16ff2_10 e = .yes ∧ e.excepted = .no ∧
      found check_a76189e16ff2_10 e true = true ∧ found check_a76189e16ff2_10 e false = false :=
  support_iff check_a76189e16ff2_10 e
example : tests check_a76189e16ff2_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文节选
第十四条（节选）　村民会议或者村民代表会议讨论决定的事项，应当形成书面记录并妥善保管。
主语或事项与履行记录
-/
def check_a76189e16ff2_14 : Rule :=
  ⟨"村民会议或者村民代表会议讨论决定的事项，", .subject, "应当形成书面记录并妥善保管"⟩
theorem rule_a76189e16ff2_14 (e : Evidence) :
    review check_a76189e16ff2_14 e = .supports ↔ e.scope check_a76189e16ff2_14.lead = .yes ∧
      e.subject check_a76189e16ff2_14.lead = .yes ∧ frameMatches check_a76189e16ff2_14 e = .yes ∧ e.excepted = .no ∧
      found check_a76189e16ff2_14 e true = true ∧ found check_a76189e16ff2_14 e false = false :=
  support_iff check_a76189e16ff2_14 e
example : tests check_a76189e16ff2_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第二十八条（节选）　监督检查人员在进行煤炭行政执法监督检查时应当出示行政执法证件。
办理场合与履行记录
-/
def check_837e4969f6ce_28 : Rule :=
  ⟨"监督检查人员在进行煤炭行政执法监督检查时", .event, "应当出示行政执法证件"⟩
theorem rule_837e4969f6ce_28 (e : Evidence) :
    review check_837e4969f6ce_28 e = .supports ↔ e.scope check_837e4969f6ce_28.lead = .yes ∧
      e.subject check_837e4969f6ce_28.lead = .yes ∧ frameMatches check_837e4969f6ce_28 e = .yes ∧ e.excepted = .no ∧
      found check_837e4969f6ce_28 e true = true ∧ found check_837e4969f6ce_28 e false = false :=
  support_iff check_837e4969f6ce_28 e
example : tests check_837e4969f6ce_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第三条（节选）　老年人应当遵纪守法，履行法律规定的各项义务。
主语或事项与履行记录
-/
def check_a0a3e8b3a550_3 : Rule :=
  ⟨"老年人", .subject, "应当遵纪守法，履行法律规定的各项义务"⟩
theorem rule_a0a3e8b3a550_3 (e : Evidence) :
    review check_a0a3e8b3a550_3 e = .supports ↔ e.scope check_a0a3e8b3a550_3.lead = .yes ∧
      e.subject check_a0a3e8b3a550_3.lead = .yes ∧ frameMatches check_a0a3e8b3a550_3 e = .yes ∧ e.excepted = .no ∧
      found check_a0a3e8b3a550_3 e true = true ∧ found check_a0a3e8b3a550_3 e false = false :=
  support_iff check_a0a3e8b3a550_3 e
example : tests check_a0a3e8b3a550_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第十条（节选）　以国家机关、社会团体、企业事业单位的名义组织或者参加集会、游行、示威，申请书必须经本单位负责人签名并加盖单位公章。
主语或事项与履行记录
-/
def check_406dceff1c4c_10 : Rule :=
  ⟨"以国家机关、社会团体、企业事业单位的名义组织或者参加集会、游行、示威，申请书", .subject, "必须经本单位负责人签名并加盖单位公章"⟩
theorem rule_406dceff1c4c_10 (e : Evidence) :
    review check_406dceff1c4c_10 e = .supports ↔ e.scope check_406dceff1c4c_10.lead = .yes ∧
      e.subject check_406dceff1c4c_10.lead = .yes ∧ frameMatches check_406dceff1c4c_10 e = .yes ∧ e.excepted = .no ∧
      found check_406dceff1c4c_10 e true = true ∧ found check_406dceff1c4c_10 e false = false :=
  support_iff check_406dceff1c4c_10 e
example : tests check_406dceff1c4c_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第九条（节选）　审计人员执行审计业务，应当具备与其从事的审计工作相适应的专业知识和业务能力。
主语或事项与履行记录
-/
def check_b27ad4300a79_9 : Rule :=
  ⟨"审计人员执行审计业务，", .subject, "应当具备与其从事的审计工作相适应的专业知识和业务能力"⟩
theorem rule_b27ad4300a79_9 (e : Evidence) :
    review check_b27ad4300a79_9 e = .supports ↔ e.scope check_b27ad4300a79_9.lead = .yes ∧
      e.subject check_b27ad4300a79_9.lead = .yes ∧ frameMatches check_b27ad4300a79_9 e = .yes ∧ e.excepted = .no ∧
      found check_b27ad4300a79_9 e true = true ∧ found check_b27ad4300a79_9 e false = false :=
  support_iff check_b27ad4300a79_9 e
example : tests check_b27ad4300a79_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第十四条（节选）　对受理的山林权属争议，应当先行调解。
主语或事项与履行记录
-/
def check_a044e6e804ab_14 : Rule :=
  ⟨"对受理的山林权属争议，", .subject, "应当先行调解"⟩
theorem rule_a044e6e804ab_14 (e : Evidence) :
    review check_a044e6e804ab_14 e = .supports ↔ e.scope check_a044e6e804ab_14.lead = .yes ∧
      e.subject check_a044e6e804ab_14.lead = .yes ∧ frameMatches check_a044e6e804ab_14 e = .yes ∧ e.excepted = .no ∧
      found check_a044e6e804ab_14 e true = true ∧ found check_a044e6e804ab_14 e false = false :=
  support_iff check_a044e6e804ab_14 e
example : tests check_a044e6e804ab_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第二十五条（节选）　广播电台、电视台应当按国家规定的节目设置范围开办节目。
主语或事项与履行记录
-/
def check_3c7c0a43d31e_25 : Rule :=
  ⟨"广播电台、电视台", .subject, "应当按国家规定的节目设置范围开办节目"⟩
theorem rule_3c7c0a43d31e_25 (e : Evidence) :
    review check_3c7c0a43d31e_25 e = .supports ↔ e.scope check_3c7c0a43d31e_25.lead = .yes ∧
      e.subject check_3c7c0a43d31e_25.lead = .yes ∧ frameMatches check_3c7c0a43d31e_25 e = .yes ∧ e.excepted = .no ∧
      found check_3c7c0a43d31e_25 e true = true ∧ found check_3c7c0a43d31e_25 e false = false :=
  support_iff check_3c7c0a43d31e_25 e
example : tests check_3c7c0a43d31e_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第九条（节选）　开发区用地应当纳入所在地市、县（市、区）用地统一供应管理，依据开发区控制性详细规划，合理确定用地结构。
主语或事项与履行记录
-/
def check_6acfc96cd556_9 : Rule :=
  ⟨"开发区用地", .subject, "应当纳入所在地市、县（市、区）用地统一供应管理，依据开发区控制性详细规划，合理确定用地结构"⟩
theorem rule_6acfc96cd556_9 (e : Evidence) :
    review check_6acfc96cd556_9 e = .supports ↔ e.scope check_6acfc96cd556_9.lead = .yes ∧
      e.subject check_6acfc96cd556_9.lead = .yes ∧ frameMatches check_6acfc96cd556_9 e = .yes ∧ e.excepted = .no ∧
      found check_6acfc96cd556_9 e true = true ∧ found check_6acfc96cd556_9 e false = false :=
  support_iff check_6acfc96cd556_9 e
example : tests check_6acfc96cd556_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第六条（节选）　各级人民政府在征兵工作中，必须坚决执行征兵命令，严格掌握标准条件，保证新兵质量。
主语或事项与履行记录
-/
def check_b1f4b07838ae_6 : Rule :=
  ⟨"各级人民政府在征兵工作中，", .subject, "必须坚决执行征兵命令，严格掌握标准条件，保证新兵质量"⟩
theorem rule_b1f4b07838ae_6 (e : Evidence) :
    review check_b1f4b07838ae_6 e = .supports ↔ e.scope check_b1f4b07838ae_6.lead = .yes ∧
      e.subject check_b1f4b07838ae_6.lead = .yes ∧ frameMatches check_b1f4b07838ae_6 e = .yes ∧ e.excepted = .no ∧
      found check_b1f4b07838ae_6 e true = true ∧ found check_b1f4b07838ae_6 e false = false :=
  support_iff check_b1f4b07838ae_6 e
example : tests check_b1f4b07838ae_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第二十条（节选）　户外广告的登记编号应当与户外广告同时发布。
主语或事项与履行记录
-/
def check_c1007b3c4dc5_20 : Rule :=
  ⟨"户外广告的登记编号", .subject, "应当与户外广告同时发布"⟩
theorem rule_c1007b3c4dc5_20 (e : Evidence) :
    review check_c1007b3c4dc5_20 e = .supports ↔ e.scope check_c1007b3c4dc5_20.lead = .yes ∧
      e.subject check_c1007b3c4dc5_20.lead = .yes ∧ frameMatches check_c1007b3c4dc5_20 e = .yes ∧ e.excepted = .no ∧
      found check_c1007b3c4dc5_20 e true = true ∧ found check_c1007b3c4dc5_20 e false = false :=
  support_iff check_c1007b3c4dc5_20 e
example : tests check_c1007b3c4dc5_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第二十三条（节选）　抗旱用水应当以可供水资源量为基础，按照先生活、后生产，先地表、后地下，先节水、后调水的原则，实行科学调度。
主语或事项与履行记录
-/
def check_71cb889bf1d7_23 : Rule :=
  ⟨"抗旱用水", .subject, "应当以可供水资源量为基础，按照先生活、后生产，先地表、后地下，先节水、后调水的原则，实行科学调度"⟩
theorem rule_71cb889bf1d7_23 (e : Evidence) :
    review check_71cb889bf1d7_23 e = .supports ↔ e.scope check_71cb889bf1d7_23.lead = .yes ∧
      e.subject check_71cb889bf1d7_23.lead = .yes ∧ frameMatches check_71cb889bf1d7_23 e = .yes ∧ e.excepted = .no ∧
      found check_71cb889bf1d7_23 e true = true ∧ found check_71cb889bf1d7_23 e false = false :=
  support_iff check_71cb889bf1d7_23 e
example : tests check_71cb889bf1d7_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第十条（节选）　建设工程质量监督机构提交的建设工程质量监督报告中，应当包含无障碍设施建设的内容。
主语或事项与履行记录
-/
def check_5a223fca4f85_10 : Rule :=
  ⟨"建设工程质量监督机构提交的建设工程质量监督报告中，", .subject, "应当包含无障碍设施建设的内容"⟩
theorem rule_5a223fca4f85_10 (e : Evidence) :
    review check_5a223fca4f85_10 e = .supports ↔ e.scope check_5a223fca4f85_10.lead = .yes ∧
      e.subject check_5a223fca4f85_10.lead = .yes ∧ frameMatches check_5a223fca4f85_10 e = .yes ∧ e.excepted = .no ∧
      found check_5a223fca4f85_10 e true = true ∧ found check_5a223fca4f85_10 e false = false :=
  support_iff check_5a223fca4f85_10 e
example : tests check_5a223fca4f85_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第二十九条（节选）　残疾人、老年人等有无障碍需求的社会成员享受无障碍环境便利，应当按需、合理使用无障碍设施，自觉遵守公序良俗。
主语或事项与履行记录
-/
def check_5a223fca4f85_29 : Rule :=
  ⟨"残疾人、老年人等有无障碍需求的社会成员享受无障碍环境便利，", .subject, "应当按需、合理使用无障碍设施，自觉遵守公序良俗"⟩
theorem rule_5a223fca4f85_29 (e : Evidence) :
    review check_5a223fca4f85_29 e = .supports ↔ e.scope check_5a223fca4f85_29.lead = .yes ∧
      e.subject check_5a223fca4f85_29.lead = .yes ∧ frameMatches check_5a223fca4f85_29 e = .yes ∧ e.excepted = .no ∧
      found check_5a223fca4f85_29 e true = true ∧ found check_5a223fca4f85_29 e false = false :=
  support_iff check_5a223fca4f85_29 e
example : tests check_5a223fca4f85_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第四十五条（节选）　辖区有村民委员会的街道办事处，在村民委员会选举中履行本办法规定的应当由乡、民族乡、镇人民政府履行的职责。
主语或事项与履行记录
-/
def check_996a48c15d98_45 : Rule :=
  ⟨"辖区有村民委员会的街道办事处，在村民委员会选举中履行本办法规定的", .subject, "应当由乡、民族乡、镇人民政府履行的职责"⟩
theorem rule_996a48c15d98_45 (e : Evidence) :
    review check_996a48c15d98_45 e = .supports ↔ e.scope check_996a48c15d98_45.lead = .yes ∧
      e.subject check_996a48c15d98_45.lead = .yes ∧ frameMatches check_996a48c15d98_45 e = .yes ∧ e.excepted = .no ∧
      found check_996a48c15d98_45 e true = true ∧ found check_996a48c15d98_45 e false = false :=
  support_iff check_996a48c15d98_45 e
example : tests check_996a48c15d98_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第四条（节选）　村镇规划建设管理，应当坚持科学规划，合理布局，节约用地，保护耕地，因地制宜，量力而行的原则，实现社会效益、环境效益和经济效益的统一。
主语或事项与履行记录
-/
def check_c1bc5351dba3_4 : Rule :=
  ⟨"村镇规划建设管理，", .subject, "应当坚持科学规划，合理布局，节约用地，保护耕地，因地制宜，量力而行的原则，实现社会效益、环境效益和经济效益的统一"⟩
theorem rule_c1bc5351dba3_4 (e : Evidence) :
    review check_c1bc5351dba3_4 e = .supports ↔ e.scope check_c1bc5351dba3_4.lead = .yes ∧
      e.subject check_c1bc5351dba3_4.lead = .yes ∧ frameMatches check_c1bc5351dba3_4 e = .yes ∧ e.excepted = .no ∧
      found check_c1bc5351dba3_4 e true = true ∧ found check_c1bc5351dba3_4 e false = false :=
  support_iff check_c1bc5351dba3_4 e
example : tests check_c1bc5351dba3_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第三十三条（节选）　档案馆向社会提供利用的档案，应当逐步实现以数字、缩微以及其他形式的档案复制件代替原件。
主语或事项与履行记录
-/
def check_df63097d177b_33 : Rule :=
  ⟨"档案馆向社会提供利用的档案，", .subject, "应当逐步实现以数字、缩微以及其他形式的档案复制件代替原件"⟩
theorem rule_df63097d177b_33 (e : Evidence) :
    review check_df63097d177b_33 e = .supports ↔ e.scope check_df63097d177b_33.lead = .yes ∧
      e.subject check_df63097d177b_33.lead = .yes ∧ frameMatches check_df63097d177b_33 e = .yes ∧ e.excepted = .no ∧
      found check_df63097d177b_33 e true = true ∧ found check_df63097d177b_33 e false = false :=
  support_iff check_df63097d177b_33 e
example : tests check_df63097d177b_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第二十五条（节选）　国有、集体森林资源的转让，其转让金应当以森林资源资产评估价值为基准。
主语或事项与履行记录
-/
def check_9b197cccc512_25 : Rule :=
  ⟨"国有、集体森林资源的转让，其转让金", .subject, "应当以森林资源资产评估价值为基准"⟩
theorem rule_9b197cccc512_25 (e : Evidence) :
    review check_9b197cccc512_25 e = .supports ↔ e.scope check_9b197cccc512_25.lead = .yes ∧
      e.subject check_9b197cccc512_25.lead = .yes ∧ frameMatches check_9b197cccc512_25 e = .yes ∧ e.excepted = .no ∧
      found check_9b197cccc512_25 e true = true ∧ found check_9b197cccc512_25 e false = false :=
  support_iff check_9b197cccc512_25 e
example : tests check_9b197cccc512_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第四十二条（节选）　武夷山国家公园所在地县级以上人民政府应当依托当地生态优势，结合乡村振兴示范建设，制定与武夷山国家公园保护目标相协调的产业发展政策，推动武夷山国家公园生态产品认证，指导和扶持武夷山国家公园及周边居民在不破坏生态环境的前提下，适度发展生态旅游和森林康养、竹产业、林下经济、森林食品和特色农产品等绿色生态产业。
主语或事项与履行记录
-/
def check_48e7f3ed55fa_42 : Rule :=
  ⟨"武夷山国家公园所在地县级以上人民政府", .subject, "应当依托当地生态优势，结合乡村振兴示范建设，制定与武夷山国家公园保护目标相协调的产业发展政策，推动武夷山国家公园生态产品认证，指导和扶持武夷山国家公园及周边居民在不破坏生态环境的前提下，适度发展生态旅游和森林康养、竹产业、林下经济、森林食品和特色农产品等绿色生态产业"⟩
theorem rule_48e7f3ed55fa_42 (e : Evidence) :
    review check_48e7f3ed55fa_42 e = .supports ↔ e.scope check_48e7f3ed55fa_42.lead = .yes ∧
      e.subject check_48e7f3ed55fa_42.lead = .yes ∧ frameMatches check_48e7f3ed55fa_42 e = .yes ∧ e.excepted = .no ∧
      found check_48e7f3ed55fa_42 e true = true ∧ found check_48e7f3ed55fa_42 e false = false :=
  support_iff check_48e7f3ed55fa_42 e
set_option maxRecDepth 4096 in
example : tests check_48e7f3ed55fa_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第七条（节选）　工商业联合会应当发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用，加强民营经济组织经营者思想政治建设，引导民营经济组织及其经营者依法开展生产经营活动，协助政府开展服务和指导工作，维护民营经济组织及其经营者合法权益。
主语或事项与履行记录
-/
def check_5d38638ae8f6_7 : Rule :=
  ⟨"工商业联合会", .subject, "应当发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用，加强民营经济组织经营者思想政治建设，引导民营经济组织及其经营者依法开展生产经营活动，协助政府开展服务和指导工作，维护民营经济组织及其经营者合法权益"⟩
theorem rule_5d38638ae8f6_7 (e : Evidence) :
    review check_5d38638ae8f6_7 e = .supports ↔ e.scope check_5d38638ae8f6_7.lead = .yes ∧
      e.subject check_5d38638ae8f6_7.lead = .yes ∧ frameMatches check_5d38638ae8f6_7 e = .yes ∧ e.excepted = .no ∧
      found check_5d38638ae8f6_7 e true = true ∧ found check_5d38638ae8f6_7 e false = false :=
  support_iff check_5d38638ae8f6_7 e
example : tests check_5d38638ae8f6_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第七条（节选）　设区的市、县（市、区）渔业主管部门应当根据全省的统一规划，结合本地实际，有计划地建立水产种苗繁育体系和水产种质检测体系。
主语或事项与履行记录
-/
def check_e4d6dc9cb056_7 : Rule :=
  ⟨"设区的市、县（市、区）渔业主管部门", .subject, "应当根据全省的统一规划，结合本地实际，有计划地建立水产种苗繁育体系和水产种质检测体系"⟩
theorem rule_e4d6dc9cb056_7 (e : Evidence) :
    review check_e4d6dc9cb056_7 e = .supports ↔ e.scope check_e4d6dc9cb056_7.lead = .yes ∧
      e.subject check_e4d6dc9cb056_7.lead = .yes ∧ frameMatches check_e4d6dc9cb056_7 e = .yes ∧ e.excepted = .no ∧
      found check_e4d6dc9cb056_7 e true = true ∧ found check_e4d6dc9cb056_7 e false = false :=
  support_iff check_e4d6dc9cb056_7 e
example : tests check_e4d6dc9cb056_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第十条（节选）　开发、利用、节约、保护水资源和防治水害，应当按照流域、区域统一制定水资源规划。
主语或事项与履行记录
-/
def check_a0bbe7789089_10 : Rule :=
  ⟨"开发、利用、节约、保护水资源和防治水害，", .subject, "应当按照流域、区域统一制定水资源规划"⟩
theorem rule_a0bbe7789089_10 (e : Evidence) :
    review check_a0bbe7789089_10 e = .supports ↔ e.scope check_a0bbe7789089_10.lead = .yes ∧
      e.subject check_a0bbe7789089_10.lead = .yes ∧ frameMatches check_a0bbe7789089_10 e = .yes ∧ e.excepted = .no ∧
      found check_a0bbe7789089_10 e true = true ∧ found check_a0bbe7789089_10 e false = false :=
  support_iff check_a0bbe7789089_10 e
example : tests check_a0bbe7789089_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第十四条（节选）　开发、利用水资源，应当统筹安排，优先开发、利用地表水，合理开采地下水，鼓励开发、利用雨水、洪水资源和水资源回收利用，鼓励单位和个人依法开发、利用水资源。
主语或事项与履行记录
-/
def check_a0bbe7789089_14 : Rule :=
  ⟨"开发、利用水资源，", .subject, "应当统筹安排，优先开发、利用地表水，合理开采地下水，鼓励开发、利用雨水、洪水资源和水资源回收利用，鼓励单位和个人依法开发、利用水资源"⟩
theorem rule_a0bbe7789089_14 (e : Evidence) :
    review check_a0bbe7789089_14 e = .supports ↔ e.scope check_a0bbe7789089_14.lead = .yes ∧
      e.subject check_a0bbe7789089_14.lead = .yes ∧ frameMatches check_a0bbe7789089_14 e = .yes ∧ e.excepted = .no ∧
      found check_a0bbe7789089_14 e true = true ∧ found check_a0bbe7789089_14 e false = false :=
  support_iff check_a0bbe7789089_14 e
example : tests check_a0bbe7789089_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第二十三条（节选）　为了保证法制宣传教育的质量和成效，各地方、各部门对学法用法情况，应当进行考核。
主语或事项与履行记录
-/
def check_cfff438c4e64_23 : Rule :=
  ⟨"为了保证法制宣传教育的质量和成效，各地方、各部门对学法用法情况，", .subject, "应当进行考核"⟩
theorem rule_cfff438c4e64_23 (e : Evidence) :
    review check_cfff438c4e64_23 e = .supports ↔ e.scope check_cfff438c4e64_23.lead = .yes ∧
      e.subject check_cfff438c4e64_23.lead = .yes ∧ frameMatches check_cfff438c4e64_23 e = .yes ∧ e.excepted = .no ∧
      found check_cfff438c4e64_23 e true = true ∧ found check_cfff438c4e64_23 e false = false :=
  support_iff check_cfff438c4e64_23 e
example : tests check_cfff438c4e64_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第三十三条（节选）　在市政排水管网收集范围内，饮食、车辆清洗等服务业，其污水排放设施应当与市政排水管网相连接。
主语或事项与履行记录
-/
def check_d9d8aef24565_33 : Rule :=
  ⟨"在市政排水管网收集范围内，饮食、车辆清洗等服务业，其污水排放设施", .subject, "应当与市政排水管网相连接"⟩
theorem rule_d9d8aef24565_33 (e : Evidence) :
    review check_d9d8aef24565_33 e = .supports ↔ e.scope check_d9d8aef24565_33.lead = .yes ∧
      e.subject check_d9d8aef24565_33.lead = .yes ∧ frameMatches check_d9d8aef24565_33 e = .yes ∧ e.excepted = .no ∧
      found check_d9d8aef24565_33 e true = true ∧ found check_d9d8aef24565_33 e false = false :=
  support_iff check_d9d8aef24565_33 e
example : tests check_d9d8aef24565_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第三十七条（节选）　城市使用的燃煤和燃料重油的含硫量应当严格控制，符合城市大气环境质量的要求。
主语或事项与履行记录
-/
def check_d9d8aef24565_37 : Rule :=
  ⟨"城市使用的燃煤和燃料重油的含硫量", .subject, "应当严格控制，符合城市大气环境质量的要求"⟩
theorem rule_d9d8aef24565_37 (e : Evidence) :
    review check_d9d8aef24565_37 e = .supports ↔ e.scope check_d9d8aef24565_37.lead = .yes ∧
      e.subject check_d9d8aef24565_37.lead = .yes ∧ frameMatches check_d9d8aef24565_37 e = .yes ∧ e.excepted = .no ∧
      found check_d9d8aef24565_37 e true = true ∧ found check_d9d8aef24565_37 e false = false :=
  support_iff check_d9d8aef24565_37 e
example : tests check_d9d8aef24565_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第十五条（节选）　大中型生活垃圾处理设施、场所选址应当避开生态保护红线区域、永久基本农田集中区域、饮用水水源地保护区和其他需要特别保护的区域。
主语或事项与履行记录
-/
def check_65e1f07e5d9b_15 : Rule :=
  ⟨"大中型生活垃圾处理设施、场所选址", .subject, "应当避开生态保护红线区域、永久基本农田集中区域、饮用水水源地保护区和其他需要特别保护的区域"⟩
theorem rule_65e1f07e5d9b_15 (e : Evidence) :
    review check_65e1f07e5d9b_15 e = .supports ↔ e.scope check_65e1f07e5d9b_15.lead = .yes ∧
      e.subject check_65e1f07e5d9b_15.lead = .yes ∧ frameMatches check_65e1f07e5d9b_15 e = .yes ∧ e.excepted = .no ∧
      found check_65e1f07e5d9b_15 e true = true ∧ found check_65e1f07e5d9b_15 e false = false :=
  support_iff check_65e1f07e5d9b_15 e
example : tests check_65e1f07e5d9b_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第五十七条（节选）　农村应当分类设置厨余垃圾、其他垃圾的收集容器，根据需要集中设置可回收物、有害垃圾的收集容器。
主语或事项与履行记录
-/
def check_65e1f07e5d9b_57 : Rule :=
  ⟨"农村", .subject, "应当分类设置厨余垃圾、其他垃圾的收集容器，根据需要集中设置可回收物、有害垃圾的收集容器"⟩
theorem rule_65e1f07e5d9b_57 (e : Evidence) :
    review check_65e1f07e5d9b_57 e = .supports ↔ e.scope check_65e1f07e5d9b_57.lead = .yes ∧
      e.subject check_65e1f07e5d9b_57.lead = .yes ∧ frameMatches check_65e1f07e5d9b_57 e = .yes ∧ e.excepted = .no ∧
      found check_65e1f07e5d9b_57 e true = true ∧ found check_65e1f07e5d9b_57 e false = false :=
  support_iff check_65e1f07e5d9b_57 e
example : tests check_65e1f07e5d9b_57 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第五条（节选）　在社会科学普及宣传周，各级人民政府、有关单位和新闻媒体应当集中开展多种形式的社会科学普及宣传活动。
主语或事项与履行记录
-/
def check_3812f88f3c4d_5 : Rule :=
  ⟨"在社会科学普及宣传周，各级人民政府、有关单位和新闻媒体", .subject, "应当集中开展多种形式的社会科学普及宣传活动"⟩
theorem rule_3812f88f3c4d_5 (e : Evidence) :
    review check_3812f88f3c4d_5 e = .supports ↔ e.scope check_3812f88f3c4d_5.lead = .yes ∧
      e.subject check_3812f88f3c4d_5.lead = .yes ∧ frameMatches check_3812f88f3c4d_5 e = .yes ∧ e.excepted = .no ∧
      found check_3812f88f3c4d_5 e true = true ∧ found check_3812f88f3c4d_5 e false = false :=
  support_iff check_3812f88f3c4d_5 e
example : tests check_3812f88f3c4d_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第十条（节选）　中小学校应当把科普作为素质教育的重要内容，结合教学活动和学生特点，组织学生开展科技发明、科技竞赛、科技制作、科技考察和科普夏（冬）令营等多种形式的科普活动，并利用公共科普资源，组织学生参观科技馆、博物馆、科技活动中心，以及其他科普场馆，培养学生学科学、爱科学、用科学的兴趣和精神。
主语或事项与履行记录
-/
def check_3e9b7ef3c1a1_10 : Rule :=
  ⟨"中小学校", .subject, "应当把科普作为素质教育的重要内容，结合教学活动和学生特点，组织学生开展科技发明、科技竞赛、科技制作、科技考察和科普夏（冬）令营等多种形式的科普活动，并利用公共科普资源，组织学生参观科技馆、博物馆、科技活动中心，以及其他科普场馆，培养学生学科学、爱科学、用科学的兴趣和精神"⟩
theorem rule_3e9b7ef3c1a1_10 (e : Evidence) :
    review check_3e9b7ef3c1a1_10 e = .supports ↔ e.scope check_3e9b7ef3c1a1_10.lead = .yes ∧
      e.subject check_3e9b7ef3c1a1_10.lead = .yes ∧ frameMatches check_3e9b7ef3c1a1_10 e = .yes ∧ e.excepted = .no ∧
      found check_3e9b7ef3c1a1_10 e true = true ∧ found check_3e9b7ef3c1a1_10 e false = false :=
  support_iff check_3e9b7ef3c1a1_10 e
set_option maxRecDepth 4096 in
example : tests check_3e9b7ef3c1a1_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第二十六条（节选）　城镇基层组织及社区应当充分利用所在地的科技、教育、文化、卫生、旅游等资源，结合居民的生产、生活、学习、健康娱乐等需要，通过举办科普讲座、设立科普画廊、科普宣传栏或者科普活动室（站）等方式，开展科普活动。
主语或事项与履行记录
-/
def check_3e9b7ef3c1a1_26 : Rule :=
  ⟨"城镇基层组织及社区", .subject, "应当充分利用所在地的科技、教育、文化、卫生、旅游等资源，结合居民的生产、生活、学习、健康娱乐等需要，通过举办科普讲座、设立科普画廊、科普宣传栏或者科普活动室（站）等方式，开展科普活动"⟩
theorem rule_3e9b7ef3c1a1_26 (e : Evidence) :
    review check_3e9b7ef3c1a1_26 e = .supports ↔ e.scope check_3e9b7ef3c1a1_26.lead = .yes ∧
      e.subject check_3e9b7ef3c1a1_26.lead = .yes ∧ frameMatches check_3e9b7ef3c1a1_26 e = .yes ∧ e.excepted = .no ∧
      found check_3e9b7ef3c1a1_26 e true = true ∧ found check_3e9b7ef3c1a1_26 e false = false :=
  support_iff check_3e9b7ef3c1a1_26 e
example : tests check_3e9b7ef3c1a1_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，坚持在法治下推进改革和在改革中完善法治相统一，发挥法治在治理体系和治理能力现代化中的重要作用，引领和推动江西高质量发展。
主语或事项与履行记录
-/
def check_797d3d25c0f4_4 : Rule :=
  ⟨"地方立法", .subject, "应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，坚持在法治下推进改革和在改革中完善法治相统一，发挥法治在治理体系和治理能力现代化中的重要作用，引领和推动江西高质量发展"⟩
theorem rule_797d3d25c0f4_4 (e : Evidence) :
    review check_797d3d25c0f4_4 e = .supports ↔ e.scope check_797d3d25c0f4_4.lead = .yes ∧
      e.subject check_797d3d25c0f4_4.lead = .yes ∧ frameMatches check_797d3d25c0f4_4 e = .yes ∧ e.excepted = .no ∧
      found check_797d3d25c0f4_4 e true = true ∧ found check_797d3d25c0f4_4 e false = false :=
  support_iff check_797d3d25c0f4_4 e
example : tests check_797d3d25c0f4_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第六条（节选）　地方立法应当坚持和发展全过程人民民主，深入开展调查研究，广泛听取各方意见，保障人民通过多种途径有序参与立法活动，体现人民意志，维护人民权益，保障和促进社会公平正义。
主语或事项与履行记录
-/
def check_797d3d25c0f4_6 : Rule :=
  ⟨"地方立法", .subject, "应当坚持和发展全过程人民民主，深入开展调查研究，广泛听取各方意见，保障人民通过多种途径有序参与立法活动，体现人民意志，维护人民权益，保障和促进社会公平正义"⟩
theorem rule_797d3d25c0f4_6 (e : Evidence) :
    review check_797d3d25c0f4_6 e = .supports ↔ e.scope check_797d3d25c0f4_6.lead = .yes ∧
      e.subject check_797d3d25c0f4_6.lead = .yes ∧ frameMatches check_797d3d25c0f4_6 e = .yes ∧ e.excepted = .no ∧
      found check_797d3d25c0f4_6 e true = true ∧ found check_797d3d25c0f4_6 e false = false :=
  support_iff check_797d3d25c0f4_6 e
example : tests check_797d3d25c0f4_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第十一条（节选）　在矿产资源勘查和开采中，具有开采利用价值的共生和伴生矿产应当统一规划，综合勘查和评价，综合开发和利用，提高采矿回采率、选矿回收率，防止矿产资源浪费。
主语或事项与履行记录
-/
def check_2df9c29578e6_11 : Rule :=
  ⟨"在矿产资源勘查和开采中，具有开采利用价值的共生和伴生矿产", .subject, "应当统一规划，综合勘查和评价，综合开发和利用，提高采矿回采率、选矿回收率，防止矿产资源浪费"⟩
theorem rule_2df9c29578e6_11 (e : Evidence) :
    review check_2df9c29578e6_11 e = .supports ↔ e.scope check_2df9c29578e6_11.lead = .yes ∧
      e.subject check_2df9c29578e6_11.lead = .yes ∧ frameMatches check_2df9c29578e6_11 e = .yes ∧ e.excepted = .no ∧
      found check_2df9c29578e6_11 e true = true ∧ found check_2df9c29578e6_11 e false = false :=
  support_iff check_2df9c29578e6_11 e
example : tests check_2df9c29578e6_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第三十七条（节选）　经营快递业务的企业收寄快件应当与用户填写快递运单。
主语或事项与履行记录
-/
def check_16f0dc247c9c_37 : Rule :=
  ⟨"经营快递业务的企业收寄快件", .subject, "应当与用户填写快递运单"⟩
theorem rule_16f0dc247c9c_37 (e : Evidence) :
    review check_16f0dc247c9c_37 e = .supports ↔ e.scope check_16f0dc247c9c_37.lead = .yes ∧
      e.subject check_16f0dc247c9c_37.lead = .yes ∧ frameMatches check_16f0dc247c9c_37 e = .yes ∧ e.excepted = .no ∧
      found check_16f0dc247c9c_37 e true = true ∧ found check_16f0dc247c9c_37 e false = false :=
  support_iff check_16f0dc247c9c_37 e
example : tests check_16f0dc247c9c_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第九条（节选）　协商双方代表人数对等，每方为三至十名，且每方应当确定一名首席代表。
主语或事项与履行记录
-/
def check_a9f5c93d8fb4_9 : Rule :=
  ⟨"协商双方代表人数对等，每方为三至十名，且每方", .subject, "应当确定一名首席代表"⟩
theorem rule_a9f5c93d8fb4_9 (e : Evidence) :
    review check_a9f5c93d8fb4_9 e = .supports ↔ e.scope check_a9f5c93d8fb4_9.lead = .yes ∧
      e.subject check_a9f5c93d8fb4_9.lead = .yes ∧ frameMatches check_a9f5c93d8fb4_9 e = .yes ∧ e.excepted = .no ∧
      found check_a9f5c93d8fb4_9 e true = true ∧ found check_a9f5c93d8fb4_9 e false = false :=
  support_iff check_a9f5c93d8fb4_9 e
example : tests check_a9f5c93d8fb4_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第二十三条（节选）　标签标明的内容应当清晰、易于识别。
主语或事项与履行记录
-/
def check_b335a1bc4d0c_23 : Rule :=
  ⟨"标签标明的内容", .subject, "应当清晰、易于识别"⟩
theorem rule_b335a1bc4d0c_23 (e : Evidence) :
    review check_b335a1bc4d0c_23 e = .supports ↔ e.scope check_b335a1bc4d0c_23.lead = .yes ∧
      e.subject check_b335a1bc4d0c_23.lead = .yes ∧ frameMatches check_b335a1bc4d0c_23 e = .yes ∧ e.excepted = .no ∧
      found check_b335a1bc4d0c_23 e true = true ∧ found check_b335a1bc4d0c_23 e false = false :=
  support_iff check_b335a1bc4d0c_23 e
example : tests check_b335a1bc4d0c_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第二十五条（节选）　鹰潭市人民政府、上饶市人民政府和有关县、乡（镇）人民政府，以及龙虎山管委会和龟峰管委会，应当扶持和帮助风景名胜区及其外围保护地带内的农村集体经济组织和农户，利用自然资源优势发展生态农业、生态林业和旅游服务业，改善生态环境，保护风景名胜资源。
主语或事项与履行记录
-/
def check_f49e4e0b1b01_25 : Rule :=
  ⟨"鹰潭市人民政府、上饶市人民政府和有关县、乡（镇）人民政府，以及龙虎山管委会和龟峰管委会，", .subject, "应当扶持和帮助风景名胜区及其外围保护地带内的农村集体经济组织和农户，利用自然资源优势发展生态农业、生态林业和旅游服务业，改善生态环境，保护风景名胜资源"⟩
theorem rule_f49e4e0b1b01_25 (e : Evidence) :
    review check_f49e4e0b1b01_25 e = .supports ↔ e.scope check_f49e4e0b1b01_25.lead = .yes ∧
      e.subject check_f49e4e0b1b01_25.lead = .yes ∧ frameMatches check_f49e4e0b1b01_25 e = .yes ∧ e.excepted = .no ∧
      found check_f49e4e0b1b01_25 e true = true ∧ found check_f49e4e0b1b01_25 e false = false :=
  support_iff check_f49e4e0b1b01_25 e
example : tests check_f49e4e0b1b01_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
