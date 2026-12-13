import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第十九条（节选）　自贸试验区应当对境外投资企业和个人开展培训,完善对外投资合作业务管理和服务措施，
对字限定与同案行为核对
-/
def check_47349151b751_19 : Rule :=
  ⟨"自贸试验区", false, .regarding, "境外投资企业和个人", "开展", "培训,完善对外投资合作业务管理和服务措施"⟩
theorem rule_47349151b751_19 (e : Evidence) :
    review check_47349151b751_19 e = .matched ↔ confirmed check_47349151b751_19 e :=
  matched_iff check_47349151b751_19 e
example : tests check_47349151b751_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第七条（节选）　中原农谷管委会应当对中原农谷投资运营公司实施领导和业务管理。
对字限定与同案行为核对
-/
def check_1fe9cc259ca2_7 : Rule :=
  ⟨"中原农谷管委会", false, .regarding, "中原农谷投资运营公司", "实施", "领导和业务管理"⟩
theorem rule_1fe9cc259ca2_7 (e : Evidence) :
    review check_1fe9cc259ca2_7 e = .matched ↔ confirmed check_1fe9cc259ca2_7 e :=
  matched_iff check_1fe9cc259ca2_7 e
example : tests check_1fe9cc259ca2_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第三十八条（节选）　机关、事业单位和大型企业使用商业汇票等非现金支付方式支付中小微企业款项的，应当在合同中作出明确、合理约定，
在字限定与同案行为核对
-/
def check_5c94361fb9ef_38 : Rule :=
  ⟨"机关、事业单位和大型企业使用商业汇票等非现金支付方式支付中小微企业款项的，", false, .setting, "合同中", "作出", "明确、合理约定"⟩
theorem rule_5c94361fb9ef_38 (e : Evidence) :
    review check_5c94361fb9ef_38 e = .matched ↔ confirmed check_5c94361fb9ef_38 e :=
  matched_iff check_5c94361fb9ef_38 e
example : tests check_5c94361fb9ef_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第十六条（节选）　产品质量检验机构应当对检验报告负责。
对字限定与同案行为核对
-/
def check_b58a1ca4ad30_16 : Rule :=
  ⟨"产品质量检验机构", false, .regarding, "检验报告", "负责", ""⟩
theorem rule_b58a1ca4ad30_16 (e : Evidence) :
    review check_b58a1ca4ad30_16 e = .matched ↔ confirmed check_b58a1ca4ad30_16 e :=
  matched_iff check_b58a1ca4ad30_16 e
example : tests check_b58a1ca4ad30_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第十八条（节选）　产品质量监督部门在查处涉嫌冒用他人厂名、厂址等侵权行为时，可以将产品送交被假冒的企业进行识别，
将字限定与同案行为核对
-/
def check_b58a1ca4ad30_18 : Rule :=
  ⟨"产品质量监督部门在查处涉嫌冒用他人厂名、厂址等侵权行为时，", true, .object, "产品", "送交", "被假冒的企业进行识别"⟩
theorem rule_b58a1ca4ad30_18 (e : Evidence) :
    review check_b58a1ca4ad30_18 e = .matched ↔ confirmed check_b58a1ca4ad30_18 e :=
  matched_iff check_b58a1ca4ad30_18 e
example : tests check_b58a1ca4ad30_18 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第三十条（节选）　协商解决不成的，一方或双方可以向有管辖权的劳动行政部门申请处理。
向字限定与同案行为核对
-/
def check_7badb2e6bccf_30 : Rule :=
  ⟨"协商解决不成的，一方或双方", true, .toward, "有管辖权的劳动行政部门", "申请", "处理"⟩
theorem rule_7badb2e6bccf_30 (e : Evidence) :
    review check_7badb2e6bccf_30 e = .matched ↔ confirmed check_7badb2e6bccf_30 e :=
  matched_iff check_7badb2e6bccf_30 e
example : tests check_7badb2e6bccf_30 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第三十五条（节选）　高新技术企业可以对技术骨干和管理骨干实行股权、技术入股、期权等激励措施，
对字限定与同案行为核对
-/
def check_5e5278600723_35 : Rule :=
  ⟨"高新技术企业", true, .regarding, "技术骨干和管理骨干", "实行", "股权、技术入股、期权等激励措施"⟩
theorem rule_5e5278600723_35 (e : Evidence) :
    review check_5e5278600723_35 e = .matched ↔ confirmed check_5e5278600723_35 e :=
  matched_iff check_5e5278600723_35 e
example : tests check_5e5278600723_35 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第三十六条（节选）　测评机构应当对测评结果负责。
对字限定与同案行为核对
-/
def check_87e005b3f4a7_36 : Rule :=
  ⟨"测评机构", false, .regarding, "测评结果", "负责", ""⟩
theorem rule_87e005b3f4a7_36 (e : Evidence) :
    review check_87e005b3f4a7_36 e = .matched ↔ confirmed check_87e005b3f4a7_36 e :=
  matched_iff check_87e005b3f4a7_36 e
example : tests check_87e005b3f4a7_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第二十八条（节选）　信阳市、浉河区人民政府应当对汇水区域内的生产企业的排污状况加强管理。
对字限定与同案行为核对
-/
def check_396681e8ad0c_28 : Rule :=
  ⟨"信阳市、浉河区人民政府", false, .regarding, "汇水区域内的生产企业的排污状况", "加强", "管理"⟩
theorem rule_396681e8ad0c_28 (e : Evidence) :
    review check_396681e8ad0c_28 e = .matched ↔ confirmed check_396681e8ad0c_28 e :=
  matched_iff check_396681e8ad0c_28 e
example : tests check_396681e8ad0c_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第三十条（节选）　设立执行监事或者监事会的农民专业合作社，由执行监事或者监事会负责对本社财务进行监督和内部审计，监督和审计结果应当向成员（代表）大会报告。
向字限定与同案行为核对
-/
def check_7d6005b5c16f_30 : Rule :=
  ⟨"设立执行监事或者监事会的农民专业合作社，由执行监事或者监事会负责对本社财务进行监督和内部审计，监督和审计结果", false, .toward, "成员（代表）大会", "报告", ""⟩
theorem rule_7d6005b5c16f_30 (e : Evidence) :
    review check_7d6005b5c16f_30 e = .matched ↔ confirmed check_7d6005b5c16f_30 e :=
  matched_iff check_7d6005b5c16f_30 e
example : tests check_7d6005b5c16f_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第十四条（节选）　其他鉴定机构从事面向社会服务司法鉴定活动的，应当向所在地司法行政部门提出申请，
向字限定与同案行为核对
-/
def check_d3a4547c00b5_14 : Rule :=
  ⟨"其他鉴定机构从事面向社会服务司法鉴定活动的，", false, .toward, "所在地司法行政部门", "提出", "申请"⟩
theorem rule_d3a4547c00b5_14 (e : Evidence) :
    review check_d3a4547c00b5_14 e = .matched ↔ confirmed check_d3a4547c00b5_14 e :=
  matched_iff check_d3a4547c00b5_14 e
example : tests check_d3a4547c00b5_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第二十五条（节选）　上级土地管理部门对下一级土地管理部门查处的重大的、复杂的案件，应当对查处案件的全过程实施监督检查。
对字限定与同案行为核对
-/
def check_da4667a964d0_25 : Rule :=
  ⟨"上级土地管理部门对下一级土地管理部门查处的重大的、复杂的案件，", false, .regarding, "查处案件的全过程", "实施", "监督检查"⟩
theorem rule_da4667a964d0_25 (e : Evidence) :
    review check_da4667a964d0_25 e = .matched ↔ confirmed check_da4667a964d0_25 e :=
  matched_iff check_da4667a964d0_25 e
example : tests check_da4667a964d0_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第四十一条（节选）　常务委员会会议第一次审议地方性法规案后六个月内，法制委员会应当向主任会议报告地方性法规草案的修改情况和主要问题，
向字限定与同案行为核对
-/
def check_8f72b9c1c125_41 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案后六个月内，法制委员会", false, .toward, "主任会议", "报告", "地方性法规草案的修改情况和主要问题"⟩
theorem rule_8f72b9c1c125_41 (e : Evidence) :
    review check_8f72b9c1c125_41 e = .matched ↔ confirmed check_8f72b9c1c125_41 e :=
  matched_iff check_8f72b9c1c125_41 e
example : tests check_8f72b9c1c125_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第二十条（节选）　探矿权人在矿产资源勘查活动结束后，应当对其遗留的钻孔、探井、探槽、巷道等进行回填、封闭，
对字限定与同案行为核对
-/
def check_c9dd69faef50_20 : Rule :=
  ⟨"探矿权人在矿产资源勘查活动结束后，", false, .regarding, "其遗留的钻孔、探井、探槽、巷道等", "进行", "回填、封闭"⟩
theorem rule_c9dd69faef50_20 (e : Evidence) :
    review check_c9dd69faef50_20 e = .matched ↔ confirmed check_c9dd69faef50_20 e :=
  matched_iff check_c9dd69faef50_20 e
example : tests check_c9dd69faef50_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第四十八条（节选）　工程监理单位应当将扬尘污染防治纳入工程监理细则，
将字限定与同案行为核对
-/
def check_770015c23e98_48 : Rule :=
  ⟨"工程监理单位", false, .object, "扬尘污染防治", "纳入", "工程监理细则"⟩
theorem rule_770015c23e98_48 (e : Evidence) :
    review check_770015c23e98_48 e = .matched ↔ confirmed check_770015c23e98_48 e :=
  matched_iff check_770015c23e98_48 e
example : tests check_770015c23e98_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第四十一条（节选）　在城市、镇总体规划确定的建设用地范围内使用集体所有土地或乡、村庄规划区内国有土地的建设项目，建设单位或者个人应当向城市、县人民政府城乡规划主管部门申请核发建设用地规划许可证。
向字限定与同案行为核对
-/
def check_dfa23be1148e_41 : Rule :=
  ⟨"在城市、镇总体规划确定的建设用地范围内使用集体所有土地或乡、村庄规划区内国有土地的建设项目，建设单位或者个人", false, .toward, "城市、县人民政府城乡规划主管部门", "申请", "核发建设用地规划许可证"⟩
theorem rule_dfa23be1148e_41 (e : Evidence) :
    review check_dfa23be1148e_41 e = .matched ↔ confirmed check_dfa23be1148e_41 e :=
  matched_iff check_dfa23be1148e_41 e
example : tests check_dfa23be1148e_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第二十三条（节选）　居民委员会成员可以向居民委员会提出辞职申请，
向字限定与同案行为核对
-/
def check_d2dd28b37cc8_23 : Rule :=
  ⟨"居民委员会成员", true, .toward, "居民委员会", "提出", "辞职申请"⟩
theorem rule_d2dd28b37cc8_23 (e : Evidence) :
    review check_d2dd28b37cc8_23 e = .matched ↔ confirmed check_d2dd28b37cc8_23 e :=
  matched_iff check_d2dd28b37cc8_23 e
example : tests check_d2dd28b37cc8_23 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第三十九条（节选）　开标应当在招标文件规定的时间、地点公开进行。
在字限定与同案行为核对
-/
def check_25a91bd07b24_39 : Rule :=
  ⟨"开标", false, .setting, "招标文件规定的时间、地点", "公开", "进行"⟩
theorem rule_25a91bd07b24_39 (e : Evidence) :
    review check_25a91bd07b24_39 e = .matched ↔ confirmed check_25a91bd07b24_39 e :=
  matched_iff check_25a91bd07b24_39 e
example : tests check_25a91bd07b24_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第三十四条（节选）　村民委员会成员可以向村民委员会提出辞职申请，
向字限定与同案行为核对
-/
def check_d0c5150030bb_34 : Rule :=
  ⟨"村民委员会成员", true, .toward, "村民委员会", "提出", "辞职申请"⟩
theorem rule_d0c5150030bb_34 (e : Evidence) :
    review check_d0c5150030bb_34 e = .matched ↔ confirmed check_d0c5150030bb_34 e :=
  matched_iff check_d0c5150030bb_34 e
example : tests check_d0c5150030bb_34 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第二十二条（节选）　有关行政管理部门、残疾人所在单位和社会应当对残疾人开展扫除文盲和其他成人教育，
对字限定与同案行为核对
-/
def check_69a281abd2c7_22 : Rule :=
  ⟨"有关行政管理部门、残疾人所在单位和社会", false, .regarding, "残疾人", "开展", "扫除文盲和其他成人教育"⟩
theorem rule_69a281abd2c7_22 (e : Evidence) :
    review check_69a281abd2c7_22 e = .matched ↔ confirmed check_69a281abd2c7_22 e :=
  matched_iff check_69a281abd2c7_22 e
example : tests check_69a281abd2c7_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第三十二条（节选）　各级人民政府和有关部门应当为就业困难的残疾人提供就业援助服务，
为字限定与同案行为核对
-/
def check_69a281abd2c7_32 : Rule :=
  ⟨"各级人民政府和有关部门", false, .forParty, "就业困难的残疾人", "提供", "就业援助服务"⟩
theorem rule_69a281abd2c7_32 (e : Evidence) :
    review check_69a281abd2c7_32 e = .matched ↔ confirmed check_69a281abd2c7_32 e :=
  matched_iff check_69a281abd2c7_32 e
example : tests check_69a281abd2c7_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第十条（节选）　红十字会应当与教育部门密切配合，
与字限定与同案行为核对
-/
def check_43d84fba478b_10 : Rule :=
  ⟨"红十字会", false, .withParty, "教育部门密切", "配合", ""⟩
theorem rule_43d84fba478b_10 (e : Evidence) :
    review check_43d84fba478b_10 e = .matched ↔ confirmed check_43d84fba478b_10 e :=
  matched_iff check_43d84fba478b_10 e
example : tests check_43d84fba478b_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第三十条（节选）　广播电台、电视台应当对其播放的节目进行播前审查、重播重审。
对字限定与同案行为核对
-/
def check_ea0cb3dc4372_30 : Rule :=
  ⟨"广播电台、电视台", false, .regarding, "其播放的节目", "进行", "播前审查、重播重审"⟩
theorem rule_ea0cb3dc4372_30 (e : Evidence) :
    review check_ea0cb3dc4372_30 e = .matched ↔ confirmed check_ea0cb3dc4372_30 e :=
  matched_iff check_ea0cb3dc4372_30 e
example : tests check_ea0cb3dc4372_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第二十三条（节选）　勘察、设计单位应当对勘察、设计全过程进行质量控制；
对字限定与同案行为核对
-/
def check_904001405ac8_23 : Rule :=
  ⟨"勘察、设计单位", false, .regarding, "勘察、设计全过程", "进行", "质量控制"⟩
theorem rule_904001405ac8_23 (e : Evidence) :
    review check_904001405ac8_23 e = .matched ↔ confirmed check_904001405ac8_23 e :=
  matched_iff check_904001405ac8_23 e
example : tests check_904001405ac8_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第三十四条（节选）　县级以上人民政府或者有关部门应当将教育督导报告作为考核、奖惩被督导单位及其主要负责人的重要依据；
将字限定与同案行为核对
-/
def check_7fe741706a5f_34 : Rule :=
  ⟨"县级以上人民政府或者有关部门", false, .object, "教育督导报告", "作为", "考核、奖惩被督导单位及其主要负责人的重要依据"⟩
theorem rule_7fe741706a5f_34 (e : Evidence) :
    review check_7fe741706a5f_34 e = .matched ↔ confirmed check_7fe741706a5f_34 e :=
  matched_iff check_7fe741706a5f_34 e
example : tests check_7fe741706a5f_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第八十条（节选）　导游应当为游客提供良好服务，
为字限定与同案行为核对
-/
def check_3a12a0ee0679_80 : Rule :=
  ⟨"导游", false, .forParty, "游客", "提供", "良好服务"⟩
theorem rule_3a12a0ee0679_80 (e : Evidence) :
    review check_3a12a0ee0679_80 e = .matched ↔ confirmed check_3a12a0ee0679_80 e :=
  matched_iff check_3a12a0ee0679_80 e
example : tests check_3a12a0ee0679_80 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第二十九条（节选）　承包、承租或者受委托经营、管理的单位或者个人应当在其使用、管理范围内履行消防安全职责。
在字限定与同案行为核对
-/
def check_c61207ddad50_29 : Rule :=
  ⟨"承包、承租或者受委托经营、管理的单位或者个人", false, .setting, "其使用、管理范围内", "履行", "消防安全职责"⟩
theorem rule_c61207ddad50_29 (e : Evidence) :
    review check_c61207ddad50_29 e = .matched ↔ confirmed check_c61207ddad50_29 e :=
  matched_iff check_c61207ddad50_29 e
example : tests check_c61207ddad50_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第十五条（节选）　公路、水路、铁路、航空、城市公共交通等交通运输经营者、管理者，应当在经营场所人员密集区域的显著位置设立禁毒警示标识，
在字限定与同案行为核对
-/
def check_cfdbd5f9f651_15 : Rule :=
  ⟨"公路、水路、铁路、航空、城市公共交通等交通运输经营者、管理者，", false, .setting, "经营场所人员密集区域的显著位置", "设立", "禁毒警示标识"⟩
theorem rule_cfdbd5f9f651_15 (e : Evidence) :
    review check_cfdbd5f9f651_15 e = .matched ↔ confirmed check_cfdbd5f9f651_15 e :=
  matched_iff check_cfdbd5f9f651_15 e
example : tests check_cfdbd5f9f651_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第十六条（节选）　娱乐场所和旅馆、洗浴、酒吧、会所、茶馆、互联网上网服务等场所的经营者、管理者，应当在场所显著位置设立禁毒警示标识，
在字限定与同案行为核对
-/
def check_cfdbd5f9f651_16 : Rule :=
  ⟨"娱乐场所和旅馆、洗浴、酒吧、会所、茶馆、互联网上网服务等场所的经营者、管理者，", false, .setting, "场所显著位置", "设立", "禁毒警示标识"⟩
theorem rule_cfdbd5f9f651_16 (e : Evidence) :
    review check_cfdbd5f9f651_16 e = .matched ↔ confirmed check_cfdbd5f9f651_16 e :=
  matched_iff check_cfdbd5f9f651_16 e
example : tests check_cfdbd5f9f651_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第四十八条（节选）　城市信用社、农村信用合作社和科学技术信用社应当为科学技术开发提供资金服务。
为字限定与同案行为核对
-/
def check_5f8c0b41b568_48 : Rule :=
  ⟨"城市信用社、农村信用合作社和科学技术信用社", false, .forParty, "科学技术开发", "提供", "资金服务"⟩
theorem rule_5f8c0b41b568_48 (e : Evidence) :
    review check_5f8c0b41b568_48 e = .matched ↔ confirmed check_5f8c0b41b568_48 e :=
  matched_iff check_5f8c0b41b568_48 e
example : tests check_5f8c0b41b568_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第二十条（节选）　职业院校、职业培训机构应当与企业建立产教融合、校企合作制度，
与字限定与同案行为核对
-/
def check_04015588d653_20 : Rule :=
  ⟨"职业院校、职业培训机构", false, .withParty, "企业", "建立", "产教融合、校企合作制度"⟩
theorem rule_04015588d653_20 (e : Evidence) :
    review check_04015588d653_20 e = .matched ↔ confirmed check_04015588d653_20 e :=
  matched_iff check_04015588d653_20 e
example : tests check_04015588d653_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第四十四条（节选）　县级以上人民政府加大面向农村的职业教育投入，可以将农村科学技术开发、技术推广的经费用于农村职业培训，
将字限定与同案行为核对
-/
def check_c0c90a627d25_44 : Rule :=
  ⟨"县级以上人民政府加大面向农村的职业教育投入，", true, .object, "农村科学技术开发、技术推广的经费", "用于", "农村职业培训"⟩
theorem rule_c0c90a627d25_44 (e : Evidence) :
    review check_c0c90a627d25_44 e = .matched ↔ confirmed check_c0c90a627d25_44 e :=
  matched_iff check_c0c90a627d25_44 e
example : tests check_c0c90a627d25_44 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第二十二条（节选）　国家机关、社会团体、企业事业单位和基层组织，可以对本系统、本部门、本单位的见义勇为人员给予表彰和奖励。
对字限定与同案行为核对
-/
def check_2ddc3bb664dd_22 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和基层组织，", true, .regarding, "本系统、本部门、本单位的见义勇为人员", "给予", "表彰和奖励"⟩
theorem rule_2ddc3bb664dd_22 (e : Evidence) :
    review check_2ddc3bb664dd_22 e = .matched ↔ confirmed check_2ddc3bb664dd_22 e :=
  matched_iff check_2ddc3bb664dd_22 e
example : tests check_2ddc3bb664dd_22 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第八条（节选）　新闻、出版、广播、电视、网络等有关单位和媒体应当对社会公众进行道路交通安全宣传教育，
对字限定与同案行为核对
-/
def check_3964195a0ce9_8 : Rule :=
  ⟨"新闻、出版、广播、电视、网络等有关单位和媒体", false, .regarding, "社会公众", "进行", "道路交通安全宣传教育"⟩
theorem rule_3964195a0ce9_8 (e : Evidence) :
    review check_3964195a0ce9_8 e = .matched ↔ confirmed check_3964195a0ce9_8 e :=
  matched_iff check_3964195a0ce9_8 e
example : tests check_3964195a0ce9_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第十七条（节选）　省野生植物主管部门应当将有关野生植物出口的资料抄送省生态环境部门。
将字限定与同案行为核对
-/
def check_172c9066cf00_17 : Rule :=
  ⟨"省野生植物主管部门", false, .object, "有关野生植物出口的资料", "抄送", "省生态环境部门"⟩
theorem rule_172c9066cf00_17 (e : Evidence) :
    review check_172c9066cf00_17 e = .matched ↔ confirmed check_172c9066cf00_17 e :=
  matched_iff check_172c9066cf00_17 e
example : tests check_172c9066cf00_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第八条（节选）　自然资源主管部门在审批登记、颁发采矿许可证时，应当对开采矿产资源是否符合矿产资源规划进行审查，
对字限定与同案行为核对
-/
def check_b8bf1e4c36dc_8 : Rule :=
  ⟨"自然资源主管部门在审批登记、颁发采矿许可证时，", false, .regarding, "开采矿产资源是否符合矿产资源规划", "进行", "审查"⟩
theorem rule_b8bf1e4c36dc_8 (e : Evidence) :
    review check_b8bf1e4c36dc_8 e = .matched ↔ confirmed check_b8bf1e4c36dc_8 e :=
  matched_iff check_b8bf1e4c36dc_8 e
example : tests check_b8bf1e4c36dc_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第三十条（节选）　在紧急防汛期，省防汛指挥机构根据国家防汛指挥机构的授权可以对壅水、阻水严重的桥梁、道路、码头和其他工程设施采取紧急处置措施，
对字限定与同案行为核对
-/
def check_ae42efeacc0d_30 : Rule :=
  ⟨"在紧急防汛期，省防汛指挥机构根据国家防汛指挥机构的授权", true, .regarding, "壅水、阻水严重的桥梁、道路、码头和其他工程设施", "采取", "紧急处置措施"⟩
theorem rule_ae42efeacc0d_30 (e : Evidence) :
    review check_ae42efeacc0d_30 e = .matched ↔ confirmed check_ae42efeacc0d_30 e :=
  matched_iff check_ae42efeacc0d_30 e
example : tests check_ae42efeacc0d_30 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第四十五条（节选）　省人民政府和自主创新示范区所在地省辖市人民政府应当为自主创新示范区引进金融机构提供政策支持。
为字限定与同案行为核对
-/
def check_031ee4911312_45 : Rule :=
  ⟨"省人民政府和自主创新示范区所在地省辖市人民政府", false, .forParty, "自主创新示范区引进金融机构", "提供", "政策支持"⟩
theorem rule_031ee4911312_45 (e : Evidence) :
    review check_031ee4911312_45 e = .matched ↔ confirmed check_031ee4911312_45 e :=
  matched_iff check_031ee4911312_45 e
example : tests check_031ee4911312_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
