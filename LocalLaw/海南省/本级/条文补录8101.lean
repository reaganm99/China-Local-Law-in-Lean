import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第四条（节选）　国家公园管理机构应当与省人民政府有关部门及海南热带雨林国家公园所在地市、县、自治县人民政府建立自然资源资产管理、生态保护修复、生态旅游发展、行政执法等协同配合机制，
与字限定与同案行为核对
-/
def check_498efbd5e64d_4 : Rule :=
  ⟨"国家公园管理机构", false, .withParty, "省人民政府有关部门及海南热带雨林国家公园所在地市、县、自治县人民政府", "建立", "自然资源资产管理、生态保护修复、生态旅游发展、行政执法等协同配合机制"⟩
theorem rule_498efbd5e64d_4 (e : Evidence) :
    review check_498efbd5e64d_4 e = .matched ↔ confirmed check_498efbd5e64d_4 e :=
  matched_iff check_498efbd5e64d_4 e
example : tests check_498efbd5e64d_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第二十一条（节选）　乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，可以向本级人民代表大会提出辞职，
向字限定与同案行为核对
-/
def check_3763467d367c_21 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，", true, .toward, "本级人民代表大会", "提出", "辞职"⟩
theorem rule_3763467d367c_21 (e : Evidence) :
    review check_3763467d367c_21 e = .matched ↔ confirmed check_3763467d367c_21 e :=
  matched_iff check_3763467d367c_21 e
example : tests check_3763467d367c_21 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第二十三条（节选）　乡镇人民代表大会代表审议议案和报告时，可以向本级有关国家机关提出询问，
向字限定与同案行为核对
-/
def check_3763467d367c_23 : Rule :=
  ⟨"乡镇人民代表大会代表审议议案和报告时，", true, .toward, "本级有关国家机关", "提出", "询问"⟩
theorem rule_3763467d367c_23 (e : Evidence) :
    review check_3763467d367c_23 e = .matched ↔ confirmed check_3763467d367c_23 e :=
  matched_iff check_3763467d367c_23 e
example : tests check_3763467d367c_23 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第十八条（节选）　产品质量检验机构应当对报检单位提供科学准确的检测数据和检验结论，
对字限定与同案行为核对
-/
def check_817c99c75cae_18 : Rule :=
  ⟨"产品质量检验机构", false, .regarding, "报检单位", "提供", "科学准确的检测数据和检验结论"⟩
theorem rule_817c99c75cae_18 (e : Evidence) :
    review check_817c99c75cae_18 e = .matched ↔ confirmed check_817c99c75cae_18 e :=
  matched_iff check_817c99c75cae_18 e
example : tests check_817c99c75cae_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第十六条（节选）　省人大常委会代表工作机构可以对受理的代表建议、批评和意见进行综合分析，
对字限定与同案行为核对
-/
def check_a51730f02f87_16 : Rule :=
  ⟨"省人大常委会代表工作机构", true, .regarding, "受理的代表建议、批评和意见", "进行", "综合分析"⟩
theorem rule_a51730f02f87_16 (e : Evidence) :
    review check_a51730f02f87_16 e = .matched ↔ confirmed check_a51730f02f87_16 e :=
  matched_iff check_a51730f02f87_16 e
example : tests check_a51730f02f87_16 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第十八条（节选）　新的一届省人民政府领导人员依法选举产生后，省长应当在两个月内提请省人大常委会决定任命属于省人民政府组成人员的秘书长、厅长、委员会和办公室主任。
在字限定与同案行为核对
-/
def check_172da9795a45_18 : Rule :=
  ⟨"新的一届省人民政府领导人员依法选举产生后，省长", false, .setting, "两个月内", "提请", "省人大常委会决定任命属于省人民政府组成人员的秘书长、厅长、委员会和办公室主任"⟩
theorem rule_172da9795a45_18 (e : Evidence) :
    review check_172da9795a45_18 e = .matched ↔ confirmed check_172da9795a45_18 e :=
  matched_iff check_172da9795a45_18 e
example : tests check_172da9795a45_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第七十七条（节选）　省人大常委会法制工作机构可以对省级地方性法规有关具体问题的询问进行研究后予以答复，
对字限定与同案行为核对
-/
def check_f96c7ddec92d_77 : Rule :=
  ⟨"省人大常委会法制工作机构", true, .regarding, "省级地方性法规有关具体问题的询问", "进行", "研究后予以答复"⟩
theorem rule_f96c7ddec92d_77 (e : Evidence) :
    review check_f96c7ddec92d_77 e = .matched ↔ confirmed check_f96c7ddec92d_77 e :=
  matched_iff check_f96c7ddec92d_77 e
example : tests check_f96c7ddec92d_77 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第七条（节选）　承担地方志编纂任务的机关、社会团体、企事业单位和其他社会组织（以下简称承编单位），应当将编纂地方志工作列入年度工作计划，
将字限定与同案行为核对
-/
def check_2cb58eb95cb1_7 : Rule :=
  ⟨"承担地方志编纂任务的机关、社会团体、企事业单位和其他社会组织（以下简称承编单位），", false, .object, "编纂地方志工作", "列入", "年度工作计划"⟩
theorem rule_2cb58eb95cb1_7 (e : Evidence) :
    review check_2cb58eb95cb1_7 e = .matched ↔ confirmed check_2cb58eb95cb1_7 e :=
  matched_iff check_2cb58eb95cb1_7 e
example : tests check_2cb58eb95cb1_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第二十七条（节选）　路面修复应当在限期内完成。
在字限定与同案行为核对
-/
def check_814bb514de71_27 : Rule :=
  ⟨"路面修复", false, .setting, "限期内", "完成", ""⟩
theorem rule_814bb514de71_27 (e : Evidence) :
    review check_814bb514de71_27 e = .matched ↔ confirmed check_814bb514de71_27 e :=
  matched_iff check_814bb514de71_27 e
example : tests check_814bb514de71_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第二十一条（节选）　人大常委会听取和审议本级人民政府提出的审计机关对上一年度预算执行和其他财政收支的审计工作报告，必要时，可以对审计工作报告作出决议。
对字限定与同案行为核对
-/
def check_2bb9efee1002_21 : Rule :=
  ⟨"人大常委会听取和审议本级人民政府提出的审计机关对上一年度预算执行和其他财政收支的审计工作报告，必要时，", true, .regarding, "审计工作报告", "作出", "决议"⟩
theorem rule_2bb9efee1002_21 (e : Evidence) :
    review check_2bb9efee1002_21 e = .matched ↔ confirmed check_2bb9efee1002_21 e :=
  matched_iff check_2bb9efee1002_21 e
example : tests check_2bb9efee1002_21 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第二十九条（节选）　各类新建产业园区管理机构应当对生产建设活动造成的水土流失进行监测。
对字限定与同案行为核对
-/
def check_1a0fea2e80a9_29 : Rule :=
  ⟨"各类新建产业园区管理机构", false, .regarding, "生产建设活动造成的水土流失", "进行", "监测"⟩
theorem rule_1a0fea2e80a9_29 (e : Evidence) :
    review check_1a0fea2e80a9_29 e = .matched ↔ confirmed check_1a0fea2e80a9_29 e :=
  matched_iff check_1a0fea2e80a9_29 e
example : tests check_1a0fea2e80a9_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第十二条（节选）　审计机关根据工作需要，经本级人民政府批准，可以在其审计管辖范围内设立派出机构。
在字限定与同案行为核对
-/
def check_c1ad6430e66b_12 : Rule :=
  ⟨"审计机关根据工作需要，经本级人民政府批准，", true, .setting, "其审计管辖范围内", "设立", "派出机构"⟩
theorem rule_c1ad6430e66b_12 (e : Evidence) :
    review check_c1ad6430e66b_12 e = .matched ↔ confirmed check_c1ad6430e66b_12 e :=
  matched_iff check_c1ad6430e66b_12 e
example : tests check_c1ad6430e66b_12 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第三十一条（节选）　县级以上人民政府应当在预算中安排资金，
在字限定与同案行为核对
-/
def check_a301548b3d4d_31 : Rule :=
  ⟨"县级以上人民政府", false, .setting, "预算中", "安排", "资金"⟩
theorem rule_a301548b3d4d_31 (e : Evidence) :
    review check_a301548b3d4d_31 e = .matched ↔ confirmed check_a301548b3d4d_31 e :=
  matched_iff check_a301548b3d4d_31 e
example : tests check_a301548b3d4d_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第二十四条（节选）　征兵办公室可以对体格检查合格的应征公民进行文化测试。
对字限定与同案行为核对
-/
def check_01ae8465a5f7_24 : Rule :=
  ⟨"征兵办公室", true, .regarding, "体格检查合格的应征公民", "进行", "文化测试"⟩
theorem rule_01ae8465a5f7_24 (e : Evidence) :
    review check_01ae8465a5f7_24 e = .matched ↔ confirmed check_01ae8465a5f7_24 e :=
  matched_iff check_01ae8465a5f7_24 e
example : tests check_01ae8465a5f7_24 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第十七条（节选）　为涉外的、高风险的或者大型社会活动提供志愿服务，志愿服务活动的组织者应当与志愿服务对象签订书面协议，
与字限定与同案行为核对
-/
def check_6f1dcee04ca7_17 : Rule :=
  ⟨"为涉外的、高风险的或者大型社会活动提供志愿服务，志愿服务活动的组织者", false, .withParty, "志愿服务对象", "签订", "书面协议"⟩
theorem rule_6f1dcee04ca7_17 (e : Evidence) :
    review check_6f1dcee04ca7_17 e = .matched ↔ confirmed check_6f1dcee04ca7_17 e :=
  matched_iff check_6f1dcee04ca7_17 e
example : tests check_6f1dcee04ca7_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第十三条（节选）　校外托管机构应当与托管学生监护人签订校外托管服务协议，
与字限定与同案行为核对
-/
def check_07ca87ca45ce_13 : Rule :=
  ⟨"校外托管机构", false, .withParty, "托管学生监护人", "签订", "校外托管服务协议"⟩
theorem rule_07ca87ca45ce_13 (e : Evidence) :
    review check_07ca87ca45ce_13 e = .matched ↔ confirmed check_07ca87ca45ce_13 e :=
  matched_iff check_07ca87ca45ce_13 e
example : tests check_07ca87ca45ce_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第二十四条（节选）　抚育或者更新采伐沿海防护林应当向县级以上人民政府林业主管部门申请林木采伐许可证；
向字限定与同案行为核对
-/
def check_8e65e8c1b75f_24 : Rule :=
  ⟨"抚育或者更新采伐沿海防护林", false, .toward, "县级以上人民政府林业主管部门", "申请", "林木采伐许可证"⟩
theorem rule_8e65e8c1b75f_24 (e : Evidence) :
    review check_8e65e8c1b75f_24 e = .matched ↔ confirmed check_8e65e8c1b75f_24 e :=
  matched_iff check_8e65e8c1b75f_24 e
example : tests check_8e65e8c1b75f_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第十八条（节选）　建设单位敷设和更新城市地下管线，应当在覆土以前进行竣工测量。
在字限定与同案行为核对
-/
def check_259d9aa9d1dc_18 : Rule :=
  ⟨"建设单位敷设和更新城市地下管线，", false, .setting, "覆土以前", "进行", "竣工测量"⟩
theorem rule_259d9aa9d1dc_18 (e : Evidence) :
    review check_259d9aa9d1dc_18 e = .matched ↔ confirmed check_259d9aa9d1dc_18 e :=
  matched_iff check_259d9aa9d1dc_18 e
example : tests check_259d9aa9d1dc_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第十六条（节选）　住房城乡建设、自然资源和规划、行政审批部门应当向税务机关提供建设工程规划许可、施工许可、竣工验收备案、商品房预售许可、商品房现售备案、商品房销售合同网签备案、房地产开发企业项目基础信息、楼栋信息、房屋基础信息等信息，
向字限定与同案行为核对
-/
def check_4aad6caace83_16 : Rule :=
  ⟨"住房城乡建设、自然资源和规划、行政审批部门", false, .toward, "税务机关", "提供", "建设工程规划许可、施工许可、竣工验收备案、商品房预售许可、商品房现售备案、商品房销售合同网签备案、房地产开发企业项目基础信息、楼栋信息、房屋基础信息等信息"⟩
theorem rule_4aad6caace83_16 (e : Evidence) :
    review check_4aad6caace83_16 e = .matched ↔ confirmed check_4aad6caace83_16 e :=
  matched_iff check_4aad6caace83_16 e
example : tests check_4aad6caace83_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第九条（节选）　市、县（区）网格主管部门应当为网格员发放工作证件，
为字限定与同案行为核对
-/
def check_60bfad2c2212_9 : Rule :=
  ⟨"市、县（区）网格主管部门", false, .forParty, "网格员", "发放", "工作证件"⟩
theorem rule_60bfad2c2212_9 (e : Evidence) :
    review check_60bfad2c2212_9 e = .matched ↔ confirmed check_60bfad2c2212_9 e :=
  matched_iff check_60bfad2c2212_9 e
example : tests check_60bfad2c2212_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第二十九条（节选）　自然保护区应当与所在地政府、村民委员会、居民委员会、其他相关单位等建立共管机制，
与字限定与同案行为核对
-/
def check_91fccf5c65b4_29 : Rule :=
  ⟨"自然保护区", false, .withParty, "所在地政府、村民委员会、居民委员会、其他相关单位等", "建立", "共管机制"⟩
theorem rule_91fccf5c65b4_29 (e : Evidence) :
    review check_91fccf5c65b4_29 e = .matched ↔ confirmed check_91fccf5c65b4_29 e :=
  matched_iff check_91fccf5c65b4_29 e
example : tests check_91fccf5c65b4_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第四十条（节选）　海事管理机构和省人民政府生态环境、海洋、交通运输等主管部门应当与北部湾、琼州海峡海域相关省、自治区有关主管部门加强协商，
与字限定与同案行为核对
-/
def check_3ea86ae5dc84_40 : Rule :=
  ⟨"海事管理机构和省人民政府生态环境、海洋、交通运输等主管部门", false, .withParty, "北部湾、琼州海峡海域相关省、自治区有关主管部门", "加强", "协商"⟩
theorem rule_3ea86ae5dc84_40 (e : Evidence) :
    review check_3ea86ae5dc84_40 e = .matched ↔ confirmed check_3ea86ae5dc84_40 e :=
  matched_iff check_3ea86ae5dc84_40 e
example : tests check_3ea86ae5dc84_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第五条（节选）　海南海事管理机构、国际船舶登记机构和省人民政府交通运输等主管部门应当对国际船舶有关活动的组织和个人加强信用管理，
对字限定与同案行为核对
-/
def check_b4a055744cc3_5 : Rule :=
  ⟨"海南海事管理机构、国际船舶登记机构和省人民政府交通运输等主管部门", false, .regarding, "国际船舶有关活动的组织和个人", "加强", "信用管理"⟩
theorem rule_b4a055744cc3_5 (e : Evidence) :
    review check_b4a055744cc3_5 e = .matched ↔ confirmed check_b4a055744cc3_5 e :=
  matched_iff check_b4a055744cc3_5 e
example : tests check_b4a055744cc3_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
