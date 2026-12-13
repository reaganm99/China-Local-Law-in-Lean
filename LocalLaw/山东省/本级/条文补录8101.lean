import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第十八条（节选）　自贸试验区可以在法定权限内制定外商投资自由化便利化的具体措施，
在字限定与同案行为核对
-/
def check_4568229a5cfb_18 : Rule :=
  ⟨"自贸试验区", true, .setting, "法定权限内", "制定", "外商投资自由化便利化的具体措施"⟩
theorem rule_4568229a5cfb_18 (e : Evidence) :
    review check_4568229a5cfb_18 e = .matched ↔ confirmed check_4568229a5cfb_18 e :=
  matched_iff check_4568229a5cfb_18 e
example : tests check_4568229a5cfb_18 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第十九条（节选）　县级以上人民政府审计、财政等部门应当对人工影响天气工作资金使用情况进行监督检查，
对字限定与同案行为核对
-/
def check_15bfaf706842_19 : Rule :=
  ⟨"县级以上人民政府审计、财政等部门", false, .regarding, "人工影响天气工作资金使用情况", "进行", "监督检查"⟩
theorem rule_15bfaf706842_19 (e : Evidence) :
    review check_15bfaf706842_19 e = .matched ↔ confirmed check_15bfaf706842_19 e :=
  matched_iff check_15bfaf706842_19 e
example : tests check_15bfaf706842_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第十六条（节选）　主席团常务主席可以对属于主席团职权范围内的事项向主席团提出建议，
对字限定与同案行为核对
-/
def check_54d1c01650ec_16 : Rule :=
  ⟨"主席团常务主席", true, .regarding, "属于主席团职权范围内的事项向主席团", "提出", "建议"⟩
theorem rule_54d1c01650ec_16 (e : Evidence) :
    review check_54d1c01650ec_16 e = .matched ↔ confirmed check_54d1c01650ec_16 e :=
  matched_iff check_54d1c01650ec_16 e
example : tests check_54d1c01650ec_16 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第二十八条（节选）　列入会议议程的议案，提案人或者有关的专门委员会，有关的常务委员会的工作机构应当向会议提供有关的资料。
向字限定与同案行为核对
-/
def check_54d1c01650ec_28 : Rule :=
  ⟨"列入会议议程的议案，提案人或者有关的专门委员会，有关的常务委员会的工作机构", false, .toward, "会议", "提供", "有关的资料"⟩
theorem rule_54d1c01650ec_28 (e : Evidence) :
    review check_54d1c01650ec_28 e = .matched ↔ confirmed check_54d1c01650ec_28 e :=
  matched_iff check_54d1c01650ec_28 e
example : tests check_54d1c01650ec_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第三十二条（节选）　供热主管部门应当对供热企业供热质量和服务质量进行监督检查和考核，
对字限定与同案行为核对
-/
def check_a01acc47c94e_32 : Rule :=
  ⟨"供热主管部门", false, .regarding, "供热企业供热质量和服务质量", "进行", "监督检查和考核"⟩
theorem rule_a01acc47c94e_32 (e : Evidence) :
    review check_a01acc47c94e_32 e = .matched ↔ confirmed check_a01acc47c94e_32 e :=
  matched_iff check_a01acc47c94e_32 e
example : tests check_a01acc47c94e_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第六十条（节选）　养老服务组织应当在醒目位置公示服务项目、收费标准。
在字限定与同案行为核对
-/
def check_04240c5e77a3_60 : Rule :=
  ⟨"养老服务组织", false, .setting, "醒目位置", "公示", "服务项目、收费标准"⟩
theorem rule_04240c5e77a3_60 (e : Evidence) :
    review check_04240c5e77a3_60 e = .matched ↔ confirmed check_04240c5e77a3_60 e :=
  matched_iff check_04240c5e77a3_60 e
example : tests check_04240c5e77a3_60 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第三十四条（节选）　农机户、农业生产经营组织和农业机械服务组织应当对农业机械安全生产负责，
对字限定与同案行为核对
-/
def check_5717aae8232a_34 : Rule :=
  ⟨"农机户、农业生产经营组织和农业机械服务组织", false, .regarding, "农业机械安全生产", "负责", ""⟩
theorem rule_5717aae8232a_34 (e : Evidence) :
    review check_5717aae8232a_34 e = .matched ↔ confirmed check_5717aae8232a_34 e :=
  matched_iff check_5717aae8232a_34 e
example : tests check_5717aae8232a_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第二十三条（节选）　个人从事司法鉴定业务，应当通过司法鉴定机构提出申请，
通过字限定与同案行为核对
-/
def check_980f8451f170_23 : Rule :=
  ⟨"个人从事司法鉴定业务，", false, .channel, "司法鉴定机构", "提出", "申请"⟩
theorem rule_980f8451f170_23 (e : Evidence) :
    review check_980f8451f170_23 e = .matched ↔ confirmed check_980f8451f170_23 e :=
  matched_iff check_980f8451f170_23 e
example : tests check_980f8451f170_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第三十五条（节选）　司法鉴定应当在约定的时限内完成。
在字限定与同案行为核对
-/
def check_980f8451f170_35 : Rule :=
  ⟨"司法鉴定", false, .setting, "约定的时限内", "完成", ""⟩
theorem rule_980f8451f170_35 (e : Evidence) :
    review check_980f8451f170_35 e = .matched ↔ confirmed check_980f8451f170_35 e :=
  matched_iff check_980f8451f170_35 e
example : tests check_980f8451f170_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第二十三条（节选）　房地产开发企业或者商品房承销机构销售商品房，应当与买受人订立书面商品房买卖合同。
与字限定与同案行为核对
-/
def check_7ee3cbba4920_23 : Rule :=
  ⟨"房地产开发企业或者商品房承销机构销售商品房，", false, .withParty, "买受人", "订立", "书面商品房买卖合同"⟩
theorem rule_7ee3cbba4920_23 (e : Evidence) :
    review check_7ee3cbba4920_23 e = .matched ↔ confirmed check_7ee3cbba4920_23 e :=
  matched_iff check_7ee3cbba4920_23 e
example : tests check_7ee3cbba4920_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第十七条（节选）　国家安全机关为维护国家安全需要，可以对公民、法人和其他组织的电子通信工具、器材等设备、设施进行技术查验；
对字限定与同案行为核对
-/
def check_68e7e3060abe_17 : Rule :=
  ⟨"国家安全机关为维护国家安全需要，", true, .regarding, "公民、法人和其他组织的电子通信工具、器材等设备、设施", "进行", "技术查验"⟩
theorem rule_68e7e3060abe_17 (e : Evidence) :
    review check_68e7e3060abe_17 e = .matched ↔ confirmed check_68e7e3060abe_17 e :=
  matched_iff check_68e7e3060abe_17 e
example : tests check_68e7e3060abe_17 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第八十三条（节选）　省人民代表大会常务委员会工作机构可以对有关具体问题的地方性法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_0a3ad8d73c99_83 : Rule :=
  ⟨"省人民代表大会常务委员会工作机构", true, .regarding, "有关具体问题的地方性法规询问", "进行", "研究予以答复"⟩
theorem rule_0a3ad8d73c99_83 (e : Evidence) :
    review check_0a3ad8d73c99_83 e = .matched ↔ confirmed check_0a3ad8d73c99_83 e :=
  matched_iff check_0a3ad8d73c99_83 e
example : tests check_0a3ad8d73c99_83 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第四十二条（节选）　地方金融组织存在重大违规行为的，县级以上人民政府地方金融监管机构可以对其董事、监事、高级管理人员等进行约谈和风险提示，
对字限定与同案行为核对
-/
def check_071ecaa0feff_42 : Rule :=
  ⟨"地方金融组织存在重大违规行为的，县级以上人民政府地方金融监管机构", true, .regarding, "其董事、监事、高级管理人员等", "进行", "约谈和风险提示"⟩
theorem rule_071ecaa0feff_42 (e : Evidence) :
    review check_071ecaa0feff_42 e = .matched ↔ confirmed check_071ecaa0feff_42 e :=
  matched_iff check_071ecaa0feff_42 e
example : tests check_071ecaa0feff_42 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第十九条（节选）　参加开发项目验收的单位和个人，必须对其出具的意见和竣工验收结论负责。
对字限定与同案行为核对
-/
def check_3bf4cc48da8f_19 : Rule :=
  ⟨"参加开发项目验收的单位和个人，", false, .regarding, "其出具的意见和竣工验收结论", "负责", ""⟩
theorem rule_3bf4cc48da8f_19 (e : Evidence) :
    review check_3bf4cc48da8f_19 e = .matched ↔ confirmed check_3bf4cc48da8f_19 e :=
  matched_iff check_3bf4cc48da8f_19 e
example : tests check_3bf4cc48da8f_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第二十条（节选）　生产者、销售者必须对生产、销售的产品质量负责。
对字限定与同案行为核对
-/
def check_cc2341f87d88_20 : Rule :=
  ⟨"生产者、销售者", false, .regarding, "生产、销售的产品质量", "负责", ""⟩
theorem rule_cc2341f87d88_20 (e : Evidence) :
    review check_cc2341f87d88_20 e = .matched ↔ confirmed check_cc2341f87d88_20 e :=
  matched_iff check_cc2341f87d88_20 e
example : tests check_cc2341f87d88_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第二十一条（节选）　开发未确定使用权的荒山、荒地、荒滩等从事种植业、林业、畜牧业、渔业生产的，必须向土地所在地的县级人民政府土地行政主管部门提出申请，
向字限定与同案行为核对
-/
def check_feb9c044a4c4_21 : Rule :=
  ⟨"开发未确定使用权的荒山、荒地、荒滩等从事种植业、林业、畜牧业、渔业生产的，", false, .toward, "土地所在地的县级人民政府土地行政主管部门", "提出", "申请"⟩
theorem rule_feb9c044a4c4_21 (e : Evidence) :
    review check_feb9c044a4c4_21 e = .matched ↔ confirmed check_feb9c044a4c4_21 e :=
  matched_iff check_feb9c044a4c4_21 e
example : tests check_feb9c044a4c4_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第二十三条（节选）　居民委员会成员可以向居民委员会提出书面辞职申请，
向字限定与同案行为核对
-/
def check_4af06e34dada_23 : Rule :=
  ⟨"居民委员会成员", true, .toward, "居民委员会", "提出", "书面辞职申请"⟩
theorem rule_4af06e34dada_23 (e : Evidence) :
    review check_4af06e34dada_23 e = .matched ↔ confirmed check_4af06e34dada_23 e :=
  matched_iff check_4af06e34dada_23 e
example : tests check_4af06e34dada_23 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文节选
第十八条（节选）　公共文化场所，应当对教师实行优惠并提供方便。
对字限定与同案行为核对
-/
def check_cf515eb8c550_18 : Rule :=
  ⟨"公共文化场所，", false, .regarding, "教师", "实行", "优惠并提供方便"⟩
theorem rule_cf515eb8c550_18 (e : Evidence) :
    review check_cf515eb8c550_18 e = .matched ↔ confirmed check_cf515eb8c550_18 e :=
  matched_iff check_cf515eb8c550_18 e
example : tests check_cf515eb8c550_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第五十四条（节选）　各级人民政府应当为残疾人平等参与社会生活创造无障碍环境，
为字限定与同案行为核对
-/
def check_e6aa27b1e2a6_54 : Rule :=
  ⟨"各级人民政府", false, .forParty, "残疾人平等参与社会生活", "创造", "无障碍环境"⟩
theorem rule_e6aa27b1e2a6_54 (e : Evidence) :
    review check_e6aa27b1e2a6_54 e = .matched ↔ confirmed check_e6aa27b1e2a6_54 e :=
  matched_iff check_e6aa27b1e2a6_54 e
example : tests check_e6aa27b1e2a6_54 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第三条（节选）　审计机关根据工作需要，经本级人民政府批准，可以在其审计管辖范围内设立派出机构。
在字限定与同案行为核对
-/
def check_a35c85e95ada_3 : Rule :=
  ⟨"审计机关根据工作需要，经本级人民政府批准，", true, .setting, "其审计管辖范围内", "设立", "派出机构"⟩
theorem rule_a35c85e95ada_3 (e : Evidence) :
    review check_a35c85e95ada_3 e = .matched ↔ confirmed check_a35c85e95ada_3 e :=
  matched_iff check_a35c85e95ada_3 e
example : tests check_a35c85e95ada_3 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第三十六条（节选）　儿童友好城市建设、群众性精神文明创建活动，应当将家庭教育情况作为重要内容。
将字限定与同案行为核对
-/
def check_472da91e071c_36 : Rule :=
  ⟨"儿童友好城市建设、群众性精神文明创建活动，", false, .object, "家庭教育情况", "作为", "重要内容"⟩
theorem rule_472da91e071c_36 (e : Evidence) :
    review check_472da91e071c_36 e = .matched ↔ confirmed check_472da91e071c_36 e :=
  matched_iff check_472da91e071c_36 e
example : tests check_472da91e071c_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第六十一条（节选）　人力资源社会保障部门应当对就业情况进行监督检查，
对字限定与同案行为核对
-/
def check_b44000a27e24_61 : Rule :=
  ⟨"人力资源社会保障部门", false, .regarding, "就业情况", "进行", "监督检查"⟩
theorem rule_b44000a27e24_61 (e : Evidence) :
    review check_b44000a27e24_61 e = .matched ↔ confirmed check_b44000a27e24_61 e :=
  matched_iff check_b44000a27e24_61 e
example : tests check_b44000a27e24_61 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第二十六条（节选）　对进行抗震设计专项论证或者抗震设防专项审查的建设工程，承担施工图审查的机构应当将专项论证意见和专项审查意见落实情况作为施工图设计文件审查的内容。
将字限定与同案行为核对
-/
def check_6d8e39b17234_26 : Rule :=
  ⟨"对进行抗震设计专项论证或者抗震设防专项审查的建设工程，承担施工图审查的机构", false, .object, "专项论证意见和专项审查意见落实情况", "作为", "施工图设计文件审查的内容"⟩
theorem rule_6d8e39b17234_26 (e : Evidence) :
    review check_6d8e39b17234_26 e = .matched ↔ confirmed check_6d8e39b17234_26 e :=
  matched_iff check_6d8e39b17234_26 e
example : tests check_6d8e39b17234_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第四十七条（节选）　发展改革、财政、住房城乡建设、审计等主管部门应当对建筑节能资金和公共建筑超标准耗能加价费的收取、使用、管理情况进行监督检查，
对字限定与同案行为核对
-/
def check_0962f592862f_47 : Rule :=
  ⟨"发展改革、财政、住房城乡建设、审计等主管部门", false, .regarding, "建筑节能资金和公共建筑超标准耗能加价费的收取、使用、管理情况", "进行", "监督检查"⟩
theorem rule_0962f592862f_47 (e : Evidence) :
    review check_0962f592862f_47 e = .matched ↔ confirmed check_0962f592862f_47 e :=
  matched_iff check_0962f592862f_47 e
example : tests check_0962f592862f_47 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第十二条（节选）　内河码头前沿应当与航道保持足够的距离，
与字限定与同案行为核对
-/
def check_be691cf34257_12 : Rule :=
  ⟨"内河码头前沿", false, .withParty, "航道", "保持", "足够的距离"⟩
theorem rule_be691cf34257_12 (e : Evidence) :
    review check_be691cf34257_12 e = .matched ↔ confirmed check_be691cf34257_12 e :=
  matched_iff check_be691cf34257_12 e
example : tests check_be691cf34257_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第三十条（节选）　使用财政资金的测绘项目和涉及测绘的其他使用财政资金项目，其申报部门或者单位应当通过全国地理信息资源目录服务系统进行测绘成果查询，
通过字限定与同案行为核对
-/
def check_c01ec17fe3ce_30 : Rule :=
  ⟨"使用财政资金的测绘项目和涉及测绘的其他使用财政资金项目，其申报部门或者单位", false, .channel, "全国地理信息资源目录服务系统", "进行", "测绘成果查询"⟩
theorem rule_c01ec17fe3ce_30 (e : Evidence) :
    review check_c01ec17fe3ce_30 e = .matched ↔ confirmed check_c01ec17fe3ce_30 e :=
  matched_iff check_c01ec17fe3ce_30 e
example : tests check_c01ec17fe3ce_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第十六条（节选）　公路、水路、铁路、航空、城市轨道交通等交通运输经营者、管理者，应当在经营场所人员密集区的显著位置设立禁毒警示标识，
在字限定与同案行为核对
-/
def check_6858842852fa_16 : Rule :=
  ⟨"公路、水路、铁路、航空、城市轨道交通等交通运输经营者、管理者，", false, .setting, "经营场所人员密集区的显著位置", "设立", "禁毒警示标识"⟩
theorem rule_6858842852fa_16 (e : Evidence) :
    review check_6858842852fa_16 e = .matched ↔ confirmed check_6858842852fa_16 e :=
  matched_iff check_6858842852fa_16 e
example : tests check_6858842852fa_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第四十八条（节选）　县级以上人民政府应当对推广使用林木良种造林给予扶持，
对字限定与同案行为核对
-/
def check_d9e5e12fe0d8_48 : Rule :=
  ⟨"县级以上人民政府", false, .regarding, "推广使用林木良种造林", "给予", "扶持"⟩
theorem rule_d9e5e12fe0d8_48 (e : Evidence) :
    review check_d9e5e12fe0d8_48 e = .matched ↔ confirmed check_d9e5e12fe0d8_48 e :=
  matched_iff check_d9e5e12fe0d8_48 e
example : tests check_d9e5e12fe0d8_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第九条（节选）　经合同登记后出版或者复制的图书、音像制品、电子出版物和计算机软件等作品，出版或者复制单位应当向省著作权行政管理部门提交样品。
向字限定与同案行为核对
-/
def check_db26ec271489_9 : Rule :=
  ⟨"经合同登记后出版或者复制的图书、音像制品、电子出版物和计算机软件等作品，出版或者复制单位", false, .toward, "省著作权行政管理部门", "提交", "样品"⟩
theorem rule_db26ec271489_9 (e : Evidence) :
    review check_db26ec271489_9 e = .matched ↔ confirmed check_db26ec271489_9 e :=
  matched_iff check_db26ec271489_9 e
example : tests check_db26ec271489_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第十七条（节选）　出版者出版作品应当与著作权人订立出版合同，
与字限定与同案行为核对
-/
def check_db26ec271489_17 : Rule :=
  ⟨"出版者出版作品", false, .withParty, "著作权人", "订立", "出版合同"⟩
theorem rule_db26ec271489_17 (e : Evidence) :
    review check_db26ec271489_17 e = .matched ↔ confirmed check_db26ec271489_17 e :=
  matched_iff check_db26ec271489_17 e
example : tests check_db26ec271489_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第八条（节选）　设区的市级以上人民政府及其有关部门编制综合性规划和专项规划中的指导性规划，应当在编制过程中组织规划的生态环境影响评价，
在字限定与同案行为核对
-/
def check_93c4d81f64b3_8 : Rule :=
  ⟨"设区的市级以上人民政府及其有关部门编制综合性规划和专项规划中的指导性规划，", false, .setting, "编制过程中", "组织", "规划的生态环境影响评价"⟩
theorem rule_93c4d81f64b3_8 (e : Evidence) :
    review check_93c4d81f64b3_8 e = .matched ↔ confirmed check_93c4d81f64b3_8 e :=
  matched_iff check_93c4d81f64b3_8 e
example : tests check_93c4d81f64b3_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第十七条（节选）　政府、社会、学校和家庭应当对未成年人加强社会主义核心价值观教育，
对字限定与同案行为核对
-/
def check_0384efc776c0_17 : Rule :=
  ⟨"政府、社会、学校和家庭", false, .regarding, "未成年人", "加强", "社会主义核心价值观教育"⟩
theorem rule_0384efc776c0_17 (e : Evidence) :
    review check_0384efc776c0_17 e = .matched ↔ confirmed check_0384efc776c0_17 e :=
  matched_iff check_0384efc776c0_17 e
example : tests check_0384efc776c0_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第四条（节选）　县级以上人民政府在编制国民经济和社会发展规划时，应当将高新技术的发展作为重要内容，
将字限定与同案行为核对
-/
def check_320154dd1bad_4 : Rule :=
  ⟨"县级以上人民政府在编制国民经济和社会发展规划时，", false, .object, "高新技术的发展", "作为", "重要内容"⟩
theorem rule_320154dd1bad_4 (e : Evidence) :
    review check_320154dd1bad_4 e = .matched ↔ confirmed check_320154dd1bad_4 e :=
  matched_iff check_320154dd1bad_4 e
example : tests check_320154dd1bad_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第十八条（节选）　黄河河道管理范围内的非防洪工程设施的建设单位或者管理使用单位，应当在每年汛期以前制定工程设施的防守方案和度汛措施并组织实施，
在字限定与同案行为核对
-/
def check_cf0311615987_18 : Rule :=
  ⟨"黄河河道管理范围内的非防洪工程设施的建设单位或者管理使用单位，", false, .setting, "每年汛期以前", "制定", "工程设施的防守方案和度汛措施并组织实施"⟩
theorem rule_cf0311615987_18 (e : Evidence) :
    review check_cf0311615987_18 e = .matched ↔ confirmed check_cf0311615987_18 e :=
  matched_iff check_cf0311615987_18 e
example : tests check_cf0311615987_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第三十六条（节选）　在紧急防汛期，省防汛指挥机构根据国家防汛指挥机构的授权，可以对壅水、阻水严重的桥梁、道路、码头和其他工程设施采取紧急处置措施，
对字限定与同案行为核对
-/
def check_cf0311615987_36 : Rule :=
  ⟨"在紧急防汛期，省防汛指挥机构根据国家防汛指挥机构的授权，", true, .regarding, "壅水、阻水严重的桥梁、道路、码头和其他工程设施", "采取", "紧急处置措施"⟩
theorem rule_cf0311615987_36 (e : Evidence) :
    review check_cf0311615987_36 e = .matched ↔ confirmed check_cf0311615987_36 e :=
  matched_iff check_cf0311615987_36 e
example : tests check_cf0311615987_36 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第三十四条（节选）　社会力量投资建设齐长城参观游览区的，应当与齐长城所在地的县级以上人民政府文物主管部门签订协议，
与字限定与同案行为核对
-/
def check_9b110b0239be_34 : Rule :=
  ⟨"社会力量投资建设齐长城参观游览区的，", false, .withParty, "齐长城所在地的县级以上人民政府文物主管部门", "签订", "协议"⟩
theorem rule_9b110b0239be_34 (e : Evidence) :
    review check_9b110b0239be_34 e = .matched ↔ confirmed check_9b110b0239be_34 e :=
  matched_iff check_9b110b0239be_34 e
example : tests check_9b110b0239be_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
