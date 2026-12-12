import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第十三条（节选）　在室外吸烟、烧香、燃烛或者燃放烟花爆竹的，应当按照管委会的相关规定进行。
条件义务
-/
def check_e398a73395eb_13 : Clause := .duty "在室外吸烟、烧香、燃烛或者燃放烟花爆竹的" "" "按照管委会的相关规定进行"
theorem rule_e398a73395eb_13 (f : Key → Fact) :
    evaluate check_e398a73395eb_13 f = .opposed ↔ Opposed check_e398a73395eb_13 f :=
  opposed_iff _ _
example : probes check_e398a73395eb_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第十五条（节选）　需要建设防治污染设施的，必须与主体工程同时设计、同时施工、同时投产使用。
条件义务
-/
def check_e398a73395eb_15 : Clause := .duty "需要建设防治污染设施的" "" "与主体工程同时设计、同时施工、同时投产使用"
theorem rule_e398a73395eb_15 (f : Key → Fact) :
    evaluate check_e398a73395eb_15 f = .opposed ↔ Opposed check_e398a73395eb_15 f :=
  opposed_iff _ _
example : probes check_e398a73395eb_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第三十九条（节选）　未提供专利证明文件的，有关单位不得为其设计、制作或者发布广告。
条件禁止
-/
def check_f5980266d9bc_39 : Clause := .ban "未提供专利证明文件的" "有关单位" "为其设计、制作或者发布广告"
theorem rule_f5980266d9bc_39 (f : Key → Fact) :
    evaluate check_f5980266d9bc_39 f = .opposed ↔ Opposed check_f5980266d9bc_39 f :=
  opposed_iff _ _
example : probes check_f5980266d9bc_39 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第三十八条（节选）　人力资源服务机构从事网络招聘服务的，应当依法履行网络安全和信息保护等义务。
条件义务
-/
def check_9979e6132a52_38 : Clause := .duty "人力资源服务机构从事网络招聘服务的" "" "依法履行网络安全和信息保护等义务"
theorem rule_9979e6132a52_38 (f : Key → Fact) :
    evaluate check_9979e6132a52_38 f = .opposed ↔ Opposed check_9979e6132a52_38 f :=
  opposed_iff _ _
example : probes check_9979e6132a52_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_f6f074ff7291_19 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_f6f074ff7291_19 (f : Key → Fact) :
    evaluate check_f6f074ff7291_19 f = .opposed ↔ Opposed check_f6f074ff7291_19 f :=
  opposed_iff _ _
example : probes check_f6f074ff7291_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第三十条（节选）　对有关专门委员会或者工作委员会提出的意见没有采纳的，应当予以反馈。
条件义务
-/
def check_f6f074ff7291_30 : Clause := .duty "对有关专门委员会或者工作委员会提出的意见没有采纳的" "" "予以反馈"
theorem rule_f6f074ff7291_30 (f : Key → Fact) :
    evaluate check_f6f074ff7291_30 f = .opposed ↔ Opposed check_f6f074ff7291_30 f :=
  opposed_iff _ _
example : probes check_f6f074ff7291_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第七十九条（节选）　未按时将法规案提请审议的，应当向省人民代表大会常务委员会报告并说明情况。
条件义务
-/
def check_f6f074ff7291_79 : Clause := .duty "未按时将法规案提请审议的" "" "向省人民代表大会常务委员会报告并说明情况"
theorem rule_f6f074ff7291_79 (f : Key → Fact) :
    evaluate check_f6f074ff7291_79 f = .opposed ↔ Opposed check_f6f074ff7291_79 f :=
  opposed_iff _ _
example : probes check_f6f074ff7291_79 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第八十八条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向省人民代表大会常务委员会说明情况。
条件义务
-/
def check_f6f074ff7291_88 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向省人民代表大会常务委员会说明情况"
theorem rule_f6f074ff7291_88 (f : Key → Fact) :
    evaluate check_f6f074ff7291_88 f = .opposed ↔ Opposed check_f6f074ff7291_88 f :=
  opposed_iff _ _
example : probes check_f6f074ff7291_88 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第十六条（节选）　情况复杂需要延长期限的，应当经主任会议同意。
条件义务
-/
def check_02df75c25954_16 : Clause := .duty "情况复杂需要延长期限的" "" "经主任会议同意"
theorem rule_02df75c25954_16 (f : Key → Fact) :
    evaluate check_02df75c25954_16 f = .opposed ↔ Opposed check_02df75c25954_16 f :=
  opposed_iff _ _
example : probes check_02df75c25954_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第二十七条（节选）　在审议中如发现拟任人选有重大问题或者有争议的，提请机关应当作出说明。
条件义务
-/
def check_71f958398023_27 : Clause := .duty "在审议中如发现拟任人选有重大问题或者有争议的" "提请机关" "作出说明"
theorem rule_71f958398023_27 (f : Key → Fact) :
    evaluate check_71f958398023_27 f = .opposed ↔ Opposed check_71f958398023_27 f :=
  opposed_iff _ _
example : probes check_71f958398023_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文节选
第六条（节选）　凡不具备法律规定的法官、检察官任职资格条件的，不得提请省人大常委会审议。
条件禁止
-/
def check_696ac2433f5d_6 : Clause := .ban "凡不具备法律规定的法官、检察官任职资格条件的" "" "提请省人大常委会审议"
theorem rule_696ac2433f5d_6 (f : Key → Fact) :
    evaluate check_696ac2433f5d_6 f = .opposed ↔ Opposed check_696ac2433f5d_6 f :=
  opposed_iff _ _
example : probes check_696ac2433f5d_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文节选
第十四条（节选）　有关机关应当书面答复省人大代表，并抄送任免工作机构。
并列义务
-/
def check_696ac2433f5d_14 : Clause := .both "有关机关" "书面答复省人大代表" "抄送任免工作机构"
theorem rule_696ac2433f5d_14 (f : Key → Fact) :
    evaluate check_696ac2433f5d_14 f = .opposed ↔ Opposed check_696ac2433f5d_14 f :=
  opposed_iff _ _
example : probes check_696ac2433f5d_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第十七条（节选）　测评结果为不满意的，报告机关应当在下次常委会会议上重作报告。
条件义务
-/
def check_00c214b84e8b_17 : Clause := .duty "测评结果为不满意的" "报告机关" "在下次常委会会议上重作报告"
theorem rule_00c214b84e8b_17 (f : Key → Fact) :
    evaluate check_00c214b84e8b_17 f = .opposed ↔ Opposed check_00c214b84e8b_17 f :=
  opposed_iff _ _
example : probes check_00c214b84e8b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第二十一条（节选）　情况复杂需要延长期限的，应当经主任会议同意。
条件义务
-/
def check_00c214b84e8b_21 : Clause := .duty "情况复杂需要延长期限的" "" "经主任会议同意"
theorem rule_00c214b84e8b_21 (f : Key → Fact) :
    evaluate check_00c214b84e8b_21 f = .opposed ↔ Opposed check_00c214b84e8b_21 f :=
  opposed_iff _ _
example : probes check_00c214b84e8b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dce578ea3239
原文节选
第十六条（节选）　出席会议的常务委员会组成人员应当履行参加表决的法定职责，并服从依法表决的结果。
并列义务
-/
def check_31e115af7719_16 : Clause := .both "出席会议的常务委员会组成人员" "履行参加表决的法定职责" "服从依法表决的结果"
theorem rule_31e115af7719_16 (f : Key → Fact) :
    evaluate check_31e115af7719_16 f = .opposed ↔ Opposed check_31e115af7719_16 f :=
  opposed_iff _ _
example : probes check_31e115af7719_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dce578ea3239
原文节选
第二十五条（节选）　常务委员会组成人员未经批准一年内两次不出席常务委员会会议的，应当提出辞去组成人员职务的申请。
条件义务
-/
def check_31e115af7719_25 : Clause := .duty "常务委员会组成人员未经批准一年内两次不出席常务委员会会议的" "" "提出辞去组成人员职务的申请"
theorem rule_31e115af7719_25 (f : Key → Fact) :
    evaluate check_31e115af7719_25 f = .opposed ↔ Opposed check_31e115af7719_25 f :=
  opposed_iff _ _
example : probes check_31e115af7719_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第十五条（节选）　主任会议决定不提请常务委员会会议审议的，应当向常务委员会报告或者向提案人说明。
条件义务
-/
def check_2ae63ddb6c9a_15 : Clause := .duty "主任会议决定不提请常务委员会会议审议的" "" "向常务委员会报告或者向提案人说明"
theorem rule_2ae63ddb6c9a_15 (f : Key → Fact) :
    evaluate check_2ae63ddb6c9a_15 f = .opposed ↔ Opposed check_2ae63ddb6c9a_15 f :=
  opposed_iff _ _
example : probes check_2ae63ddb6c9a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第七十二条（节选）　提供材料的公民要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_718df954bca4_72 : Clause := .duty "提供材料的公民要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_718df954bca4_72 (f : Key → Fact) :
    evaluate check_718df954bca4_72 f = .opposed ↔ Opposed check_718df954bca4_72 f :=
  opposed_iff _ _
example : probes check_718df954bca4_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第二十三条（节选）　纠纷当事人对人民调解员提出回避要求的，人民调解委员会应当予以更换。
条件义务
-/
def check_d4b4f63cb8ab_23 : Clause := .duty "纠纷当事人对人民调解员提出回避要求的" "人民调解委员会" "予以更换"
theorem rule_d4b4f63cb8ab_23 (f : Key → Fact) :
    evaluate check_d4b4f63cb8ab_23 f = .opposed ↔ Opposed check_d4b4f63cb8ab_23 f :=
  opposed_iff _ _
example : probes check_d4b4f63cb8ab_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第六条（节选）　经营者依法自主制定商品价格和服务价格的，应当遵循公平、合法和诚实信用的原则。
条件义务
-/
def check_5ab207dc2548_6 : Clause := .duty "经营者依法自主制定商品价格和服务价格的" "" "遵循公平、合法和诚实信用的原则"
theorem rule_5ab207dc2548_6 (f : Key → Fact) :
    evaluate check_5ab207dc2548_6 f = .opposed ↔ Opposed check_5ab207dc2548_6 f :=
  opposed_iff _ _
example : probes check_5ab207dc2548_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第十六条（节选）　省人民政府财政、发展改革等部门应当向社会公布行政事业性收费目录清单，并及时进行动态调整。
并列义务
-/
def check_5ab207dc2548_16 : Clause := .both "省人民政府财政、发展改革等部门" "向社会公布行政事业性收费目录清单" "及时进行动态调整"
theorem rule_5ab207dc2548_16 (f : Key → Fact) :
    evaluate check_5ab207dc2548_16 f = .opposed ↔ Opposed check_5ab207dc2548_16 f :=
  opposed_iff _ _
example : probes check_5ab207dc2548_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第十条（节选）　违反规定的，应当依法承担相应的法律责任。
条件义务
-/
def check_7a3bfb0c86f2_10 : Clause := .duty "违反规定的" "" "依法承担相应的法律责任"
theorem rule_7a3bfb0c86f2_10 (f : Key → Fact) :
    evaluate check_7a3bfb0c86f2_10 f = .opposed ↔ Opposed check_7a3bfb0c86f2_10 f :=
  opposed_iff _ _
example : probes check_7a3bfb0c86f2_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第十条（节选）　职工代表大会因故需要提前或者延期换届的，应当由职工代表大会或者其授权的机构决定。
条件义务
-/
def check_a57eea822575_10 : Clause := .duty "职工代表大会因故需要提前或者延期换届的" "" "由职工代表大会或者其授权的机构决定"
theorem rule_a57eea822575_10 (f : Key → Fact) :
    evaluate check_a57eea822575_10 f = .opposed ↔ Opposed check_a57eea822575_10 f :=
  opposed_iff _ _
example : probes check_a57eea822575_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第四十二条（节选）　人力资源和社会保障部门应当及时调查处理，并将结果通报地方总工会。
并列义务
-/
def check_a57eea822575_42 : Clause := .both "人力资源和社会保障部门" "及时调查处理" "将结果通报地方总工会"
theorem rule_a57eea822575_42 (f : Key → Fact) :
    evaluate check_a57eea822575_42 f = .opposed ↔ Opposed check_a57eea822575_42 f :=
  opposed_iff _ _
example : probes check_a57eea822575_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第七条（节选）　没有依据的，不得向企业收取行政事业性费用。
条件禁止
-/
def check_638c84fa5d80_7 : Clause := .ban "没有依据的" "" "向企业收取行政事业性费用"
theorem rule_638c84fa5d80_7 (f : Key → Fact) :
    evaluate check_638c84fa5d80_7 f = .opposed ↔ Opposed check_638c84fa5d80_7 f :=
  opposed_iff _ _
example : probes check_638c84fa5d80_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第八条（节选）　没有依据的，不得向企业收取政府性基金。
条件禁止
-/
def check_638c84fa5d80_8 : Clause := .ban "没有依据的" "" "向企业收取政府性基金"
theorem rule_638c84fa5d80_8 (f : Key → Fact) :
    evaluate check_638c84fa5d80_8 f = .opposed ↔ Opposed check_638c84fa5d80_8 f :=
  opposed_iff _ _
example : probes check_638c84fa5d80_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第九条（节选）　没有依据的，不得向企业集资。
条件禁止
-/
def check_638c84fa5d80_9 : Clause := .ban "没有依据的" "" "向企业集资"
theorem rule_638c84fa5d80_9 (f : Key → Fact) :
    evaluate check_638c84fa5d80_9 f = .opposed ↔ Opposed check_638c84fa5d80_9 f :=
  opposed_iff _ _
example : probes check_638c84fa5d80_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第十条（节选）　没有依据的，不得对企业实施行政处罚。
条件禁止
-/
def check_638c84fa5d80_10 : Clause := .ban "没有依据的" "" "对企业实施行政处罚"
theorem rule_638c84fa5d80_10 (f : Key → Fact) :
    evaluate check_638c84fa5d80_10 f = .opposed ↔ Opposed check_638c84fa5d80_10 f :=
  opposed_iff _ _
example : probes check_638c84fa5d80_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第十一条（节选）　没有依据的，不得对企业实施行政审批。
条件禁止
-/
def check_638c84fa5d80_11 : Clause := .ban "没有依据的" "" "对企业实施行政审批"
theorem rule_638c84fa5d80_11 (f : Key → Fact) :
    evaluate check_638c84fa5d80_11 f = .opposed ↔ Opposed check_638c84fa5d80_11 f :=
  opposed_iff _ _
example : probes check_638c84fa5d80_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第三十四条（节选）　因自然灾害、事故灾难或者公共卫生事件等突发事件造成市场主体普遍性生产经营困难的，县级以上人民政府及其有关部门应当依法及时采取补偿、减免等纾困救助措施。
条件义务
-/
def check_7582db11e014_34 : Clause := .duty "因自然灾害、事故灾难或者公共卫生事件等突发事件造成市场主体普遍性生产经营困难的" "县级以上人民政府及其有关部门" "依法及时采取补偿、减免等纾困救助措施"
theorem rule_7582db11e014_34 (f : Key → Fact) :
    evaluate check_7582db11e014_34 f = .opposed ↔ Opposed check_7582db11e014_34 f :=
  opposed_iff _ _
example : probes check_7582db11e014_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第三十五条（节选）　已经在线提交申请材料或者通过部门间共享获取电子材料的，不得要求市场主体重复提交纸质材料。
条件禁止
-/
def check_7582db11e014_35 : Clause := .ban "已经在线提交申请材料或者通过部门间共享获取电子材料的" "" "要求市场主体重复提交纸质材料"
theorem rule_7582db11e014_35 (f : Key → Fact) :
    evaluate check_7582db11e014_35 f = .opposed ↔ Opposed check_7582db11e014_35 f :=
  opposed_iff _ _
example : probes check_7582db11e014_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第四十条（节选）　实行行政审批告知承诺的，相关部门应当一次性告知申请人审批条件和需要提交的材料。
条件义务
-/
def check_7582db11e014_40 : Clause := .duty "实行行政审批告知承诺的" "相关部门" "一次性告知申请人审批条件和需要提交的材料"
theorem rule_7582db11e014_40 (f : Key → Fact) :
    evaluate check_7582db11e014_40 f = .opposed ↔ Opposed check_7582db11e014_40 f :=
  opposed_iff _ _
example : probes check_7582db11e014_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第二十一条（节选）　列入传统村落名录的，县级人民政府应当按照国家及省相关规定设置传统村落标志牌。
条件义务
-/
def check_83b51928d353_21 : Clause := .duty "列入传统村落名录的" "县级人民政府" "按照国家及省相关规定设置传统村落标志牌"
theorem rule_83b51928d353_21 (f : Key → Fact) :
    evaluate check_83b51928d353_21 f = .opposed ↔ Opposed check_83b51928d353_21 f :=
  opposed_iff _ _
example : probes check_83b51928d353_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第十五条（节选）　省人民政府统计行政部门应当会同科技等有关部门对全省科技成果转化情况进行信息采集、统计分析，并定期公布。
并列义务
-/
def check_b856d81d772a_15 : Clause := .both "省人民政府统计行政部门" "会同科技等有关部门对全省科技成果转化情况进行信息采集、统计分析" "定期公布"
theorem rule_b856d81d772a_15 (f : Key → Fact) :
    evaluate check_b856d81d772a_15 f = .opposed ↔ Opposed check_b856d81d772a_15 f :=
  opposed_iff _ _
example : probes check_b856d81d772a_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第八条（节选）　台湾同胞投资者投资设立企业或者申请登记为个体工商户的，应当按照国家规定办理。
条件义务
-/
def check_e4eaec802e44_8 : Clause := .duty "台湾同胞投资者投资设立企业或者申请登记为个体工商户的" "" "按照国家规定办理"
theorem rule_e4eaec802e44_8 (f : Key → Fact) :
    evaluate check_e4eaec802e44_8 f = .opposed ↔ Opposed check_e4eaec802e44_8 f :=
  opposed_iff _ _
example : probes check_e4eaec802e44_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第十三条（节选）　信息化建设尚未制定国家、行业强制性标准的，应当执行本省地方标准。
条件义务
-/
def check_37bd207a107a_13 : Clause := .duty "信息化建设尚未制定国家、行业强制性标准的" "" "执行本省地方标准"
theorem rule_37bd207a107a_13 (f : Key → Fact) :
    evaluate check_37bd207a107a_13 f = .opposed ↔ Opposed check_37bd207a107a_13 f :=
  opposed_iff _ _
example : probes check_37bd207a107a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第二十五条（节选）　辅警加班的，应当按照国家有关规定给予相应报酬或者补休。
条件义务
-/
def check_ef64308d471f_25 : Clause := .duty "辅警加班的" "" "按照国家有关规定给予相应报酬或者补休"
theorem rule_ef64308d471f_25 (f : Key → Fact) :
    evaluate check_ef64308d471f_25 f = .opposed ↔ Opposed check_ef64308d471f_25 f :=
  opposed_iff _ _
example : probes check_ef64308d471f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第三十五条（节选）　公安机关与辅警解除劳动合同的，应当依照法律法规的规定执行。
条件义务
-/
def check_ef64308d471f_35 : Clause := .duty "公安机关与辅警解除劳动合同的" "" "依照法律法规的规定执行"
theorem rule_ef64308d471f_35 (f : Key → Fact) :
    evaluate check_ef64308d471f_35 f = .opposed ↔ Opposed check_ef64308d471f_35 f :=
  opposed_iff _ _
example : probes check_ef64308d471f_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第二十三条（节选）　申请人或者其委托代理人领取公证文书的，应当在公证文书送达回执上签名或者盖章。
条件义务
-/
def check_76c26e2caae5_23 : Clause := .duty "申请人或者其委托代理人领取公证文书的" "" "在公证文书送达回执上签名或者盖章"
theorem rule_76c26e2caae5_23 (f : Key → Fact) :
    evaluate check_76c26e2caae5_23 f = .opposed ↔ Opposed check_76c26e2caae5_23 f :=
  opposed_iff _ _
example : probes check_76c26e2caae5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第二十一条（节选）　因交通事故造成公路损坏的，公安交通管理部门应当及时通知交通运输综合执法机构查验路产损坏情况。
条件义务
-/
def check_1546c9175fe3_21 : Clause := .duty "因交通事故造成公路损坏的" "公安交通管理部门" "及时通知交通运输综合执法机构查验路产损坏情况"
theorem rule_1546c9175fe3_21 (f : Key → Fact) :
    evaluate check_1546c9175fe3_21 f = .opposed ↔ Opposed check_1546c9175fe3_21 f :=
  opposed_iff _ _
example : probes check_1546c9175fe3_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第二十七条（节选）　其他人员发现公路坍塌、坑槽、隆起等损毁的，应当及时向公路公益服务机构、公安交通管理部门报告。
条件义务
-/
def check_1546c9175fe3_27 : Clause := .duty "其他人员发现公路坍塌、坑槽、隆起等损毁的" "" "及时向公路公益服务机构、公安交通管理部门报告"
theorem rule_1546c9175fe3_27 (f : Key → Fact) :
    evaluate check_1546c9175fe3_27 f = .opposed ↔ Opposed check_1546c9175fe3_27 f :=
  opposed_iff _ _
example : probes check_1546c9175fe3_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第三十九条（节选）　发生公路突发事件影响通行的，公路公益服务机构、公路经营企业应当及时修复公路、恢复通行。
条件义务
-/
def check_1546c9175fe3_39 : Clause := .duty "发生公路突发事件影响通行的" "公路公益服务机构、公路经营企业" "及时修复公路、恢复通行"
theorem rule_1546c9175fe3_39 (f : Key → Fact) :
    evaluate check_1546c9175fe3_39 f = .opposed ↔ Opposed check_1546c9175fe3_39 f :=
  opposed_iff _ _
example : probes check_1546c9175fe3_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第四十一条（节选）　因故无法提供服务的，应当提前发布信息。
条件义务
-/
def check_1546c9175fe3_41 : Clause := .duty "因故无法提供服务的" "" "提前发布信息"
theorem rule_1546c9175fe3_41 (f : Key → Fact) :
    evaluate check_1546c9175fe3_41 f = .opposed ↔ Opposed check_1546c9175fe3_41 f :=
  opposed_iff _ _
example : probes check_1546c9175fe3_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第十五条（节选）　不同意的，应当告知申请律师。
条件义务
-/
def check_24e6fb19d3e7_15 : Clause := .duty "不同意的" "" "告知申请律师"
theorem rule_24e6fb19d3e7_15 (f : Key → Fact) :
    evaluate check_24e6fb19d3e7_15 f = .opposed ↔ Opposed check_24e6fb19d3e7_15 f :=
  opposed_iff _ _
example : probes check_24e6fb19d3e7_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第二十一条（节选）　受理举报的单位应当依法调查处理，并将处理结果告知举报者。
并列义务
-/
def check_24e6fb19d3e7_21 : Clause := .both "受理举报的单位" "依法调查处理" "将处理结果告知举报者"
theorem rule_24e6fb19d3e7_21 (f : Key → Fact) :
    evaluate check_24e6fb19d3e7_21 f = .opposed ↔ Opposed check_24e6fb19d3e7_21 f :=
  opposed_iff _ _
example : probes check_24e6fb19d3e7_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第十二条（节选）　已建成住宅区没有配套建设养老服务设施或者养老服务设施未达到规划要求和建设标准的，所在地县级人民政府应当按照规定期限通过新建、改建、购置、置换、租赁等方式配置。
条件义务
-/
def check_11ce53b2c413_12 : Clause := .duty "已建成住宅区没有配套建设养老服务设施或者养老服务设施未达到规划要求和建设标准的" "所在地县级人民政府" "按照规定期限通过新建、改建、购置、置换、租赁等方式配置"
theorem rule_11ce53b2c413_12 (f : Key → Fact) :
    evaluate check_11ce53b2c413_12 f = .opposed ↔ Opposed check_11ce53b2c413_12 f :=
  opposed_iff _ _
example : probes check_11ce53b2c413_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第九条（节选）　内部审计机构负责人在任期内没有违法失职或者其他不符合任职条件的情况的，不得随意撤换。
条件禁止
-/
def check_403083af73ea_9 : Clause := .ban "内部审计机构负责人在任期内没有违法失职或者其他不符合任职条件的情况的" "" "随意撤换"
theorem rule_403083af73ea_9 (f : Key → Fact) :
    evaluate check_403083af73ea_9 f = .opposed ↔ Opposed check_403083af73ea_9 f :=
  opposed_iff _ _
example : probes check_403083af73ea_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第三十条（节选）　对检验合格的，农机监理机构应当发给检验合格标志。
条件义务
-/
def check_ad99656251ee_30 : Clause := .duty "对检验合格的" "农机监理机构" "发给检验合格标志"
theorem rule_ad99656251ee_30 (f : Key → Fact) :
    evaluate check_ad99656251ee_30 f = .opposed ↔ Opposed check_ad99656251ee_30 f :=
  opposed_iff _ _
example : probes check_ad99656251ee_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第二十四条（节选）　种子质量检验机构应当具备相应的检测条件和能力，并经省级以上人民政府有关主管部门考核合格。
并列义务
-/
def check_13d312b14424_24 : Clause := .both "种子质量检验机构" "具备相应的检测条件和能力" "经省级以上人民政府有关主管部门考核合格"
theorem rule_13d312b14424_24 (f : Key → Fact) :
    evaluate check_13d312b14424_24 f = .opposed ↔ Opposed check_13d312b14424_24 f :=
  opposed_iff _ _
example : probes check_13d312b14424_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第三十九条（节选）　县级农村公路管理机构在监督检查中通过流动检测等方式发现车辆有超限行为的，应当就近引导至固定超限检测站点进行处理。
条件义务
-/
def check_77511b143c63_39 : Clause := .duty "县级农村公路管理机构在监督检查中通过流动检测等方式发现车辆有超限行为的" "" "就近引导至固定超限检测站点进行处理"
theorem rule_77511b143c63_39 (f : Key → Fact) :
    evaluate check_77511b143c63_39 f = .opposed ↔ Opposed check_77511b143c63_39 f :=
  opposed_iff _ _
example : probes check_77511b143c63_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第四十四条（节选）　对农村公路及其附属设施造成破坏、损坏的，应当按照不低于农村公路原有的技术标准予以修复、改建或者按照破坏、损坏程度给予相应的赔偿或者补偿。
条件义务
-/
def check_77511b143c63_44 : Clause := .duty "对农村公路及其附属设施造成破坏、损坏的" "" "按照不低于农村公路原有的技术标准予以修复、改建或者按照破坏、损坏程度给予相应的赔偿或者补偿"
theorem rule_77511b143c63_44 (f : Key → Fact) :
    evaluate check_77511b143c63_44 f = .opposed ↔ Opposed check_77511b143c63_44 f :=
  opposed_iff _ _
example : probes check_77511b143c63_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第十一条（节选）　凌家滩遗址保护管理机构应当对遗址及周边自然环境定期进行监测，并将监测情况报送马鞍山市和含山县人民政府文物行政部门。
并列义务
-/
def check_a3468dc7078a_11 : Clause := .both "凌家滩遗址保护管理机构" "对遗址及周边自然环境定期进行监测" "将监测情况报送马鞍山市和含山县人民政府文物行政部门"
theorem rule_a3468dc7078a_11 (f : Key → Fact) :
    evaluate check_a3468dc7078a_11 f = .opposed ↔ Opposed check_a3468dc7078a_11 f :=
  opposed_iff _ _
example : probes check_a3468dc7078a_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第十三条（节选）　凌家滩遗址建设控制地带内原有住宅不符合保护规划的，应当结合改善村镇环境和提高村民生活水平进行整治。
条件义务
-/
def check_a3468dc7078a_13 : Clause := .duty "凌家滩遗址建设控制地带内原有住宅不符合保护规划的" "" "结合改善村镇环境和提高村民生活水平进行整治"
theorem rule_a3468dc7078a_13 (f : Key → Fact) :
    evaluate check_a3468dc7078a_13 f = .opposed ↔ Opposed check_a3468dc7078a_13 f :=
  opposed_iff _ _
example : probes check_a3468dc7078a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第十五条（节选）　对凌家滩遗址进行考古调查、勘探和发掘的，应当依法履行报批手续。
条件义务
-/
def check_a3468dc7078a_15 : Clause := .duty "对凌家滩遗址进行考古调查、勘探和发掘的" "" "依法履行报批手续"
theorem rule_a3468dc7078a_15 (f : Key → Fact) :
    evaluate check_a3468dc7078a_15 f = .opposed ↔ Opposed check_a3468dc7078a_15 f :=
  opposed_iff _ _
example : probes check_a3468dc7078a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第二十六条（节选）　仲裁过程中劳动者申请保全的，应当通过仲裁委员会向人民法院申请。
条件义务
-/
def check_5546a2343297_26 : Clause := .duty "仲裁过程中劳动者申请保全的" "" "通过仲裁委员会向人民法院申请"
theorem rule_5546a2343297_26 (f : Key → Fact) :
    evaluate check_5546a2343297_26 f = .opposed ↔ Opposed check_5546a2343297_26 f :=
  opposed_iff _ _
example : probes check_5546a2343297_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第六条（节选）　对捐赠人进行公开表彰的，应当事先征得本人同意。
条件义务
-/
def check_0cd88a91fe5b_6 : Clause := .duty "对捐赠人进行公开表彰的" "" "事先征得本人同意"
theorem rule_0cd88a91fe5b_6 (f : Key → Fact) :
    evaluate check_0cd88a91fe5b_6 f = .opposed ↔ Opposed check_0cd88a91fe5b_6 f :=
  opposed_iff _ _
example : probes check_0cd88a91fe5b_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第十二条（节选）　林业、城市绿化行政主管部门应当在接到报告后及时组织专业技术人员进行现场调查，并采取相应措施对古树名木进行抢救和复壮。
并列义务
-/
def check_9b05e902156a_12 : Clause := .both "林业、城市绿化行政主管部门" "在接到报告后及时组织专业技术人员进行现场调查" "采取相应措施对古树名木进行抢救和复壮"
theorem rule_9b05e902156a_12 (f : Key → Fact) :
    evaluate check_9b05e902156a_12 f = .opposed ↔ Opposed check_9b05e902156a_12 f :=
  opposed_iff _ _
example : probes check_9b05e902156a_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第二十八条（节选）　当事人对鉴定材料有异议的，应当向委托人提出。
条件义务
-/
def check_f750bbe7913a_28 : Clause := .duty "当事人对鉴定材料有异议的" "" "向委托人提出"
theorem rule_f750bbe7913a_28 (f : Key → Fact) :
    evaluate check_f750bbe7913a_28 f = .opposed ↔ Opposed check_f750bbe7913a_28 f :=
  opposed_iff _ _
example : probes check_f750bbe7913a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第三十五条（节选）　当事人对司法鉴定意见有异议的，应当向委托人提出。
条件义务
-/
def check_f750bbe7913a_35 : Clause := .duty "当事人对司法鉴定意见有异议的" "" "向委托人提出"
theorem rule_f750bbe7913a_35 (f : Key → Fact) :
    evaluate check_f750bbe7913a_35 f = .opposed ↔ Opposed check_f750bbe7913a_35 f :=
  opposed_iff _ _
example : probes check_f750bbe7913a_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第四十四条（节选）　法律援助案件受援人申请办理与法律援助案件相关的司法鉴定事项的，司法鉴定机构应当减收或者免收费用。
条件义务
-/
def check_f750bbe7913a_44 : Clause := .duty "法律援助案件受援人申请办理与法律援助案件相关的司法鉴定事项的" "司法鉴定机构" "减收或者免收费用"
theorem rule_f750bbe7913a_44 (f : Key → Fact) :
    evaluate check_f750bbe7913a_44 f = .opposed ↔ Opposed check_f750bbe7913a_44 f :=
  opposed_iff _ _
example : probes check_f750bbe7913a_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第四十八条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_4c700194e7f5_48 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_4c700194e7f5_48 (f : Key → Fact) :
    evaluate check_4c700194e7f5_48 f = .opposed ↔ Opposed check_4c700194e7f5_48 f :=
  opposed_iff _ _
example : probes check_4c700194e7f5_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第二十六条（节选）　审查要求、审查建议的内容不完整的，备案审查工作机构应当告知审查要求、审查建议提起人补充完整。
条件义务
-/
def check_b59bc37483d7_26 : Clause := .duty "审查要求、审查建议的内容不完整的" "备案审查工作机构" "告知审查要求、审查建议提起人补充完整"
theorem rule_b59bc37483d7_26 (f : Key → Fact) :
    evaluate check_b59bc37483d7_26 f = .opposed ↔ Opposed check_b59bc37483d7_26 f :=
  opposed_iff _ _
example : probes check_b59bc37483d7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第三十三条（节选）　制定机关同意对规范性文件予以修改或者废止的，应当提出书面处理计划和时限。
条件义务
-/
def check_b59bc37483d7_33 : Clause := .duty "制定机关同意对规范性文件予以修改或者废止的" "" "提出书面处理计划和时限"
theorem rule_b59bc37483d7_33 (f : Key → Fact) :
    evaluate check_b59bc37483d7_33 f = .opposed ↔ Opposed check_b59bc37483d7_33 f :=
  opposed_iff _ _
example : probes check_b59bc37483d7_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第九条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_8238333422ae_9 : Clause := .duty "选举委员会的组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_8238333422ae_9 (f : Key → Fact) :
    evaluate check_8238333422ae_9 f = .opposed ↔ Opposed check_8238333422ae_9 f :=
  opposed_iff _ _
example : probes check_8238333422ae_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第五十三条（节选）　常务委员会决定接受辞职的，应当报上一级人民代表大会常务委员会备案、公告。
条件义务
-/
def check_8238333422ae_53 : Clause := .duty "常务委员会决定接受辞职的" "" "报上一级人民代表大会常务委员会备案、公告"
theorem rule_8238333422ae_53 (f : Key → Fact) :
    evaluate check_8238333422ae_53 f = .opposed ↔ Opposed check_8238333422ae_53 f :=
  opposed_iff _ _
example : probes check_8238333422ae_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第七条（节选）　副会长或者秘书长担任商会法定代表人的，应当在章程中载明。
条件义务
-/
def check_9a2f85d84462_7 : Clause := .duty "副会长或者秘书长担任商会法定代表人的" "" "在章程中载明"
theorem rule_9a2f85d84462_7 (f : Key → Fact) :
    evaluate check_9a2f85d84462_7 f = .opposed ↔ Opposed check_9a2f85d84462_7 f :=
  opposed_iff _ _
example : probes check_9a2f85d84462_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第七条（节选）　农村集体经济组织、村民委员会、村民小组发现其经营管理的土地范围内存在土地违法行为的，应当向乡镇人民政府、街道办事处或者县级人民政府自然资源、农业农村部门报告。
条件义务
-/
def check_6cdff15f2dab_7 : Clause := .duty "农村集体经济组织、村民委员会、村民小组发现其经营管理的土地范围内存在土地违法行为的" "" "向乡镇人民政府、街道办事处或者县级人民政府自然资源、农业农村部门报告"
theorem rule_6cdff15f2dab_7 (f : Key → Fact) :
    evaluate check_6cdff15f2dab_7 f = .opposed ↔ Opposed check_6cdff15f2dab_7 f :=
  opposed_iff _ _
example : probes check_6cdff15f2dab_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第十三条（节选）　县级以上人民政府自然资源主管部门发现涉嫌土地违法行为的，应当及时核查。
条件义务
-/
def check_6cdff15f2dab_13 : Clause := .duty "县级以上人民政府自然资源主管部门发现涉嫌土地违法行为的" "" "及时核查"
theorem rule_6cdff15f2dab_13 (f : Key → Fact) :
    evaluate check_6cdff15f2dab_13 f = .opposed ↔ Opposed check_6cdff15f2dab_13 f :=
  opposed_iff _ _
example : probes check_6cdff15f2dab_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第十四条（节选）　当事人拒不停止土地违法行为的，县级以上人民政府自然资源主管部门应当及时将违法事实书面报告本级人民政府和上一级自然资源主管部门。
条件义务
-/
def check_6cdff15f2dab_14 : Clause := .duty "当事人拒不停止土地违法行为的" "县级以上人民政府自然资源主管部门" "及时将违法事实书面报告本级人民政府和上一级自然资源主管部门"
theorem rule_6cdff15f2dab_14 (f : Key → Fact) :
    evaluate check_6cdff15f2dab_14 f = .opposed ↔ Opposed check_6cdff15f2dab_14 f :=
  opposed_iff _ _
example : probes check_6cdff15f2dab_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第二十条（节选）　地方金融行业自律组织发现地方金融组织会员涉嫌违反国家和省有关金融监督管理规定的，应当及时向地方金融监督管理部门报告。
条件义务
-/
def check_1397b993d278_20 : Clause := .duty "地方金融行业自律组织发现地方金融组织会员涉嫌违反国家和省有关金融监督管理规定的" "" "及时向地方金融监督管理部门报告"
theorem rule_1397b993d278_20 (f : Key → Fact) :
    evaluate check_1397b993d278_20 f = .opposed ↔ Opposed check_1397b993d278_20 f :=
  opposed_iff _ _
example : probes check_1397b993d278_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第三十一条（节选）　国务院金融管理部门监督管理的政策性银行、商业银行、村镇银行、保险公司等金融机构已经或者可能发生重大金融风险的，县级以上人民政府应当协助国务院金融管理部门驻皖机构开展风险处置工作。
条件义务
-/
def check_1397b993d278_31 : Clause := .duty "国务院金融管理部门监督管理的政策性银行、商业银行、村镇银行、保险公司等金融机构已经或者可能发生重大金融风险的" "县级以上人民政府" "协助国务院金融管理部门驻皖机构开展风险处置工作"
theorem rule_1397b993d278_31 (f : Key → Fact) :
    evaluate check_1397b993d278_31 f = .opposed ↔ Opposed check_1397b993d278_31 f :=
  opposed_iff _ _
example : probes check_1397b993d278_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第三十九条（节选）　任何组织和个人明知他人从事非法金融活动的，不得参与或者向其提供资助、协助。
条件禁止
-/
def check_1397b993d278_39 : Clause := .ban "任何组织和个人明知他人从事非法金融活动的" "" "参与或者向其提供资助、协助"
theorem rule_1397b993d278_39 (f : Key → Fact) :
    evaluate check_1397b993d278_39 f = .opposed ↔ Opposed check_1397b993d278_39 f :=
  opposed_iff _ _
example : probes check_1397b993d278_39 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第十四条（节选）　本级人民政府应当对常务委员会组成人员的审议意见进行研究处理，并反馈处理情况。
并列义务
-/
def check_c6e0413dde15_14 : Clause := .both "本级人民政府" "对常务委员会组成人员的审议意见进行研究处理" "反馈处理情况"
theorem rule_c6e0413dde15_14 (f : Key → Fact) :
    evaluate check_c6e0413dde15_14 f = .opposed ↔ Opposed check_c6e0413dde15_14 f :=
  opposed_iff _ _
example : probes check_c6e0413dde15_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第三十九条（节选）　组织编制机关应当向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告，并附具征求意见的情况。
并列义务
-/
def check_c6e0413dde15_39 : Clause := .both "组织编制机关" "向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告" "附具征求意见的情况"
theorem rule_c6e0413dde15_39 (f : Key → Fact) :
    evaluate check_c6e0413dde15_39 f = .opposed ↔ Opposed check_c6e0413dde15_39 f :=
  opposed_iff _ _
example : probes check_c6e0413dde15_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第七条（节选）　符合《划拨用地目录》的，应当以划拨方式供地。
条件义务
-/
def check_6a7ae0dcc4db_7 : Clause := .duty "符合《划拨用地目录》的" "" "以划拨方式供地"
theorem rule_6a7ae0dcc4db_7 (f : Key → Fact) :
    evaluate check_6a7ae0dcc4db_7 f = .opposed ↔ Opposed check_6a7ae0dcc4db_7 f :=
  opposed_iff _ _
example : probes check_6a7ae0dcc4db_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第十七条（节选）　城市公共汽车客运经营企业经营期限届满需要延续经营的，应当在期限届满前六个月向道路运输管理机构提出申请。
条件义务
-/
def check_6a7ae0dcc4db_17 : Clause := .duty "城市公共汽车客运经营企业经营期限届满需要延续经营的" "" "在期限届满前六个月向道路运输管理机构提出申请"
theorem rule_6a7ae0dcc4db_17 (f : Key → Fact) :
    evaluate check_6a7ae0dcc4db_17 f = .opposed ↔ Opposed check_6a7ae0dcc4db_17 f :=
  opposed_iff _ _
example : probes check_6a7ae0dcc4db_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第三十条（节选）　审计机关应当依法加强对城市公共汽车客运补贴资金使用的监督，并定期公布审计结果。
并列义务
-/
def check_6a7ae0dcc4db_30 : Clause := .both "审计机关" "依法加强对城市公共汽车客运补贴资金使用的监督" "定期公布审计结果"
theorem rule_6a7ae0dcc4db_30 (f : Key → Fact) :
    evaluate check_6a7ae0dcc4db_30 f = .opposed ↔ Opposed check_6a7ae0dcc4db_30 f :=
  opposed_iff _ _
example : probes check_6a7ae0dcc4db_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第九条（节选）　居民选举委员会成员或者其近亲属被提名为居民委员会成员候选人的，应当退出居民选举委员会。
条件义务
-/
def check_3dc27f4d1066_9 : Clause := .duty "居民选举委员会成员或者其近亲属被提名为居民委员会成员候选人的" "" "退出居民选举委员会"
theorem rule_3dc27f4d1066_9 (f : Key → Fact) :
    evaluate check_3dc27f4d1066_9 f = .opposed ↔ Opposed check_3dc27f4d1066_9 f :=
  opposed_iff _ _
example : probes check_3dc27f4d1066_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第十七条（节选）　不愿意作为居民委员会成员候选人的，应当在选举日七日前向居民选举委员会提出书面申请。
条件义务
-/
def check_3dc27f4d1066_17 : Clause := .duty "不愿意作为居民委员会成员候选人的" "" "在选举日七日前向居民选举委员会提出书面申请"
theorem rule_3dc27f4d1066_17 (f : Key → Fact) :
    evaluate check_3dc27f4d1066_17 f = .opposed ↔ Opposed check_3dc27f4d1066_17 f :=
  opposed_iff _ _
example : probes check_3dc27f4d1066_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第十九条（节选）　采取居民代表选举方式的，应当召开选举大会集中进行投票选举。
条件义务
-/
def check_3dc27f4d1066_19 : Clause := .duty "采取居民代表选举方式的" "" "召开选举大会集中进行投票选举"
theorem rule_3dc27f4d1066_19 (f : Key → Fact) :
    evaluate check_3dc27f4d1066_19 f = .opposed ↔ Opposed check_3dc27f4d1066_19 f :=
  opposed_iff _ _
example : probes check_3dc27f4d1066_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第二十条（节选）　设投票站和流动票箱投票的，应当集中到选举大会会场或者中心投票站开箱、唱票、计票。
条件义务
-/
def check_3dc27f4d1066_20 : Clause := .duty "设投票站和流动票箱投票的" "" "集中到选举大会会场或者中心投票站开箱、唱票、计票"
theorem rule_3dc27f4d1066_20 (f : Key → Fact) :
    evaluate check_3dc27f4d1066_20 f = .opposed ↔ Opposed check_3dc27f4d1066_20 f :=
  opposed_iff _ _
example : probes check_3dc27f4d1066_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第二十条（节选）　建设监察人员在查处案件时与当事人有直接利害关系的，应当回避。
条件义务
-/
def check_3ba6a20c9171_20 : Clause := .duty "建设监察人员在查处案件时与当事人有直接利害关系的" "" "回避"
theorem rule_3ba6a20c9171_20 (f : Key → Fact) :
    evaluate check_3ba6a20c9171_20 f = .opposed ↔ Opposed check_3ba6a20c9171_20 f :=
  opposed_iff _ _
example : probes check_3ba6a20c9171_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第四十一条（节选）　未向当事人提供交易服务的，不得收取任何费用。
条件禁止
-/
def check_3134aba95732_41 : Clause := .ban "未向当事人提供交易服务的" "" "收取任何费用"
theorem rule_3134aba95732_41 (f : Key → Fact) :
    evaluate check_3134aba95732_41 f = .opposed ↔ Opposed check_3134aba95732_41 f :=
  opposed_iff _ _
example : probes check_3134aba95732_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第十六条（节选）　新建、改建、扩建的建筑物对水压要求超过城镇供水水压标准的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_d8df6690cc69_16 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过城镇供水水压标准的" "建设单位" "配套建设二次供水设施"
theorem rule_d8df6690cc69_16 (f : Key → Fact) :
    evaluate check_d8df6690cc69_16 f = .opposed ↔ Opposed check_d8df6690cc69_16 f :=
  opposed_iff _ _
example : probes check_d8df6690cc69_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第十八条（节选）　特许经营协议终止的，有关人民政府应当收回管道燃气特许经营权。
条件义务
-/
def check_5a97323663a8_18 : Clause := .duty "特许经营协议终止的" "有关人民政府" "收回管道燃气特许经营权"
theorem rule_5a97323663a8_18 (f : Key → Fact) :
    evaluate check_5a97323663a8_18 f = .opposed ↔ Opposed check_5a97323663a8_18 f :=
  opposed_iff _ _
example : probes check_5a97323663a8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第二十条（节选）　特许经营协议终止的，市、县人民政府应当依法重新选择特许经营者。
条件义务
-/
def check_5a97323663a8_20 : Clause := .duty "特许经营协议终止的" "市、县人民政府" "依法重新选择特许经营者"
theorem rule_5a97323663a8_20 (f : Key → Fact) :
    evaluate check_5a97323663a8_20 f = .opposed ↔ Opposed check_5a97323663a8_20 f :=
  opposed_iff _ _
example : probes check_5a97323663a8_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第二十一条（节选）　燃气经营企业、瓶装燃气供应站、车船用加气站从事气瓶充装活动的，应当依法取得气瓶充装许可证。
条件义务
-/
def check_5a97323663a8_21 : Clause := .duty "燃气经营企业、瓶装燃气供应站、车船用加气站从事气瓶充装活动的" "" "依法取得气瓶充装许可证"
theorem rule_5a97323663a8_21 (f : Key → Fact) :
    evaluate check_5a97323663a8_21 f = .opposed ↔ Opposed check_5a97323663a8_21 f :=
  opposed_iff _ _
example : probes check_5a97323663a8_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第二十六条（节选）　市场监管部门应当依法对燃气的质量和计量进行抽查，并向社会公布抽查结果。
并列义务
-/
def check_5a97323663a8_26 : Clause := .both "市场监管部门" "依法对燃气的质量和计量进行抽查" "向社会公布抽查结果"
theorem rule_5a97323663a8_26 (f : Key → Fact) :
    evaluate check_5a97323663a8_26 f = .opposed ↔ Opposed check_5a97323663a8_26 f :=
  opposed_iff _ _
example : probes check_5a97323663a8_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第三十二条（节选）　调解未达成协议或者调解书生效前一方反悔的，行政复议机关应当依法审查或者及时作出行政复议决定。
条件义务
-/
def check_45e59abc919f_32 : Clause := .duty "调解未达成协议或者调解书生效前一方反悔的" "行政复议机关" "依法审查或者及时作出行政复议决定"
theorem rule_45e59abc919f_32 (f : Key → Fact) :
    evaluate check_45e59abc919f_32 f = .opposed ↔ Opposed check_45e59abc919f_32 f :=
  opposed_iff _ _
example : probes check_45e59abc919f_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第十四条（节选）　幼儿园变更登记事项或者终止的，应当报审批、登记机关申请办理变更登记或者注销手续。
条件义务
-/
def check_4a2203e96636_14 : Clause := .duty "幼儿园变更登记事项或者终止的" "" "报审批、登记机关申请办理变更登记或者注销手续"
theorem rule_4a2203e96636_14 (f : Key → Fact) :
    evaluate check_4a2203e96636_14 f = .opposed ↔ Opposed check_4a2203e96636_14 f :=
  opposed_iff _ _
example : probes check_4a2203e96636_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第二十四条（节选）　学校应当按照规定在校内高地、水池、楼梯等容易发生安全事故的区域设置安全警示标志，并采取防护措施。
并列义务
-/
def check_1e50f183f091_24 : Clause := .both "学校" "按照规定在校内高地、水池、楼梯等容易发生安全事故的区域设置安全警示标志" "采取防护措施"
theorem rule_1e50f183f091_24 (f : Key → Fact) :
    evaluate check_1e50f183f091_24 f = .opposed ↔ Opposed check_1e50f183f091_24 f :=
  opposed_iff _ _
example : probes check_1e50f183f091_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第三十六条（节选）　学校委托其他单位组织学生集体活动的，应当落实安全管理责任。
条件义务
-/
def check_1e50f183f091_36 : Clause := .duty "学校委托其他单位组织学生集体活动的" "" "落实安全管理责任"
theorem rule_1e50f183f091_36 (f : Key → Fact) :
    evaluate check_1e50f183f091_36 f = .opposed ↔ Opposed check_1e50f183f091_36 f :=
  opposed_iff _ _
example : probes check_1e50f183f091_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第二十六条（节选）　在城镇人口密集区从事易燃易爆物品、危险化学品经营的，应当按照有关法律、法规规定采取安全保障措施。
条件义务
-/
def check_685a58746ce8_26 : Clause := .duty "在城镇人口密集区从事易燃易爆物品、危险化学品经营的" "" "按照有关法律、法规规定采取安全保障措施"
theorem rule_685a58746ce8_26 (f : Key → Fact) :
    evaluate check_685a58746ce8_26 f = .opposed ↔ Opposed check_685a58746ce8_26 f :=
  opposed_iff _ _
example : probes check_685a58746ce8_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第四十二条（节选）　县级以上人民政府应急管理部门发现其他负有安全生产监督管理职责的部门未按照规定履行本行业、本领域的安全生产监督管理职责的，应当向本级人民政府报告。
条件义务
-/
def check_685a58746ce8_42 : Clause := .duty "县级以上人民政府应急管理部门发现其他负有安全生产监督管理职责的部门未按照规定履行本行业、本领域的安全生产监督管理职责的" "" "向本级人民政府报告"
theorem rule_685a58746ce8_42 (f : Key → Fact) :
    evaluate check_685a58746ce8_42 f = .opposed ↔ Opposed check_685a58746ce8_42 f :=
  opposed_iff _ _
example : probes check_685a58746ce8_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第四十九条（节选）　依托生产经营单位、社会组织建立的，县级以上人民政府应当给予相应补助。
条件义务
-/
def check_685a58746ce8_49 : Clause := .duty "依托生产经营单位、社会组织建立的" "县级以上人民政府" "给予相应补助"
theorem rule_685a58746ce8_49 (f : Key → Fact) :
    evaluate check_685a58746ce8_49 f = .opposed ↔ Opposed check_685a58746ce8_49 f :=
  opposed_iff _ _
example : probes check_685a58746ce8_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第十七条（节选）　扩建、异地重建宗教活动场所的，应当按照国家筹备设立宗教活动场所的规定办理。
条件义务
-/
def check_761811f510b9_17 : Clause := .duty "扩建、异地重建宗教活动场所的" "" "按照国家筹备设立宗教活动场所的规定办理"
theorem rule_761811f510b9_17 (f : Key → Fact) :
    evaluate check_761811f510b9_17 f = .opposed ↔ Opposed check_761811f510b9_17 f :=
  opposed_iff _ _
example : probes check_761811f510b9_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第二十条（节选）　宗教活动场所终止或者变更登记内容的，应当到原登记管理机关办理相应的注销或者变更登记手续。
条件义务
-/
def check_761811f510b9_20 : Clause := .duty "宗教活动场所终止或者变更登记内容的" "" "到原登记管理机关办理相应的注销或者变更登记手续"
theorem rule_761811f510b9_20 (f : Key → Fact) :
    evaluate check_761811f510b9_20 f = .opposed ↔ Opposed check_761811f510b9_20 f :=
  opposed_iff _ _
example : probes check_761811f510b9_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第八条（节选）　学校接收确有困难的，应当提请所在地县级人民政府教育行政部门统筹安排就近入学。
条件义务
-/
def check_32660792da83_8 : Clause := .duty "学校接收确有困难的" "" "提请所在地县级人民政府教育行政部门统筹安排就近入学"
theorem rule_32660792da83_8 (f : Key → Fact) :
    evaluate check_32660792da83_8 f = .opposed ↔ Opposed check_32660792da83_8 f :=
  opposed_iff _ _
example : probes check_32660792da83_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第十七条（节选）　普通学校应当接收具有接受普通教育能力的残疾的适龄儿童、少年随班就读，并为其学习、康复提供帮助。
并列义务
-/
def check_32660792da83_17 : Clause := .both "普通学校" "接收具有接受普通教育能力的残疾的适龄儿童、少年随班就读" "为其学习、康复提供帮助"
theorem rule_32660792da83_17 (f : Key → Fact) :
    evaluate check_32660792da83_17 f = .opposed ↔ Opposed check_32660792da83_17 f :=
  opposed_iff _ _
example : probes check_32660792da83_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第二十二条（节选）　人民防空工程的防护等级、平面布局、战时功能、结构形式变更的，应当经原批准机关批准。
条件义务
-/
def check_13a30ea78c84_22 : Clause := .duty "人民防空工程的防护等级、平面布局、战时功能、结构形式变更的" "" "经原批准机关批准"
theorem rule_13a30ea78c84_22 (f : Key → Fact) :
    evaluate check_13a30ea78c84_22 f = .opposed ↔ Opposed check_13a30ea78c84_22 f :=
  opposed_iff _ _
example : probes check_13a30ea78c84_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第四十八条（节选）　经批准拆除或者改变其功能、用途的，应当依照有关法律、行政法规的规定先行择地重建。
条件义务
-/
def check_e178674ad6ff_48 : Clause := .duty "经批准拆除或者改变其功能、用途的" "" "依照有关法律、行政法规的规定先行择地重建"
theorem rule_e178674ad6ff_48 (f : Key → Fact) :
    evaluate check_e178674ad6ff_48 f = .opposed ↔ Opposed check_e178674ad6ff_48 f :=
  opposed_iff _ _
example : probes check_e178674ad6ff_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第四十九条（节选）　当事人不履行合同义务或者履行义务不符合约定的，应当依法承担违约责任。
条件义务
-/
def check_f13257741bc5_49 : Clause := .duty "当事人不履行合同义务或者履行义务不符合约定的" "" "依法承担违约责任"
theorem rule_f13257741bc5_49 (f : Key → Fact) :
    evaluate check_f13257741bc5_49 f = .opposed ↔ Opposed check_f13257741bc5_49 f :=
  opposed_iff _ _
example : probes check_f13257741bc5_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第七条（节选）　农民专业合作社成立中国共产党组织的，应当为党组织活动提供必要条件。
条件义务
-/
def check_df2309c455d7_7 : Clause := .duty "农民专业合作社成立中国共产党组织的" "" "为党组织活动提供必要条件"
theorem rule_df2309c455d7_7 (f : Key → Fact) :
    evaluate check_df2309c455d7_7 f = .opposed ↔ Opposed check_df2309c455d7_7 f :=
  opposed_iff _ _
example : probes check_df2309c455d7_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第十三条（节选）　任何单位和个人发现动物疫病的，应当及时向有关专业机构或者部门报告。
条件义务
-/
def check_5c36008aaeb7_13 : Clause := .duty "任何单位和个人发现动物疫病的" "" "及时向有关专业机构或者部门报告"
theorem rule_5c36008aaeb7_13 (f : Key → Fact) :
    evaluate check_5c36008aaeb7_13 f = .opposed ↔ Opposed check_5c36008aaeb7_13 f :=
  opposed_iff _ _
example : probes check_5c36008aaeb7_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第十六条（节选）　转移固体废物出本省行政区域贮存、处置的，应当向省人民政府生态环境主管部门提出申请。
条件义务
-/
def check_0f9032ecef29_16 : Clause := .duty "转移固体废物出本省行政区域贮存、处置的" "" "向省人民政府生态环境主管部门提出申请"
theorem rule_0f9032ecef29_16 (f : Key → Fact) :
    evaluate check_0f9032ecef29_16 f = .opposed ↔ Opposed check_0f9032ecef29_16 f :=
  opposed_iff _ _
example : probes check_0f9032ecef29_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第十七条（节选）　固体废物转入本省行政区域利用的，应当符合国家和省固体废物综合利用标准和规范。
条件义务
-/
def check_0f9032ecef29_17 : Clause := .duty "固体废物转入本省行政区域利用的" "" "符合国家和省固体废物综合利用标准和规范"
theorem rule_0f9032ecef29_17 (f : Key → Fact) :
    evaluate check_0f9032ecef29_17 f = .opposed ↔ Opposed check_0f9032ecef29_17 f :=
  opposed_iff _ _
example : probes check_0f9032ecef29_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第五十二条（节选）　医疗卫生机构应当按照医疗废物分类目录对其产生的医疗废物分类收集、贮存，并及时申报产生量、流向、贮存、处置等有关资料。
并列义务
-/
def check_0f9032ecef29_52 : Clause := .both "医疗卫生机构" "按照医疗废物分类目录对其产生的医疗废物分类收集、贮存" "及时申报产生量、流向、贮存、处置等有关资料"
theorem rule_0f9032ecef29_52 (f : Key → Fact) :
    evaluate check_0f9032ecef29_52 f = .opposed ↔ Opposed check_0f9032ecef29_52 f :=
  opposed_iff _ _
example : probes check_0f9032ecef29_52 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第十二条（节选）　面向公众的标志牌匾使用外国文字并同时使用中文的，应当使用规范汉字。
条件义务
-/
def check_b5b9dd7015e2_12 : Clause := .duty "面向公众的标志牌匾使用外国文字并同时使用中文的" "" "使用规范汉字"
theorem rule_b5b9dd7015e2_12 (f : Key → Fact) :
    evaluate check_b5b9dd7015e2_12 f = .opposed ↔ Opposed check_b5b9dd7015e2_12 f :=
  opposed_iff _ _
example : probes check_b5b9dd7015e2_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第二十一条（节选）　没有条件开垦或者开垦的耕地不符合要求的，应当按照标准缴纳耕地开垦费。
条件义务
-/
def check_9f8569187095_21 : Clause := .duty "没有条件开垦或者开垦的耕地不符合要求的" "" "按照标准缴纳耕地开垦费"
theorem rule_9f8569187095_21 (f : Key → Fact) :
    evaluate check_9f8569187095_21 f = .opposed ↔ Opposed check_9f8569187095_21 f :=
  opposed_iff _ _
example : probes check_9f8569187095_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第二十八条（节选）　涉及农用地转为建设用地的，应当办理农用地转用审批手续。
条件义务
-/
def check_9f8569187095_28 : Clause := .duty "涉及农用地转为建设用地的" "" "办理农用地转用审批手续"
theorem rule_9f8569187095_28 (f : Key → Fact) :
    evaluate check_9f8569187095_28 f = .opposed ↔ Opposed check_9f8569187095_28 f :=
  opposed_iff _ _
example : probes check_9f8569187095_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第四十三条（节选）　建设项目需要申请核发选址意见书的，自然资源主管部门应当核发建设项目用地预审与选址意见书。
条件义务
-/
def check_9f8569187095_43 : Clause := .duty "建设项目需要申请核发选址意见书的" "自然资源主管部门" "核发建设项目用地预审与选址意见书"
theorem rule_9f8569187095_43 (f : Key → Fact) :
    evaluate check_9f8569187095_43 f = .opposed ↔ Opposed check_9f8569187095_43 f :=
  opposed_iff _ _
example : probes check_9f8569187095_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第五十七条（节选）　确需占用耕地且破坏耕作层的，应当先行实施耕地耕作层剥离利用。
条件义务
-/
def check_9f8569187095_57 : Clause := .duty "确需占用耕地且破坏耕作层的" "" "先行实施耕地耕作层剥离利用"
theorem rule_9f8569187095_57 (f : Key → Fact) :
    evaluate check_9f8569187095_57 f = .opposed ↔ Opposed check_9f8569187095_57 f :=
  opposed_iff _ _
example : probes check_9f8569187095_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第二十三条（节选）　农药生产者、经营者应当回收农药包装废弃物，并确定农药包装废弃物回收的具体方式。
并列义务
-/
def check_f81f171ae96c_23 : Clause := .both "农药生产者、经营者" "回收农药包装废弃物" "确定农药包装废弃物回收的具体方式"
theorem rule_f81f171ae96c_23 (f : Key → Fact) :
    evaluate check_f81f171ae96c_23 f = .opposed ↔ Opposed check_f81f171ae96c_23 f :=
  opposed_iff _ _
example : probes check_f81f171ae96c_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第二十八条（节选）　转运的污染土壤属于危险废物的，修复施工单位应当依照法律法规和相关标准的要求进行处理。
条件义务
-/
def check_f81f171ae96c_28 : Clause := .duty "转运的污染土壤属于危险废物的" "修复施工单位" "依照法律法规和相关标准的要求进行处理"
theorem rule_f81f171ae96c_28 (f : Key → Fact) :
    evaluate check_f81f171ae96c_28 f = .opposed ↔ Opposed check_f81f171ae96c_28 f :=
  opposed_iff _ _
example : probes check_f81f171ae96c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第三十二条（节选）　各级人民政府及有关部门应当鼓励对严格管控类农用地采取调整种植结构、退耕还林还草、退耕还湿、轮作休耕等风险管控措施，并给予相应的政策支持。
并列义务
-/
def check_f81f171ae96c_32 : Clause := .both "各级人民政府及有关部门" "鼓励对严格管控类农用地采取调整种植结构、退耕还林还草、退耕还湿、轮作休耕等风险管控措施" "给予相应的政策支持"
theorem rule_f81f171ae96c_32 (f : Key → Fact) :
    evaluate check_f81f171ae96c_32 f = .opposed ↔ Opposed check_f81f171ae96c_32 f :=
  opposed_iff _ _
example : probes check_f81f171ae96c_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第十九条（节选）　适龄女性未成年人随其父母或者其他监护人在非户籍所在地接受义务教育的，当地人民政府、学校应当按照国家及省有关规定为其提供平等接受义务教育的条件。
条件义务
-/
def check_a8e4bc7c704c_19 : Clause := .duty "适龄女性未成年人随其父母或者其他监护人在非户籍所在地接受义务教育的" "当地人民政府、学校" "按照国家及省有关规定为其提供平等接受义务教育的条件"
theorem rule_a8e4bc7c704c_19 (f : Key → Fact) :
    evaluate check_a8e4bc7c704c_19 f = .opposed ↔ Opposed check_a8e4bc7c704c_19 f :=
  opposed_iff _ _
example : probes check_a8e4bc7c704c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第十一条（节选）　个别确需变动的，应当事先征得本级工会委员会和上一级工会同意。
条件义务
-/
def check_62a0a78be093_11 : Clause := .duty "个别确需变动的" "" "事先征得本级工会委员会和上一级工会同意"
theorem rule_62a0a78be093_11 (f : Key → Fact) :
    evaluate check_62a0a78be093_11 f = .opposed ↔ Opposed check_62a0a78be093_11 f :=
  opposed_iff _ _
example : probes check_62a0a78be093_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第二十条（节选）　在担任协商代表期内劳动合同期满的，单位应当与其续签劳动合同至协商代表期满。
条件义务
-/
def check_62a0a78be093_20 : Clause := .duty "在担任协商代表期内劳动合同期满的" "单位" "与其续签劳动合同至协商代表期满"
theorem rule_62a0a78be093_20 (f : Key → Fact) :
    evaluate check_62a0a78be093_20 f = .opposed ↔ Opposed check_62a0a78be093_20 f :=
  opposed_iff _ _
example : probes check_62a0a78be093_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第四十条（节选）　工会所属的工人文化宫、俱乐部、职工学校、疗养院等不动产确因城市规划需易地重建的，政府或者有关单位应当依法保证迁建所需土地和资金补偿。
条件义务
-/
def check_62a0a78be093_40 : Clause := .duty "工会所属的工人文化宫、俱乐部、职工学校、疗养院等不动产确因城市规划需易地重建的" "政府或者有关单位" "依法保证迁建所需土地和资金补偿"
theorem rule_62a0a78be093_40 (f : Key → Fact) :
    evaluate check_62a0a78be093_40 f = .opposed ↔ Opposed check_62a0a78be093_40 f :=
  opposed_iff _ _
example : probes check_62a0a78be093_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第十一条（节选）　归侨、侨眷引进外资兴办公益事业的，当地人民政府应当给予支持和奖励。
条件义务
-/
def check_e5efa481b26e_11 : Clause := .duty "归侨、侨眷引进外资兴办公益事业的" "当地人民政府" "给予支持和奖励"
theorem rule_e5efa481b26e_11 (f : Key → Fact) :
    evaluate check_e5efa481b26e_11 f = .opposed ↔ Opposed check_e5efa481b26e_11 f :=
  opposed_iff _ _
example : probes check_e5efa481b26e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第十三条（节选）　慈善组织接受个人求助的，应当对求助信息进行核实。
条件义务
-/
def check_60c3ae8f77e9_13 : Clause := .duty "慈善组织接受个人求助的" "" "对求助信息进行核实"
theorem rule_60c3ae8f77e9_13 (f : Key → Fact) :
    evaluate check_60c3ae8f77e9_13 f = .opposed ↔ Opposed check_60c3ae8f77e9_13 f :=
  opposed_iff _ _
example : probes check_60c3ae8f77e9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第九条（节选）　招标人自行办理招标事宜的，应当具有国家规定的编制招标文件和组织评标能力。
条件义务
-/
def check_a387c888d0f2_9 : Clause := .duty "招标人自行办理招标事宜的" "" "具有国家规定的编制招标文件和组织评标能力"
theorem rule_a387c888d0f2_9 (f : Key → Fact) :
    evaluate check_a387c888d0f2_9 f = .opposed ↔ Opposed check_a387c888d0f2_9 f :=
  opposed_iff _ _
example : probes check_a387c888d0f2_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第二十七条（节选）　对违反《教师法》和本办法的，应当向政府及有关部门提出处理意见、建议。
条件义务
-/
def check_1c27c6e89571_27 : Clause := .duty "对违反《教师法》和本办法的" "" "向政府及有关部门提出处理意见、建议"
theorem rule_1c27c6e89571_27 (f : Key → Fact) :
    evaluate check_1c27c6e89571_27 f = .opposed ↔ Opposed check_1c27c6e89571_27 f :=
  opposed_iff _ _
example : probes check_1c27c6e89571_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第八条（节选）　未组成标准化技术委员会的，应当成立专家组承担相关标准的起草、技术审查等工作。
条件义务
-/
def check_bf4738d333a2_8 : Clause := .duty "未组成标准化技术委员会的" "" "成立专家组承担相关标准的起草、技术审查等工作"
theorem rule_bf4738d333a2_8 (f : Key → Fact) :
    evaluate check_bf4738d333a2_8 f = .opposed ↔ Opposed check_bf4738d333a2_8 f :=
  opposed_iff _ _
example : probes check_bf4738d333a2_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第十九条（节选）　企业公开的功能指标和性能指标项目少于或者低于推荐性标准的，应当在自我声明公开时进行明示。
条件义务
-/
def check_bf4738d333a2_19 : Clause := .duty "企业公开的功能指标和性能指标项目少于或者低于推荐性标准的" "" "在自我声明公开时进行明示"
theorem rule_bf4738d333a2_19 (f : Key → Fact) :
    evaluate check_bf4738d333a2_19 f = .opposed ↔ Opposed check_bf4738d333a2_19 f :=
  opposed_iff _ _
example : probes check_bf4738d333a2_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第十一条（节选）　因科学研究、工程建设确需移植古树名木的，应当报省人民政府林业行政主管部门批准。
条件义务
-/
def check_772ad1cc7705_11 : Clause := .duty "因科学研究、工程建设确需移植古树名木的" "" "报省人民政府林业行政主管部门批准"
theorem rule_772ad1cc7705_11 (f : Key → Fact) :
    evaluate check_772ad1cc7705_11 f = .opposed ↔ Opposed check_772ad1cc7705_11 f :=
  opposed_iff _ _
example : probes check_772ad1cc7705_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第十五条（节选）　已经开垦种植的，应当逐步退耕还林还草。
条件义务
-/
def check_7613982e552a_15 : Clause := .duty "已经开垦种植的" "" "逐步退耕还林还草"
theorem rule_7613982e552a_15 (f : Key → Fact) :
    evaluate check_7613982e552a_15 f = .opposed ↔ Opposed check_7613982e552a_15 f :=
  opposed_iff _ _
example : probes check_7613982e552a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第三十二条（节选）　经查证属实的，应当对举报单位或者个人给予表彰或者奖励。
条件义务
-/
def check_7613982e552a_32 : Clause := .duty "经查证属实的" "" "对举报单位或者个人给予表彰或者奖励"
theorem rule_7613982e552a_32 (f : Key → Fact) :
    evaluate check_7613982e552a_32 f = .opposed ↔ Opposed check_7613982e552a_32 f :=
  opposed_iff _ _
example : probes check_7613982e552a_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第三十五条（节选）　用水户逾期不缴纳水费的，应当按照规定支付违约金。
条件义务
-/
def check_d947b7882b46_35 : Clause := .duty "用水户逾期不缴纳水费的" "" "按照规定支付违约金"
theorem rule_d947b7882b46_35 (f : Key → Fact) :
    evaluate check_d947b7882b46_35 f = .opposed ↔ Opposed check_d947b7882b46_35 f :=
  opposed_iff _ _
example : probes check_d947b7882b46_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第十一条（节选）　因渔业养殖规划调整或者国家建设需要使用已确定给单位或者个人用于养殖生产的国有水域、滩涂的，应当依法给予经济补偿。
条件义务
-/
def check_8d566647e2ed_11 : Clause := .duty "因渔业养殖规划调整或者国家建设需要使用已确定给单位或者个人用于养殖生产的国有水域、滩涂的" "" "依法给予经济补偿"
theorem rule_8d566647e2ed_11 (f : Key → Fact) :
    evaluate check_8d566647e2ed_11 f = .opposed ↔ Opposed check_8d566647e2ed_11 f :=
  opposed_iff _ _
example : probes check_8d566647e2ed_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第十六条（节选）　防治血吸虫病投药灭螺的，应当在投药10日前公告投药的时间和区域。
条件义务
-/
def check_8d566647e2ed_16 : Clause := .duty "防治血吸虫病投药灭螺的" "" "在投药10日前公告投药的时间和区域"
theorem rule_8d566647e2ed_16 (f : Key → Fact) :
    evaluate check_8d566647e2ed_16 f = .opposed ↔ Opposed check_8d566647e2ed_16 f :=
  opposed_iff _ _
example : probes check_8d566647e2ed_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第二十条（节选）　在养殖或者增殖水域垂钓的，必须征得其经营管理者同意。
条件义务
-/
def check_8d566647e2ed_20 : Clause := .duty "在养殖或者增殖水域垂钓的" "" "征得其经营管理者同意"
theorem rule_8d566647e2ed_20 (f : Key → Fact) :
    evaluate check_8d566647e2ed_20 f = .opposed ↔ Opposed check_8d566647e2ed_20 f :=
  opposed_iff _ _
example : probes check_8d566647e2ed_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第二十九条（节选）　给渔业生产造成损失的，应当给予经济补偿。
条件义务
-/
def check_8d566647e2ed_29 : Clause := .duty "给渔业生产造成损失的" "" "给予经济补偿"
theorem rule_8d566647e2ed_29 (f : Key → Fact) :
    evaluate check_8d566647e2ed_29 f = .opposed ↔ Opposed check_8d566647e2ed_29 f :=
  opposed_iff _ _
example : probes check_8d566647e2ed_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第十条（节选）　县级以上人民政府林业、发展改革、自然资源、生态环境、交通运输、住房城乡建设、水行政、农业农村、文化和旅游等部门相关规划涉及湿地的，应当包括湿地保护相关措施。
条件义务
-/
def check_cfc8f1578083_10 : Clause := .duty "县级以上人民政府林业、发展改革、自然资源、生态环境、交通运输、住房城乡建设、水行政、农业农村、文化和旅游等部门相关规划涉及湿地的" "" "包括湿地保护相关措施"
theorem rule_cfc8f1578083_10 (f : Key → Fact) :
    evaluate check_cfc8f1578083_10 f = .opposed ↔ Opposed check_cfc8f1578083_10 f :=
  opposed_iff _ _
example : probes check_cfc8f1578083_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第十一条（节选）　建设项目施工确需临时占用湿地的，应当依照有关法律法规的规定办理。
条件义务
-/
def check_cfc8f1578083_11 : Clause := .duty "建设项目施工确需临时占用湿地的" "" "依照有关法律法规的规定办理"
theorem rule_cfc8f1578083_11 (f : Key → Fact) :
    evaluate check_cfc8f1578083_11 f = .opposed ↔ Opposed check_cfc8f1578083_11 f :=
  opposed_iff _ _
example : probes check_cfc8f1578083_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第十四条（节选）　有关单位、专家和公众的意见与环境影响评价结论有重大分歧的，规划编制机关应当采取论证会、听证会等形式进一步论证。
条件义务
-/
def check_ae52862f7280_14 : Clause := .duty "有关单位、专家和公众的意见与环境影响评价结论有重大分歧的" "规划编制机关" "采取论证会、听证会等形式进一步论证"
theorem rule_ae52862f7280_14 (f : Key → Fact) :
    evaluate check_ae52862f7280_14 f = .opposed ↔ Opposed check_ae52862f7280_14 f :=
  opposed_iff _ _
example : probes check_ae52862f7280_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第十七条（节选）　已经批准的规划在实施范围、适用期限、规模、结构和布局等方面进行重大调整或者修订的，规划编制机关应当重新或者补充进行规划环境影响评价。
条件义务
-/
def check_ae52862f7280_17 : Clause := .duty "已经批准的规划在实施范围、适用期限、规模、结构和布局等方面进行重大调整或者修订的" "规划编制机关" "重新或者补充进行规划环境影响评价"
theorem rule_ae52862f7280_17 (f : Key → Fact) :
    evaluate check_ae52862f7280_17 f = .opposed ↔ Opposed check_ae52862f7280_17 f :=
  opposed_iff _ _
example : probes check_ae52862f7280_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第十二条（节选）　城市综合管廊覆盖范围内的电缆符合安全等技术规范要求的，应当规划纳入综合管廊。
条件义务
-/
def check_b06286f3bb1d_12 : Clause := .duty "城市综合管廊覆盖范围内的电缆符合安全等技术规范要求的" "" "规划纳入综合管廊"
theorem rule_b06286f3bb1d_12 (f : Key → Fact) :
    evaluate check_b06286f3bb1d_12 f = .opposed ↔ Opposed check_b06286f3bb1d_12 f :=
  opposed_iff _ _
example : probes check_b06286f3bb1d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第三十九条（节选）　因天气、交通等特殊原因无法在规定时限内到达现场的，应当向用户说明原因。
条件义务
-/
def check_b06286f3bb1d_39 : Clause := .duty "因天气、交通等特殊原因无法在规定时限内到达现场的" "" "向用户说明原因"
theorem rule_b06286f3bb1d_39 (f : Key → Fact) :
    evaluate check_b06286f3bb1d_39 f = .opposed ↔ Opposed check_b06286f3bb1d_39 f :=
  opposed_iff _ _
example : probes check_b06286f3bb1d_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第四十八条（节选）　用电设备危及人身和电力运行安全的，应当立即检修或者停用。
条件义务
-/
def check_b06286f3bb1d_48 : Clause := .duty "用电设备危及人身和电力运行安全的" "" "立即检修或者停用"
theorem rule_b06286f3bb1d_48 (f : Key → Fact) :
    evaluate check_b06286f3bb1d_48 f = .opposed ↔ Opposed check_b06286f3bb1d_48 f :=
  opposed_iff _ _
example : probes check_b06286f3bb1d_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
