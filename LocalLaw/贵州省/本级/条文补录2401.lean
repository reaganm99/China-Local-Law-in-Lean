import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第十一条（节选）　经依法批准的乌江流域保护规划、专项规划，应当通过广播、电视、报刊、互联网等媒体向社会公开。
公示公开要求
-/
def check_560d0390d2af_11 : Rule := ⟨"经依法批准的乌江流域保护规划、专项规划，", none, "通过广播、电视、报刊、互联网等媒体", some "向社会", .publish, "公开", ""⟩
theorem rule_560d0390d2af_11 (e : Evidence) :
    review check_560d0390d2af_11 e = .missing ↔ gap check_560d0390d2af_11 e :=
  gap_iff check_560d0390d2af_11 e
example : tests check_560d0390d2af_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第二十九条（节选）　省人大常委会应当将审议结果报告报下一次省人民代表大会会议备案。
登记备案要求
-/
def check_50fde4d989b9_29 : Rule := ⟨"省人大常委会", none, "将审议结果报告报下一次省人民代表大会会议", none, .register, "备案", ""⟩
theorem rule_50fde4d989b9_29 (e : Evidence) :
    review check_50fde4d989b9_29 e = .missing ↔ gap check_50fde4d989b9_29 e :=
  gap_iff check_50fde4d989b9_29 e
example : tests check_50fde4d989b9_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第三十七条（节选）　对涉及公共利益、公众权益、社会关切及需要社会广泛知晓的建议办理复文,承办单位应当按照要求及时主动予以公开。
公示公开要求
-/
def check_50fde4d989b9_37 : Rule := ⟨"对涉及公共利益、公众权益、社会关切及需要社会广泛知晓的建议办理复文,承办单位", none, "按照要求及时主动", some "予以", .publish, "公开", ""⟩
theorem rule_50fde4d989b9_37 (e : Evidence) :
    review check_50fde4d989b9_37 e = .missing ↔ gap check_50fde4d989b9_37 e :=
  gap_iff check_50fde4d989b9_37 e
example : tests check_50fde4d989b9_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第三十条（节选）　有关机关应当在规定的期限内将研究处理情况向常务委员会提出书面报告。
报告报送要求
-/
def check_8e9648ee3ad4_30 : Rule := ⟨"有关机关", none, "在规定的期限内将研究处理情况向常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_8e9648ee3ad4_30 (e : Evidence) :
    review check_8e9648ee3ad4_30 e = .missing ↔ gap check_8e9648ee3ad4_30 e :=
  gap_iff check_8e9648ee3ad4_30 e
example : tests check_8e9648ee3ad4_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第三十六条（节选）　决定交专门委员会审议的议案，有关专门委员会应当在闭会后六个月内提出审议结果的报告，
报告报送要求
-/
def check_98c09cfc92aa_36 : Rule := ⟨"决定交专门委员会审议的议案，有关专门委员会", none, "在闭会后六个月内提出审议结果的", none, .report, "报告", ""⟩
theorem rule_98c09cfc92aa_36 (e : Evidence) :
    review check_98c09cfc92aa_36 e = .missing ↔ gap check_98c09cfc92aa_36 e :=
  gap_iff check_98c09cfc92aa_36 e
example : tests check_98c09cfc92aa_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第五十五条（节选）　罢免本省出席全国人民代表大会的代表，应当报全国人民代表大会常务委员会备案。
登记备案要求
-/
def check_98c09cfc92aa_55 : Rule := ⟨"罢免本省出席全国人民代表大会的代表，", none, "报全国人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_98c09cfc92aa_55 (e : Evidence) :
    review check_98c09cfc92aa_55 e = .missing ↔ gap check_98c09cfc92aa_55 e :=
  gap_iff check_98c09cfc92aa_55 e
example : tests check_98c09cfc92aa_55 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第五条（节选）　应当向社会公布。
公示公开要求
-/
def check_8eee5ecba6a4_5 : Rule := ⟨"", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_8eee5ecba6a4_5 (e : Evidence) :
    review check_8eee5ecba6a4_5 e = .missing ↔ gap check_8eee5ecba6a4_5 e :=
  gap_iff check_8eee5ecba6a4_5 e
example : tests check_8eee5ecba6a4_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第六条（节选）　政府价格主管部门应当在举行价格听证会30日前发布公告。
公示公开要求
-/
def check_8eee5ecba6a4_6 : Rule := ⟨"政府价格主管部门", none, "在举行价格听证会30日前发布", none, .publish, "公告", ""⟩
theorem rule_8eee5ecba6a4_6 (e : Evidence) :
    review check_8eee5ecba6a4_6 e = .missing ↔ gap check_8eee5ecba6a4_6 e :=
  gap_iff check_8eee5ecba6a4_6 e
example : tests check_8eee5ecba6a4_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第二十五条（节选）　收费单位应当将收缴依据和标准在收费场所和单位门户网站进行公示。
公示公开要求
-/
def check_dfdc5c01499e_25 : Rule := ⟨"收费单位", none, "将收缴依据和标准在收费场所和单位门户网站", some "进行", .publish, "公示", ""⟩
theorem rule_dfdc5c01499e_25 (e : Evidence) :
    review check_dfdc5c01499e_25 e = .missing ↔ gap check_dfdc5c01499e_25 e :=
  gap_iff check_dfdc5c01499e_25 e
example : tests check_dfdc5c01499e_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第三十六条（节选）　公共图书馆应当将服务范围、服务内容、开放时间以及借阅规则等基本服务信息向社会公开。
公示公开要求
-/
def check_3b1abaed1961_36 : Rule := ⟨"公共图书馆", none, "将服务范围、服务内容、开放时间以及借阅规则等基本服务信息", some "向社会", .publish, "公开", ""⟩
theorem rule_3b1abaed1961_36 (e : Evidence) :
    review check_3b1abaed1961_36 e = .missing ↔ gap check_3b1abaed1961_36 e :=
  gap_iff check_3b1abaed1961_36 e
example : tests check_3b1abaed1961_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第十七条（节选）　农业投入品经营者应当向经营地县级人民政府农业行政主管部门备案。
登记备案要求
-/
def check_3e277fbdb6ae_17 : Rule := ⟨"农业投入品经营者", none, "向经营地县级人民政府农业行政主管部门", none, .register, "备案", ""⟩
theorem rule_3e277fbdb6ae_17 (e : Evidence) :
    review check_3e277fbdb6ae_17 e = .missing ↔ gap check_3e277fbdb6ae_17 e :=
  gap_iff check_3e277fbdb6ae_17 e
example : tests check_3e277fbdb6ae_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第三十二条（节选）　正式代表候选人名单应当在选举日的7日以前公布。
公示公开要求
-/
def check_e5d95655f0a8_32 : Rule := ⟨"正式代表候选人名单", none, "在选举日的7日以前", none, .publish, "公布", ""⟩
theorem rule_e5d95655f0a8_32 (e : Evidence) :
    review check_e5d95655f0a8_32 e = .missing ↔ gap check_e5d95655f0a8_32 e :=
  gap_iff check_e5d95655f0a8_32 e
example : tests check_e5d95655f0a8_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第四条（节选）　决定的代理检察长，应当报上一级人民检察院和人大常委会备案。
登记备案要求
-/
def check_9cd7689d1c35_4 : Rule := ⟨"决定的代理检察长，", none, "报上一级人民检察院和人大常委会", none, .register, "备案", ""⟩
theorem rule_9cd7689d1c35_4 (e : Evidence) :
    review check_9cd7689d1c35_4 e = .missing ↔ gap check_9cd7689d1c35_4 e :=
  gap_iff check_9cd7689d1c35_4 e
example : tests check_9cd7689d1c35_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第八条（节选）　各级人民代表大会常务委员会行使监督职权的情况，应当向本级人民代表大会报告，
报告报送要求
-/
def check_dd21c7ed0347_8 : Rule := ⟨"各级人民代表大会常务委员会行使监督职权的情况，", none, "向本级人民代表大会", none, .report, "报告", ""⟩
theorem rule_dd21c7ed0347_8 (e : Evidence) :
    review check_dd21c7ed0347_8 e = .missing ↔ gap check_dd21c7ed0347_8 e :=
  gap_iff check_dd21c7ed0347_8 e
example : tests check_dd21c7ed0347_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第十一条（节选）　有关国家机关和组织依照地方性法规、自治条例、单行条例的明确要求对专门事项作出的配套规范性文件，应当报送法规制定机关备案。
登记备案要求
-/
def check_934a29169caa_11 : Rule := ⟨"有关国家机关和组织依照地方性法规、自治条例、单行条例的明确要求对专门事项作出的配套规范性文件，", none, "报送法规制定机关", none, .register, "备案", ""⟩
theorem rule_934a29169caa_11 (e : Evidence) :
    review check_934a29169caa_11 e = .missing ↔ gap check_934a29169caa_11 e :=
  gap_iff check_934a29169caa_11 e
example : tests check_934a29169caa_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第三十九条（节选）　备案审查工作机构、专门委员会、常委会其他工作机构应当将审查情况向主任会议报告。
报告报送要求
-/
def check_934a29169caa_39 : Rule := ⟨"备案审查工作机构、专门委员会、常委会其他工作机构", none, "将审查情况向主任会议", none, .report, "报告", ""⟩
theorem rule_934a29169caa_39 (e : Evidence) :
    review check_934a29169caa_39 e = .missing ↔ gap check_934a29169caa_39 e :=
  gap_iff check_934a29169caa_39 e
example : tests check_934a29169caa_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第十七条（节选）　以县级以上行政区域名称冠名的地方志书、地方综合年鉴应当在出版后三个月内报上级负责地方志工作的机构备案。
登记备案要求
-/
def check_351b49f9a7e9_17 : Rule := ⟨"以县级以上行政区域名称冠名的地方志书、地方综合年鉴", none, "在出版后三个月内报上级负责地方志工作的机构", none, .register, "备案", ""⟩
theorem rule_351b49f9a7e9_17 (e : Evidence) :
    review check_351b49f9a7e9_17 e = .missing ↔ gap check_351b49f9a7e9_17 e :=
  gap_iff check_351b49f9a7e9_17 e
example : tests check_351b49f9a7e9_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第三十三条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_3f94a88eb82f_33 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_3f94a88eb82f_33 (e : Evidence) :
    review check_3f94a88eb82f_33 e = .missing ↔ gap check_3f94a88eb82f_33 e :=
  gap_iff check_3f94a88eb82f_33 e
example : tests check_3f94a88eb82f_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第五十四条（节选）　市人民代表大会常务委员会、民族自治地方人民代表大会常务委员会编制的立法规划和立法计划，应当报送省人民代表大会常务委员会。
报告报送要求
-/
def check_3f94a88eb82f_54 : Rule := ⟨"市人民代表大会常务委员会、民族自治地方人民代表大会常务委员会编制的立法规划和立法计划，", none, "", none, .report, "报送", "省人民代表大会常务委员会"⟩
theorem rule_3f94a88eb82f_54 (e : Evidence) :
    review check_3f94a88eb82f_54 e = .missing ↔ gap check_3f94a88eb82f_54 e :=
  gap_iff check_3f94a88eb82f_54 e
example : tests check_3f94a88eb82f_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第七十条（节选）　有关专门委员会、法制工作机构应当将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
通知告知要求
-/
def check_3f94a88eb82f_70 : Rule := ⟨"有关专门委员会、法制工作机构", none, "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民", none, .notify, "反馈", ""⟩
theorem rule_3f94a88eb82f_70 (e : Evidence) :
    review check_3f94a88eb82f_70 e = .missing ↔ gap check_3f94a88eb82f_70 e :=
  gap_iff check_3f94a88eb82f_70 e
example : tests check_3f94a88eb82f_70 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第八条（节选）　居民委员会主任的任期和离任经济责任审计依照《中华人民共和国城市居民委员会组织法》和有关法律、法规执行，审计结果应当在下一届居民委员会选举之前公布。
公示公开要求
-/
def check_4b702b7d787b_8 : Rule := ⟨"居民委员会主任的任期和离任经济责任审计依照《中华人民共和国城市居民委员会组织法》和有关法律、法规执行，审计结果", none, "在下一届居民委员会选举之前", none, .publish, "公布", ""⟩
theorem rule_4b702b7d787b_8 (e : Evidence) :
    review check_4b702b7d787b_8 e = .missing ↔ gap check_4b702b7d787b_8 e :=
  gap_iff check_4b702b7d787b_8 e
example : tests check_4b702b7d787b_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第十五条（节选）　居民选举委员会根据选举方案，采取每户派代表选举方式的，居民选举委员会应当在选举前组织每户居民推选一名有选举权的居民作为代表进行登记；
登记备案要求
-/
def check_4b702b7d787b_15 : Rule := ⟨"居民选举委员会根据选举方案，采取每户派代表选举方式的，居民选举委员会", none, "在选举前组织每户居民推选一名有选举权的居民作为代表", some "进行", .register, "登记", ""⟩
theorem rule_4b702b7d787b_15 (e : Evidence) :
    review check_4b702b7d787b_15 e = .missing ↔ gap check_4b702b7d787b_15 e :=
  gap_iff check_4b702b7d787b_15 e
example : tests check_4b702b7d787b_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第二十六条（节选）　房地产开发企业、房地产经纪机构、广告公司、媒体制作和发布商品房预售广告，应当载明商品房预售许可证的批准文号。
登记备案要求
-/
def check_ccc6e08697fc_26 : Rule := ⟨"房地产开发企业、房地产经纪机构、广告公司、媒体制作和发布商品房预售广告，", none, "", none, .register, "载明", "商品房预售许可证的批准文号"⟩
theorem rule_ccc6e08697fc_26 (e : Evidence) :
    review check_ccc6e08697fc_26 e = .missing ↔ gap check_ccc6e08697fc_26 e :=
  gap_iff check_ccc6e08697fc_26 e
example : tests check_ccc6e08697fc_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第二十八条（节选）　生态环境主管部门应当依法公开大气环境质量、环境监测、突发环境事件、企业环境信用等环境信息，
公示公开要求
-/
def check_af8aece8f9ad_28 : Rule := ⟨"生态环境主管部门", some "依法", "", none, .publish, "公开", "大气环境质量、环境监测、突发环境事件、企业环境信用等环境信息"⟩
theorem rule_af8aece8f9ad_28 (e : Evidence) :
    review check_af8aece8f9ad_28 e = .missing ↔ gap check_af8aece8f9ad_28 e :=
  gap_iff check_af8aece8f9ad_28 e
example : tests check_af8aece8f9ad_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第三十五条（节选）　生产经营单位与从业人员订立的劳动合同，应当载明有关保障从业人员劳动安全、防止职业危害的事项，
登记备案要求
-/
def check_440172a91365_35 : Rule := ⟨"生产经营单位与从业人员订立的劳动合同，", none, "", none, .register, "载明", "有关保障从业人员劳动安全、防止职业危害的事项"⟩
theorem rule_440172a91365_35 (e : Evidence) :
    review check_440172a91365_35 e = .missing ↔ gap check_440172a91365_35 e :=
  gap_iff check_440172a91365_35 e
example : tests check_440172a91365_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第二十一条（节选）　涉及面广、处理难度大的建议、批评和意见，应当自交办之日起六个月内答复。
通知告知要求
-/
def check_e614d2d8eabb_21 : Rule := ⟨"涉及面广、处理难度大的建议、批评和意见，", none, "自交办之日起六个月内", none, .notify, "答复", ""⟩
theorem rule_e614d2d8eabb_21 (e : Evidence) :
    review check_e614d2d8eabb_21 e = .missing ↔ gap check_e614d2d8eabb_21 e :=
  gap_iff check_e614d2d8eabb_21 e
example : tests check_e614d2d8eabb_21 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第二十七条（节选）　有关机关、组织对报告中提出的意见和建议的研究处理情况应当向代表反馈。
通知告知要求
-/
def check_e614d2d8eabb_27 : Rule := ⟨"有关机关、组织对报告中提出的意见和建议的研究处理情况", none, "向代表", none, .notify, "反馈", ""⟩
theorem rule_e614d2d8eabb_27 (e : Evidence) :
    review check_e614d2d8eabb_27 e = .missing ↔ gap check_e614d2d8eabb_27 e :=
  gap_iff check_e614d2d8eabb_27 e
example : tests check_e614d2d8eabb_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第十八条（节选）　发包人应当将工程招标情况报同级财政主管部门备案。
登记备案要求
-/
def check_314e16b7b217_18 : Rule := ⟨"发包人", none, "将工程招标情况报同级财政主管部门", none, .register, "备案", ""⟩
theorem rule_314e16b7b217_18 (e : Evidence) :
    review check_314e16b7b217_18 e = .missing ↔ gap check_314e16b7b217_18 e :=
  gap_iff check_314e16b7b217_18 e
example : tests check_314e16b7b217_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第十三条（节选）　按照谁编制、谁负责的原则，行政权力事项清单、公共服务事项清单和办事指南应当通过各级人民政府门户网站、在线政务服务平台和政务服务大厅等及时向社会公布。
公示公开要求
-/
def check_8c04426c8c57_13 : Rule := ⟨"按照谁编制、谁负责的原则，行政权力事项清单、公共服务事项清单和办事指南", none, "通过各级人民政府门户网站、在线政务服务平台和政务服务大厅等及时", some "向社会", .publish, "公布", ""⟩
theorem rule_8c04426c8c57_13 (e : Evidence) :
    review check_8c04426c8c57_13 e = .missing ↔ gap check_8c04426c8c57_13 e :=
  gap_iff check_8c04426c8c57_13 e
example : tests check_8c04426c8c57_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第八条（节选）　村民委员会成员的任期和离任经济责任审计依照《中华人民共和国村民委员会组织法》和有关法律、法规执行，审计结果应当在下一届村民委员会选举之前公布。
公示公开要求
-/
def check_62ffca8ef43f_8 : Rule := ⟨"村民委员会成员的任期和离任经济责任审计依照《中华人民共和国村民委员会组织法》和有关法律、法规执行，审计结果", none, "在下一届村民委员会选举之前", none, .publish, "公布", ""⟩
theorem rule_62ffca8ef43f_8 (e : Evidence) :
    review check_62ffca8ef43f_8 e = .missing ↔ gap check_62ffca8ef43f_8 e :=
  gap_iff check_62ffca8ef43f_8 e
example : tests check_62ffca8ef43f_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第二十二条（节选）　民办学校的招生简章和广告应当报审批机关备案。
登记备案要求
-/
def check_eaf112ff735c_22 : Rule := ⟨"民办学校的招生简章和广告", none, "报审批机关", none, .register, "备案", ""⟩
theorem rule_eaf112ff735c_22 (e : Evidence) :
    review check_eaf112ff735c_22 e = .missing ↔ gap check_eaf112ff735c_22 e :=
  gap_iff check_eaf112ff735c_22 e
example : tests check_eaf112ff735c_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第八条（节选）　经批准的水土保持规划应当报上一级人民政府水行政主管部门备案。
登记备案要求
-/
def check_3fbbf88a4ed3_8 : Rule := ⟨"经批准的水土保持规划", none, "报上一级人民政府水行政主管部门", none, .register, "备案", ""⟩
theorem rule_3fbbf88a4ed3_8 (e : Evidence) :
    review check_3fbbf88a4ed3_8 e = .missing ↔ gap check_3fbbf88a4ed3_8 e :=
  gap_iff check_3fbbf88a4ed3_8 e
example : tests check_3fbbf88a4ed3_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第九条（节选）　实施方案草案应当通过报刊、网站等新闻媒体向社会公示，
公示公开要求
-/
def check_a05095de9da9_9 : Rule := ⟨"实施方案草案", none, "通过报刊、网站等新闻媒体", some "向社会", .publish, "公示", ""⟩
theorem rule_a05095de9da9_9 (e : Evidence) :
    review check_a05095de9da9_9 e = .missing ↔ gap check_a05095de9da9_9 e :=
  gap_iff check_a05095de9da9_9 e
example : tests check_a05095de9da9_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第二十七条（节选）　从事粮食收购的企业，应当向收购地的县级人民政府粮食和储备行政管理部门备案企业名称、地址、负责人以及仓储设施等信息，
登记备案要求
-/
def check_4955515a8833_27 : Rule := ⟨"从事粮食收购的企业，", none, "向收购地的县级人民政府粮食和储备行政管理部门", none, .register, "备案", "企业名称、地址、负责人以及仓储设施等信息"⟩
theorem rule_4955515a8833_27 (e : Evidence) :
    review check_4955515a8833_27 e = .missing ↔ gap check_4955515a8833_27 e :=
  gap_iff check_4955515a8833_27 e
example : tests check_4955515a8833_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第十七条（节选）　经依法批准的赤水河流域保护规划、产业发展规划、专项规划，应当通过广播、电视、报刊、互联网等媒体向社会公开。
公示公开要求
-/
def check_346715be7abf_17 : Rule := ⟨"经依法批准的赤水河流域保护规划、产业发展规划、专项规划，", none, "通过广播、电视、报刊、互联网等媒体", some "向社会", .publish, "公开", ""⟩
theorem rule_346715be7abf_17 (e : Evidence) :
    review check_346715be7abf_17 e = .missing ↔ gap check_346715be7abf_17 e :=
  gap_iff check_346715be7abf_17 e
example : tests check_346715be7abf_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第三十四条（节选）　约谈情况应当向社会公开。
公示公开要求
-/
def check_346715be7abf_34 : Rule := ⟨"约谈情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_346715be7abf_34 (e : Evidence) :
    review check_346715be7abf_34 e = .missing ↔ gap check_346715be7abf_34 e :=
  gap_iff check_346715be7abf_34 e
example : tests check_346715be7abf_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第八条（节选）　经批准的城市防洪规划应当报上一级人民政府水行政部门备案。
登记备案要求
-/
def check_a817a50ad380_8 : Rule := ⟨"经批准的城市防洪规划", none, "报上一级人民政府水行政部门", none, .register, "备案", ""⟩
theorem rule_a817a50ad380_8 (e : Evidence) :
    review check_a817a50ad380_8 e = .missing ↔ gap check_a817a50ad380_8 e :=
  gap_iff check_a817a50ad380_8 e
example : tests check_a817a50ad380_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第二十三条（节选）　下级人民代表大会批准的预算及其决议应当报上一级人民代表大会常务委员会备案。
登记备案要求
-/
def check_143ab9313683_23 : Rule := ⟨"下级人民代表大会批准的预算及其决议", none, "报上一级人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_143ab9313683_23 (e : Evidence) :
    review check_143ab9313683_23 e = .missing ↔ gap check_143ab9313683_23 e :=
  gap_iff check_143ab9313683_23 e
example : tests check_143ab9313683_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
