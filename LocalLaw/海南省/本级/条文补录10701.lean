import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第二条（节选）　海南国际旅游岛建设发展应当着力构建以旅游业为龙头、现代服务业为主导的特色经济结构和更具活力的体制机制，注重保障和改善民生，逐步将海南建设成为我国旅游业改革创新的试验区、世界一流的海岛休闲度假旅游目的地、全国生态文明建设示范区、国际经济合作和文化交流的重要平台、南海资源开发和服务基地、国家热带现代农业基地。
主语或事项与履行记录
-/
def check_9227e2f3ffe9_2 : Rule :=
  ⟨"海南国际旅游岛建设发展", .subject, "应当着力构建以旅游业为龙头、现代服务业为主导的特色经济结构和更具活力的体制机制，注重保障和改善民生，逐步将海南建设成为我国旅游业改革创新的试验区、世界一流的海岛休闲度假旅游目的地、全国生态文明建设示范区、国际经济合作和文化交流的重要平台、南海资源开发和服务基地、国家热带现代农业基地"⟩
theorem rule_9227e2f3ffe9_2 (e : Evidence) :
    review check_9227e2f3ffe9_2 e = .supports ↔ e.scope check_9227e2f3ffe9_2.lead = .yes ∧
      e.subject check_9227e2f3ffe9_2.lead = .yes ∧ frameMatches check_9227e2f3ffe9_2 e = .yes ∧ e.excepted = .no ∧
      found check_9227e2f3ffe9_2 e true = true ∧ found check_9227e2f3ffe9_2 e false = false :=
  support_iff check_9227e2f3ffe9_2 e
set_option maxRecDepth 4096 in
example : tests check_9227e2f3ffe9_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第十八条（节选）　单位和个人设置的废弃物储存、处理设施或者场所，应当采取必要的措施，防治堆放的废弃物产生的污水渗漏、溢流和废弃物散落等对水环境的污染。
主语或事项与履行记录
-/
def check_d858a1088755_18 : Rule :=
  ⟨"单位和个人设置的废弃物储存、处理设施或者场所，", .subject, "应当采取必要的措施，防治堆放的废弃物产生的污水渗漏、溢流和废弃物散落等对水环境的污染"⟩
theorem rule_d858a1088755_18 (e : Evidence) :
    review check_d858a1088755_18 e = .supports ↔ e.scope check_d858a1088755_18.lead = .yes ∧
      e.subject check_d858a1088755_18.lead = .yes ∧ frameMatches check_d858a1088755_18 e = .yes ∧ e.excepted = .no ∧
      found check_d858a1088755_18 e true = true ∧ found check_d858a1088755_18 e false = false :=
  support_iff check_d858a1088755_18 e
example : tests check_d858a1088755_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第六条（节选）　乡镇人民代表大会实行民主集中制原则，应当充分发扬民主，集体行使职权。
主语或事项与履行记录
-/
def check_3763467d367c_6 : Rule :=
  ⟨"乡镇人民代表大会实行民主集中制原则，", .subject, "应当充分发扬民主，集体行使职权"⟩
theorem rule_3763467d367c_6 (e : Evidence) :
    review check_3763467d367c_6 e = .supports ↔ e.scope check_3763467d367c_6.lead = .yes ∧
      e.subject check_3763467d367c_6.lead = .yes ∧ frameMatches check_3763467d367c_6 e = .yes ∧ e.excepted = .no ∧
      found check_3763467d367c_6 e true = true ∧ found check_3763467d367c_6 e false = false :=
  support_iff check_3763467d367c_6 e
example : tests check_3763467d367c_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第六条（节选）　在省人民代表大会会议期间，代表团或者代表联名提出的质询案，应当在主席团决定的截止时间前送交大会秘书处。
办理场合与履行记录
-/
def check_f3291d371061_6 : Rule :=
  ⟨"在省人民代表大会会议期间，代表团或者代表联名提出的质询案，", .event, "应当在主席团决定的截止时间前送交大会秘书处"⟩
theorem rule_f3291d371061_6 (e : Evidence) :
    review check_f3291d371061_6 e = .supports ↔ e.scope check_f3291d371061_6.lead = .yes ∧
      e.subject check_f3291d371061_6.lead = .yes ∧ frameMatches check_f3291d371061_6 e = .yes ∧ e.excepted = .no ∧
      found check_f3291d371061_6 e true = true ∧ found check_f3291d371061_6 e false = false :=
  support_iff check_f3291d371061_6 e
example : tests check_f3291d371061_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第十条（节选）　新设机构的国家机关工作人员任命案，应当同时附批准设立该机构的文件。
主语或事项与履行记录
-/
def check_172da9795a45_10 : Rule :=
  ⟨"新设机构的国家机关工作人员任命案，", .subject, "应当同时附批准设立该机构的文件"⟩
theorem rule_172da9795a45_10 (e : Evidence) :
    review check_172da9795a45_10 e = .supports ↔ e.scope check_172da9795a45_10.lead = .yes ∧
      e.subject check_172da9795a45_10.lead = .yes ∧ frameMatches check_172da9795a45_10 e = .yes ∧ e.excepted = .no ∧
      found check_172da9795a45_10 e true = true ∧ found check_172da9795a45_10 e false = false :=
  support_iff check_172da9795a45_10 e
example : tests check_172da9795a45_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第十九条（节选）　选区划分应当便于选民参加选举活动和了解代表候选人，便于代表联系选民和选民对代表的监督、罢免、补选。
主语或事项与履行记录
-/
def check_0c99e12c1a6d_19 : Rule :=
  ⟨"选区划分", .subject, "应当便于选民参加选举活动和了解代表候选人，便于代表联系选民和选民对代表的监督、罢免、补选"⟩
theorem rule_0c99e12c1a6d_19 (e : Evidence) :
    review check_0c99e12c1a6d_19 e = .supports ↔ e.scope check_0c99e12c1a6d_19.lead = .yes ∧
      e.subject check_0c99e12c1a6d_19.lead = .yes ∧ frameMatches check_0c99e12c1a6d_19 e = .yes ∧ e.excepted = .no ∧
      found check_0c99e12c1a6d_19 e true = true ∧ found check_0c99e12c1a6d_19 e false = false :=
  support_iff check_0c99e12c1a6d_19 e
example : tests check_0c99e12c1a6d_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第十七条（节选）　县级以上人大财政经济委员会或者在市、县（区）、自治县人民代表大会召开期间设立的有关预算审查委员会，应当根据各代表团的审议意见，参考初步审查意见对本级预算草案进行审查，提出审查结果报告。
主语或事项与履行记录
-/
def check_3becb9c2f46d_17 : Rule :=
  ⟨"县级以上人大财政经济委员会或者在市、县（区）、自治县人民代表大会召开期间设立的有关预算审查委员会，", .subject, "应当根据各代表团的审议意见，参考初步审查意见对本级预算草案进行审查，提出审查结果报告"⟩
theorem rule_3becb9c2f46d_17 (e : Evidence) :
    review check_3becb9c2f46d_17 e = .supports ↔ e.scope check_3becb9c2f46d_17.lead = .yes ∧
      e.subject check_3becb9c2f46d_17.lead = .yes ∧ frameMatches check_3becb9c2f46d_17 e = .yes ∧ e.excepted = .no ∧
      found check_3becb9c2f46d_17 e true = true ∧ found check_3becb9c2f46d_17 e false = false :=
  support_iff check_3becb9c2f46d_17 e
example : tests check_3becb9c2f46d_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文节选
第三条（节选）　对人民群众来信来访必须严格按照法律和政策的有关规定，坚持实事求是，妥善解决人民群众提出的问题。
主语或事项与履行记录
-/
def check_c556b32112ac_3 : Rule :=
  ⟨"对人民群众来信来访", .subject, "必须严格按照法律和政策的有关规定，坚持实事求是，妥善解决人民群众提出的问题"⟩
theorem rule_c556b32112ac_3 (e : Evidence) :
    review check_c556b32112ac_3 e = .supports ↔ e.scope check_c556b32112ac_3.lead = .yes ∧
      e.subject check_c556b32112ac_3.lead = .yes ∧ frameMatches check_c556b32112ac_3 e = .yes ∧ e.excepted = .no ∧
      found check_c556b32112ac_3 e true = true ∧ found check_c556b32112ac_3 e false = false :=
  support_iff check_c556b32112ac_3 e
example : tests check_c556b32112ac_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第三十九条（节选）　县级以上人民政府对利用淤泥、垃圾进行沼气开发、堆肥、焚烧发电等资源化利用的项目，应当给予扶持。
主语或事项与履行记录
-/
def check_062b51c15ee9_39 : Rule :=
  ⟨"县级以上人民政府对利用淤泥、垃圾进行沼气开发、堆肥、焚烧发电等资源化利用的项目，", .subject, "应当给予扶持"⟩
theorem rule_062b51c15ee9_39 (e : Evidence) :
    review check_062b51c15ee9_39 e = .supports ↔ e.scope check_062b51c15ee9_39.lead = .yes ∧
      e.subject check_062b51c15ee9_39.lead = .yes ∧ frameMatches check_062b51c15ee9_39 e = .yes ∧ e.excepted = .no ∧
      found check_062b51c15ee9_39 e true = true ∧ found check_062b51c15ee9_39 e false = false :=
  support_iff check_062b51c15ee9_39 e
example : tests check_062b51c15ee9_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第三十五条（节选）　国际商事调解机构调解国际商事纠纷，应当依照相关法律法规，尊重国际惯例，遵守该机构的调解规则或者当事人协商确定的规则。
主语或事项与履行记录
-/
def check_efdd6ec6e3bf_35 : Rule :=
  ⟨"国际商事调解机构调解国际商事纠纷，", .subject, "应当依照相关法律法规，尊重国际惯例，遵守该机构的调解规则或者当事人协商确定的规则"⟩
theorem rule_efdd6ec6e3bf_35 (e : Evidence) :
    review check_efdd6ec6e3bf_35 e = .supports ↔ e.scope check_efdd6ec6e3bf_35.lead = .yes ∧
      e.subject check_efdd6ec6e3bf_35.lead = .yes ∧ frameMatches check_efdd6ec6e3bf_35 e = .yes ∧ e.excepted = .no ∧
      found check_efdd6ec6e3bf_35 e true = true ∧ found check_efdd6ec6e3bf_35 e false = false :=
  support_iff check_efdd6ec6e3bf_35 e
example : tests check_efdd6ec6e3bf_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第三条（节选）　防治大气污染，应当坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，以改善大气环境质量为目标，转变经济发展方式，优化产业结构和布局，调整能源结构、交通运输结构。
主语或事项与履行记录
-/
def check_2d7c3fc23df0_3 : Rule :=
  ⟨"防治大气污染，", .subject, "应当坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，以改善大气环境质量为目标，转变经济发展方式，优化产业结构和布局，调整能源结构、交通运输结构"⟩
theorem rule_2d7c3fc23df0_3 (e : Evidence) :
    review check_2d7c3fc23df0_3 e = .supports ↔ e.scope check_2d7c3fc23df0_3.lead = .yes ∧
      e.subject check_2d7c3fc23df0_3.lead = .yes ∧ frameMatches check_2d7c3fc23df0_3 e = .yes ∧ e.excepted = .no ∧
      found check_2d7c3fc23df0_3 e true = true ∧ found check_2d7c3fc23df0_3 e false = false :=
  support_iff check_2d7c3fc23df0_3 e
example : tests check_2d7c3fc23df0_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第六条（节选）　各级人民代表大会的代表中，应当有适当数量的妇女代表,并逐步提高妇女代表的比例。
主语或事项与履行记录
-/
def check_ca28d14acef3_6 : Rule :=
  ⟨"各级人民代表大会的代表中，", .subject, "应当有适当数量的妇女代表,并逐步提高妇女代表的比例"⟩
theorem rule_ca28d14acef3_6 (e : Evidence) :
    review check_ca28d14acef3_6 e = .supports ↔ e.scope check_ca28d14acef3_6.lead = .yes ∧
      e.subject check_ca28d14acef3_6.lead = .yes ∧ frameMatches check_ca28d14acef3_6 e = .yes ∧ e.excepted = .no ∧
      found check_ca28d14acef3_6 e true = true ∧ found check_ca28d14acef3_6 e false = false :=
  support_iff check_ca28d14acef3_6 e
example : tests check_ca28d14acef3_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第七条（节选）　县级以上各级国家机关的领导成员中，应当有适当数量的妇女干部。
主语或事项与履行记录
-/
def check_ca28d14acef3_7 : Rule :=
  ⟨"县级以上各级国家机关的领导成员中，", .subject, "应当有适当数量的妇女干部"⟩
theorem rule_ca28d14acef3_7 (e : Evidence) :
    review check_ca28d14acef3_7 e = .supports ↔ e.scope check_ca28d14acef3_7.lead = .yes ∧
      e.subject check_ca28d14acef3_7.lead = .yes ∧ frameMatches check_ca28d14acef3_7 e = .yes ∧ e.excepted = .no ∧
      found check_ca28d14acef3_7 e true = true ∧ found check_ca28d14acef3_7 e false = false :=
  support_iff check_ca28d14acef3_7 e
example : tests check_ca28d14acef3_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第二十条（节选）　在分配遗产时，同一顺序的法定继承人中，在同等条件下，对生活有特殊困难的缺乏劳动能力的妇女应当给予照顾。
办理场合与履行记录
-/
def check_ca28d14acef3_20 : Rule :=
  ⟨"在分配遗产时，同一顺序的法定继承人中，在同等条件下，对生活有特殊困难的缺乏劳动能力的妇女", .event, "应当给予照顾"⟩
theorem rule_ca28d14acef3_20 (e : Evidence) :
    review check_ca28d14acef3_20 e = .supports ↔ e.scope check_ca28d14acef3_20.lead = .yes ∧
      e.subject check_ca28d14acef3_20.lead = .yes ∧ frameMatches check_ca28d14acef3_20 e = .yes ∧ e.excepted = .no ∧
      found check_ca28d14acef3_20 e true = true ∧ found check_ca28d14acef3_20 e false = false :=
  support_iff check_ca28d14acef3_20 e
example : tests check_ca28d14acef3_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第二十四条（节选）　土地承包经营权集中成批流转，涉及多个承包方的，受让方应当与每个承包方分别签订土地承包经营权流转合同。
前件与履行记录
-/
def check_12f4262db827_24 : Rule :=
  ⟨"土地承包经营权集中成批流转，涉及多个承包方的，受让方", .condition, "应当与每个承包方分别签订土地承包经营权流转合同"⟩
theorem rule_12f4262db827_24 (e : Evidence) :
    review check_12f4262db827_24 e = .supports ↔ e.scope check_12f4262db827_24.lead = .yes ∧
      e.subject check_12f4262db827_24.lead = .yes ∧ frameMatches check_12f4262db827_24 e = .yes ∧ e.excepted = .no ∧
      found check_12f4262db827_24 e true = true ∧ found check_12f4262db827_24 e false = false :=
  support_iff check_12f4262db827_24 e
example : tests check_12f4262db827_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第三十四条（节选）　村集体经济收入应当适当用于村公共事务和公益事业、村民委员会运转保障以及误工人员补贴。
主语或事项与履行记录
-/
def check_c0a2890281fb_34 : Rule :=
  ⟨"村集体经济收入", .subject, "应当适当用于村公共事务和公益事业、村民委员会运转保障以及误工人员补贴"⟩
theorem rule_c0a2890281fb_34 (e : Evidence) :
    review check_c0a2890281fb_34 e = .supports ↔ e.scope check_c0a2890281fb_34.lead = .yes ∧
      e.subject check_c0a2890281fb_34.lead = .yes ∧ frameMatches check_c0a2890281fb_34 e = .yes ∧ e.excepted = .no ∧
      found check_c0a2890281fb_34 e true = true ∧ found check_c0a2890281fb_34 e false = false :=
  support_iff check_c0a2890281fb_34 e
example : tests check_c0a2890281fb_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第六条（节选）　残疾人较多的企事业单位，职工代表大会应当有残疾职工代表。
主语或事项与履行记录
-/
def check_557cbf929148_6 : Rule :=
  ⟨"残疾人较多的企事业单位，职工代表大会", .subject, "应当有残疾职工代表"⟩
theorem rule_557cbf929148_6 (e : Evidence) :
    review check_557cbf929148_6 e = .supports ↔ e.scope check_557cbf929148_6.lead = .yes ∧
      e.subject check_557cbf929148_6.lead = .yes ∧ frameMatches check_557cbf929148_6 e = .yes ∧ e.excepted = .no ∧
      found check_557cbf929148_6 e true = true ∧ found check_557cbf929148_6 e false = false :=
  support_iff check_557cbf929148_6 e
example : tests check_557cbf929148_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第二十二条（节选）　托育机构、幼儿园工作人员，每年必须进行健康检查，取得健康证明书后才能上岗。
主语或事项与履行记录
-/
def check_f3c812443516_22 : Rule :=
  ⟨"托育机构、幼儿园工作人员，每年", .subject, "必须进行健康检查，取得健康证明书后才能上岗"⟩
theorem rule_f3c812443516_22 (e : Evidence) :
    review check_f3c812443516_22 e = .supports ↔ e.scope check_f3c812443516_22.lead = .yes ∧
      e.subject check_f3c812443516_22.lead = .yes ∧ frameMatches check_f3c812443516_22 e = .yes ∧ e.excepted = .no ∧
      found check_f3c812443516_22 e true = true ∧ found check_f3c812443516_22 e false = false :=
  support_iff check_f3c812443516_22 e
example : tests check_f3c812443516_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第二十三条（节选）　用海申请人或者中标人、竞得人应当凭用海批复或者海域使用权出让合同，以及海域使用金缴纳或者减免凭证等材料，向项目所在地的沿海市、县、自治县人民政府不动产登记机构申请登记，不动产登记机构依法向海域使用申请人颁发不动产权属证书。
主语或事项与履行记录
-/
def check_8cd26a304bbc_23 : Rule :=
  ⟨"用海申请人或者中标人、竞得人", .subject, "应当凭用海批复或者海域使用权出让合同，以及海域使用金缴纳或者减免凭证等材料，向项目所在地的沿海市、县、自治县人民政府不动产登记机构申请登记，不动产登记机构依法向海域使用申请人颁发不动产权属证书"⟩
theorem rule_8cd26a304bbc_23 (e : Evidence) :
    review check_8cd26a304bbc_23 e = .supports ↔ e.scope check_8cd26a304bbc_23.lead = .yes ∧
      e.subject check_8cd26a304bbc_23.lead = .yes ∧ frameMatches check_8cd26a304bbc_23 e = .yes ∧ e.excepted = .no ∧
      found check_8cd26a304bbc_23 e true = true ∧ found check_8cd26a304bbc_23 e false = false :=
  support_iff check_8cd26a304bbc_23 e
example : tests check_8cd26a304bbc_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第十八条（节选）　审计机关正职和副职负责人的任免，应当事先书面征求上一级审计机关的意见。
主语或事项与履行记录
-/
def check_c1ad6430e66b_18 : Rule :=
  ⟨"审计机关正职和副职负责人的任免，", .subject, "应当事先书面征求上一级审计机关的意见"⟩
theorem rule_c1ad6430e66b_18 (e : Evidence) :
    review check_c1ad6430e66b_18 e = .supports ↔ e.scope check_c1ad6430e66b_18.lead = .yes ∧
      e.subject check_c1ad6430e66b_18.lead = .yes ∧ frameMatches check_c1ad6430e66b_18 e = .yes ∧ e.excepted = .no ∧
      found check_c1ad6430e66b_18 e true = true ∧ found check_c1ad6430e66b_18 e false = false :=
  support_iff check_c1ad6430e66b_18 e
example : tests check_c1ad6430e66b_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第四十六条（节选）　审计机关实施经济责任审计，应当对被审计对象履行经济责任过程中存在问题所应负责任的性质和类别提出审计意见。
主语或事项与履行记录
-/
def check_c1ad6430e66b_46 : Rule :=
  ⟨"审计机关实施经济责任审计，", .subject, "应当对被审计对象履行经济责任过程中存在问题所应负责任的性质和类别提出审计意见"⟩
theorem rule_c1ad6430e66b_46 (e : Evidence) :
    review check_c1ad6430e66b_46 e = .supports ↔ e.scope check_c1ad6430e66b_46.lead = .yes ∧
      e.subject check_c1ad6430e66b_46.lead = .yes ∧ frameMatches check_c1ad6430e66b_46 e = .yes ∧ e.excepted = .no ∧
      found check_c1ad6430e66b_46 e true = true ∧ found check_c1ad6430e66b_46 e false = false :=
  support_iff check_c1ad6430e66b_46 e
example : tests check_c1ad6430e66b_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第二十九条（节选）　应征公民服现役，必须经县级以上征兵办公室批准。
主语或事项与履行记录
-/
def check_01ae8465a5f7_29 : Rule :=
  ⟨"应征公民服现役，", .subject, "必须经县级以上征兵办公室批准"⟩
theorem rule_01ae8465a5f7_29 (e : Evidence) :
    review check_01ae8465a5f7_29 e = .supports ↔ e.scope check_01ae8465a5f7_29.lead = .yes ∧
      e.subject check_01ae8465a5f7_29.lead = .yes ∧ frameMatches check_01ae8465a5f7_29 e = .yes ∧ e.excepted = .no ∧
      found check_01ae8465a5f7_29 e true = true ∧ found check_01ae8465a5f7_29 e false = false :=
  support_iff check_01ae8465a5f7_29 e
example : tests check_01ae8465a5f7_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第十三条（节选）　志愿者应当具备与所从事的志愿服务活动相适应的民事行为能力。
主语或事项与履行记录
-/
def check_6f1dcee04ca7_13 : Rule :=
  ⟨"志愿者", .subject, "应当具备与所从事的志愿服务活动相适应的民事行为能力"⟩
theorem rule_6f1dcee04ca7_13 (e : Evidence) :
    review check_6f1dcee04ca7_13 e = .supports ↔ e.scope check_6f1dcee04ca7_13.lead = .yes ∧
      e.subject check_6f1dcee04ca7_13.lead = .yes ∧ frameMatches check_6f1dcee04ca7_13 e = .yes ∧ e.excepted = .no ∧
      found check_6f1dcee04ca7_13 e true = true ∧ found check_6f1dcee04ca7_13 e false = false :=
  support_iff check_6f1dcee04ca7_13 e
example : tests check_6f1dcee04ca7_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第二十条（节选）　村民委员会成员候选人中，应当至少有一个妇女名额。
主语或事项与履行记录
-/
def check_95be9d924bec_20 : Rule :=
  ⟨"村民委员会成员候选人中，", .subject, "应当至少有一个妇女名额"⟩
theorem rule_95be9d924bec_20 (e : Evidence) :
    review check_95be9d924bec_20 e = .supports ↔ e.scope check_95be9d924bec_20.lead = .yes ∧
      e.subject check_95be9d924bec_20.lead = .yes ∧ frameMatches check_95be9d924bec_20 e = .yes ∧ e.excepted = .no ∧
      found check_95be9d924bec_20 e true = true ∧ found check_95be9d924bec_20 e false = false :=
  support_iff check_95be9d924bec_20 e
example : tests check_95be9d924bec_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第十四条（节选）　对于连锁企业标准化门店和统一采购的产品，在安全风险可控的前提下，市、县（区）、自治县人民政府和省级业务主管部门应当在本地区、本领域强化行政检查数据共享，避免对同一批次产品重复检查。
主语或事项与履行记录
-/
def check_ea681ae97780_14 : Rule :=
  ⟨"对于连锁企业标准化门店和统一采购的产品，在安全风险可控的前提下，市、县（区）、自治县人民政府和省级业务主管部门", .subject, "应当在本地区、本领域强化行政检查数据共享，避免对同一批次产品重复检查"⟩
theorem rule_ea681ae97780_14 (e : Evidence) :
    review check_ea681ae97780_14 e = .supports ↔ e.scope check_ea681ae97780_14.lead = .yes ∧
      e.subject check_ea681ae97780_14.lead = .yes ∧ frameMatches check_ea681ae97780_14 e = .yes ∧ e.excepted = .no ∧
      found check_ea681ae97780_14 e true = true ∧ found check_ea681ae97780_14 e false = false :=
  support_iff check_ea681ae97780_14 e
example : tests check_ea681ae97780_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第九条（节选）　各有关部门和单位向税务机关提供的涉税信息应当真实、准确、及时、完整。
主语或事项与履行记录
-/
def check_4aad6caace83_9 : Rule :=
  ⟨"各有关部门和单位向税务机关提供的涉税信息", .subject, "应当真实、准确、及时、完整"⟩
theorem rule_4aad6caace83_9 (e : Evidence) :
    review check_4aad6caace83_9 e = .supports ↔ e.scope check_4aad6caace83_9.lead = .yes ∧
      e.subject check_4aad6caace83_9.lead = .yes ∧ frameMatches check_4aad6caace83_9 e = .yes ∧ e.excepted = .no ∧
      found check_4aad6caace83_9 e true = true ∧ found check_4aad6caace83_9 e false = false :=
  support_iff check_4aad6caace83_9 e
example : tests check_4aad6caace83_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第三条（节选）　网格化服务管理工作应当坚持中国共产党的领导，完善网格化管理、精细化服务、信息化支撑的基层治理平台，整合相关职能部门资源力量，健全跨层级联动、跨部门协同的沟通协作机制，推动社会治理和服务重心向基层下移，实现网格内社会治理事项一站式接收、一揽子处理。
主语或事项与履行记录
-/
def check_60bfad2c2212_3 : Rule :=
  ⟨"网格化服务管理工作", .subject, "应当坚持中国共产党的领导，完善网格化管理、精细化服务、信息化支撑的基层治理平台，整合相关职能部门资源力量，健全跨层级联动、跨部门协同的沟通协作机制，推动社会治理和服务重心向基层下移，实现网格内社会治理事项一站式接收、一揽子处理"⟩
theorem rule_60bfad2c2212_3 (e : Evidence) :
    review check_60bfad2c2212_3 e = .supports ↔ e.scope check_60bfad2c2212_3.lead = .yes ∧
      e.subject check_60bfad2c2212_3.lead = .yes ∧ frameMatches check_60bfad2c2212_3 e = .yes ∧ e.excepted = .no ∧
      found check_60bfad2c2212_3 e true = true ∧ found check_60bfad2c2212_3 e false = false :=
  support_iff check_60bfad2c2212_3 e
set_option maxRecDepth 4096 in
example : tests check_60bfad2c2212_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第十二条（节选）　国际船舶登记申请材料应当使用格式文本。
主语或事项与履行记录
-/
def check_b4a055744cc3_12 : Rule :=
  ⟨"国际船舶登记申请材料", .subject, "应当使用格式文本"⟩
theorem rule_b4a055744cc3_12 (e : Evidence) :
    review check_b4a055744cc3_12 e = .supports ↔ e.scope check_b4a055744cc3_12.lead = .yes ∧
      e.subject check_b4a055744cc3_12.lead = .yes ∧ frameMatches check_b4a055744cc3_12 e = .yes ∧ e.excepted = .no ∧
      found check_b4a055744cc3_12 e true = true ∧ found check_b4a055744cc3_12 e false = false :=
  support_iff check_b4a055744cc3_12 e
example : tests check_b4a055744cc3_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
