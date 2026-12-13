import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第二十二条（节选）　流域管理机构和相关市、县人民政府水行政主管部门应当对水功能区的水质状况进行监测，
对字限定与同案行为核对
-/
def check_7ddfa9096da2_22 : Rule :=
  ⟨"流域管理机构和相关市、县人民政府水行政主管部门", false, .regarding, "水功能区的水质状况", "进行", "监测"⟩
theorem rule_7ddfa9096da2_22 (e : Evidence) :
    review check_7ddfa9096da2_22 e = .matched ↔ confirmed check_7ddfa9096da2_22 e :=
  matched_iff check_7ddfa9096da2_22 e
example : tests check_7ddfa9096da2_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第十九条（节选）　省人民政府、省人民代表大会各专门委员会可以向常务委员会提出属于常务委员会职权范围内的议案，
向字限定与同案行为核对
-/
def check_b244498400a5_19 : Rule :=
  ⟨"省人民政府、省人民代表大会各专门委员会", true, .toward, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_b244498400a5_19 (e : Evidence) :
    review check_b244498400a5_19 e = .matched ↔ confirmed check_b244498400a5_19 e :=
  matched_iff check_b244498400a5_19 e
example : tests check_b244498400a5_19 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第二十条（节选）　常务委员会组成人员五人以上联名，可以向常务委员会提出属于常务委员会职权范围内的议案，
向字限定与同案行为核对
-/
def check_b244498400a5_20 : Rule :=
  ⟨"常务委员会组成人员五人以上联名，", true, .toward, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_b244498400a5_20 (e : Evidence) :
    review check_b244498400a5_20 e = .matched ↔ confirmed check_b244498400a5_20 e :=
  matched_iff check_b244498400a5_20 e
example : tests check_b244498400a5_20 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第二十六条（节选）　监狱、戒毒场所和社区矫正机构应当为服刑人员、戒毒人员和社区矫正对象制定阅读计划，
为字限定与同案行为核对
-/
def check_ef7378746420_26 : Rule :=
  ⟨"监狱、戒毒场所和社区矫正机构", false, .forParty, "服刑人员、戒毒人员和社区矫正对象", "制定", "阅读计划"⟩
theorem rule_ef7378746420_26 (e : Evidence) :
    review check_ef7378746420_26 e = .matched ↔ confirmed check_ef7378746420_26 e :=
  matched_iff check_ef7378746420_26 e
example : tests check_ef7378746420_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第十六条（节选）　负责农业机械安全监督管理的机构应当对符合国家规定的驾驶许可条件的申请人进行考试。
对字限定与同案行为核对
-/
def check_4180d4cc159d_16 : Rule :=
  ⟨"负责农业机械安全监督管理的机构", false, .regarding, "符合国家规定的驾驶许可条件的申请人", "进行", "考试"⟩
theorem rule_4180d4cc159d_16 (e : Evidence) :
    review check_4180d4cc159d_16 e = .matched ↔ confirmed check_4180d4cc159d_16 e :=
  matched_iff check_4180d4cc159d_16 e
example : tests check_4180d4cc159d_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第四十二条（节选）　化妆品生产者或者进口化妆品的代理商应当对召回的化妆品采取补救、无害化处理、销毁等措施，
对字限定与同案行为核对
-/
def check_da649505dfcc_42 : Rule :=
  ⟨"化妆品生产者或者进口化妆品的代理商", false, .regarding, "召回的化妆品", "采取", "补救、无害化处理、销毁等措施"⟩
theorem rule_da649505dfcc_42 (e : Evidence) :
    review check_da649505dfcc_42 e = .matched ↔ confirmed check_da649505dfcc_42 e :=
  matched_iff check_da649505dfcc_42 e
example : tests check_da649505dfcc_42 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第十四条（节选）　市、县主管部门应当对已核发商品房预售许可证的项目进展情况进行跟踪监督，
对字限定与同案行为核对
-/
def check_104061040fa4_14 : Rule :=
  ⟨"市、县主管部门", false, .regarding, "已核发商品房预售许可证的项目进展情况", "进行", "跟踪监督"⟩
theorem rule_104061040fa4_14 (e : Evidence) :
    review check_104061040fa4_14 e = .matched ↔ confirmed check_104061040fa4_14 e :=
  matched_iff check_104061040fa4_14 e
example : tests check_104061040fa4_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百一十八条（节选）　省人民代表大会常务委员会法制工作机构可以对法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_a9ef6a47ad76_118 : Rule :=
  ⟨"省人民代表大会常务委员会法制工作机构", true, .regarding, "法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_a9ef6a47ad76_118 (e : Evidence) :
    review check_a9ef6a47ad76_118 e = .matched ↔ confirmed check_a9ef6a47ad76_118 e :=
  matched_iff check_a9ef6a47ad76_118 e
example : tests check_a9ef6a47ad76_118 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第十五条（节选）　城市、县人民政府应当在城市、镇总体规划中确定编制村庄规划的区域。
在字限定与同案行为核对
-/
def check_af315c3996bd_15 : Rule :=
  ⟨"城市、县人民政府", false, .setting, "城市、镇总体规划中", "确定", "编制村庄规划的区域"⟩
theorem rule_af315c3996bd_15 (e : Evidence) :
    review check_af315c3996bd_15 e = .matched ↔ confirmed check_af315c3996bd_15 e :=
  matched_iff check_af315c3996bd_15 e
example : tests check_af315c3996bd_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第十一条（节选）　大气环境质量限期达标规划应当对本行政区域环境质量及其影响因素进行分析，
对字限定与同案行为核对
-/
def check_2365ca7868c5_11 : Rule :=
  ⟨"大气环境质量限期达标规划", false, .regarding, "本行政区域环境质量及其影响因素", "进行", "分析"⟩
theorem rule_2365ca7868c5_11 (e : Evidence) :
    review check_2365ca7868c5_11 e = .matched ↔ confirmed check_2365ca7868c5_11 e :=
  matched_iff check_2365ca7868c5_11 e
example : tests check_2365ca7868c5_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第五十四条（节选）　对查处的典型案例，可以向社会公布。
向字限定与同案行为核对
-/
def check_085a7ebd5578_54 : Rule :=
  ⟨"对查处的典型案例，", true, .toward, "社会", "公布", ""⟩
theorem rule_085a7ebd5578_54 (e : Evidence) :
    review check_085a7ebd5578_54 e = .matched ↔ confirmed check_085a7ebd5578_54 e :=
  matched_iff check_085a7ebd5578_54 e
example : tests check_085a7ebd5578_54 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第十七条（节选）　在文物保护单位建设控制地带内修建的建筑物或者构筑物，其形式、高度、体量、色调等必须与文物保护单位的历史风貌相协调；
与字限定与同案行为核对
-/
def check_796684305ebc_17 : Rule :=
  ⟨"在文物保护单位建设控制地带内修建的建筑物或者构筑物，其形式、高度、体量、色调等", false, .withParty, "文物保护单位的历史风貌", "相协调", ""⟩
theorem rule_796684305ebc_17 (e : Evidence) :
    review check_796684305ebc_17 e = .matched ↔ confirmed check_796684305ebc_17 e :=
  matched_iff check_796684305ebc_17 e
example : tests check_796684305ebc_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第四十八条（节选）　公共文化、体育等活动场所应当对残疾人提供优惠服务。
对字限定与同案行为核对
-/
def check_effc2d126e0f_48 : Rule :=
  ⟨"公共文化、体育等活动场所", false, .regarding, "残疾人", "提供", "优惠服务"⟩
theorem rule_effc2d126e0f_48 (e : Evidence) :
    review check_effc2d126e0f_48 e = .matched ↔ confirmed check_effc2d126e0f_48 e :=
  matched_iff check_effc2d126e0f_48 e
example : tests check_effc2d126e0f_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第十条（节选）　省、市人民政府及其财政部门应当对民族自治地方财政予以支持，
对字限定与同案行为核对
-/
def check_20b9e05bf9b0_10 : Rule :=
  ⟨"省、市人民政府及其财政部门", false, .regarding, "民族自治地方财政", "予以", "支持"⟩
theorem rule_20b9e05bf9b0_10 (e : Evidence) :
    review check_20b9e05bf9b0_10 e = .matched ↔ confirmed check_20b9e05bf9b0_10 e :=
  matched_iff check_20b9e05bf9b0_10 e
example : tests check_20b9e05bf9b0_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第十六条（节选）　矿山企业必须对新进矿的工人进行入矿、车间和岗位三级安全培训；
对字限定与同案行为核对
-/
def check_0450a1482a92_16 : Rule :=
  ⟨"矿山企业", false, .regarding, "新进矿的工人", "进行", "入矿、车间和岗位三级安全培训"⟩
theorem rule_0450a1482a92_16 (e : Evidence) :
    review check_0450a1482a92_16 e = .matched ↔ confirmed check_0450a1482a92_16 e :=
  matched_iff check_0450a1482a92_16 e
example : tests check_0450a1482a92_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第五十三条（节选）　各级人民政府及其部门应当将市场主体信用记录作为行政管理和公共服务的参考依据，
将字限定与同案行为核对
-/
def check_4dc9ee201108_53 : Rule :=
  ⟨"各级人民政府及其部门", false, .object, "市场主体信用记录", "作为", "行政管理和公共服务的参考依据"⟩
theorem rule_4dc9ee201108_53 (e : Evidence) :
    review check_4dc9ee201108_53 e = .matched ↔ confirmed check_4dc9ee201108_53 e :=
  matched_iff check_4dc9ee201108_53 e
example : tests check_4dc9ee201108_53 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第十六条（节选）　对于影响城市景观和公共利益的重要标志性建（构）筑物或者重大的基础设施工程的设计方案，建设单位应当向社会公示，
向字限定与同案行为核对
-/
def check_7dc95508f848_16 : Rule :=
  ⟨"对于影响城市景观和公共利益的重要标志性建（构）筑物或者重大的基础设施工程的设计方案，建设单位", false, .toward, "社会", "公示", ""⟩
theorem rule_7dc95508f848_16 (e : Evidence) :
    review check_7dc95508f848_16 e = .matched ↔ confirmed check_7dc95508f848_16 e :=
  matched_iff check_7dc95508f848_16 e
example : tests check_7dc95508f848_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第十条（节选）　父母或者其他监护人应当为适龄未成年人提供接受教育的基本条件，
为字限定与同案行为核对
-/
def check_a2efe1393b67_10 : Rule :=
  ⟨"父母或者其他监护人", false, .forParty, "适龄未成年人", "提供", "接受教育的基本条件"⟩
theorem rule_a2efe1393b67_10 (e : Evidence) :
    review check_a2efe1393b67_10 e = .matched ↔ confirmed check_a2efe1393b67_10 e :=
  matched_iff check_a2efe1393b67_10 e
example : tests check_a2efe1393b67_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533afc5e13a5f
原文节选
第二十一条（节选）　工程建设、工业生产和气候资源开发利用等应当与气候承载力相适应，
与字限定与同案行为核对
-/
def check_c97c41010556_21 : Rule :=
  ⟨"工程建设、工业生产和气候资源开发利用等", false, .withParty, "气候承载力", "相适应", ""⟩
theorem rule_c97c41010556_21 (e : Evidence) :
    review check_c97c41010556_21 e = .matched ↔ confirmed check_c97c41010556_21 e :=
  matched_iff check_c97c41010556_21 e
example : tests check_c97c41010556_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第三十二条（节选）　为了保障市场供应、保护粮食生产者利益，必要时县级以上人民政府可以对本行政区域生产的重点粮食品种实行政策性收储。
对字限定与同案行为核对
-/
def check_456221371312_32 : Rule :=
  ⟨"为了保障市场供应、保护粮食生产者利益，必要时县级以上人民政府", true, .regarding, "本行政区域生产的重点粮食品种", "实行", "政策性收储"⟩
theorem rule_456221371312_32 (e : Evidence) :
    review check_456221371312_32 e = .matched ↔ confirmed check_456221371312_32 e :=
  matched_iff check_456221371312_32 e
example : tests check_456221371312_32 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第五十条（节选）　用能单位应当对节能工作取得成绩的集体、个人给予奖励。
对字限定与同案行为核对
-/
def check_50409fafc431_50 : Rule :=
  ⟨"用能单位", false, .regarding, "节能工作取得成绩的集体、个人", "给予", "奖励"⟩
theorem rule_50409fafc431_50 (e : Evidence) :
    review check_50409fafc431_50 e = .matched ↔ confirmed check_50409fafc431_50 e :=
  matched_iff check_50409fafc431_50 e
example : tests check_50409fafc431_50 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第二十三条（节选）　县级以上人民政府及其行政执法部门应当对行政执法的执行情况及效果进行评价，
对字限定与同案行为核对
-/
def check_c63a87e21e80_23 : Rule :=
  ⟨"县级以上人民政府及其行政执法部门", false, .regarding, "行政执法的执行情况及效果", "进行", "评价"⟩
theorem rule_c63a87e21e80_23 (e : Evidence) :
    review check_c63a87e21e80_23 e = .matched ↔ confirmed check_c63a87e21e80_23 e :=
  matched_iff check_c63a87e21e80_23 e
example : tests check_c63a87e21e80_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第三十八条（节选）　上级行政执法部门在行政执法监督过程中，依照法定职权可以对下级行政执法部门作出监督处理。
对字限定与同案行为核对
-/
def check_c63a87e21e80_38 : Rule :=
  ⟨"上级行政执法部门在行政执法监督过程中，依照法定职权", true, .regarding, "下级行政执法部门", "作出", "监督处理"⟩
theorem rule_c63a87e21e80_38 (e : Evidence) :
    review check_c63a87e21e80_38 e = .matched ↔ confirmed check_c63a87e21e80_38 e :=
  matched_iff check_c63a87e21e80_38 e
example : tests check_c63a87e21e80_38 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第七条（节选）　各级人民政府应当为所属部门提供保障行政执法的必要条件；
为字限定与同案行为核对
-/
def check_42a641fe546f_7 : Rule :=
  ⟨"各级人民政府", false, .forParty, "所属部门", "提供", "保障行政执法的必要条件"⟩
theorem rule_42a641fe546f_7 (e : Evidence) :
    review check_42a641fe546f_7 e = .matched ↔ confirmed check_42a641fe546f_7 e :=
  matched_iff check_42a641fe546f_7 e
example : tests check_42a641fe546f_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第三十九条（节选）　密码管理部门应当对计算机信息系统安全保护工作中密码配备、使用和管理的情况进行检查和测评，
对字限定与同案行为核对
-/
def check_ff0f08617738_39 : Rule :=
  ⟨"密码管理部门", false, .regarding, "计算机信息系统安全保护工作中密码配备、使用和管理的情况", "进行", "检查和测评"⟩
theorem rule_ff0f08617738_39 (e : Evidence) :
    review check_ff0f08617738_39 e = .matched ↔ confirmed check_ff0f08617738_39 e :=
  matched_iff check_ff0f08617738_39 e
example : tests check_ff0f08617738_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第三条（节选）　审计机关进行预算执行审计，根据需要可以对管理和使用预算资金的有关国家机关、事业单位、金融机构、企业等进行审计调查。
对字限定与同案行为核对
-/
def check_25e18ebc5137_3 : Rule :=
  ⟨"审计机关进行预算执行审计，根据需要", true, .regarding, "管理和使用预算资金的有关国家机关、事业单位、金融机构、企业等", "进行", "审计调查"⟩
theorem rule_25e18ebc5137_3 (e : Evidence) :
    review check_25e18ebc5137_3 e = .matched ↔ confirmed check_25e18ebc5137_3 e :=
  matched_iff check_25e18ebc5137_3 e
example : tests check_25e18ebc5137_3 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第四十六条（节选）　对有严重不良行为的未成年人，未成年人的父母或者其他监护人、所在学校无力管教或者管教无效的，可以向教育行政部门提出申请，
向字限定与同案行为核对
-/
def check_f20e1015ece9_46 : Rule :=
  ⟨"对有严重不良行为的未成年人，未成年人的父母或者其他监护人、所在学校无力管教或者管教无效的，", true, .toward, "教育行政部门", "提出", "申请"⟩
theorem rule_f20e1015ece9_46 (e : Evidence) :
    review check_f20e1015ece9_46 e = .matched ↔ confirmed check_f20e1015ece9_46 e :=
  matched_iff check_f20e1015ece9_46 e
example : tests check_f20e1015ece9_46 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第二十五条（节选）　网络食品交易平台提供者应当对申请进入平台的食品生产经营者实行实名登记和资质审查，
对字限定与同案行为核对
-/
def check_963e732d8d37_25 : Rule :=
  ⟨"网络食品交易平台提供者", false, .regarding, "申请进入平台的食品生产经营者", "实行", "实名登记和资质审查"⟩
theorem rule_963e732d8d37_25 (e : Evidence) :
    review check_963e732d8d37_25 e = .matched ↔ confirmed check_963e732d8d37_25 e :=
  matched_iff check_963e732d8d37_25 e
example : tests check_963e732d8d37_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第四十条（节选）　食品安全监督管理部门可以对承担食品安全检验的机构进行监督评价，
对字限定与同案行为核对
-/
def check_963e732d8d37_40 : Rule :=
  ⟨"食品安全监督管理部门", true, .regarding, "承担食品安全检验的机构", "进行", "监督评价"⟩
theorem rule_963e732d8d37_40 (e : Evidence) :
    review check_963e732d8d37_40 e = .matched ↔ confirmed check_963e732d8d37_40 e :=
  matched_iff check_963e732d8d37_40 e
example : tests check_963e732d8d37_40 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第四十四条（节选）　食品生产经营者应当对上传电子凭证的真实性负责。
对字限定与同案行为核对
-/
def check_963e732d8d37_44 : Rule :=
  ⟨"食品生产经营者", false, .regarding, "上传电子凭证的真实性", "负责", ""⟩
theorem rule_963e732d8d37_44 (e : Evidence) :
    review check_963e732d8d37_44 e = .matched ↔ confirmed check_963e732d8d37_44 e :=
  matched_iff check_963e732d8d37_44 e
example : tests check_963e732d8d37_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
