import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第十四条（节选）　史志研究、文化旅游等单位应当对东北抗联革命文物陈列展览的主题、内容、史料及讲解词进行审查，
对字限定与同案行为核对
-/
def check_99afa30fb275_14 : Rule :=
  ⟨"史志研究、文化旅游等单位", false, .regarding, "东北抗联革命文物陈列展览的主题、内容、史料及讲解词", "进行", "审查"⟩
theorem rule_99afa30fb275_14 (e : Evidence) :
    review check_99afa30fb275_14 e = .matched ↔ confirmed check_99afa30fb275_14 e :=
  matched_iff check_99afa30fb275_14 e
example : tests check_99afa30fb275_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第十五条（节选）　任何组织或者个人自愿捐建中小学校的，应当与市、区县（市）人民政府签订无偿捐建合同，
与字限定与同案行为核对
-/
def check_88fd3e1c00e3_15 : Rule :=
  ⟨"任何组织或者个人自愿捐建中小学校的，", false, .withParty, "市、区县（市）人民政府", "签订", "无偿捐建合同"⟩
theorem rule_88fd3e1c00e3_15 (e : Evidence) :
    review check_88fd3e1c00e3_15 e = .matched ↔ confirmed check_88fd3e1c00e3_15 e :=
  matched_iff check_88fd3e1c00e3_15 e
example : tests check_88fd3e1c00e3_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第二十三条（节选）　市气象主管机构和区、县（市）人工影响天气主管机构应当对人工影响天气作业进行指挥、管理和监督，
对字限定与同案行为核对
-/
def check_b2d3751c88c0_23 : Rule :=
  ⟨"市气象主管机构和区、县（市）人工影响天气主管机构", false, .regarding, "人工影响天气作业", "进行", "指挥、管理和监督"⟩
theorem rule_b2d3751c88c0_23 (e : Evidence) :
    review check_b2d3751c88c0_23 e = .matched ↔ confirmed check_b2d3751c88c0_23 e :=
  matched_iff check_b2d3751c88c0_23 e
example : tests check_b2d3751c88c0_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第七十九条（节选）　常务委员会法制工作机构可以对地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_bfd4409ecff7_79 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_bfd4409ecff7_79 (e : Evidence) :
    review check_bfd4409ecff7_79 e = .matched ↔ confirmed check_bfd4409ecff7_79 e :=
  matched_iff check_bfd4409ecff7_79 e
example : tests check_bfd4409ecff7_79 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第十九条（节选）　在街路两侧、广场和公共场所设置建筑小品、雕塑等建筑景观，应当与周围景观相协调，
与字限定与同案行为核对
-/
def check_3dc8d3147aba_19 : Rule :=
  ⟨"在街路两侧、广场和公共场所设置建筑小品、雕塑等建筑景观，", false, .withParty, "周围景观", "相协调", ""⟩
theorem rule_3dc8d3147aba_19 (e : Evidence) :
    review check_3dc8d3147aba_19 e = .matched ↔ confirmed check_3dc8d3147aba_19 e :=
  matched_iff check_3dc8d3147aba_19 e
example : tests check_3dc8d3147aba_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第四十二条（节选）　单位装修产生建筑垃圾的，应当向区、县（市）市容环卫部门申报，
向字限定与同案行为核对
-/
def check_3dc8d3147aba_42 : Rule :=
  ⟨"单位装修产生建筑垃圾的，", false, .toward, "区、县（市）市容环卫部门", "申报", ""⟩
theorem rule_3dc8d3147aba_42 (e : Evidence) :
    review check_3dc8d3147aba_42 e = .matched ↔ confirmed check_3dc8d3147aba_42 e :=
  matched_iff check_3dc8d3147aba_42 e
example : tests check_3dc8d3147aba_42 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第三十五条（节选）　建设单位或者个人应当在建设工程规划许可证核发后二年内取得施工许可手续。
在字限定与同案行为核对
-/
def check_74a9f6ad62ef_35 : Rule :=
  ⟨"建设单位或者个人", false, .setting, "建设工程规划许可证核发后二年内", "取得", "施工许可手续"⟩
theorem rule_74a9f6ad62ef_35 (e : Evidence) :
    review check_74a9f6ad62ef_35 e = .matched ↔ confirmed check_74a9f6ad62ef_35 e :=
  matched_iff check_74a9f6ad62ef_35 e
example : tests check_74a9f6ad62ef_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第三十八条（节选）　建设单位或者个人应当在乡村建设规划许可证核发后二年内取得用地审批手续。
在字限定与同案行为核对
-/
def check_74a9f6ad62ef_38 : Rule :=
  ⟨"建设单位或者个人", false, .setting, "乡村建设规划许可证核发后二年内", "取得", "用地审批手续"⟩
theorem rule_74a9f6ad62ef_38 (e : Evidence) :
    review check_74a9f6ad62ef_38 e = .matched ↔ confirmed check_74a9f6ad62ef_38 e :=
  matched_iff check_74a9f6ad62ef_38 e
example : tests check_74a9f6ad62ef_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第十三条（节选）　用人单位可以与女职工订立女职工权益保护专项集体合同，
与字限定与同案行为核对
-/
def check_7cb2c352e524_13 : Rule :=
  ⟨"用人单位", true, .withParty, "女职工", "订立", "女职工权益保护专项集体合同"⟩
theorem rule_7cb2c352e524_13 (e : Evidence) :
    review check_7cb2c352e524_13 e = .matched ↔ confirmed check_7cb2c352e524_13 e :=
  matched_iff check_7cb2c352e524_13 e
example : tests check_7cb2c352e524_13 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第十九条（节选）　依法实行招标的建设工程项目，招标人或者招标代理机构，应当将使用预拌混凝土项目列入招标文件；
将字限定与同案行为核对
-/
def check_09fb2516b39b_19 : Rule :=
  ⟨"依法实行招标的建设工程项目，招标人或者招标代理机构，", false, .object, "使用预拌混凝土项目", "列入", "招标文件"⟩
theorem rule_09fb2516b39b_19 (e : Evidence) :
    review check_09fb2516b39b_19 e = .matched ↔ confirmed check_09fb2516b39b_19 e :=
  matched_iff check_09fb2516b39b_19 e
example : tests check_09fb2516b39b_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第三十二条（节选）　专用停车场在满足本单位或者本居住区业主停车需求的前提下，可以向公众提供停车服务。
向字限定与同案行为核对
-/
def check_5bb1250bb6e6_32 : Rule :=
  ⟨"专用停车场在满足本单位或者本居住区业主停车需求的前提下，", true, .toward, "公众", "提供", "停车服务"⟩
theorem rule_5bb1250bb6e6_32 (e : Evidence) :
    review check_5bb1250bb6e6_32 e = .matched ↔ confirmed check_5bb1250bb6e6_32 e :=
  matched_iff check_5bb1250bb6e6_32 e
example : tests check_5bb1250bb6e6_32 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第二十六条（节选）　市人民政府应当与绥化市人民政府协商建立健全松花江新发饮用水水源保护联合预警机制，
与字限定与同案行为核对
-/
def check_56d712278cb2_26 : Rule :=
  ⟨"市人民政府", false, .withParty, "绥化市人民政府", "协商", "建立健全松花江新发饮用水水源保护联合预警机制"⟩
theorem rule_56d712278cb2_26 (e : Evidence) :
    review check_56d712278cb2_26 e = .matched ↔ confirmed check_56d712278cb2_26 e :=
  matched_iff check_56d712278cb2_26 e
example : tests check_56d712278cb2_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第九条（节选）　对档案验收中发现的问题，项目单位应当在工程验收前予以解决。
在字限定与同案行为核对
-/
def check_0dff670eab84_9 : Rule :=
  ⟨"对档案验收中发现的问题，项目单位", false, .setting, "工程验收前", "予以", "解决"⟩
theorem rule_0dff670eab84_9 (e : Evidence) :
    review check_0dff670eab84_9 e = .matched ↔ confirmed check_0dff670eab84_9 e :=
  matched_iff check_0dff670eab84_9 e
example : tests check_0dff670eab84_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第二十四条（节选）　公墓墓穴的认购者，应当向公墓经营单位交纳管理费。
向字限定与同案行为核对
-/
def check_1b7ca53c8619_24 : Rule :=
  ⟨"公墓墓穴的认购者，", false, .toward, "公墓经营单位", "交纳", "管理费"⟩
theorem rule_1b7ca53c8619_24 (e : Evidence) :
    review check_1b7ca53c8619_24 e = .matched ↔ confirmed check_1b7ca53c8619_24 e :=
  matched_iff check_1b7ca53c8619_24 e
example : tests check_1b7ca53c8619_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第十六条（节选）　电梯使用管理单位及其主要负责人应当对电梯使用安全负责。
对字限定与同案行为核对
-/
def check_7772e4cc1411_16 : Rule :=
  ⟨"电梯使用管理单位及其主要负责人", false, .regarding, "电梯使用安全", "负责", ""⟩
theorem rule_7772e4cc1411_16 (e : Evidence) :
    review check_7772e4cc1411_16 e = .matched ↔ confirmed check_7772e4cc1411_16 e :=
  matched_iff check_7772e4cc1411_16 e
example : tests check_7772e4cc1411_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第三十条（节选）　市水务、环境保护行政主管部门及水库管理机构、水源地环境保护机构应当与所在地人民政府及有关部门、单位建立信息通报、定期联系、联合执法等协作机制，
与字限定与同案行为核对
-/
def check_11efe21df3fe_30 : Rule :=
  ⟨"市水务、环境保护行政主管部门及水库管理机构、水源地环境保护机构", false, .withParty, "所在地人民政府及有关部门、单位", "建立", "信息通报、定期联系、联合执法等协作机制"⟩
theorem rule_11efe21df3fe_30 (e : Evidence) :
    review check_11efe21df3fe_30 e = .matched ↔ confirmed check_11efe21df3fe_30 e :=
  matched_iff check_11efe21df3fe_30 e
example : tests check_11efe21df3fe_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第二十条（节选）　社会信用主管部门应当对信用服务机构信用评价报告进行抽查检验，
对字限定与同案行为核对
-/
def check_94544702489d_20 : Rule :=
  ⟨"社会信用主管部门", false, .regarding, "信用服务机构信用评价报告", "进行", "抽查检验"⟩
theorem rule_94544702489d_20 (e : Evidence) :
    review check_94544702489d_20 e = .matched ↔ confirmed check_94544702489d_20 e :=
  matched_iff check_94544702489d_20 e
example : tests check_94544702489d_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第六条（节选）　公民、法人或者其他组织可以向常务委员会提出举行听证会的建议，
向字限定与同案行为核对
-/
def check_38db80434386_6 : Rule :=
  ⟨"公民、法人或者其他组织", true, .toward, "常务委员会", "提出", "举行听证会的建议"⟩
theorem rule_38db80434386_6 (e : Evidence) :
    review check_38db80434386_6 e = .matched ↔ confirmed check_38db80434386_6 e :=
  matched_iff check_38db80434386_6 e
example : tests check_38db80434386_6 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
