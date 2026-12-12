import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第三十七条（节选）　对报告中提出的意见和建议的研究处理情况应当向代表反馈。
通知告知要求
-/
def check_c2c6ff74b783_37 : Rule := ⟨"对报告中提出的意见和建议的研究处理情况", none, "向代表", none, .notify, "反馈", ""⟩
theorem rule_c2c6ff74b783_37 (e : Evidence) :
    review check_c2c6ff74b783_37 e = .missing ↔ gap check_c2c6ff74b783_37 e :=
  gap_iff check_c2c6ff74b783_37 e
example : tests check_c2c6ff74b783_37 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第三十三条（节选）　论证、听证的情况应当向常务委员会报告。
报告报送要求
-/
def check_f6f074ff7291_33 : Rule := ⟨"论证、听证的情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_f6f074ff7291_33 (e : Evidence) :
    review check_f6f074ff7291_33 e = .missing ↔ gap check_f6f074ff7291_33 e :=
  gap_iff check_f6f074ff7291_33 e
example : tests check_f6f074ff7291_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第六十七条（节选）　对省人民代表大会及其常务委员会制定的法规作出的具体应用问题的解释，应当报常务委员会备案。
登记备案要求
-/
def check_f6f074ff7291_67 : Rule := ⟨"对省人民代表大会及其常务委员会制定的法规作出的具体应用问题的解释，", none, "报常务委员会", none, .register, "备案", ""⟩
theorem rule_f6f074ff7291_67 (e : Evidence) :
    review check_f6f074ff7291_67 e = .missing ↔ gap check_f6f074ff7291_67 e :=
  gap_iff check_f6f074ff7291_67 e
example : tests check_f6f074ff7291_67 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第十七条（节选）　专题询问应当向社会公开。
公示公开要求
-/
def check_02df75c25954_17 : Rule := ⟨"专题询问", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_02df75c25954_17 (e : Evidence) :
    review check_02df75c25954_17 e = .missing ↔ gap check_02df75c25954_17 e :=
  gap_iff check_02df75c25954_17 e
example : tests check_02df75c25954_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第三十条（节选）　省人民代表大会常务委员会任命的地方国家机关工作人员，在就职时应当公开进行宪法宣誓。
公示公开要求
-/
def check_71f958398023_30 : Rule := ⟨"省人民代表大会常务委员会任命的地方国家机关工作人员，在就职时", none, "", none, .publish, "公开", "进行宪法宣誓"⟩
theorem rule_71f958398023_30 (e : Evidence) :
    review check_71f958398023_30 e = .missing ↔ gap check_71f958398023_30 e :=
  gap_iff check_71f958398023_30 e
example : tests check_71f958398023_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文节选
第十一条（节选）　省人民政府秘书长以及组成部门主要负责人还应当报告办理省人民代表大会代表（以下简称省人大代表）提出的建议、批评和意见等情况。
报告报送要求
-/
def check_696ac2433f5d_11 : Rule := ⟨"省人民政府秘书长以及组成部门主要负责人还", none, "", none, .report, "报告", "办理省人民代表大会代表（以下简称省人大代表）提出的建议、批评和意见等情况"⟩
theorem rule_696ac2433f5d_11 (e : Evidence) :
    review check_696ac2433f5d_11 e = .missing ↔ gap check_696ac2433f5d_11 e :=
  gap_iff check_696ac2433f5d_11 e
example : tests check_696ac2433f5d_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文节选
第二条（节选）　重要立法和立法中的重大事项应当向省委请示报告。
报告报送要求
-/
def check_b4219dd11694_2 : Rule := ⟨"重要立法和立法中的重大事项", none, "向省委请示", none, .report, "报告", ""⟩
theorem rule_b4219dd11694_2 (e : Evidence) :
    review check_b4219dd11694_2 e = .missing ↔ gap check_b4219dd11694_2 e :=
  gap_iff check_b4219dd11694_2 e
example : tests check_b4219dd11694_2 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第八条（节选）　省人大常委会讨论、决定重大事项的情况，应当向省人民代表大会报告。
报告报送要求
-/
def check_5e3c62c7c5ba_8 : Rule := ⟨"省人大常委会讨论、决定重大事项的情况，", none, "向省人民代表大会", none, .report, "报告", ""⟩
theorem rule_5e3c62c7c5ba_8 (e : Evidence) :
    review check_5e3c62c7c5ba_8 e = .missing ↔ gap check_5e3c62c7c5ba_8 e :=
  gap_iff check_5e3c62c7c5ba_8 e
example : tests check_5e3c62c7c5ba_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第二十一条（节选）　提请常务委员会会议审议的人事任免案，应当提交提请机关正职负责人签署的书面报告。
报告报送要求
-/
def check_2ae63ddb6c9a_21 : Rule := ⟨"提请常务委员会会议审议的人事任免案，", none, "", none, .report, "提交", "提请机关正职负责人签署的书面报告"⟩
theorem rule_2ae63ddb6c9a_21 (e : Evidence) :
    review check_2ae63ddb6c9a_21 e = .missing ↔ gap check_2ae63ddb6c9a_21 e :=
  gap_iff check_2ae63ddb6c9a_21 e
example : tests check_2ae63ddb6c9a_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第三十五条（节选）　经主席团通过的关于议案处理意见的报告，应当印发会议。
文件送达要求
-/
def check_718df954bca4_35 : Rule := ⟨"经主席团通过的关于议案处理意见的报告，", none, "", none, .deliver, "印发", "会议"⟩
theorem rule_718df954bca4_35 (e : Evidence) :
    review check_718df954bca4_35 e = .missing ↔ gap check_718df954bca4_35 e :=
  gap_iff check_718df954bca4_35 e
example : tests check_718df954bca4_35 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第五十条（节选）　有关专门委员会的审查意见应当印发会议。
文件送达要求
-/
def check_718df954bca4_50 : Rule := ⟨"有关专门委员会的审查意见", none, "", none, .deliver, "印发", "会议"⟩
theorem rule_718df954bca4_50 (e : Evidence) :
    review check_718df954bca4_50 e = .missing ↔ gap check_718df954bca4_50 e :=
  gap_iff check_718df954bca4_50 e
example : tests check_718df954bca4_50 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第十条（节选）　网络、电视等销售平台经营者应当依法公开商品和服务经营者的相关信息，
公示公开要求
-/
def check_5ab207dc2548_10 : Rule := ⟨"网络、电视等销售平台经营者", some "依法", "", none, .publish, "公开", "商品和服务经营者的相关信息"⟩
theorem rule_5ab207dc2548_10 (e : Evidence) :
    review check_5ab207dc2548_10 e = .missing ↔ gap check_5ab207dc2548_10 e :=
  gap_iff check_5ab207dc2548_10 e
example : tests check_5ab207dc2548_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第十九条（节选）　新建、扩建、改建预拌砂浆搅拌站，应当向所在地散装水泥管理机构备案。
登记备案要求
-/
def check_ac211aa3058c_19 : Rule := ⟨"新建、扩建、改建预拌砂浆搅拌站，", none, "向所在地散装水泥管理机构", none, .register, "备案", ""⟩
theorem rule_ac211aa3058c_19 (e : Evidence) :
    review check_ac211aa3058c_19 e = .missing ↔ gap check_ac211aa3058c_19 e :=
  gap_iff check_ac211aa3058c_19 e
example : tests check_ac211aa3058c_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第二十二条（节选）　水泥、预拌混凝土、预拌砂浆的生产、销售、运输等单位应当向所在地散装水泥管理机构报送有关统计报表。
报告报送要求
-/
def check_ac211aa3058c_22 : Rule := ⟨"水泥、预拌混凝土、预拌砂浆的生产、销售、运输等单位", none, "向所在地散装水泥管理机构", none, .report, "报送", "有关统计报表"⟩
theorem rule_ac211aa3058c_22 (e : Evidence) :
    review check_ac211aa3058c_22 e = .missing ↔ gap check_ac211aa3058c_22 e :=
  gap_iff check_ac211aa3058c_22 e
example : tests check_ac211aa3058c_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第二十六条（节选）　设立营利性养老机构，应当在市场监督管理部门办理登记。
登记备案要求
-/
def check_11ce53b2c413_26 : Rule := ⟨"设立营利性养老机构，", none, "在市场监督管理部门办理", none, .register, "登记", ""⟩
theorem rule_11ce53b2c413_26 (e : Evidence) :
    review check_11ce53b2c413_26 e = .missing ↔ gap check_11ce53b2c413_26 e :=
  gap_iff check_11ce53b2c413_26 e
example : tests check_11ce53b2c413_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第九条（节选）　有关国家机关和组织依照地方性法规的明确要求对专门事项作出的配套规范性文件，应当报送法规制定机关备案；
登记备案要求
-/
def check_b59bc37483d7_9 : Rule := ⟨"有关国家机关和组织依照地方性法规的明确要求对专门事项作出的配套规范性文件，", none, "报送法规制定机关", none, .register, "备案", ""⟩
theorem rule_b59bc37483d7_9 (e : Evidence) :
    review check_b59bc37483d7_9 e = .missing ↔ gap check_b59bc37483d7_9 e :=
  gap_iff check_b59bc37483d7_9 e
example : tests check_b59bc37483d7_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第四十条（节选）　规范性文件备案审查工作结束后，有关资料应当归档保存。
登记备案要求
-/
def check_b59bc37483d7_40 : Rule := ⟨"规范性文件备案审查工作结束后，有关资料", none, "", none, .register, "归档", "保存"⟩
theorem rule_b59bc37483d7_40 (e : Evidence) :
    review check_b59bc37483d7_40 e = .missing ↔ gap check_b59bc37483d7_40 e :=
  gap_iff check_b59bc37483d7_40 e
example : tests check_b59bc37483d7_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第五十六条（节选）　对补选产生的代表，应当公布代表名单，
公示公开要求
-/
def check_8238333422ae_56 : Rule := ⟨"对补选产生的代表，", none, "", none, .publish, "公布", "代表名单"⟩
theorem rule_8238333422ae_56 (e : Evidence) :
    review check_8238333422ae_56 e = .missing ↔ gap check_8238333422ae_56 e :=
  gap_iff check_8238333422ae_56 e
example : tests check_8238333422ae_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第十六条（节选）　如受让人为非承租人，出租人应当告知受让方出租事宜，
通知告知要求
-/
def check_3134aba95732_16 : Rule := ⟨"如受让人为非承租人，出租人", none, "", none, .notify, "告知", "受让方出租事宜"⟩
theorem rule_3134aba95732_16 (e : Evidence) :
    review check_3134aba95732_16 e = .missing ↔ gap check_3134aba95732_16 e :=
  gap_iff check_3134aba95732_16 e
example : tests check_3134aba95732_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第十七条（节选）　预售人应当自预售合同签订之日起３０日内到商品房所在地市、县负责房地产交易的管理部门登记备案。
登记备案要求
-/
def check_3134aba95732_17 : Rule := ⟨"预售人", none, "自预售合同签订之日起３０日内到商品房所在地市、县负责房地产交易的管理部门登记", none, .register, "备案", ""⟩
theorem rule_3134aba95732_17 (e : Evidence) :
    review check_3134aba95732_17 e = .missing ↔ gap check_3134aba95732_17 e :=
  gap_iff check_3134aba95732_17 e
example : tests check_3134aba95732_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第二十三条（节选）　生产经营单位应当按照国家有关规定将本单位重大危险源以及有关安全措施、应急措施报有关人民政府应急管理部门和有关部门备案。
登记备案要求
-/
def check_685a58746ce8_23 : Rule := ⟨"生产经营单位", none, "按照国家有关规定将本单位重大危险源以及有关安全措施、应急措施报有关人民政府应急管理部门和有关部门", none, .register, "备案", ""⟩
theorem rule_685a58746ce8_23 (e : Evidence) :
    review check_685a58746ce8_23 e = .missing ↔ gap check_685a58746ce8_23 e :=
  gap_iff check_685a58746ce8_23 e
example : tests check_685a58746ce8_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第三十四条（节选）　宗教团体、宗教院校、宗教活动场所应当按照规定为宗教教职人员办理社会保险登记。
登记备案要求
-/
def check_761811f510b9_34 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", none, "按照规定为宗教教职人员办理社会保险", none, .register, "登记", ""⟩
theorem rule_761811f510b9_34 (e : Evidence) :
    review check_761811f510b9_34 e = .missing ↔ gap check_761811f510b9_34 e :=
  gap_iff check_761811f510b9_34 e
example : tests check_761811f510b9_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第二十条（节选）　对报告中提出的意见和建议的研究处理情况应当向代表反馈。
通知告知要求
-/
def check_18ed021294cb_20 : Rule := ⟨"对报告中提出的意见和建议的研究处理情况", none, "向代表", none, .notify, "反馈", ""⟩
theorem rule_18ed021294cb_20 (e : Evidence) :
    review check_18ed021294cb_20 e = .missing ↔ gap check_18ed021294cb_20 e :=
  gap_iff check_18ed021294cb_20 e
example : tests check_18ed021294cb_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第二十八条（节选）　人力资源和社会保障行政部门应当公开发布人力资源信息，
公示公开要求
-/
def check_f70dffa541a2_28 : Rule := ⟨"人力资源和社会保障行政部门", none, "", none, .publish, "公开", "发布人力资源信息"⟩
theorem rule_f70dffa541a2_28 (e : Evidence) :
    review check_f70dffa541a2_28 e = .missing ↔ gap check_f70dffa541a2_28 e :=
  gap_iff check_f70dffa541a2_28 e
example : tests check_f70dffa541a2_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第十四条（节选）　法律、法规规定应当提交职工代表大会或职工大会审议、通过、决定的事项，
报告报送要求
-/
def check_62a0a78be093_14 : Rule := ⟨"法律、法规规定", none, "", none, .report, "提交", "职工代表大会或职工大会审议、通过、决定的事项"⟩
theorem rule_62a0a78be093_14 (e : Evidence) :
    review check_62a0a78be093_14 e = .missing ↔ gap check_62a0a78be093_14 e :=
  gap_iff check_62a0a78be093_14 e
example : tests check_62a0a78be093_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第二十二条（节选）　被检查的单位和个人，应当在统计检查查询书要求的期限内作出书面答复，
通知告知要求
-/
def check_dcaaf31cb32e_22 : Rule := ⟨"被检查的单位和个人，", none, "在统计检查查询书要求的期限内作出", some "书面", .notify, "答复", ""⟩
theorem rule_dcaaf31cb32e_22 (e : Evidence) :
    review check_dcaaf31cb32e_22 e = .missing ↔ gap check_dcaaf31cb32e_22 e :=
  gap_iff check_dcaaf31cb32e_22 e
example : tests check_dcaaf31cb32e_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第二十五条（节选）　审计机关对社会公益性资金和其他专项资金进行审计，应当向本级人民政府和上一级审计机关提交审计结果报告。
报告报送要求
-/
def check_21f3867fc71d_25 : Rule := ⟨"审计机关对社会公益性资金和其他专项资金进行审计，", none, "向本级人民政府和上一级审计机关", none, .report, "提交", "审计结果报告"⟩
theorem rule_21f3867fc71d_25 (e : Evidence) :
    review check_21f3867fc71d_25 e = .missing ↔ gap check_21f3867fc71d_25 e :=
  gap_iff check_21f3867fc71d_25 e
example : tests check_21f3867fc71d_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第二十七条（节选）　工程造价管理机构应当依法记录工程造价咨询企业、工程造价专业人员的基本情况、违法处理结果等，
登记备案要求
-/
def check_49976b2cb930_27 : Rule := ⟨"工程造价管理机构", some "依法", "", none, .register, "记录", "工程造价咨询企业、工程造价专业人员的基本情况、违法处理结果等"⟩
theorem rule_49976b2cb930_27 (e : Evidence) :
    review check_49976b2cb930_27 e = .missing ↔ gap check_49976b2cb930_27 e :=
  gap_iff check_49976b2cb930_27 e
example : tests check_49976b2cb930_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第二十二条（节选）　县级以上人民政府抗旱指挥机构应当在旱情紧急情况下将抗旱供水方案向主要用水户通报，
通知告知要求
-/
def check_38276d6bed22_22 : Rule := ⟨"县级以上人民政府抗旱指挥机构", none, "在旱情紧急情况下将抗旱供水方案向主要用水户", none, .notify, "通报", ""⟩
theorem rule_38276d6bed22_22 (e : Evidence) :
    review check_38276d6bed22_22 e = .missing ↔ gap check_38276d6bed22_22 e :=
  gap_iff check_38276d6bed22_22 e
example : tests check_38276d6bed22_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第二十条（节选）　督导小组应当向被督导单位反馈初步督导意见，
通知告知要求
-/
def check_96c7bb66ac1e_20 : Rule := ⟨"督导小组", none, "向被督导单位", none, .notify, "反馈", "初步督导意见"⟩
theorem rule_96c7bb66ac1e_20 (e : Evidence) :
    review check_96c7bb66ac1e_20 e = .missing ↔ gap check_96c7bb66ac1e_20 e :=
  gap_iff check_96c7bb66ac1e_20 e
example : tests check_96c7bb66ac1e_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第十条（节选）　评估结果应当向社会公布。
公示公开要求
-/
def check_950f5ebbbdd9_10 : Rule := ⟨"评估结果", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_950f5ebbbdd9_10 (e : Evidence) :
    review check_950f5ebbbdd9_10 e = .missing ↔ gap check_950f5ebbbdd9_10 e :=
  gap_iff check_950f5ebbbdd9_10 e
example : tests check_950f5ebbbdd9_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第三十二条（节选）　约谈情况应当向社会公开。
公示公开要求
-/
def check_4cf22a455649_32 : Rule := ⟨"约谈情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_4cf22a455649_32 (e : Evidence) :
    review check_4cf22a455649_32 e = .missing ↔ gap check_4cf22a455649_32 e :=
  gap_iff check_4cf22a455649_32 e
example : tests check_4cf22a455649_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第四十二条（节选）　综合查验结果和整改情况应当在物业管理区域内显著位置和智慧物业管理公共服务平台公告。
公示公开要求
-/
def check_4e5abe519af4_42 : Rule := ⟨"综合查验结果和整改情况", none, "在物业管理区域内显著位置和智慧物业管理公共服务平台", none, .publish, "公告", ""⟩
theorem rule_4e5abe519af4_42 (e : Evidence) :
    review check_4e5abe519af4_42 e = .missing ↔ gap check_4e5abe519af4_42 e :=
  gap_iff check_4e5abe519af4_42 e
example : tests check_4e5abe519af4_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第三十三条（节选）　巡查和处理情况应当记录留存。
登记备案要求
-/
def check_312269b9ddcc_33 : Rule := ⟨"巡查和处理情况", none, "", none, .register, "记录", "留存"⟩
theorem rule_312269b9ddcc_33 (e : Evidence) :
    review check_312269b9ddcc_33 e = .missing ↔ gap check_312269b9ddcc_33 e :=
  gap_iff check_312269b9ddcc_33 e
example : tests check_312269b9ddcc_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第二十五条（节选）　集体合同草案应当载明协商的内容，
登记备案要求
-/
def check_cd8f31594cfb_25 : Rule := ⟨"集体合同草案", none, "", none, .register, "载明", "协商的内容"⟩
theorem rule_cd8f31594cfb_25 (e : Evidence) :
    review check_cd8f31594cfb_25 e = .missing ↔ gap check_cd8f31594cfb_25 e :=
  gap_iff check_cd8f31594cfb_25 e
example : tests check_cd8f31594cfb_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第十二条（节选）　实行备案管理的非煤矿山项目，建设单位应当按照国家和省有关规定将本单位的基本情况、项目和投资情况报非煤矿山行业主管部门备案。
登记备案要求
-/
def check_9a6a6185dab3_12 : Rule := ⟨"实行备案管理的非煤矿山项目，建设单位", none, "按照国家和省有关规定将本单位的基本情况、项目和投资情况报非煤矿山行业主管部门", none, .register, "备案", ""⟩
theorem rule_9a6a6185dab3_12 (e : Evidence) :
    review check_9a6a6185dab3_12 e = .missing ↔ gap check_9a6a6185dab3_12 e :=
  gap_iff check_9a6a6185dab3_12 e
example : tests check_9a6a6185dab3_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第二十五条（节选）　根据财政运行情况，各级人民政府应当向本级人民代表大会常务委员会作预计超收收入安排使用情况的报告。
报告报送要求
-/
def check_b59635758246_25 : Rule := ⟨"根据财政运行情况，各级人民政府", none, "向本级人民代表大会常务委员会作预计超收收入安排使用情况的", none, .report, "报告", ""⟩
theorem rule_b59635758246_25 (e : Evidence) :
    review check_b59635758246_25 e = .missing ↔ gap check_b59635758246_25 e :=
  gap_iff check_b59635758246_25 e
example : tests check_b59635758246_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第二十九条（节选）　本级人民政府应当将研究处理情况向常务委员会提出书面报告。
报告报送要求
-/
def check_b59635758246_29 : Rule := ⟨"本级人民政府", none, "将研究处理情况向常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_b59635758246_29 (e : Evidence) :
    review check_b59635758246_29 e = .missing ↔ gap check_b59635758246_29 e :=
  gap_iff check_b59635758246_29 e
example : tests check_b59635758246_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第四十八条（节选）　本级人民政府应当将研究处理情况向常务委员会提出书面报告。
报告报送要求
-/
def check_b59635758246_48 : Rule := ⟨"本级人民政府", none, "将研究处理情况向常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_b59635758246_48 (e : Evidence) :
    review check_b59635758246_48 e = .missing ↔ gap check_b59635758246_48 e :=
  gap_iff check_b59635758246_48 e
example : tests check_b59635758246_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第四十五条（节选）　小餐饮、食品摊贩经营者应当向所在地县级人民政府食品安全监督管理部门的派出机构备案，
登记备案要求
-/
def check_fc44524b33ec_45 : Rule := ⟨"小餐饮、食品摊贩经营者", none, "向所在地县级人民政府食品安全监督管理部门的派出机构", none, .register, "备案", ""⟩
theorem rule_fc44524b33ec_45 (e : Evidence) :
    review check_fc44524b33ec_45 e = .missing ↔ gap check_fc44524b33ec_45 e :=
  gap_iff check_fc44524b33ec_45 e
example : tests check_fc44524b33ec_45 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第四十七条（节选）　小餐饮信息公示卡、食品摊贩信息公示卡，应当载明经营者的姓名、经营的食品品种。
登记备案要求
-/
def check_fc44524b33ec_47 : Rule := ⟨"小餐饮信息公示卡、食品摊贩信息公示卡，", none, "", none, .register, "载明", "经营者的姓名、经营的食品品种"⟩
theorem rule_fc44524b33ec_47 (e : Evidence) :
    review check_fc44524b33ec_47 e = .missing ↔ gap check_fc44524b33ec_47 e :=
  gap_iff check_fc44524b33ec_47 e
example : tests check_fc44524b33ec_47 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
