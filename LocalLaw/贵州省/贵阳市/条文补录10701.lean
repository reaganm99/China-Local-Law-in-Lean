import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第三条（节选）　常务委员会讨论、决定重大事项，应当充分发扬民主，严格依法办事，集体行使职权，切实维护国家和人民群众的根本利益。
主语或事项与履行记录
-/
def check_632d27a5ca05_3 : Rule :=
  ⟨"常务委员会讨论、决定重大事项，", .subject, "应当充分发扬民主，严格依法办事，集体行使职权，切实维护国家和人民群众的根本利益"⟩
theorem rule_632d27a5ca05_3 (e : Evidence) :
    review check_632d27a5ca05_3 e = .supports ↔ e.scope check_632d27a5ca05_3.lead = .yes ∧
      e.subject check_632d27a5ca05_3.lead = .yes ∧ frameMatches check_632d27a5ca05_3 e = .yes ∧ e.excepted = .no ∧
      found check_632d27a5ca05_3 e true = true ∧ found check_632d27a5ca05_3 e false = false :=
  support_iff check_632d27a5ca05_3 e
example : tests check_632d27a5ca05_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第十三条（节选）　常务委员会会议审议重大事项，市人民政府、市中级人民法院、市人民检察院以及有关行政管理部门的主要负责人，应当到会介绍情况，听取意见，回答询问。
主语或事项与履行记录
-/
def check_632d27a5ca05_13 : Rule :=
  ⟨"常务委员会会议审议重大事项，市人民政府、市中级人民法院、市人民检察院以及有关行政管理部门的主要负责人，", .subject, "应当到会介绍情况，听取意见，回答询问"⟩
theorem rule_632d27a5ca05_13 (e : Evidence) :
    review check_632d27a5ca05_13 e = .supports ↔ e.scope check_632d27a5ca05_13.lead = .yes ∧
      e.subject check_632d27a5ca05_13.lead = .yes ∧ frameMatches check_632d27a5ca05_13 e = .yes ∧ e.excepted = .no ∧
      found check_632d27a5ca05_13 e true = true ∧ found check_632d27a5ca05_13 e false = false :=
  support_iff check_632d27a5ca05_13 e
example : tests check_632d27a5ca05_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文节选
第二十七条（节选）　人防工程实行有偿使用，出让方与使用方应当签订使用合同。
主语或事项与履行记录
-/
def check_c198bf5948d9_27 : Rule :=
  ⟨"人防工程实行有偿使用，出让方与使用方", .subject, "应当签订使用合同"⟩
theorem rule_c198bf5948d9_27 (e : Evidence) :
    review check_c198bf5948d9_27 e = .supports ↔ e.scope check_c198bf5948d9_27.lead = .yes ∧
      e.subject check_c198bf5948d9_27.lead = .yes ∧ frameMatches check_c198bf5948d9_27 e = .yes ∧ e.excepted = .no ∧
      found check_c198bf5948d9_27 e true = true ∧ found check_c198bf5948d9_27 e false = false :=
  support_iff check_c198bf5948d9_27 e
example : tests check_c198bf5948d9_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第十二条（节选）　农村公路养护应当逐步向规范化、专业化、机械化、市场化方向发展。
主语或事项与履行记录
-/
def check_a64842f22181_12 : Rule :=
  ⟨"农村公路养护", .subject, "应当逐步向规范化、专业化、机械化、市场化方向发展"⟩
theorem rule_a64842f22181_12 (e : Evidence) :
    review check_a64842f22181_12 e = .supports ↔ e.scope check_a64842f22181_12.lead = .yes ∧
      e.subject check_a64842f22181_12.lead = .yes ∧ frameMatches check_a64842f22181_12 e = .yes ∧ e.excepted = .no ∧
      found check_a64842f22181_12 e true = true ∧ found check_a64842f22181_12 e false = false :=
  support_iff check_a64842f22181_12 e
example : tests check_a64842f22181_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第二十三条（节选）　地下既有建（构）筑物和建设项目与轨道交通建设具备连通条件，且符合规划和安全要求的，轨道交通经营单位应当支持，连通建设资金和建设主体由双方协商确定。
前件与履行记录
-/
def check_6af9e89ced0c_23 : Rule :=
  ⟨"地下既有建（构）筑物和建设项目与轨道交通建设具备连通条件，且符合规划和安全要求的，轨道交通经营单位", .condition, "应当支持，连通建设资金和建设主体由双方协商确定"⟩
theorem rule_6af9e89ced0c_23 (e : Evidence) :
    review check_6af9e89ced0c_23 e = .supports ↔ e.scope check_6af9e89ced0c_23.lead = .yes ∧
      e.subject check_6af9e89ced0c_23.lead = .yes ∧ frameMatches check_6af9e89ced0c_23 e = .yes ∧ e.excepted = .no ∧
      found check_6af9e89ced0c_23 e true = true ∧ found check_6af9e89ced0c_23 e false = false :=
  support_iff check_6af9e89ced0c_23 e
example : tests check_6af9e89ced0c_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第二十六条（节选）　分层设立的地下建设用地使用权，应当在宗地图上注明层次和标高范围。
主语或事项与履行记录
-/
def check_6af9e89ced0c_26 : Rule :=
  ⟨"分层设立的地下建设用地使用权，", .subject, "应当在宗地图上注明层次和标高范围"⟩
theorem rule_6af9e89ced0c_26 (e : Evidence) :
    review check_6af9e89ced0c_26 e = .supports ↔ e.scope check_6af9e89ced0c_26.lead = .yes ∧
      e.subject check_6af9e89ced0c_26.lead = .yes ∧ frameMatches check_6af9e89ced0c_26 e = .yes ∧ e.excepted = .no ∧
      found check_6af9e89ced0c_26 e true = true ∧ found check_6af9e89ced0c_26 e false = false :=
  support_iff check_6af9e89ced0c_26 e
example : tests check_6af9e89ced0c_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文节选
第十二条（节选）　按照规定收取的环境卫生费，应当专户储存，专项用于环境卫生事业。
主语或事项与履行记录
-/
def check_6b2af3438952_12 : Rule :=
  ⟨"按照规定收取的环境卫生费，", .subject, "应当专户储存，专项用于环境卫生事业"⟩
theorem rule_6b2af3438952_12 (e : Evidence) :
    review check_6b2af3438952_12 e = .supports ↔ e.scope check_6b2af3438952_12.lead = .yes ∧
      e.subject check_6b2af3438952_12.lead = .yes ∧ frameMatches check_6b2af3438952_12 e = .yes ∧ e.excepted = .no ∧
      found check_6b2af3438952_12 e true = true ∧ found check_6b2af3438952_12 e false = false :=
  support_iff check_6b2af3438952_12 e
example : tests check_6b2af3438952_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第二十三条（节选）　在城市规划区内进行建（构）筑物拆除施工，应当在气象预报风速低于4级时作业。
主语或事项与履行记录
-/
def check_660c78b131a2_23 : Rule :=
  ⟨"在城市规划区内进行建（构）筑物拆除施工，", .subject, "应当在气象预报风速低于4级时作业"⟩
theorem rule_660c78b131a2_23 (e : Evidence) :
    review check_660c78b131a2_23 e = .supports ↔ e.scope check_660c78b131a2_23.lead = .yes ∧
      e.subject check_660c78b131a2_23.lead = .yes ∧ frameMatches check_660c78b131a2_23 e = .yes ∧ e.excepted = .no ∧
      found check_660c78b131a2_23 e true = true ∧ found check_660c78b131a2_23 e false = false :=
  support_iff check_660c78b131a2_23 e
example : tests check_660c78b131a2_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b
原文节选
第八条（节选）　广播台（站、室），电视台，应当以普通话和规范汉字作为播音、主持、采访的基本用语用字。
主语或事项与履行记录
-/
def check_85adbc4b9672_8 : Rule :=
  ⟨"广播台（站、室），电视台，", .subject, "应当以普通话和规范汉字作为播音、主持、采访的基本用语用字"⟩
theorem rule_85adbc4b9672_8 (e : Evidence) :
    review check_85adbc4b9672_8 e = .supports ↔ e.scope check_85adbc4b9672_8.lead = .yes ∧
      e.subject check_85adbc4b9672_8.lead = .yes ∧ frameMatches check_85adbc4b9672_8 e = .yes ∧ e.excepted = .no ∧
      found check_85adbc4b9672_8 e true = true ∧ found check_85adbc4b9672_8 e false = false :=
  support_iff check_85adbc4b9672_8 e
example : tests check_85adbc4b9672_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第三条（节选）　建设生态文明城市，应当将生态文明理念、原则、目标、方法融入经济、政治、文化、社会建设各方面和全过程，推进绿色、循环、低碳发展。
主语或事项与履行记录
-/
def check_870b444ca203_3 : Rule :=
  ⟨"建设生态文明城市，", .subject, "应当将生态文明理念、原则、目标、方法融入经济、政治、文化、社会建设各方面和全过程，推进绿色、循环、低碳发展"⟩
theorem rule_870b444ca203_3 (e : Evidence) :
    review check_870b444ca203_3 e = .supports ↔ e.scope check_870b444ca203_3.lead = .yes ∧
      e.subject check_870b444ca203_3.lead = .yes ∧ frameMatches check_870b444ca203_3 e = .yes ∧ e.excepted = .no ∧
      found check_870b444ca203_3 e true = true ∧ found check_870b444ca203_3 e false = false :=
  support_iff check_870b444ca203_3 e
example : tests check_870b444ca203_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市推进全民健身规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777
原文节选
第四条（节选）　新建、改建、扩建城市道路、公园、广场、堤岸、绿地，改造棚户区、老旧小区、背街小巷，应当根据开展全民健身活动的需要，按照有关标准配套建设公共体育设施。
主语或事项与履行记录
-/
def check_1ff56ce39906_4 : Rule :=
  ⟨"新建、改建、扩建城市道路、公园、广场、堤岸、绿地，改造棚户区、老旧小区、背街小巷，", .subject, "应当根据开展全民健身活动的需要，按照有关标准配套建设公共体育设施"⟩
theorem rule_1ff56ce39906_4 (e : Evidence) :
    review check_1ff56ce39906_4 e = .supports ↔ e.scope check_1ff56ce39906_4.lead = .yes ∧
      e.subject check_1ff56ce39906_4.lead = .yes ∧ frameMatches check_1ff56ce39906_4 e = .yes ∧ e.excepted = .no ∧
      found check_1ff56ce39906_4 e true = true ∧ found check_1ff56ce39906_4 e false = false :=
  support_iff check_1ff56ce39906_4 e
example : tests check_1ff56ce39906_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第八条（节选）　国家工作人员、人大代表、政协委员、教育工作者、先进模范人物、社会公众人物、窗口行业工作人员、文明引导员等，应当在文明城市建设推进工作中发挥示范带头作用。
主语或事项与履行记录
-/
def check_25bb6aea62f4_8 : Rule :=
  ⟨"国家工作人员、人大代表、政协委员、教育工作者、先进模范人物、社会公众人物、窗口行业工作人员、文明引导员等，", .subject, "应当在文明城市建设推进工作中发挥示范带头作用"⟩
theorem rule_25bb6aea62f4_8 (e : Evidence) :
    review check_25bb6aea62f4_8 e = .supports ↔ e.scope check_25bb6aea62f4_8.lead = .yes ∧
      e.subject check_25bb6aea62f4_8.lead = .yes ∧ frameMatches check_25bb6aea62f4_8 e = .yes ∧ e.excepted = .no ∧
      found check_25bb6aea62f4_8 e true = true ∧ found check_25bb6aea62f4_8 e false = false :=
  support_iff check_25bb6aea62f4_8 e
example : tests check_25bb6aea62f4_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第二十二条（节选）　政府投资重点项目的确定、实施及其执行情况，应当通过国民经济与社会发展执行情况或者专题报告向同级人民代表大会常务委员会报告。
主语或事项与履行记录
-/
def check_de214a59729b_22 : Rule :=
  ⟨"政府投资重点项目的确定、实施及其执行情况，", .subject, "应当通过国民经济与社会发展执行情况或者专题报告向同级人民代表大会常务委员会报告"⟩
theorem rule_de214a59729b_22 (e : Evidence) :
    review check_de214a59729b_22 e = .supports ↔ e.scope check_de214a59729b_22.lead = .yes ∧
      e.subject check_de214a59729b_22.lead = .yes ∧ frameMatches check_de214a59729b_22 e = .yes ∧ e.excepted = .no ∧
      found check_de214a59729b_22 e true = true ∧ found check_de214a59729b_22 e false = false :=
  support_iff check_de214a59729b_22 e
example : tests check_de214a59729b_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第十七条（节选）　行政机关通过共享平台获取的政府数据，应当按照共享范围和使用用途用于本机关履行职责需要。
主语或事项与履行记录
-/
def check_d1a988b059d1_17 : Rule :=
  ⟨"行政机关通过共享平台获取的政府数据，", .subject, "应当按照共享范围和使用用途用于本机关履行职责需要"⟩
theorem rule_d1a988b059d1_17 (e : Evidence) :
    review check_d1a988b059d1_17 e = .supports ↔ e.scope check_d1a988b059d1_17.lead = .yes ∧
      e.subject check_d1a988b059d1_17.lead = .yes ∧ frameMatches check_d1a988b059d1_17 e = .yes ∧ e.excepted = .no ∧
      found check_d1a988b059d1_17 e true = true ∧ found check_d1a988b059d1_17 e false = false :=
  support_iff check_d1a988b059d1_17 e
example : tests check_d1a988b059d1_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第二十条（节选）　社会公众和市场主体关注度、需求度高的政府数据，应当优先向社会开放。
主语或事项与履行记录
-/
def check_d1a988b059d1_20 : Rule :=
  ⟨"社会公众和市场主体关注度、需求度高的政府数据，", .subject, "应当优先向社会开放"⟩
theorem rule_d1a988b059d1_20 (e : Evidence) :
    review check_d1a988b059d1_20 e = .supports ↔ e.scope check_d1a988b059d1_20.lead = .yes ∧
      e.subject check_d1a988b059d1_20.lead = .yes ∧ frameMatches check_d1a988b059d1_20 e = .yes ∧ e.excepted = .no ∧
      found check_d1a988b059d1_20 e true = true ∧ found check_d1a988b059d1_20 e false = false :=
  support_iff check_d1a988b059d1_20 e
example : tests check_d1a988b059d1_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第七条（节选）　对接受学前教育的贫困残疾儿童和普通高级（中职）及以上教育的残疾学生以及贫困残疾人家庭中接受学前教育、高级（中职）及以上教育的子女，县级残疾人联合会应当按年度给予补助。
主语或事项与履行记录
-/
def check_064d3b7bbd89_7 : Rule :=
  ⟨"对接受学前教育的贫困残疾儿童和普通高级（中职）及以上教育的残疾学生以及贫困残疾人家庭中接受学前教育、高级（中职）及以上教育的子女，县级残疾人联合会", .subject, "应当按年度给予补助"⟩
theorem rule_064d3b7bbd89_7 (e : Evidence) :
    review check_064d3b7bbd89_7 e = .supports ↔ e.scope check_064d3b7bbd89_7.lead = .yes ∧
      e.subject check_064d3b7bbd89_7.lead = .yes ∧ frameMatches check_064d3b7bbd89_7 e = .yes ∧ e.excepted = .no ∧
      found check_064d3b7bbd89_7 e true = true ∧ found check_064d3b7bbd89_7 e false = false :=
  support_iff check_064d3b7bbd89_7 e
example : tests check_064d3b7bbd89_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第十六条（节选）　民用建筑的设计方案、初步设计、施工图设计文件应当有民用建筑节能设计专项内容。
主语或事项与履行记录
-/
def check_83ead596ad44_16 : Rule :=
  ⟨"民用建筑的设计方案、初步设计、施工图设计文件", .subject, "应当有民用建筑节能设计专项内容"⟩
theorem rule_83ead596ad44_16 (e : Evidence) :
    review check_83ead596ad44_16 e = .supports ↔ e.scope check_83ead596ad44_16.lead = .yes ∧
      e.subject check_83ead596ad44_16.lead = .yes ∧ frameMatches check_83ead596ad44_16 e = .yes ∧ e.excepted = .no ∧
      found check_83ead596ad44_16 e true = true ∧ found check_83ead596ad44_16 e false = false :=
  support_iff check_83ead596ad44_16 e
example : tests check_83ead596ad44_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第九条（节选）　农村集体经济组织或者其他投资者建设的水库，应当将设立的水库管理单位以及配备管理人员的情况，向所在地县级人民政府水行政主管部门备案。
主语或事项与履行记录
-/
def check_b13b2f2ff1ec_9 : Rule :=
  ⟨"农村集体经济组织或者其他投资者建设的水库，", .subject, "应当将设立的水库管理单位以及配备管理人员的情况，向所在地县级人民政府水行政主管部门备案"⟩
theorem rule_b13b2f2ff1ec_9 (e : Evidence) :
    review check_b13b2f2ff1ec_9 e = .supports ↔ e.scope check_b13b2f2ff1ec_9.lead = .yes ∧
      e.subject check_b13b2f2ff1ec_9.lead = .yes ∧ frameMatches check_b13b2f2ff1ec_9 e = .yes ∧ e.excepted = .no ∧
      found check_b13b2f2ff1ec_9 e true = true ∧ found check_b13b2f2ff1ec_9 e false = false :=
  support_iff check_b13b2f2ff1ec_9 e
example : tests check_b13b2f2ff1ec_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第十九条（节选）　燃气器具、燃气泄漏安全保护装置应当经过依法设立的检测机构的产品质量检测。
主语或事项与履行记录
-/
def check_2daf069caf0e_19 : Rule :=
  ⟨"燃气器具、燃气泄漏安全保护装置", .subject, "应当经过依法设立的检测机构的产品质量检测"⟩
theorem rule_2daf069caf0e_19 (e : Evidence) :
    review check_2daf069caf0e_19 e = .supports ↔ e.scope check_2daf069caf0e_19.lead = .yes ∧
      e.subject check_2daf069caf0e_19.lead = .yes ∧ frameMatches check_2daf069caf0e_19 e = .yes ∧ e.excepted = .no ∧
      found check_2daf069caf0e_19 e true = true ∧ found check_2daf069caf0e_19 e false = false :=
  support_iff check_2daf069caf0e_19 e
example : tests check_2daf069caf0e_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第十三条（节选）　规划管理部门审查商品房开发项目，应当在规划设计总图和单体方案中，确定物业管理用房的位置和面积。
主语或事项与履行记录
-/
def check_749d199b07f2_13 : Rule :=
  ⟨"规划管理部门审查商品房开发项目，", .subject, "应当在规划设计总图和单体方案中，确定物业管理用房的位置和面积"⟩
theorem rule_749d199b07f2_13 (e : Evidence) :
    review check_749d199b07f2_13 e = .supports ↔ e.scope check_749d199b07f2_13.lead = .yes ∧
      e.subject check_749d199b07f2_13.lead = .yes ∧ frameMatches check_749d199b07f2_13 e = .yes ∧ e.excepted = .no ∧
      found check_749d199b07f2_13 e true = true ∧ found check_749d199b07f2_13 e false = false :=
  support_iff check_749d199b07f2_13 e
example : tests check_749d199b07f2_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第二十条（节选）　在一个社区范围内，应当根据人口和地域等情况依法建立居（村）民委员会。
主语或事项与履行记录
-/
def check_9eca3a134421_20 : Rule :=
  ⟨"在一个社区范围内，", .subject, "应当根据人口和地域等情况依法建立居（村）民委员会"⟩
theorem rule_9eca3a134421_20 (e : Evidence) :
    review check_9eca3a134421_20 e = .supports ↔ e.scope check_9eca3a134421_20.lead = .yes ∧
      e.subject check_9eca3a134421_20.lead = .yes ∧ frameMatches check_9eca3a134421_20 e = .yes ∧ e.excepted = .no ∧
      found check_9eca3a134421_20 e true = true ∧ found check_9eca3a134421_20 e false = false :=
  support_iff check_9eca3a134421_20 e
example : tests check_9eca3a134421_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文节选
第十条（节选）　有第九条第四项情形，以及其他妊娠14周以上的妇女，需要人工终止妊娠的，应当持所在地县级人民政府卫生和计划生育行政主管部门出具的证明。
前件与履行记录
-/
def check_4eca6855f486_10 : Rule :=
  ⟨"有第九条第四项情形，以及其他妊娠14周以上的妇女，需要人工终止妊娠的，", .condition, "应当持所在地县级人民政府卫生和计划生育行政主管部门出具的证明"⟩
theorem rule_4eca6855f486_10 (e : Evidence) :
    review check_4eca6855f486_10 e = .supports ↔ e.scope check_4eca6855f486_10.lead = .yes ∧
      e.subject check_4eca6855f486_10.lead = .yes ∧ frameMatches check_4eca6855f486_10 e = .yes ∧ e.excepted = .no ∧
      found check_4eca6855f486_10 e true = true ∧ found check_4eca6855f486_10 e false = false :=
  support_iff check_4eca6855f486_10 e
example : tests check_4eca6855f486_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第十五条（节选）　报刊、广播电视等新闻媒体应当开设科普宣传专版、专栏和专题节目，制作、发布公益性科普广告，弘扬科学精神。
主语或事项与履行记录
-/
def check_c61c8de13d92_15 : Rule :=
  ⟨"报刊、广播电视等新闻媒体", .subject, "应当开设科普宣传专版、专栏和专题节目，制作、发布公益性科普广告，弘扬科学精神"⟩
theorem rule_c61c8de13d92_15 (e : Evidence) :
    review check_c61c8de13d92_15 e = .supports ↔ e.scope check_c61c8de13d92_15.lead = .yes ∧
      e.subject check_c61c8de13d92_15.lead = .yes ∧ frameMatches check_c61c8de13d92_15 e = .yes ∧ e.excepted = .no ∧
      found check_c61c8de13d92_15 e true = true ∧ found check_c61c8de13d92_15 e false = false :=
  support_iff check_c61c8de13d92_15 e
example : tests check_c61c8de13d92_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第三条（节选）　本市开展科技创新工作，应当发挥政府的促进和保障作用，激发各类创新主体活力，构建政府为引导、企业为主体、市场为导向、高等学校和科研机构为支撑，产学研深度融合的科技创新体系。
主语或事项与履行记录
-/
def check_8cbb6ac70293_3 : Rule :=
  ⟨"本市开展科技创新工作，", .subject, "应当发挥政府的促进和保障作用，激发各类创新主体活力，构建政府为引导、企业为主体、市场为导向、高等学校和科研机构为支撑，产学研深度融合的科技创新体系"⟩
theorem rule_8cbb6ac70293_3 (e : Evidence) :
    review check_8cbb6ac70293_3 e = .supports ↔ e.scope check_8cbb6ac70293_3.lead = .yes ∧
      e.subject check_8cbb6ac70293_3.lead = .yes ∧ frameMatches check_8cbb6ac70293_3 e = .yes ∧ e.excepted = .no ∧
      found check_8cbb6ac70293_3 e true = true ∧ found check_8cbb6ac70293_3 e false = false :=
  support_iff check_8cbb6ac70293_3 e
example : tests check_8cbb6ac70293_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第四十二条（节选）　县级以上人民政府财政用于科学技术经费的增长幅度，应当高于同级财政经常性收入的增长幅度。
主语或事项与履行记录
-/
def check_8cbb6ac70293_42 : Rule :=
  ⟨"县级以上人民政府财政用于科学技术经费的增长幅度，", .subject, "应当高于同级财政经常性收入的增长幅度"⟩
theorem rule_8cbb6ac70293_42 (e : Evidence) :
    review check_8cbb6ac70293_42 e = .supports ↔ e.scope check_8cbb6ac70293_42.lead = .yes ∧
      e.subject check_8cbb6ac70293_42.lead = .yes ∧ frameMatches check_8cbb6ac70293_42 e = .yes ∧ e.excepted = .no ∧
      found check_8cbb6ac70293_42 e true = true ∧ found check_8cbb6ac70293_42 e false = false :=
  support_iff check_8cbb6ac70293_42 e
example : tests check_8cbb6ac70293_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第二十二条（节选）　综保区内符合国土空间总体规划的项目用地，应当优先纳入新增建设用地年度计划。
主语或事项与履行记录
-/
def check_61a23c41406f_22 : Rule :=
  ⟨"综保区内符合国土空间总体规划的项目用地，", .subject, "应当优先纳入新增建设用地年度计划"⟩
theorem rule_61a23c41406f_22 (e : Evidence) :
    review check_61a23c41406f_22 e = .supports ↔ e.scope check_61a23c41406f_22.lead = .yes ∧
      e.subject check_61a23c41406f_22.lead = .yes ∧ frameMatches check_61a23c41406f_22 e = .yes ∧ e.excepted = .no ∧
      found check_61a23c41406f_22 e true = true ∧ found check_61a23c41406f_22 e false = false :=
  support_iff check_61a23c41406f_22 e
example : tests check_61a23c41406f_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
