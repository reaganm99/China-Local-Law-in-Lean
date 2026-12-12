import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第三条（节选）　代表提出建议、批评和意见，应当一事一议、明确具体，不得利用提出建议、批评和意见干涉具体司法案件或者招标投标等经济活动牟取个人、小团体和特定关系人的利益。
同案履行及禁止核对
-/
def check_78973d791531_3 : Rule :=
  ⟨"代表提出建议、批评和意见，应当", "一事一议、明确具体", "不得", "利用提出建议、批评和意见干涉具体司法案件或者招标投标等经济活动牟取个人、小团体和特定关系人的利益", .mustNot⟩
theorem rule_78973d791531_3 (e : Evidence) :
    review check_78973d791531_3 e = .met ↔ complete check_78973d791531_3 e :=
  met_iff check_78973d791531_3 e
example : tests check_78973d791531_3 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第七条（节选）　制定、调整政府指导价、政府定价，应当综合考虑社会平均成本、市场供求状况、国民经济与社会发展要求、社会承受能力，并有利于促进资源节约、环境保护和市场公平竞争。
同案两步履行核对
-/
def check_44b241a4025d_7 : Rule :=
  ⟨"制定、调整政府指导价、政府定价，应当", "综合考虑社会平均成本、市场供求状况、国民经济与社会发展要求、社会承受能力", "并", "有利于促进资源节约、环境保护和市场公平竞争", .must⟩
theorem rule_44b241a4025d_7 (e : Evidence) :
    review check_44b241a4025d_7 e = .met ↔ complete check_44b241a4025d_7 e :=
  met_iff check_44b241a4025d_7 e
example : tests check_44b241a4025d_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文节选
第十三条（节选）　传统村落保护范围内的塔桥亭阁、井泉沟渠等历史环境要素的维护修缮，应当遵循保持传统风貌的原则，鼓励采用传统技术、传统工艺、传统材料。
并列行动分别核对
-/
def check_a313fc5eb6e1_13 : Rule :=
  ⟨"传统村落保护范围内的塔桥亭阁、井泉沟渠等历史环境要素的维护修缮，应当", "遵循保持传统风貌的原则", "", "鼓励采用传统技术、传统工艺、传统材料", .must⟩
theorem rule_a313fc5eb6e1_13 (e : Evidence) :
    review check_a313fc5eb6e1_13 e = .met ↔ complete check_a313fc5eb6e1_13 e :=
  met_iff check_a313fc5eb6e1_13 e
example : tests check_a313fc5eb6e1_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第三条（节选）　募捐应当尊重他人人格尊严，不得泄露捐赠人、受益人的个人隐私、商业秘密等信息。
同案履行及禁止核对
-/
def check_34028403cd11_3 : Rule :=
  ⟨"募捐应当", "尊重他人人格尊严", "不得", "泄露捐赠人、受益人的个人隐私、商业秘密等信息", .mustNot⟩
theorem rule_34028403cd11_3 (e : Evidence) :
    review check_34028403cd11_3 e = .met ↔ complete check_34028403cd11_3 e :=
  met_iff check_34028403cd11_3 e
example : tests check_34028403cd11_3 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第七条（节选）　总体规划、详细规划和专项规划是南岳衡山风景名胜区保护、建设和管理工作的依据，必须严格执行，不得擅自改变；
同案履行及禁止核对
-/
def check_2190882a59d1_7 : Rule :=
  ⟨"总体规划、详细规划和专项规划是南岳衡山风景名胜区保护、建设和管理工作的依据，必须", "严格执行", "不得", "擅自改变", .mustNot⟩
theorem rule_2190882a59d1_7 (e : Evidence) :
    review check_2190882a59d1_7 e = .met ↔ complete check_2190882a59d1_7 e :=
  met_iff check_2190882a59d1_7 e
example : tests check_2190882a59d1_7 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第二十八条（节选）　在南岳衡山风景名胜区内从事经营活动，应当在指定地点依法、文明经营，不得纠缠、欺诈游客。
同案履行及禁止核对
-/
def check_2190882a59d1_28 : Rule :=
  ⟨"在南岳衡山风景名胜区内从事经营活动，应当", "在指定地点依法、文明经营", "不得", "纠缠、欺诈游客", .mustNot⟩
theorem rule_2190882a59d1_28 (e : Evidence) :
    review check_2190882a59d1_28 e = .met ↔ complete check_2190882a59d1_28 e :=
  met_iff check_2190882a59d1_28 e
example : tests check_2190882a59d1_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第九条（节选）　县级以上人民代表大会常务委员会行使监督职权的情况应当依法向本级人民代表大会代表通报，并在本级人民代表大会常务委员会公报或者本行政区域内新闻媒体上公布。
同案两步履行核对
-/
def check_937e2cef25da_9 : Rule :=
  ⟨"县级以上人民代表大会常务委员会行使监督职权的情况应当", "依法向本级人民代表大会代表通报", "并", "在本级人民代表大会常务委员会公报或者本行政区域内新闻媒体上公布", .must⟩
theorem rule_937e2cef25da_9 (e : Evidence) :
    review check_937e2cef25da_9 e = .met ↔ complete check_937e2cef25da_9 e :=
  met_iff check_937e2cef25da_9 e
example : tests check_937e2cef25da_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第十二条（节选）　城市管理部门应当合理划定责任区域，明确责任人、责任事项和监管单位等。
并列行动分别核对
-/
def check_c80f74b9c063_12 : Rule :=
  ⟨"城市管理部门应当", "合理划定责任区域", "", "明确责任人、责任事项和监管单位等", .must⟩
theorem rule_c80f74b9c063_12 (e : Evidence) :
    review check_c80f74b9c063_12 e = .met ↔ complete check_c80f74b9c063_12 e :=
  met_iff check_c80f74b9c063_12 e
example : tests check_c80f74b9c063_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第十四条（节选）　移民工程用地、移民宅基地应当依法办理农用地转用手续或者土地征用手续，不得用于非移民项目。
同案履行及禁止核对
-/
def check_154248f7cd84_14 : Rule :=
  ⟨"移民工程用地、移民宅基地应当", "依法办理农用地转用手续或者土地征用手续", "不得", "用于非移民项目", .mustNot⟩
theorem rule_154248f7cd84_14 (e : Evidence) :
    review check_154248f7cd84_14 e = .met ↔ complete check_154248f7cd84_14 e :=
  met_iff check_154248f7cd84_14 e
example : tests check_154248f7cd84_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第十四条（节选）　在城市新区建设居民住宅区，或者在旧城区成片建设居民住宅，当地县级人民政府应当按照规划要求建设学校，并与居民住宅同时投入使用。
同案两步履行核对
-/
def check_86fa7b368847_14 : Rule :=
  ⟨"在城市新区建设居民住宅区，或者在旧城区成片建设居民住宅，当地县级人民政府应当", "按照规划要求建设学校", "并", "与居民住宅同时投入使用", .must⟩
theorem rule_86fa7b368847_14 (e : Evidence) :
    review check_86fa7b368847_14 e = .met ↔ complete check_86fa7b368847_14 e :=
  met_iff check_86fa7b368847_14 e
example : tests check_86fa7b368847_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第三条（节选）　家庭成员之间应当互相尊重、平等相待，不得实施家庭暴力。
同案履行及禁止核对
-/
def check_953d6b5ac9f7_3 : Rule :=
  ⟨"家庭成员之间应当", "互相尊重、平等相待", "不得", "实施家庭暴力", .mustNot⟩
theorem rule_953d6b5ac9f7_3 (e : Evidence) :
    review check_953d6b5ac9f7_3 e = .met ↔ complete check_953d6b5ac9f7_3 e :=
  met_iff check_953d6b5ac9f7_3 e
example : tests check_953d6b5ac9f7_3 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第二十二条（节选）　民办学校接受的国家资助、社会捐赠，向学生收取的费用以及民办学校举办者投入民办学校的资金，应当分别登记建账，并进入学校银行存款基本账户。
同案两步履行核对
-/
def check_72f84cd5052d_22 : Rule :=
  ⟨"民办学校接受的国家资助、社会捐赠，向学生收取的费用以及民办学校举办者投入民办学校的资金，应当", "分别登记建账", "并", "进入学校银行存款基本账户", .must⟩
theorem rule_72f84cd5052d_22 (e : Evidence) :
    review check_72f84cd5052d_22 e = .met ↔ complete check_72f84cd5052d_22 e :=
  met_iff check_72f84cd5052d_22 e
example : tests check_72f84cd5052d_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第三十条（节选）　县级以上人民政府水行政主管部门或者法律、法规授权的组织，应当建立水政监察制度，依法实施水政监察。
并列行动分别核对
-/
def check_85db4955626b_30 : Rule :=
  ⟨"县级以上人民政府水行政主管部门或者法律、法规授权的组织，应当", "建立水政监察制度", "", "依法实施水政监察", .must⟩
theorem rule_85db4955626b_30 (e : Evidence) :
    review check_85db4955626b_30 e = .met ↔ complete check_85db4955626b_30 e :=
  met_iff check_85db4955626b_30 e
example : tests check_85db4955626b_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第二十二条（节选）　城市市区、县（市）城区公共停车场（库）、公交场（站）的建设应当纳入国土空间规划，并与城市建设同步进行。
同案两步履行核对
-/
def check_bd2f37a387fe_22 : Rule :=
  ⟨"城市市区、县（市）城区公共停车场（库）、公交场（站）的建设应当", "纳入国土空间规划", "并", "与城市建设同步进行", .must⟩
theorem rule_bd2f37a387fe_22 (e : Evidence) :
    review check_bd2f37a387fe_22 e = .met ↔ complete check_bd2f37a387fe_22 e :=
  met_iff check_bd2f37a387fe_22 e
example : tests check_bd2f37a387fe_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第十三条（节选）　任何单位和个人关于地震短期预测或者临震预测的意见，应当向县级以上人民政府负责管理地震工作的部门或者机构报告，不得擅自向社会扩散。
同案履行及禁止核对
-/
def check_119536dbe657_13 : Rule :=
  ⟨"任何单位和个人关于地震短期预测或者临震预测的意见，应当", "向县级以上人民政府负责管理地震工作的部门或者机构报告", "不得", "擅自向社会扩散", .mustNot⟩
theorem rule_119536dbe657_13 (e : Evidence) :
    review check_119536dbe657_13 e = .met ↔ complete check_119536dbe657_13 e :=
  met_iff check_119536dbe657_13 e
example : tests check_119536dbe657_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第二十一条（节选）　从事经营性家庭教育服务的机构和组织应当接受市场监督管理、教育等行政部门的管理，依法开展与家庭教育相关的心理疏导、危机干预等指导服务。
并列行动分别核对
-/
def check_1a7c0d9fe3ff_21 : Rule :=
  ⟨"从事经营性家庭教育服务的机构和组织应当", "接受市场监督管理、教育等行政部门的管理", "", "依法开展与家庭教育相关的心理疏导、危机干预等指导服务", .must⟩
theorem rule_1a7c0d9fe3ff_21 (e : Evidence) :
    review check_1a7c0d9fe3ff_21 e = .met ↔ complete check_1a7c0d9fe3ff_21 e :=
  met_iff check_1a7c0d9fe3ff_21 e
example : tests check_1a7c0d9fe3ff_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第二十条（节选）　崀山风景名胜区的建筑物、构筑物的布局、体量、造型和色彩，应当与周围景观、环境相协调，不得破坏风景名胜区整体风貌。
同案履行及禁止核对
-/
def check_a7a7aa1d3ac1_20 : Rule :=
  ⟨"崀山风景名胜区的建筑物、构筑物的布局、体量、造型和色彩，应当", "与周围景观、环境相协调", "不得", "破坏风景名胜区整体风貌", .mustNot⟩
theorem rule_a7a7aa1d3ac1_20 (e : Evidence) :
    review check_a7a7aa1d3ac1_20 e = .met ↔ complete check_a7a7aa1d3ac1_20 e :=
  met_iff check_a7a7aa1d3ac1_20 e
example : tests check_a7a7aa1d3ac1_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第二十六条（节选）　交接双方应当严格按照国务院、中央军委《征兵工作条例》和有关规定办理交接手续，不得以任何理由拖延交接或者拒绝交接。
同案履行及禁止核对
-/
def check_aee67845f267_26 : Rule :=
  ⟨"交接双方应当", "严格按照国务院、中央军委《征兵工作条例》和有关规定办理交接手续", "不得", "以任何理由拖延交接或者拒绝交接", .mustNot⟩
theorem rule_aee67845f267_26 (e : Evidence) :
    review check_aee67845f267_26 e = .met ↔ complete check_aee67845f267_26 e :=
  met_iff check_aee67845f267_26 e
example : tests check_aee67845f267_26 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第七条（节选）　全社会应当尊重志愿者及其所提供的志愿服务，鼓励支持具备志愿服务条件的公民积极参加志愿服务活动。
并列行动分别核对
-/
def check_5f2c037b88ce_7 : Rule :=
  ⟨"全社会应当", "尊重志愿者及其所提供的志愿服务", "", "鼓励支持具备志愿服务条件的公民积极参加志愿服务活动", .must⟩
theorem rule_5f2c037b88ce_7 (e : Evidence) :
    review check_5f2c037b88ce_7 e = .met ↔ complete check_5f2c037b88ce_7 e :=
  met_iff check_5f2c037b88ce_7 e
example : tests check_5f2c037b88ce_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第二十一条（节选）　应对突发事件开展志愿服务活动的志愿服务活动组织者，应当及时与突发事件发生地人民政府或者其委托的志愿服务组织联系，并接受突发事件发生地人民政府的统一指挥、安排和管理。
同案两步履行核对
-/
def check_5f2c037b88ce_21 : Rule :=
  ⟨"应对突发事件开展志愿服务活动的志愿服务活动组织者，应当", "及时与突发事件发生地人民政府或者其委托的志愿服务组织联系", "并", "接受突发事件发生地人民政府的统一指挥、安排和管理", .must⟩
theorem rule_5f2c037b88ce_21 (e : Evidence) :
    review check_5f2c037b88ce_21 e = .met ↔ complete check_5f2c037b88ce_21 e :=
  met_iff check_5f2c037b88ce_21 e
example : tests check_5f2c037b88ce_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文节选
第十六条（节选）　教育督导人员在教育督导中对危及师生员工安全、侵犯师生员工合法权益、扰乱正常教学秩序等紧急情况应当予以制止，并及时报请本级人民政府责成有关单位处理。
同案两步履行核对
-/
def check_af5d1b19f8e4_16 : Rule :=
  ⟨"教育督导人员在教育督导中对危及师生员工安全、侵犯师生员工合法权益、扰乱正常教学秩序等紧急情况应当", "予以制止", "并", "及时报请本级人民政府责成有关单位处理", .must⟩
theorem rule_af5d1b19f8e4_16 (e : Evidence) :
    review check_af5d1b19f8e4_16 e = .met ↔ complete check_af5d1b19f8e4_16 e :=
  met_iff check_af5d1b19f8e4_16 e
example : tests check_af5d1b19f8e4_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第十九条（节选）　风景名胜区内在规划实施前已经建成但不符合规划要求的建（构）筑物应当逐步改造、迁出或者拆除，并依法予以补偿。
同案两步履行核对
-/
def check_702541819ee8_19 : Rule :=
  ⟨"风景名胜区内在规划实施前已经建成但不符合规划要求的建（构）筑物应当", "逐步改造、迁出或者拆除", "并", "依法予以补偿", .must⟩
theorem rule_702541819ee8_19 (e : Evidence) :
    review check_702541819ee8_19 e = .met ↔ complete check_702541819ee8_19 e :=
  met_iff check_702541819ee8_19 e
example : tests check_702541819ee8_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第七条（节选）　对符合本条例第四条、第五条和第六条规定的规范性文件，备案审查工作机构应当予以备案登记、审查，并分送有关人民代表大会专门委员会（以下简称专门委员会）或者常委会工作机构、办事机构（以下简称工作机构、办事机构）审查。
同案两步履行核对
-/
def check_2c926628545b_7 : Rule :=
  ⟨"对符合本条例第四条、第五条和第六条规定的规范性文件，备案审查工作机构应当", "予以备案登记、审查", "并", "分送有关人民代表大会专门委员会（以下简称专门委员会）或者常委会工作机构、办事机构（以下简称工作机构、办事机构）审查", .must⟩
theorem rule_2c926628545b_7 (e : Evidence) :
    review check_2c926628545b_7 e = .met ↔ complete check_2c926628545b_7 e :=
  met_iff check_2c926628545b_7 e
example : tests check_2c926628545b_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第二十一条（节选）　修改后的规范性文件应当重新公布，并按照本条例的规定报送备案。
同案两步履行核对
-/
def check_2c926628545b_21 : Rule :=
  ⟨"修改后的规范性文件应当", "重新公布", "并", "按照本条例的规定报送备案", .must⟩
theorem rule_2c926628545b_21 (e : Evidence) :
    review check_2c926628545b_21 e = .met ↔ complete check_2c926628545b_21 e :=
  met_iff check_2c926628545b_21 e
example : tests check_2c926628545b_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第三十条（节选）　导游从业人员、景点讲解人员等应当在指定地点候客，不得拉客揽客。
同案履行及禁止核对
-/
def check_0810c7e216df_30 : Rule :=
  ⟨"导游从业人员、景点讲解人员等应当", "在指定地点候客", "不得", "拉客揽客", .mustNot⟩
theorem rule_0810c7e216df_30 (e : Evidence) :
    review check_0810c7e216df_30 e = .met ↔ complete check_0810c7e216df_30 e :=
  met_iff check_0810c7e216df_30 e
example : tests check_0810c7e216df_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第八条（节选）　县级以上人民政府财政用于科学技术的经费的增长幅度，应当高于本级财政经常性收入的增长幅度，并优先用于高新技术研究开发与成果转化。
同案两步履行核对
-/
def check_416b856e0530_8 : Rule :=
  ⟨"县级以上人民政府财政用于科学技术的经费的增长幅度，应当", "高于本级财政经常性收入的增长幅度", "并", "优先用于高新技术研究开发与成果转化", .must⟩
theorem rule_416b856e0530_8 (e : Evidence) :
    review check_416b856e0530_8 e = .met ↔ complete check_416b856e0530_8 e :=
  met_iff check_416b856e0530_8 e
example : tests check_416b856e0530_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
