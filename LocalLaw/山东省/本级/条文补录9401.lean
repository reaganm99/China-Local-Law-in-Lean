import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第六条（节选）　对在自贸试验区改革创新中做出突出贡献的单位和个人，按照有关规定予以表彰、奖励。
按明文援引核对办理
-/
def check_4568229a5cfb_6 : Rule :=
  ⟨"对在自贸试验区改革创新中做出突出贡献的单位和个人，", "按照", "有关规定", "予以表彰、奖励", .direct⟩
theorem rule_4568229a5cfb_6 (e : Evidence) :
    review check_4568229a5cfb_6 e = success check_4568229a5cfb_6.mode ↔
    e.scope check_4568229a5cfb_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4568229a5cfb_6.authority = .yes ∧ e.version check_4568229a5cfb_6.authority = .yes ∧
    route check_4568229a5cfb_6 e = .yes ∧ e.performed check_4568229a5cfb_6.act = .yes ∧
    e.conformity check_4568229a5cfb_6.authority check_4568229a5cfb_6.act = .yes :=
  success_iff check_4568229a5cfb_6 e
example : tests check_4568229a5cfb_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第五十七条（节选）　对政府财政支持的人才项目，未取得预期成效，用人单位、人才工程入选人才或者团队已经尽到诚信和勤勉义务的，应当按照有关规定从轻、减轻或者免予追责。
按明文援引核对办理
-/
def check_1322f8e03c76_57 : Rule :=
  ⟨"对政府财政支持的人才项目，未取得预期成效，用人单位、人才工程入选人才或者团队已经尽到诚信和勤勉义务的，应当", "按照", "有关规定", "从轻、减轻或者免予追责", .direct⟩
theorem rule_1322f8e03c76_57 (e : Evidence) :
    review check_1322f8e03c76_57 e = success check_1322f8e03c76_57.mode ↔
    e.scope check_1322f8e03c76_57.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1322f8e03c76_57.authority = .yes ∧ e.version check_1322f8e03c76_57.authority = .yes ∧
    route check_1322f8e03c76_57 e = .yes ∧ e.performed check_1322f8e03c76_57.act = .yes ∧
    e.conformity check_1322f8e03c76_57.authority check_1322f8e03c76_57.act = .yes :=
  success_iff check_1322f8e03c76_57 e
example : tests check_1322f8e03c76_57 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第三十三条（节选）　在每届省人民代表大会第一次会议上，由议案审查委员会依照本规则的有关规定审查议案，并向主席团提出有关报告。
按明文援引核对办理
-/
def check_54d1c01650ec_33 : Rule :=
  ⟨"在每届省人民代表大会第一次会议上，由议案审查委员会", "依照", "本规则的有关规定", "审查议案，并向主席团提出有关报告", .direct⟩
theorem rule_54d1c01650ec_33 (e : Evidence) :
    review check_54d1c01650ec_33 e = success check_54d1c01650ec_33.mode ↔
    e.scope check_54d1c01650ec_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_54d1c01650ec_33.authority = .yes ∧ e.version check_54d1c01650ec_33.authority = .yes ∧
    route check_54d1c01650ec_33 e = .yes ∧ e.performed check_54d1c01650ec_33.act = .yes ∧
    e.conformity check_54d1c01650ec_33.authority check_54d1c01650ec_33.act = .yes :=
  success_iff check_54d1c01650ec_33 e
example : tests check_54d1c01650ec_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第四十三条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_54d1c01650ec_43 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_54d1c01650ec_43 (e : Evidence) :
    review check_54d1c01650ec_43 e = success check_54d1c01650ec_43.mode ↔
    e.scope check_54d1c01650ec_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_54d1c01650ec_43.authority = .yes ∧ e.version check_54d1c01650ec_43.authority = .yes ∧
    route check_54d1c01650ec_43 e = .yes ∧ e.performed check_54d1c01650ec_43.act = .yes ∧
    e.conformity check_54d1c01650ec_43.authority check_54d1c01650ec_43.act = .yes :=
  success_iff check_54d1c01650ec_43 e
example : tests check_54d1c01650ec_43 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第十九条（节选）　国家出资企业在境外设立企业的，企业的产权应当由企业法人持有，确需以自然人名义持有企业股权、物业产权及其他投资权益的，应当按照有关境外国有资产监督管理的规定履行相关法律手续。
按明文援引核对办理
-/
def check_d4ffc7ba2a70_19 : Rule :=
  ⟨"国家出资企业在境外设立企业的，企业的产权应当由企业法人持有，确需以自然人名义持有企业股权、物业产权及其他投资权益的，应当", "按照", "有关境外国有资产监督管理的规定", "履行相关法律手续", .direct⟩
theorem rule_d4ffc7ba2a70_19 (e : Evidence) :
    review check_d4ffc7ba2a70_19 e = success check_d4ffc7ba2a70_19.mode ↔
    e.scope check_d4ffc7ba2a70_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d4ffc7ba2a70_19.authority = .yes ∧ e.version check_d4ffc7ba2a70_19.authority = .yes ∧
    route check_d4ffc7ba2a70_19 e = .yes ∧ e.performed check_d4ffc7ba2a70_19.act = .yes ∧
    e.conformity check_d4ffc7ba2a70_19.authority check_d4ffc7ba2a70_19.act = .yes :=
  success_iff check_d4ffc7ba2a70_19 e
example : tests check_d4ffc7ba2a70_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第二十四条（节选）　理事长、理事、执行监事或者监事会成员，由成员大会从本社成员中选举产生，依照法律、法规和章程的规定行使职权，对成员大会负责。
按明文援引核对办理
-/
def check_902dd3cdc014_24 : Rule :=
  ⟨"理事长、理事、执行监事或者监事会成员，由成员大会从本社成员中选举产生，", "依照", "法律、法规和章程的规定", "行使职权，对成员大会负责", .direct⟩
theorem rule_902dd3cdc014_24 (e : Evidence) :
    review check_902dd3cdc014_24 e = success check_902dd3cdc014_24.mode ↔
    e.scope check_902dd3cdc014_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_902dd3cdc014_24.authority = .yes ∧ e.version check_902dd3cdc014_24.authority = .yes ∧
    route check_902dd3cdc014_24 e = .yes ∧ e.performed check_902dd3cdc014_24.act = .yes ∧
    e.conformity check_902dd3cdc014_24.authority check_902dd3cdc014_24.act = .yes :=
  success_iff check_902dd3cdc014_24 e
example : tests check_902dd3cdc014_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第二十条（节选）　传统风貌区的保护和管理，参照本条例关于历史文化街区的规定执行。
按参照援引核对办理
-/
def check_0e7762a63ea7_20 : Rule :=
  ⟨"传统风貌区的保护和管理，", "参照", "本条例关于历史文化街区的规定", "执行", .analogous⟩
theorem rule_0e7762a63ea7_20 (e : Evidence) :
    review check_0e7762a63ea7_20 e = success check_0e7762a63ea7_20.mode ↔
    e.scope check_0e7762a63ea7_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0e7762a63ea7_20.authority = .yes ∧ e.version check_0e7762a63ea7_20.authority = .yes ∧
    route check_0e7762a63ea7_20 e = .yes ∧ e.performed check_0e7762a63ea7_20.act = .yes ∧
    e.conformity check_0e7762a63ea7_20.authority check_0e7762a63ea7_20.act = .yes :=
  success_iff check_0e7762a63ea7_20 e
example : tests check_0e7762a63ea7_20 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第六十条（节选）　经评审后达到确定的风险管控、修复目标且可以安全利用的地块，应当及时移出建设用地土壤污染风险管控和修复名录，按照规定向社会公开。
按明文援引核对办理
-/
def check_3bab600ae07f_60 : Rule :=
  ⟨"经评审后达到确定的风险管控、修复目标且可以安全利用的地块，应当及时移出建设用地土壤污染风险管控和修复名录，", "按照", "规定", "向社会公开", .direct⟩
theorem rule_3bab600ae07f_60 (e : Evidence) :
    review check_3bab600ae07f_60 e = success check_3bab600ae07f_60.mode ↔
    e.scope check_3bab600ae07f_60.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3bab600ae07f_60.authority = .yes ∧ e.version check_3bab600ae07f_60.authority = .yes ∧
    route check_3bab600ae07f_60 e = .yes ∧ e.performed check_3bab600ae07f_60.act = .yes ∧
    e.conformity check_3bab600ae07f_60.authority check_3bab600ae07f_60.act = .yes :=
  success_iff check_3bab600ae07f_60 e
example : tests check_3bab600ae07f_60 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第五十一条（节选）　政府财政资金支持的大数据项目未取得预期成效，建设单位已经尽到诚信和勤勉义务的，应当按照有关规定从轻、减轻或者免予追责。
按明文援引核对办理
-/
def check_039a7bf182e0_51 : Rule :=
  ⟨"政府财政资金支持的大数据项目未取得预期成效，建设单位已经尽到诚信和勤勉义务的，应当", "按照", "有关规定", "从轻、减轻或者免予追责", .direct⟩
theorem rule_039a7bf182e0_51 (e : Evidence) :
    review check_039a7bf182e0_51 e = success check_039a7bf182e0_51.mode ↔
    e.scope check_039a7bf182e0_51.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_039a7bf182e0_51.authority = .yes ∧ e.version check_039a7bf182e0_51.authority = .yes ∧
    route check_039a7bf182e0_51 e = .yes ∧ e.performed check_039a7bf182e0_51.act = .yes ∧
    e.conformity check_039a7bf182e0_51.authority check_039a7bf182e0_51.act = .yes :=
  success_iff check_039a7bf182e0_51 e
example : tests check_039a7bf182e0_51 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第二十八条（节选）　农村土地承包经营权证或者林权证等证书污损、破损，承包方申请换发的，不动产登记机构应当按照规定予以换发，并收回原农村土地承包经营权证或者林权证。
按明文援引核对办理
-/
def check_8d42223c7d3d_28 : Rule :=
  ⟨"农村土地承包经营权证或者林权证等证书污损、破损，承包方申请换发的，不动产登记机构应当", "按照", "规定", "予以换发，并收回原农村土地承包经营权证或者林权证", .direct⟩
theorem rule_8d42223c7d3d_28 (e : Evidence) :
    review check_8d42223c7d3d_28 e = success check_8d42223c7d3d_28.mode ↔
    e.scope check_8d42223c7d3d_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8d42223c7d3d_28.authority = .yes ∧ e.version check_8d42223c7d3d_28.authority = .yes ∧
    route check_8d42223c7d3d_28 e = .yes ∧ e.performed check_8d42223c7d3d_28.act = .yes ∧
    e.conformity check_8d42223c7d3d_28.authority check_8d42223c7d3d_28.act = .yes :=
  success_iff check_8d42223c7d3d_28 e
example : tests check_8d42223c7d3d_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第四十五条（节选）　其中，占用农用地的，依照土地管理法第四十四条的规定办理农用地转用审批手续。
按明文援引核对办理
-/
def check_feb9c044a4c4_45 : Rule :=
  ⟨"其中，占用农用地的，", "依照", "土地管理法第四十四条的规定", "办理农用地转用审批手续", .direct⟩
theorem rule_feb9c044a4c4_45 (e : Evidence) :
    review check_feb9c044a4c4_45 e = success check_feb9c044a4c4_45.mode ↔
    e.scope check_feb9c044a4c4_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_feb9c044a4c4_45.authority = .yes ∧ e.version check_feb9c044a4c4_45.authority = .yes ∧
    route check_feb9c044a4c4_45 e = .yes ∧ e.performed check_feb9c044a4c4_45.act = .yes ∧
    e.conformity check_feb9c044a4c4_45.authority check_feb9c044a4c4_45.act = .yes :=
  success_iff check_feb9c044a4c4_45 e
example : tests check_feb9c044a4c4_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第二十八条（节选）　工会依照国家规定对新建、扩建企业和技术改造工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用进行监督。
按明文援引核对办理
-/
def check_b99f33e7e036_28 : Rule :=
  ⟨"工会", "依照", "国家规定", "对新建、扩建企业和技术改造工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用进行监督", .direct⟩
theorem rule_b99f33e7e036_28 (e : Evidence) :
    review check_b99f33e7e036_28 e = success check_b99f33e7e036_28.mode ↔
    e.scope check_b99f33e7e036_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b99f33e7e036_28.authority = .yes ∧ e.version check_b99f33e7e036_28.authority = .yes ∧
    route check_b99f33e7e036_28 e = .yes ∧ e.performed check_b99f33e7e036_28.act = .yes ∧
    e.conformity check_b99f33e7e036_28.authority check_b99f33e7e036_28.act = .yes :=
  success_iff check_b99f33e7e036_28 e
example : tests check_b99f33e7e036_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第四十五条（节选）　对在国际、国内重大比赛中取得优异成绩的残疾人运动员，在上学和就业等方面按照有关规定给予照顾。
按明文援引核对办理
-/
def check_e6aa27b1e2a6_45 : Rule :=
  ⟨"对在国际、国内重大比赛中取得优异成绩的残疾人运动员，在上学和就业等方面", "按照", "有关规定", "给予照顾", .direct⟩
theorem rule_e6aa27b1e2a6_45 (e : Evidence) :
    review check_e6aa27b1e2a6_45 e = success check_e6aa27b1e2a6_45.mode ↔
    e.scope check_e6aa27b1e2a6_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e6aa27b1e2a6_45.authority = .yes ∧ e.version check_e6aa27b1e2a6_45.authority = .yes ∧
    route check_e6aa27b1e2a6_45 e = .yes ∧ e.performed check_e6aa27b1e2a6_45.act = .yes ∧
    e.conformity check_e6aa27b1e2a6_45.authority check_e6aa27b1e2a6_45.act = .yes :=
  success_iff check_e6aa27b1e2a6_45 e
example : tests check_e6aa27b1e2a6_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第十三条（节选）　河道、湖泊、水库大坝等防洪工程设施的管理和保护范围由县级以上人民政府按照国家和省政府的有关规定划定。
按明文援引核对办理
-/
def check_765f52c60101_13 : Rule :=
  ⟨"河道、湖泊、水库大坝等防洪工程设施的管理和保护范围由县级以上人民政府", "按照", "国家和省政府的有关规定", "划定", .direct⟩
theorem rule_765f52c60101_13 (e : Evidence) :
    review check_765f52c60101_13 e = success check_765f52c60101_13.mode ↔
    e.scope check_765f52c60101_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_765f52c60101_13.authority = .yes ∧ e.version check_765f52c60101_13.authority = .yes ∧
    route check_765f52c60101_13 e = .yes ∧ e.performed check_765f52c60101_13.act = .yes ∧
    e.conformity check_765f52c60101_13.authority check_765f52c60101_13.act = .yes :=
  success_iff check_765f52c60101_13 e
example : tests check_765f52c60101_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第二十一条（节选）　依法属于审计机关审计监督对象的单位，应当依照有关法律、法规和本条例的规定，建立健全内部审计制度，开展内部审计工作。
按明文援引核对办理
-/
def check_a35c85e95ada_21 : Rule :=
  ⟨"依法属于审计机关审计监督对象的单位，应当", "依照", "有关法律、法规和本条例的规定", "建立健全内部审计制度，开展内部审计工作", .direct⟩
theorem rule_a35c85e95ada_21 (e : Evidence) :
    review check_a35c85e95ada_21 e = success check_a35c85e95ada_21.mode ↔
    e.scope check_a35c85e95ada_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a35c85e95ada_21.authority = .yes ∧ e.version check_a35c85e95ada_21.authority = .yes ∧
    route check_a35c85e95ada_21 e = .yes ∧ e.performed check_a35c85e95ada_21.act = .yes ∧
    e.conformity check_a35c85e95ada_21.authority check_a35c85e95ada_21.act = .yes :=
  success_iff check_a35c85e95ada_21 e
example : tests check_a35c85e95ada_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第四十五条（节选）　就业困难人员灵活就业后，申报就业并缴纳社会保险费的，按照规定享受社会保险补贴。
按明文援引核对办理
-/
def check_b44000a27e24_45 : Rule :=
  ⟨"就业困难人员灵活就业后，申报就业并缴纳社会保险费的，", "按照", "规定", "享受社会保险补贴", .direct⟩
theorem rule_b44000a27e24_45 (e : Evidence) :
    review check_b44000a27e24_45 e = success check_b44000a27e24_45.mode ↔
    e.scope check_b44000a27e24_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b44000a27e24_45.authority = .yes ∧ e.version check_b44000a27e24_45.authority = .yes ∧
    route check_b44000a27e24_45 e = .yes ∧ e.performed check_b44000a27e24_45.act = .yes ∧
    e.conformity check_b44000a27e24_45.authority check_b44000a27e24_45.act = .yes :=
  success_iff check_b44000a27e24_45 e
example : tests check_b44000a27e24_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第九条（节选）　取得建设工程勘察、设计资质证书的企业，应当按照国家建设工程勘察、设计资质标准的规定，在其资质等级许可范围内从事建设工程勘察设计活动。
按明文援引核对办理
-/
def check_a1f0a083c243_9 : Rule :=
  ⟨"取得建设工程勘察、设计资质证书的企业，应当", "按照", "国家建设工程勘察、设计资质标准的规定", "在其资质等级许可范围内从事建设工程勘察设计活动", .direct⟩
theorem rule_a1f0a083c243_9 (e : Evidence) :
    review check_a1f0a083c243_9 e = success check_a1f0a083c243_9.mode ↔
    e.scope check_a1f0a083c243_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a1f0a083c243_9.authority = .yes ∧ e.version check_a1f0a083c243_9.authority = .yes ∧
    route check_a1f0a083c243_9 e = .yes ∧ e.performed check_a1f0a083c243_9.act = .yes ∧
    e.conformity check_a1f0a083c243_9.authority check_a1f0a083c243_9.act = .yes :=
  success_iff check_a1f0a083c243_9 e
example : tests check_a1f0a083c243_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第四十条（节选）　公益事业、农村危房改造等建设工程抗震性能鉴定、抗震加固费用，由财政部门按照规定予以支持。
按明文援引核对办理
-/
def check_6d8e39b17234_40 : Rule :=
  ⟨"公益事业、农村危房改造等建设工程抗震性能鉴定、抗震加固费用，由财政部门", "按照", "规定", "予以支持", .direct⟩
theorem rule_6d8e39b17234_40 (e : Evidence) :
    review check_6d8e39b17234_40 e = success check_6d8e39b17234_40.mode ↔
    e.scope check_6d8e39b17234_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6d8e39b17234_40.authority = .yes ∧ e.version check_6d8e39b17234_40.authority = .yes ∧
    route check_6d8e39b17234_40 e = .yes ∧ e.performed check_6d8e39b17234_40.act = .yes ∧
    e.conformity check_6d8e39b17234_40.authority check_6d8e39b17234_40.act = .yes :=
  success_iff check_6d8e39b17234_40 e
example : tests check_6d8e39b17234_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第五十条（节选）　慈善组织及其取得的收入，受益人接受慈善捐赠，自然人、法人和其他组织捐赠财产用于慈善活动的，按照规定享受税收优惠和行政事业性收费减免。
按明文援引核对办理
-/
def check_5f75e283cdf8_50 : Rule :=
  ⟨"慈善组织及其取得的收入，受益人接受慈善捐赠，自然人、法人和其他组织捐赠财产用于慈善活动的，", "按照", "规定", "享受税收优惠和行政事业性收费减免", .direct⟩
theorem rule_5f75e283cdf8_50 (e : Evidence) :
    review check_5f75e283cdf8_50 e = success check_5f75e283cdf8_50.mode ↔
    e.scope check_5f75e283cdf8_50.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5f75e283cdf8_50.authority = .yes ∧ e.version check_5f75e283cdf8_50.authority = .yes ∧
    route check_5f75e283cdf8_50 e = .yes ∧ e.performed check_5f75e283cdf8_50.act = .yes ∧
    e.conformity check_5f75e283cdf8_50.authority check_5f75e283cdf8_50.act = .yes :=
  success_iff check_5f75e283cdf8_50 e
example : tests check_5f75e283cdf8_50 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第五十六条（节选）　县级以上人民政府、省人民政府有关部门应当按照国家和省有关规定，对在慈善事业发展中做出突出贡献的自然人、法人和其他组织给予表彰。
按明文援引核对办理
-/
def check_5f75e283cdf8_56 : Rule :=
  ⟨"县级以上人民政府、省人民政府有关部门应当", "按照", "国家和省有关规定", "对在慈善事业发展中做出突出贡献的自然人、法人和其他组织给予表彰", .direct⟩
theorem rule_5f75e283cdf8_56 (e : Evidence) :
    review check_5f75e283cdf8_56 e = success check_5f75e283cdf8_56.mode ↔
    e.scope check_5f75e283cdf8_56.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5f75e283cdf8_56.authority = .yes ∧ e.version check_5f75e283cdf8_56.authority = .yes ∧
    route check_5f75e283cdf8_56 e = .yes ∧ e.performed check_5f75e283cdf8_56.act = .yes ∧
    e.conformity check_5f75e283cdf8_56.authority check_5f75e283cdf8_56.act = .yes :=
  success_iff check_5f75e283cdf8_56 e
example : tests check_5f75e283cdf8_56 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第四十五条（节选）　文物销售单位和文物拍卖企业应当取得省人民政府文物行政部门颁发的文物销售许可证和文物拍卖许可证，依法开展经营活动，其销售、拍卖记录按照规定向省人民政府文物行政部门备案。
按明文援引核对办理
-/
def check_bf4fbe9dcf81_45 : Rule :=
  ⟨"文物销售单位和文物拍卖企业应当取得省人民政府文物行政部门颁发的文物销售许可证和文物拍卖许可证，依法开展经营活动，其销售、拍卖记录", "按照", "规定", "向省人民政府文物行政部门备案", .direct⟩
theorem rule_bf4fbe9dcf81_45 (e : Evidence) :
    review check_bf4fbe9dcf81_45 e = success check_bf4fbe9dcf81_45.mode ↔
    e.scope check_bf4fbe9dcf81_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bf4fbe9dcf81_45.authority = .yes ∧ e.version check_bf4fbe9dcf81_45.authority = .yes ∧
    route check_bf4fbe9dcf81_45 e = .yes ∧ e.performed check_bf4fbe9dcf81_45.act = .yes ∧
    e.conformity check_bf4fbe9dcf81_45.authority check_bf4fbe9dcf81_45.act = .yes :=
  success_iff check_bf4fbe9dcf81_45 e
example : tests check_bf4fbe9dcf81_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第十九条（节选）　经国务院气象主管机构或者省气象主管机构批准迁移的气象台站，应当按照国务院气象主管机构的规定，在新、旧站址之间进行至少一个自然年的对比观测。
按明文援引核对办理
-/
def check_ccd185ade6df_19 : Rule :=
  ⟨"经国务院气象主管机构或者省气象主管机构批准迁移的气象台站，应当", "按照", "国务院气象主管机构的规定", "在新、旧站址之间进行至少一个自然年的对比观测", .direct⟩
theorem rule_ccd185ade6df_19 (e : Evidence) :
    review check_ccd185ade6df_19 e = success check_ccd185ade6df_19.mode ↔
    e.scope check_ccd185ade6df_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ccd185ade6df_19.authority = .yes ∧ e.version check_ccd185ade6df_19.authority = .yes ∧
    route check_ccd185ade6df_19 e = .yes ∧ e.performed check_ccd185ade6df_19.act = .yes ∧
    e.conformity check_ccd185ade6df_19.authority check_ccd185ade6df_19.act = .yes :=
  success_iff check_ccd185ade6df_19 e
example : tests check_ccd185ade6df_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第四十三条（节选）　拖拉机、三轮汽车、低速载货汽车以行驶证核定的总质量为限定标准，其超限超载治理参照本条例有关规定执行。
按参照援引核对办理
-/
def check_766ff4c17d8e_43 : Rule :=
  ⟨"拖拉机、三轮汽车、低速载货汽车以行驶证核定的总质量为限定标准，其超限超载治理", "参照", "本条例有关规定", "执行", .analogous⟩
theorem rule_766ff4c17d8e_43 (e : Evidence) :
    review check_766ff4c17d8e_43 e = success check_766ff4c17d8e_43.mode ↔
    e.scope check_766ff4c17d8e_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_766ff4c17d8e_43.authority = .yes ∧ e.version check_766ff4c17d8e_43.authority = .yes ∧
    route check_766ff4c17d8e_43 e = .yes ∧ e.performed check_766ff4c17d8e_43.act = .yes ∧
    e.conformity check_766ff4c17d8e_43.authority check_766ff4c17d8e_43.act = .yes :=
  success_iff check_766ff4c17d8e_43 e
example : tests check_766ff4c17d8e_43 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第五十六条（节选）　实施海上搜寻救助时，涉及遇险船舶、设施等财产救助的，依照《中华人民共和国海商法》等有关法律、法规的规定执行。
按明文援引核对办理
-/
def check_b778c354ebb3_56 : Rule :=
  ⟨"实施海上搜寻救助时，涉及遇险船舶、设施等财产救助的，", "依照", "《中华人民共和国海商法》等有关法律、法规的规定", "执行", .direct⟩
theorem rule_b778c354ebb3_56 (e : Evidence) :
    review check_b778c354ebb3_56 e = success check_b778c354ebb3_56.mode ↔
    e.scope check_b778c354ebb3_56.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b778c354ebb3_56.authority = .yes ∧ e.version check_b778c354ebb3_56.authority = .yes ∧
    route check_b778c354ebb3_56 e = .yes ∧ e.performed check_b778c354ebb3_56.act = .yes ∧
    e.conformity check_b778c354ebb3_56.authority check_b778c354ebb3_56.act = .yes :=
  success_iff check_b778c354ebb3_56 e
example : tests check_b778c354ebb3_56 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第十三条（节选）　燃气工程竣工验收后，建设单位应当严格按照国家有关档案管理的规定，收集、整理燃气工程项目的文件资料，建立健全项目档案，及时向城建档案管理机构和其他有关部门移交项目档案。
按明文援引核对办理
-/
def check_ed4cfe40233d_13 : Rule :=
  ⟨"燃气工程竣工验收后，建设单位应当严格", "按照", "国家有关档案管理的规定", "收集、整理燃气工程项目的文件资料，建立健全项目档案，及时向城建档案管理机构和其他有关部门移交项目档案", .direct⟩
theorem rule_ed4cfe40233d_13 (e : Evidence) :
    review check_ed4cfe40233d_13 e = success check_ed4cfe40233d_13.mode ↔
    e.scope check_ed4cfe40233d_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ed4cfe40233d_13.authority = .yes ∧ e.version check_ed4cfe40233d_13.authority = .yes ∧
    route check_ed4cfe40233d_13 e = .yes ∧ e.performed check_ed4cfe40233d_13.act = .yes ∧
    e.conformity check_ed4cfe40233d_13.authority check_ed4cfe40233d_13.act = .yes :=
  success_iff check_ed4cfe40233d_13 e
example : tests check_ed4cfe40233d_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第二十六条（节选）　生活垃圾收集、运输单位应当按照规定及时收集、运输厨余垃圾和其他垃圾，对可回收物、有害垃圾、大件垃圾实行预约或者定期收集、运输。
按明文援引核对办理
-/
def check_199caf521fb5_26 : Rule :=
  ⟨"生活垃圾收集、运输单位应当", "按照", "规定", "及时收集、运输厨余垃圾和其他垃圾，对可回收物、有害垃圾、大件垃圾实行预约或者定期收集、运输", .direct⟩
theorem rule_199caf521fb5_26 (e : Evidence) :
    review check_199caf521fb5_26 e = success check_199caf521fb5_26.mode ↔
    e.scope check_199caf521fb5_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_199caf521fb5_26.authority = .yes ∧ e.version check_199caf521fb5_26.authority = .yes ∧
    route check_199caf521fb5_26 e = .yes ∧ e.performed check_199caf521fb5_26.act = .yes ∧
    e.conformity check_199caf521fb5_26.authority check_199caf521fb5_26.act = .yes :=
  success_iff check_199caf521fb5_26 e
example : tests check_199caf521fb5_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第三十八条（节选）　对全省总预算的审查监督，按照《中华人民共和国预算法》的有关规定执行。
按明文援引核对办理
-/
def check_effea198ecce_38 : Rule :=
  ⟨"对全省总预算的审查监督，", "按照", "《中华人民共和国预算法》的有关规定", "执行", .direct⟩
theorem rule_effea198ecce_38 (e : Evidence) :
    review check_effea198ecce_38 e = success check_effea198ecce_38.mode ↔
    e.scope check_effea198ecce_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_effea198ecce_38.authority = .yes ∧ e.version check_effea198ecce_38.authority = .yes ∧
    route check_effea198ecce_38 e = .yes ∧ e.performed check_effea198ecce_38.act = .yes ∧
    e.conformity check_effea198ecce_38.authority check_effea198ecce_38.act = .yes :=
  success_iff check_effea198ecce_38 e
example : tests check_effea198ecce_38 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第四十条（节选）　对繁荣发展社会科学普及事业做出突出贡献的组织和个人，由人民政府按照有关规定予以奖励。
按明文援引核对办理
-/
def check_43925676c8d7_40 : Rule :=
  ⟨"对繁荣发展社会科学普及事业做出突出贡献的组织和个人，由人民政府", "按照", "有关规定", "予以奖励", .direct⟩
theorem rule_43925676c8d7_40 (e : Evidence) :
    review check_43925676c8d7_40 e = success check_43925676c8d7_40.mode ↔
    e.scope check_43925676c8d7_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_43925676c8d7_40.authority = .yes ∧ e.version check_43925676c8d7_40.authority = .yes ∧
    route check_43925676c8d7_40 e = .yes ∧ e.performed check_43925676c8d7_40.act = .yes ∧
    e.conformity check_43925676c8d7_40.authority check_43925676c8d7_40.act = .yes :=
  success_iff check_43925676c8d7_40 e
example : tests check_43925676c8d7_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第三十九条（节选）　依法由税务机关负责征缴的社会保险费和非税收入，其征缴保障工作参照本条例有关规定执行。
按参照援引核对办理
-/
def check_9dc624140249_39 : Rule :=
  ⟨"依法由税务机关负责征缴的社会保险费和非税收入，其征缴保障工作", "参照", "本条例有关规定", "执行", .analogous⟩
theorem rule_9dc624140249_39 (e : Evidence) :
    review check_9dc624140249_39 e = success check_9dc624140249_39.mode ↔
    e.scope check_9dc624140249_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9dc624140249_39.authority = .yes ∧ e.version check_9dc624140249_39.authority = .yes ∧
    route check_9dc624140249_39 e = .yes ∧ e.performed check_9dc624140249_39.act = .yes ∧
    e.conformity check_9dc624140249_39.authority check_9dc624140249_39.act = .yes :=
  success_iff check_9dc624140249_39 e
example : tests check_9dc624140249_39 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第二十八条（节选）　无劳动能力、无生活来源、无赡养人和扶养人的老年人，或者其赡养人和扶养人确无赡养能力或者扶养能力的，由各级人民政府按照有关规定给予供养或者救助。
按明文援引核对办理
-/
def check_e3e16226b9ab_28 : Rule :=
  ⟨"无劳动能力、无生活来源、无赡养人和扶养人的老年人，或者其赡养人和扶养人确无赡养能力或者扶养能力的，由各级人民政府", "按照", "有关规定", "给予供养或者救助", .direct⟩
theorem rule_e3e16226b9ab_28 (e : Evidence) :
    review check_e3e16226b9ab_28 e = success check_e3e16226b9ab_28.mode ↔
    e.scope check_e3e16226b9ab_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e3e16226b9ab_28.authority = .yes ∧ e.version check_e3e16226b9ab_28.authority = .yes ∧
    route check_e3e16226b9ab_28 e = .yes ∧ e.performed check_e3e16226b9ab_28.act = .yes ∧
    e.conformity check_e3e16226b9ab_28.authority check_e3e16226b9ab_28.act = .yes :=
  success_iff check_e3e16226b9ab_28 e
example : tests check_e3e16226b9ab_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第三十一条（节选）　职业病防治监督管理的管辖分工，按照省卫生行政部门的规定执行。
按明文援引核对办理
-/
def check_35c975c35eb8_31 : Rule :=
  ⟨"职业病防治监督管理的管辖分工，", "按照", "省卫生行政部门的规定", "执行", .direct⟩
theorem rule_35c975c35eb8_31 (e : Evidence) :
    review check_35c975c35eb8_31 e = success check_35c975c35eb8_31.mode ↔
    e.scope check_35c975c35eb8_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_35c975c35eb8_31.authority = .yes ∧ e.version check_35c975c35eb8_31.authority = .yes ∧
    route check_35c975c35eb8_31 e = .yes ∧ e.performed check_35c975c35eb8_31.act = .yes ∧
    e.conformity check_35c975c35eb8_31.authority check_35c975c35eb8_31.act = .yes :=
  success_iff check_35c975c35eb8_31 e
example : tests check_35c975c35eb8_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第十七条（节选）　对见义勇为群体的表彰和奖励，参照本条规定执行。
按参照援引核对办理
-/
def check_0e08a8f891a9_17 : Rule :=
  ⟨"对见义勇为群体的表彰和奖励，", "参照", "本条规定", "执行", .analogous⟩
theorem rule_0e08a8f891a9_17 (e : Evidence) :
    review check_0e08a8f891a9_17 e = success check_0e08a8f891a9_17.mode ↔
    e.scope check_0e08a8f891a9_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0e08a8f891a9_17.authority = .yes ∧ e.version check_0e08a8f891a9_17.authority = .yes ∧
    route check_0e08a8f891a9_17 e = .yes ∧ e.performed check_0e08a8f891a9_17.act = .yes ∧
    e.conformity check_0e08a8f891a9_17.authority check_0e08a8f891a9_17.act = .yes :=
  success_iff check_0e08a8f891a9_17 e
example : tests check_0e08a8f891a9_17 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第三十五条（节选）　对见义勇为人员及其近亲属的抚恤、补助、救助，国家和本省已有规定的，按照有关规定支付。
按明文援引核对办理
-/
def check_0e08a8f891a9_35 : Rule :=
  ⟨"对见义勇为人员及其近亲属的抚恤、补助、救助，国家和本省已有规定的，", "按照", "有关规定", "支付", .direct⟩
theorem rule_0e08a8f891a9_35 (e : Evidence) :
    review check_0e08a8f891a9_35 e = success check_0e08a8f891a9_35.mode ↔
    e.scope check_0e08a8f891a9_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0e08a8f891a9_35.authority = .yes ∧ e.version check_0e08a8f891a9_35.authority = .yes ∧
    route check_0e08a8f891a9_35 e = .yes ∧ e.performed check_0e08a8f891a9_35.act = .yes ∧
    e.conformity check_0e08a8f891a9_35.authority check_0e08a8f891a9_35.act = .yes :=
  success_iff check_0e08a8f891a9_35 e
example : tests check_0e08a8f891a9_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第六条（节选）　省、设区的市人民政府生态环境主管部门负责规划的生态环境影响评价的综合指导协调和监督管理工作，并依照本条例的规定组织对生态环境影响报告书进行审查。
按明文援引核对办理
-/
def check_93c4d81f64b3_6 : Rule :=
  ⟨"省、设区的市人民政府生态环境主管部门负责规划的生态环境影响评价的综合指导协调和监督管理工作，并", "依照", "本条例的规定", "组织对生态环境影响报告书进行审查", .direct⟩
theorem rule_93c4d81f64b3_6 (e : Evidence) :
    review check_93c4d81f64b3_6 e = success check_93c4d81f64b3_6.mode ↔
    e.scope check_93c4d81f64b3_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_93c4d81f64b3_6.authority = .yes ∧ e.version check_93c4d81f64b3_6.authority = .yes ∧
    route check_93c4d81f64b3_6 e = .yes ∧ e.performed check_93c4d81f64b3_6.act = .yes ∧
    e.conformity check_93c4d81f64b3_6.authority check_93c4d81f64b3_6.act = .yes :=
  success_iff check_93c4d81f64b3_6 e
example : tests check_93c4d81f64b3_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第三十九条（节选）　以分散供养方式安置的退役军士和义务兵，住房面积和补助标准按照国家和省有关规定执行。
按明文援引核对办理
-/
def check_264d51e8f2ad_39 : Rule :=
  ⟨"以分散供养方式安置的退役军士和义务兵，住房面积和补助标准", "按照", "国家和省有关规定", "执行", .direct⟩
theorem rule_264d51e8f2ad_39 (e : Evidence) :
    review check_264d51e8f2ad_39 e = success check_264d51e8f2ad_39.mode ↔
    e.scope check_264d51e8f2ad_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_264d51e8f2ad_39.authority = .yes ∧ e.version check_264d51e8f2ad_39.authority = .yes ∧
    route check_264d51e8f2ad_39 e = .yes ∧ e.performed check_264d51e8f2ad_39.act = .yes ∧
    e.conformity check_264d51e8f2ad_39.authority check_264d51e8f2ad_39.act = .yes :=
  success_iff check_264d51e8f2ad_39 e
example : tests check_264d51e8f2ad_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第五十六条（节选）　在黄河流域河道、湖泊新设、改设或者扩大排污口，应当按照国家有关规定报经批准。
按明文援引核对办理
-/
def check_74cfe4940d55_56 : Rule :=
  ⟨"在黄河流域河道、湖泊新设、改设或者扩大排污口，应当", "按照", "国家有关规定", "报经批准", .direct⟩
theorem rule_74cfe4940d55_56 (e : Evidence) :
    review check_74cfe4940d55_56 e = success check_74cfe4940d55_56.mode ↔
    e.scope check_74cfe4940d55_56.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_74cfe4940d55_56.authority = .yes ∧ e.version check_74cfe4940d55_56.authority = .yes ∧
    route check_74cfe4940d55_56 e = .yes ∧ e.performed check_74cfe4940d55_56.act = .yes ∧
    e.conformity check_74cfe4940d55_56.authority check_74cfe4940d55_56.act = .yes :=
  success_iff check_74cfe4940d55_56 e
example : tests check_74cfe4940d55_56 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第三十一条（节选）　在泰山风景名胜区保护、利用和管理工作中做出显著成绩的单位和个人，由省、市人民政府或者有关部门按照有关规定给予表彰和奖励。
按明文援引核对办理
-/
def check_d05e811d8f05_31 : Rule :=
  ⟨"在泰山风景名胜区保护、利用和管理工作中做出显著成绩的单位和个人，由省、市人民政府或者有关部门", "按照", "有关规定", "给予表彰和奖励", .direct⟩
theorem rule_d05e811d8f05_31 (e : Evidence) :
    review check_d05e811d8f05_31 e = success check_d05e811d8f05_31.mode ↔
    e.scope check_d05e811d8f05_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d05e811d8f05_31.authority = .yes ∧ e.version check_d05e811d8f05_31.authority = .yes ∧
    route check_d05e811d8f05_31 e = .yes ∧ e.performed check_d05e811d8f05_31.act = .yes ∧
    e.conformity check_d05e811d8f05_31.authority check_d05e811d8f05_31.act = .yes :=
  success_iff check_d05e811d8f05_31 e
example : tests check_d05e811d8f05_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
