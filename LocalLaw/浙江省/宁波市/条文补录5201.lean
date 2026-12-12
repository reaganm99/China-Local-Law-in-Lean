import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第二十二条（节选）　开发区的国内外投资者和企业、事业单位按照国家有关规定享受税收等方面的优惠待遇，并享受省、市人民政府在权限范围内给予的其他优惠待遇。
单类引用要求核对
-/
def check_aaf19dfc6b17_22 : Rule :=
  ⟨"开发区的国内外投资者和企业、事业单位", "按照国家有关规定", .national, none, "享受税收等方面的优惠待遇，并享受省、市人民政府在权限范围内给予的其他优惠待遇"⟩
theorem rule_aaf19dfc6b17_22 (e : Evidence) :
    review check_aaf19dfc6b17_22 e = .conforms ↔ aligned check_aaf19dfc6b17_22 e :=
  aligned_iff check_aaf19dfc6b17_22 e
example : tests check_aaf19dfc6b17_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第十四条（节选）　民办中等专业学校、技工学校和职业高中的设置，按照国家有关规定审批。
单类引用要求核对
-/
def check_a89cd1c9031c_14 : Rule :=
  ⟨"民办中等专业学校、技工学校和职业高中的设置，", "按照国家有关规定", .national, none, "审批"⟩
theorem rule_a89cd1c9031c_14 (e : Evidence) :
    review check_a89cd1c9031c_14 e = .conforms ↔ aligned check_a89cd1c9031c_14 e :=
  aligned_iff check_a89cd1c9031c_14 e
example : tests check_a89cd1c9031c_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第二十一条（节选）　校长应按照国家有关规定，通过以教师为主体的教职工代表大会等组织形式，保障教职工参与民主管理和监督。
单类引用要求核对
-/
def check_a89cd1c9031c_21 : Rule :=
  ⟨"校长应", "按照国家有关规定", .national, none, "通过以教师为主体的教职工代表大会等组织形式，保障教职工参与民主管理和监督"⟩
theorem rule_a89cd1c9031c_21 (e : Evidence) :
    review check_a89cd1c9031c_21 e = .conforms ↔ aligned check_a89cd1c9031c_21 e :=
  aligned_iff check_a89cd1c9031c_21 e
example : tests check_a89cd1c9031c_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第三十一条（节选）　对有突出贡献的人民调解委员会和人民调解员按照国家规定给予表彰和奖励。
单类引用要求核对
-/
def check_059b6c9e0ed7_31 : Rule :=
  ⟨"对有突出贡献的人民调解委员会和人民调解员", "按照国家规定", .national, none, "给予表彰和奖励"⟩
theorem rule_059b6c9e0ed7_31 (e : Evidence) :
    review check_059b6c9e0ed7_31 e = .conforms ↔ aligned check_059b6c9e0ed7_31 e :=
  aligned_iff check_059b6c9e0ed7_31 e
example : tests check_059b6c9e0ed7_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第十二条（节选）　物业服务用房和配套用房的产权登记，依照相关法律、法规的规定执行。
两类引用要求核对
-/
def check_b4d71d310d83_12 : Rule :=
  ⟨"物业服务用房和配套用房的产权登记，", "依照相关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_b4d71d310d83_12 (e : Evidence) :
    review check_b4d71d310d83_12 e = .conforms ↔ aligned check_b4d71d310d83_12 e :=
  aligned_iff check_b4d71d310d83_12 e
example : tests check_b4d71d310d83_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第十六条（节选）　因城乡建设确需拆除或者改变其功能、用途的公共体育设施，应当依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则。
两类引用要求核对
-/
def check_9278970dc434_16 : Rule :=
  ⟨"因城乡建设确需拆除或者改变其功能、用途的公共体育设施，应当", "依照有关法律、行政法规的规定", .laws, (some .administrative), "重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则"⟩
theorem rule_9278970dc434_16 (e : Evidence) :
    review check_9278970dc434_16 e = .conforms ↔ aligned check_9278970dc434_16 e :=
  aligned_iff check_9278970dc434_16 e
example : tests check_9278970dc434_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第二十条（节选）　从事出租汽车营运服务的驾驶员，应当按照国家有关规定取得从业资格证，经从业资格证注册后方可从事出租汽车服务。
单类引用要求核对
-/
def check_3235b669d0ec_20 : Rule :=
  ⟨"从事出租汽车营运服务的驾驶员，应当", "按照国家有关规定", .national, none, "取得从业资格证，经从业资格证注册后方可从事出租汽车服务"⟩
theorem rule_3235b669d0ec_20 (e : Evidence) :
    review check_3235b669d0ec_20 e = .conforms ↔ aligned check_3235b669d0ec_20 e :=
  aligned_iff check_3235b669d0ec_20 e
example : tests check_3235b669d0ec_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第十条（节选）　台湾同胞投资者按照法律、法规的规定，经相关金融监管部门批准，可以在宁波市设立金融机构。
两类引用要求核对
-/
def check_3009c9eba3c9_10 : Rule :=
  ⟨"台湾同胞投资者", "按照法律、法规的规定", .laws, (some .regulations), "经相关金融监管部门批准，可以在宁波市设立金融机构"⟩
theorem rule_3009c9eba3c9_10 (e : Evidence) :
    review check_3009c9eba3c9_10 e = .conforms ↔ aligned check_3009c9eba3c9_10 e :=
  aligned_iff check_3009c9eba3c9_10 e
example : tests check_3009c9eba3c9_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第三十七条（节选）　城市绿化补偿费的收缴标准和使用管理，按照国家、省有关规定执行。
两类引用要求核对
-/
def check_ff74d3ef57ae_37 : Rule :=
  ⟨"城市绿化补偿费的收缴标准和使用管理，", "按照国家、省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_ff74d3ef57ae_37 (e : Evidence) :
    review check_ff74d3ef57ae_37 e = .conforms ↔ aligned check_ff74d3ef57ae_37 e :=
  aligned_iff check_ff74d3ef57ae_37 e
example : tests check_ff74d3ef57ae_37 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第十七条（节选）　宗教活动场所可以按照国家有关规定接受境内外组织和个人的捐赠，用于与其宗旨相符的活动。
单类引用要求核对
-/
def check_674c77bc9eb8_17 : Rule :=
  ⟨"宗教活动场所可以", "按照国家有关规定", .national, none, "接受境内外组织和个人的捐赠，用于与其宗旨相符的活动"⟩
theorem rule_674c77bc9eb8_17 (e : Evidence) :
    review check_674c77bc9eb8_17 e = .conforms ↔ aligned check_674c77bc9eb8_17 e :=
  aligned_iff check_674c77bc9eb8_17 e
example : tests check_674c77bc9eb8_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第十八条（节选）　在宗教活动场所内，宗教活动场所管理组织可以按照国家有关规定经营销售宗教用品、宗教艺术品和合法出版的宗教书刊、宗教音像制品。
单类引用要求核对
-/
def check_674c77bc9eb8_18 : Rule :=
  ⟨"在宗教活动场所内，宗教活动场所管理组织可以", "按照国家有关规定", .national, none, "经营销售宗教用品、宗教艺术品和合法出版的宗教书刊、宗教音像制品"⟩
theorem rule_674c77bc9eb8_18 (e : Evidence) :
    review check_674c77bc9eb8_18 e = .conforms ↔ aligned check_674c77bc9eb8_18 e :=
  aligned_iff check_674c77bc9eb8_18 e
example : tests check_674c77bc9eb8_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第二十二条（节选）　境外组织和个人在宗教活动场所内拍摄电影、电视片和新闻采访等，按照国家有关规定办理。
单类引用要求核对
-/
def check_674c77bc9eb8_22 : Rule :=
  ⟨"境外组织和个人在宗教活动场所内拍摄电影、电视片和新闻采访等，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_674c77bc9eb8_22 (e : Evidence) :
    review check_674c77bc9eb8_22 e = .conforms ↔ aligned check_674c77bc9eb8_22 e :=
  aligned_iff check_674c77bc9eb8_22 e
example : tests check_674c77bc9eb8_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第二十三条（节选）　市和区（县、市）人民政府按照国家和省有关规定，设立慈善相关奖项，对在慈善事业发展中做出突出贡献的自然人、法人和非法人组织给予褒扬激励。
两类引用要求核对
-/
def check_f432637d663b_23 : Rule :=
  ⟨"市和区（县、市）人民政府", "按照国家和省有关规定", .national, (some .provincial), "设立慈善相关奖项，对在慈善事业发展中做出突出贡献的自然人、法人和非法人组织给予褒扬激励"⟩
theorem rule_f432637d663b_23 (e : Evidence) :
    review check_f432637d663b_23 e = .conforms ↔ aligned check_f432637d663b_23 e :=
  aligned_iff check_f432637d663b_23 e
example : tests check_f432637d663b_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第十七条（节选）　各级档案行政管理部门按照国家和省有关规定参加所辖范围内相关重点建设项目档案资料的检查验收。
两类引用要求核对
-/
def check_3cae32e0732e_17 : Rule :=
  ⟨"各级档案行政管理部门", "按照国家和省有关规定", .national, (some .provincial), "参加所辖范围内相关重点建设项目档案资料的检查验收"⟩
theorem rule_3cae32e0732e_17 (e : Evidence) :
    review check_3cae32e0732e_17 e = .conforms ↔ aligned check_3cae32e0732e_17 e :=
  aligned_iff check_3cae32e0732e_17 e
example : tests check_3cae32e0732e_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第三十七条（节选）　档案馆提供档案给单位和个人利用的，按照国家和本省的规定收取费用。
两类引用要求核对
-/
def check_3cae32e0732e_37 : Rule :=
  ⟨"档案馆提供档案给单位和个人利用的，", "按照国家和本省的规定", .national, (some .provincial), "收取费用"⟩
theorem rule_3cae32e0732e_37 (e : Evidence) :
    review check_3cae32e0732e_37 e = .conforms ↔ aligned check_3cae32e0732e_37 e :=
  aligned_iff check_3cae32e0732e_37 e
example : tests check_3cae32e0732e_37 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第二十二条（节选）　用水单位未经批准超计划用水的，实行超额加价收取水资源费、水费的办法，具体按照省的有关规定执行。
单类引用要求核对
-/
def check_684860845023_22 : Rule :=
  ⟨"用水单位未经批准超计划用水的，实行超额加价收取水资源费、水费的办法，具体", "按照省的有关规定", .provincial, none, "执行"⟩
theorem rule_684860845023_22 (e : Evidence) :
    review check_684860845023_22 e = .conforms ↔ aligned check_684860845023_22 e :=
  aligned_iff check_684860845023_22 e
example : tests check_684860845023_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第二十五条（节选）　社会信用主管部门可以根据国家有关规定，对相关信用主体开展公共信用综合评价，并按照有关规定向社会公开。
单类引用要求核对
-/
def check_ad1ef6f1b9bd_25 : Rule :=
  ⟨"社会信用主管部门可以", "根据国家有关规定", .national, none, "对相关信用主体开展公共信用综合评价，并按照有关规定向社会公开"⟩
theorem rule_ad1ef6f1b9bd_25 (e : Evidence) :
    review check_ad1ef6f1b9bd_25 e = .conforms ↔ aligned check_ad1ef6f1b9bd_25 e :=
  aligned_iff check_ad1ef6f1b9bd_25 e
example : tests check_ad1ef6f1b9bd_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第十三条（节选）　精神科医师和护士应当按照国家有关规定，取得执业证书后，方可从事相应的精神卫生服务。
单类引用要求核对
-/
def check_37398e1d1bef_13 : Rule :=
  ⟨"精神科医师和护士应当", "按照国家有关规定", .national, none, "取得执业证书后，方可从事相应的精神卫生服务"⟩
theorem rule_37398e1d1bef_13 (e : Evidence) :
    review check_37398e1d1bef_13 e = .conforms ↔ aligned check_37398e1d1bef_13 e :=
  aligned_iff check_37398e1d1bef_13 e
example : tests check_37398e1d1bef_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第二十四条（节选）　职业院校学生、教师在实习实践期间发生安全事故的，依照国家有关规定处理。
单类引用要求核对
-/
def check_e16403980e23_24 : Rule :=
  ⟨"职业院校学生、教师在实习实践期间发生安全事故的，", "依照国家有关规定", .national, none, "处理"⟩
theorem rule_e16403980e23_24 (e : Evidence) :
    review check_e16403980e23_24 e = .conforms ↔ aligned check_e16403980e23_24 e :=
  aligned_iff check_e16403980e23_24 e
example : tests check_e16403980e23_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第十五条（节选）　举办者应当按照国家、省规定，在场内显著位置建立检测室，并配置检测设备和相应检测人员。
两类引用要求核对
-/
def check_e4bc445c2a98_15 : Rule :=
  ⟨"举办者应当", "按照国家、省规定", .national, (some .provincial), "在场内显著位置建立检测室，并配置检测设备和相应检测人员"⟩
theorem rule_e4bc445c2a98_15 (e : Evidence) :
    review check_e4bc445c2a98_15 e = .conforms ↔ aligned check_e4bc445c2a98_15 e :=
  aligned_iff check_e4bc445c2a98_15 e
example : tests check_e4bc445c2a98_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文节选
第三条（节选）　保护区范围内涉及国家级自然保护区的，按照国家有关规定执行。
单类引用要求核对
-/
def check_a390109c28f6_3 : Rule :=
  ⟨"保护区范围内涉及国家级自然保护区的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_a390109c28f6_3 (e : Evidence) :
    review check_a390109c28f6_3 e = .conforms ↔ aligned check_a390109c28f6_3 e :=
  aligned_iff check_a390109c28f6_3 e
example : tests check_a390109c28f6_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第二十条（节选）　新区管委会依照法律、法规的规定，结合开发建设实际需求，制定和完善符合创新要求的公共资源交易体系。
两类引用要求核对
-/
def check_434b2668630b_20 : Rule :=
  ⟨"新区管委会", "依照法律、法规的规定", .laws, (some .regulations), "结合开发建设实际需求，制定和完善符合创新要求的公共资源交易体系"⟩
theorem rule_434b2668630b_20 (e : Evidence) :
    review check_434b2668630b_20 e = .conforms ↔ aligned check_434b2668630b_20 e :=
  aligned_iff check_434b2668630b_20 e
example : tests check_434b2668630b_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
