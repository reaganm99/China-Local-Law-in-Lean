import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第五十一条（节选）　村（居）民委员会、社区应当将生态文明建设内容纳入村规民约、居民公约，
将字限定与同案行为核对
-/
def check_a6481f2fc140_51 : Rule :=
  ⟨"村（居）民委员会、社区", false, .object, "生态文明建设内容", "纳入", "村规民约、居民公约"⟩
theorem rule_a6481f2fc140_51 (e : Evidence) :
    review check_a6481f2fc140_51 e = .matched ↔ confirmed check_a6481f2fc140_51 e :=
  matched_iff check_a6481f2fc140_51 e
example : tests check_a6481f2fc140_51 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第三十五条（节选）　机动车、非道路移动机械排放检验机构及其负责人应当对检验数据的真实性、准确性和完整性负责。
对字限定与同案行为核对
-/
def check_1c5e40ec8ca9_35 : Rule :=
  ⟨"机动车、非道路移动机械排放检验机构及其负责人", false, .regarding, "检验数据的真实性、准确性和完整性", "负责", ""⟩
theorem rule_1c5e40ec8ca9_35 (e : Evidence) :
    review check_1c5e40ec8ca9_35 e = .matched ↔ confirmed check_1c5e40ec8ca9_35 e :=
  matched_iff check_1c5e40ec8ca9_35 e
example : tests check_1c5e40ec8ca9_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第五十二条（节选）　宗教团体、宗教院校、宗教活动场所应当对流动资产、固定资产、无形资产、文物资产进行登记造册，
对字限定与同案行为核对
-/
def check_72b689561d53_52 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所", false, .regarding, "流动资产、固定资产、无形资产、文物资产", "进行", "登记造册"⟩
theorem rule_72b689561d53_52 (e : Evidence) :
    review check_72b689561d53_52 e = .matched ↔ confirmed check_72b689561d53_52 e :=
  matched_iff check_72b689561d53_52 e
example : tests check_72b689561d53_52 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第二十四条（节选）　人大常委会应当对金融工作进行监督，
对字限定与同案行为核对
-/
def check_f88e84215aea_24 : Rule :=
  ⟨"人大常委会", false, .regarding, "金融工作", "进行", "监督"⟩
theorem rule_f88e84215aea_24 (e : Evidence) :
    review check_f88e84215aea_24 e = .matched ↔ confirmed check_f88e84215aea_24 e :=
  matched_iff check_f88e84215aea_24 e
example : tests check_f88e84215aea_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第二十九条（节选）　经批准的建设项目需要使用国有建设用地的，建设单位应当向有批准权的县级以上人民政府自然资源主管部门提出建设用地申请，
向字限定与同案行为核对
-/
def check_b0e19c782bc7_29 : Rule :=
  ⟨"经批准的建设项目需要使用国有建设用地的，建设单位", false, .toward, "有批准权的县级以上人民政府自然资源主管部门", "提出", "建设用地申请"⟩
theorem rule_b0e19c782bc7_29 (e : Evidence) :
    review check_b0e19c782bc7_29 e = .matched ↔ confirmed check_b0e19c782bc7_29 e :=
  matched_iff check_b0e19c782bc7_29 e
example : tests check_b0e19c782bc7_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第四条（节选）　政府、社会、学校、家庭应当对未成年人进行理想教育、道德教育、科学教育、文化教育、法治教育、国家安全教育、健康教育、劳动教育，
对字限定与同案行为核对
-/
def check_4bf38e4a815f_4 : Rule :=
  ⟨"政府、社会、学校、家庭", false, .regarding, "未成年人", "进行", "理想教育、道德教育、科学教育、文化教育、法治教育、国家安全教育、健康教育、劳动教育"⟩
theorem rule_4bf38e4a815f_4 (e : Evidence) :
    review check_4bf38e4a815f_4 e = .matched ↔ confirmed check_4bf38e4a815f_4 e :=
  matched_iff check_4bf38e4a815f_4 e
example : tests check_4bf38e4a815f_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第十三条（节选）　从区外引进水产苗种养殖的单位和个人，应当向自治区人民政府渔业行政主管部门提出申请，
向字限定与同案行为核对
-/
def check_aa2f8c3a4e9c_13 : Rule :=
  ⟨"从区外引进水产苗种养殖的单位和个人，", false, .toward, "自治区人民政府渔业行政主管部门", "提出", "申请"⟩
theorem rule_aa2f8c3a4e9c_13 (e : Evidence) :
    review check_aa2f8c3a4e9c_13 e = .matched ↔ confirmed check_aa2f8c3a4e9c_13 e :=
  matched_iff check_aa2f8c3a4e9c_13 e
example : tests check_aa2f8c3a4e9c_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第十七条（节选）　公共交通行业应当为老年人在购票、乘车、乘机、托运行李、进出站（港）等方面提供方便。
为字限定与同案行为核对
-/
def check_d526e8aaf9ea_17 : Rule :=
  ⟨"公共交通行业", false, .forParty, "老年人在购票、乘车、乘机、托运行李、进出站（港）等方面", "提供", "方便"⟩
theorem rule_d526e8aaf9ea_17 (e : Evidence) :
    review check_d526e8aaf9ea_17 e = .matched ↔ confirmed check_d526e8aaf9ea_17 e :=
  matched_iff check_d526e8aaf9ea_17 e
example : tests check_d526e8aaf9ea_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第十二条（节选）　国家机关、社会、学校和家庭，应当对未成年人加强社会主义核心价值观教育、爱国主义教育、民族团结进步宣传教育、反分裂斗争教育、新旧西藏对比教育等，
对字限定与同案行为核对
-/
def check_b7d1c1323c52_12 : Rule :=
  ⟨"国家机关、社会、学校和家庭，", false, .regarding, "未成年人", "加强", "社会主义核心价值观教育、爱国主义教育、民族团结进步宣传教育、反分裂斗争教育、新旧西藏对比教育等"⟩
theorem rule_b7d1c1323c52_12 (e : Evidence) :
    review check_b7d1c1323c52_12 e = .matched ↔ confirmed check_b7d1c1323c52_12 e :=
  matched_iff check_b7d1c1323c52_12 e
example : tests check_b7d1c1323c52_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第六十条（节选）　工会、共青团、妇联等人民团体应当对职工、青少年、妇女加强思想道德和法治教育，
对字限定与同案行为核对
-/
def check_80f33d97f99c_60 : Rule :=
  ⟨"工会、共青团、妇联等人民团体", false, .regarding, "职工、青少年、妇女", "加强", "思想道德和法治教育"⟩
theorem rule_80f33d97f99c_60 (e : Evidence) :
    review check_80f33d97f99c_60 e = .matched ↔ confirmed check_80f33d97f99c_60 e :=
  matched_iff check_80f33d97f99c_60 e
example : tests check_80f33d97f99c_60 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第四十三条（节选）　从事出版物印刷或者复制业务的单位，应当向自治区人民政府新闻出版行政主管部门提出申请，
向字限定与同案行为核对
-/
def check_b62d991f8e76_43 : Rule :=
  ⟨"从事出版物印刷或者复制业务的单位，", false, .toward, "自治区人民政府新闻出版行政主管部门", "提出", "申请"⟩
theorem rule_b62d991f8e76_43 (e : Evidence) :
    review check_b62d991f8e76_43 e = .matched ↔ confirmed check_b62d991f8e76_43 e :=
  matched_iff check_b62d991f8e76_43 e
example : tests check_b62d991f8e76_43 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第三十五条（节选）　经自治区人民政府批准取得国有旅游资源经营权的经营者，应当与国有旅游资源所在地县级以上人民政府签订书面合同，
与字限定与同案行为核对
-/
def check_88912db05c36_35 : Rule :=
  ⟨"经自治区人民政府批准取得国有旅游资源经营权的经营者，", false, .withParty, "国有旅游资源所在地县级以上人民政府", "签订", "书面合同"⟩
theorem rule_88912db05c36_35 (e : Evidence) :
    review check_88912db05c36_35 e = .matched ↔ confirmed check_88912db05c36_35 e :=
  matched_iff check_88912db05c36_35 e
example : tests check_88912db05c36_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第十七条（节选）　已取得许可的无线电频率受到的干扰无法消除，或者因自然、地理等原因无法正常使用的，无线电频率使用人可以向作出许可决定的无线电主管部门提出变更申请，
向字限定与同案行为核对
-/
def check_0bb85db506d1_17 : Rule :=
  ⟨"已取得许可的无线电频率受到的干扰无法消除，或者因自然、地理等原因无法正常使用的，无线电频率使用人", true, .toward, "作出许可决定的无线电主管部门", "提出", "变更申请"⟩
theorem rule_0bb85db506d1_17 (e : Evidence) :
    review check_0bb85db506d1_17 e = .matched ↔ confirmed check_0bb85db506d1_17 e :=
  matched_iff check_0bb85db506d1_17 e
example : tests check_0bb85db506d1_17 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第三十条（节选）　如果票数相同，应当对票数相同的候选人再次进行投票。
对字限定与同案行为核对
-/
def check_86caae73d734_30 : Rule :=
  ⟨"如果票数相同，", false, .regarding, "票数相同的候选人再次", "进行", "投票"⟩
theorem rule_86caae73d734_30 (e : Evidence) :
    review check_86caae73d734_30 e = .matched ↔ confirmed check_86caae73d734_30 e :=
  matched_iff check_86caae73d734_30 e
example : tests check_86caae73d734_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第三十一条（节选）　若主任暂缺，由得票多的副主任临时主持村民委员会工作，所缺名额应当在两个月内进行民主选举。
在字限定与同案行为核对
-/
def check_86caae73d734_31 : Rule :=
  ⟨"若主任暂缺，由得票多的副主任临时主持村民委员会工作，所缺名额", false, .setting, "两个月内", "进行", "民主选举"⟩
theorem rule_86caae73d734_31 (e : Evidence) :
    review check_86caae73d734_31 e = .matched ↔ confirmed check_86caae73d734_31 e :=
  matched_iff check_86caae73d734_31 e
example : tests check_86caae73d734_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第十一条（节选）　自治区气象主管机构应当对气象专用技术装备、气象计量器具的技术达标情况进行定期检查。
对字限定与同案行为核对
-/
def check_dab0a617fa17_11 : Rule :=
  ⟨"自治区气象主管机构", false, .regarding, "气象专用技术装备、气象计量器具的技术达标情况", "进行", "定期检查"⟩
theorem rule_dab0a617fa17_11 (e : Evidence) :
    review check_dab0a617fa17_11 e = .matched ↔ confirmed check_dab0a617fa17_11 e :=
  matched_iff check_dab0a617fa17_11 e
example : tests check_dab0a617fa17_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第二十六条（节选）　污水集中处理设施的运营单位应当对排放工业废水企业的出水水质进行取样检测，
对字限定与同案行为核对
-/
def check_1b3607fc53e0_26 : Rule :=
  ⟨"污水集中处理设施的运营单位", false, .regarding, "排放工业废水企业的出水水质", "进行", "取样检测"⟩
theorem rule_1b3607fc53e0_26 (e : Evidence) :
    review check_1b3607fc53e0_26 e = .matched ↔ confirmed check_1b3607fc53e0_26 e :=
  matched_iff check_1b3607fc53e0_26 e
example : tests check_1b3607fc53e0_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第三十三条（节选）　工会、共青团、妇联、文联、残联、工商联等应当对职工、青少年、妇女、文艺工作者、残疾人、民营企业从业人员开展法治宣传教育，
对字限定与同案行为核对
-/
def check_ea614c42eb4b_33 : Rule :=
  ⟨"工会、共青团、妇联、文联、残联、工商联等", false, .regarding, "职工、青少年、妇女、文艺工作者、残疾人、民营企业从业人员", "开展", "法治宣传教育"⟩
theorem rule_ea614c42eb4b_33 (e : Evidence) :
    review check_ea614c42eb4b_33 e = .matched ↔ confirmed check_ea614c42eb4b_33 e :=
  matched_iff check_ea614c42eb4b_33 e
example : tests check_ea614c42eb4b_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第六十六条（节选）　自治区人民代表大会常务委员会法制工作委员会可以对有关地方性法规、自治条例、单行条例具体工作性问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_53969ad9ee78_66 : Rule :=
  ⟨"自治区人民代表大会常务委员会法制工作委员会", true, .regarding, "有关地方性法规、自治条例、单行条例具体工作性问题的询问", "进行", "研究予以答复"⟩
theorem rule_53969ad9ee78_66 (e : Evidence) :
    review check_53969ad9ee78_66 e = .matched ↔ confirmed check_53969ad9ee78_66 e :=
  matched_iff check_53969ad9ee78_66 e
example : tests check_53969ad9ee78_66 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第十四条（节选）　财政监督检查人员实施检查时应当向被监督检查单位出示有关证件。
向字限定与同案行为核对
-/
def check_0ca0e597db78_14 : Rule :=
  ⟨"财政监督检查人员实施检查时", false, .toward, "被监督检查单位", "出示", "有关证件"⟩
theorem rule_0ca0e597db78_14 (e : Evidence) :
    review check_0ca0e597db78_14 e = .matched ↔ confirmed check_0ca0e597db78_14 e :=
  matched_iff check_0ca0e597db78_14 e
example : tests check_0ca0e597db78_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第三十八条（节选）　机场、码头、车站应当为邮政企业提供装卸、转运邮件作业场所和邮政车辆出入通道，
为字限定与同案行为核对
-/
def check_0d2d1d5d9e34_38 : Rule :=
  ⟨"机场、码头、车站", false, .forParty, "邮政企业", "提供", "装卸、转运邮件作业场所和邮政车辆出入通道"⟩
theorem rule_0d2d1d5d9e34_38 (e : Evidence) :
    review check_0d2d1d5d9e34_38 e = .matched ↔ confirmed check_0d2d1d5d9e34_38 e :=
  matched_iff check_0d2d1d5d9e34_38 e
example : tests check_0d2d1d5d9e34_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第五十二条（节选）　邮政管理机构应当对邮政企业和快递企业有关寄递业务的经营和服务质量实行监督管理，
对字限定与同案行为核对
-/
def check_0d2d1d5d9e34_52 : Rule :=
  ⟨"邮政管理机构", false, .regarding, "邮政企业和快递企业有关寄递业务的经营和服务质量", "实行", "监督管理"⟩
theorem rule_0d2d1d5d9e34_52 (e : Evidence) :
    review check_0d2d1d5d9e34_52 e = .matched ↔ confirmed check_0d2d1d5d9e34_52 e :=
  matched_iff check_0d2d1d5d9e34_52 e
example : tests check_0d2d1d5d9e34_52 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
