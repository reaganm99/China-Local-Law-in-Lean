import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第三条（节选）　人才市场活动应当坚持公开、平等、竞争、择优和诚实信用的原则，依照法律、法规的规定，实行单位自主用人，个人自主择业。
两类引用要求核对
-/
def check_e0cc60f4ad96_3 : Rule :=
  ⟨"人才市场活动应当坚持公开、平等、竞争、择优和诚实信用的原则，", "依照法律、法规的规定", .laws, (some .regulations), "实行单位自主用人，个人自主择业"⟩
theorem rule_e0cc60f4ad96_3 (e : Evidence) :
    review check_e0cc60f4ad96_3 e = .conforms ↔ aligned check_e0cc60f4ad96_3 e :=
  aligned_iff check_e0cc60f4ad96_3 e
example : tests check_e0cc60f4ad96_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第十八条（节选）　国外、境外组织在本省行政区域设立人才中介服务机构，提供人才中介服务的，按照国家有关规定办理。
单类引用要求核对
-/
def check_e0cc60f4ad96_18 : Rule :=
  ⟨"国外、境外组织在本省行政区域设立人才中介服务机构，提供人才中介服务的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_e0cc60f4ad96_18 (e : Evidence) :
    review check_e0cc60f4ad96_18 e = .conforms ↔ aligned check_e0cc60f4ad96_18 e :=
  aligned_iff check_e0cc60f4ad96_18 e
example : tests check_e0cc60f4ad96_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第一条（节选）　为了保障省人民代表大会代表（以下简称代表）依法行使提出议案的权利，做好代表议案工作，根据有关法律、法规的规定，结合本省实际，制定本办法。
两类引用要求核对
-/
def check_fdab52b8d9b8_1 : Rule :=
  ⟨"为了保障省人民代表大会代表（以下简称代表）依法行使提出议案的权利，做好代表议案工作，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本省实际，制定本办法"⟩
theorem rule_fdab52b8d9b8_1 (e : Evidence) :
    review check_fdab52b8d9b8_1 e = .conforms ↔ aligned check_fdab52b8d9b8_1 e :=
  aligned_iff check_fdab52b8d9b8_1 e
example : tests check_fdab52b8d9b8_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第十二条（节选）　常务委员会依照法律规定任免、决定任免、批准任免国家机关工作人员。
单类引用要求核对
-/
def check_091aa65d4696_12 : Rule :=
  ⟨"常务委员会", "依照法律规定", .laws, none, "任免、决定任免、批准任免国家机关工作人员"⟩
theorem rule_091aa65d4696_12 (e : Evidence) :
    review check_091aa65d4696_12 e = .conforms ↔ aligned check_091aa65d4696_12 e :=
  aligned_iff check_091aa65d4696_12 e
example : tests check_091aa65d4696_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第四十条（节选）　常务委员会组成人员的人选，省长、副省长的人选，省监察委员会主任、省高级人民法院院长和省人民检察院检察长的人选，由主席团或者代表依照有关法律规定提名。
单类引用要求核对
-/
def check_0e2a86c0d302_40 : Rule :=
  ⟨"常务委员会组成人员的人选，省长、副省长的人选，省监察委员会主任、省高级人民法院院长和省人民检察院检察长的人选，由主席团或者代表", "依照有关法律规定", .laws, none, "提名"⟩
theorem rule_0e2a86c0d302_40 (e : Evidence) :
    review check_0e2a86c0d302_40 e = .conforms ↔ aligned check_0e2a86c0d302_40 e :=
  aligned_iff check_0e2a86c0d302_40 e
example : tests check_0e2a86c0d302_40 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第三条（节选）　集体合同是企业职工一方与企业根据法律、法规的规定就劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利等事项签订的书面协议。
两类引用要求核对
-/
def check_ba35a0ef2261_3 : Rule :=
  ⟨"集体合同是企业职工一方与企业", "根据法律、法规的规定", .laws, (some .regulations), "就劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利等事项签订的书面协议"⟩
theorem rule_ba35a0ef2261_3 (e : Evidence) :
    review check_ba35a0ef2261_3 e = .conforms ↔ aligned check_ba35a0ef2261_3 e :=
  aligned_iff check_ba35a0ef2261_3 e
example : tests check_ba35a0ef2261_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第九条（节选）　集体协商是企业工会或职工推举的代表与企业代表，就签订集体合同或与劳动关系相关的事项，依据法律法规的有关规定进行商谈的行为。
两类引用要求核对
-/
def check_ba35a0ef2261_9 : Rule :=
  ⟨"集体协商是企业工会或职工推举的代表与企业代表，就签订集体合同或与劳动关系相关的事项，", "依据法律法规的有关规定", .laws, (some .regulations), "进行商谈的行为"⟩
theorem rule_ba35a0ef2261_9 (e : Evidence) :
    review check_ba35a0ef2261_9 e = .conforms ↔ aligned check_ba35a0ef2261_9 e :=
  aligned_iff check_ba35a0ef2261_9 e
example : tests check_ba35a0ef2261_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第十九条（节选）　劳动行政部门收到集体合同文本后，应依据法律、法规的规定，对集体协商双方代表资格、集体协商程序、集体合同内容进行审核。
两类引用要求核对
-/
def check_ba35a0ef2261_19 : Rule :=
  ⟨"劳动行政部门收到集体合同文本后，应", "依据法律、法规的规定", .laws, (some .regulations), "对集体协商双方代表资格、集体协商程序、集体合同内容进行审核"⟩
theorem rule_ba35a0ef2261_19 (e : Evidence) :
    review check_ba35a0ef2261_19 e = .conforms ↔ aligned check_ba35a0ef2261_19 e :=
  aligned_iff check_ba35a0ef2261_19 e
example : tests check_ba35a0ef2261_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第十条（节选）　对在体育事业发展中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_87760d182a8a_10 : Rule :=
  ⟨"对在体育事业发展中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_87760d182a8a_10 (e : Evidence) :
    review check_87760d182a8a_10 e = .conforms ↔ aligned check_87760d182a8a_10 e :=
  aligned_iff check_87760d182a8a_10 e
example : tests check_87760d182a8a_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第十一条（节选）　居民住宅区应当按照国家规定配套建设体育设施，并与主体工程同时设计、同时施工、同时投入使用。
单类引用要求核对
-/
def check_abbdf6758f1d_11 : Rule :=
  ⟨"居民住宅区应当", "按照国家规定", .national, none, "配套建设体育设施，并与主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_abbdf6758f1d_11 (e : Evidence) :
    review check_abbdf6758f1d_11 e = .conforms ↔ aligned check_abbdf6758f1d_11 e :=
  aligned_iff check_abbdf6758f1d_11 e
example : tests check_abbdf6758f1d_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第二十三条（节选）　符合条件的从事电子信息产品制造、软件开发、信息服务的企业，按照国家和省有关规定，享受税收减免、投资融资、土地使用、政府采购、人才培养等方面的优惠政策。
两类引用要求核对
-/
def check_5116096802ad_23 : Rule :=
  ⟨"符合条件的从事电子信息产品制造、软件开发、信息服务的企业，", "按照国家和省有关规定", .national, (some .provincial), "享受税收减免、投资融资、土地使用、政府采购、人才培养等方面的优惠政策"⟩
theorem rule_5116096802ad_23 (e : Evidence) :
    review check_5116096802ad_23 e = .conforms ↔ aligned check_5116096802ad_23 e :=
  aligned_iff check_5116096802ad_23 e
example : tests check_5116096802ad_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第九条（节选）　对在公共图书馆事业发展中作出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_64d1420e8d2b_9 : Rule :=
  ⟨"对在公共图书馆事业发展中作出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_64d1420e8d2b_9 (e : Evidence) :
    review check_64d1420e8d2b_9 e = .conforms ↔ aligned check_64d1420e8d2b_9 e :=
  aligned_iff check_64d1420e8d2b_9 e
example : tests check_64d1420e8d2b_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第三十一条（节选）　从事农业机械的科研开发和制造、批发和零售以及农业机械生产作业服务的收入，按照国家规定给予税收优惠。
单类引用要求核对
-/
def check_b56e1dea9421_31 : Rule :=
  ⟨"从事农业机械的科研开发和制造、批发和零售以及农业机械生产作业服务的收入，", "按照国家规定", .national, none, "给予税收优惠"⟩
theorem rule_b56e1dea9421_31 (e : Evidence) :
    review check_b56e1dea9421_31 e = .conforms ↔ aligned check_b56e1dea9421_31 e :=
  aligned_iff check_b56e1dea9421_31 e
example : tests check_b56e1dea9421_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第九条（节选）　农民专业合作社应当按照国家有关规定，向县级农业农村主管部门提供相应资料。
单类引用要求核对
-/
def check_ea300d78147b_9 : Rule :=
  ⟨"农民专业合作社应当", "按照国家有关规定", .national, none, "向县级农业农村主管部门提供相应资料"⟩
theorem rule_ea300d78147b_9 (e : Evidence) :
    review check_ea300d78147b_9 e = .conforms ↔ aligned check_ea300d78147b_9 e :=
  aligned_iff check_ea300d78147b_9 e
example : tests check_ea300d78147b_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第九条（节选）　国家历史文化名城，中国历史文化名镇、名村和街区的申报、批准以及直接确定的条件与程序，依照国家有关规定执行。
单类引用要求核对
-/
def check_19d203796cb7_9 : Rule :=
  ⟨"国家历史文化名城，中国历史文化名镇、名村和街区的申报、批准以及直接确定的条件与程序，", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_19d203796cb7_9 (e : Evidence) :
    review check_19d203796cb7_9 e = .conforms ↔ aligned check_19d203796cb7_9 e :=
  aligned_iff check_19d203796cb7_9 e
example : tests check_19d203796cb7_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第十八条（节选）　传统村落的申报按照国家有关规定执行。
单类引用要求核对
-/
def check_19d203796cb7_18 : Rule :=
  ⟨"传统村落的申报", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_19d203796cb7_18 (e : Evidence) :
    review check_19d203796cb7_18 e = .conforms ↔ aligned check_19d203796cb7_18 e :=
  aligned_iff check_19d203796cb7_18 e
example : tests check_19d203796cb7_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第二十九条（节选）　土地整治形成的新增耕地指标，由国土资源主管部门纳入新增耕地指标储备库，并按照国家有关规定管理。
单类引用要求核对
-/
def check_eda67111f45a_29 : Rule :=
  ⟨"土地整治形成的新增耕地指标，由国土资源主管部门纳入新增耕地指标储备库，并", "按照国家有关规定", .national, none, "管理"⟩
theorem rule_eda67111f45a_29 (e : Evidence) :
    review check_eda67111f45a_29 e = .conforms ↔ aligned check_eda67111f45a_29 e :=
  aligned_iff check_eda67111f45a_29 e
example : tests check_eda67111f45a_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第十五条（节选）　商品房预售人应当按照国家有关规定，将预售合同报商品房所在地市、县（市）人民政府建设行政主管部门、土地行政主管部门登记备案。
单类引用要求核对
-/
def check_f9c337ff9d6b_15 : Rule :=
  ⟨"商品房预售人应当", "按照国家有关规定", .national, none, "将预售合同报商品房所在地市、县（市）人民政府建设行政主管部门、土地行政主管部门登记备案"⟩
theorem rule_f9c337ff9d6b_15 (e : Evidence) :
    review check_f9c337ff9d6b_15 e = .conforms ↔ aligned check_f9c337ff9d6b_15 e :=
  aligned_iff check_f9c337ff9d6b_15 e
example : tests check_f9c337ff9d6b_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第十八条（节选）　经济适用住房的销售，按照国家有关规定执行。
单类引用要求核对
-/
def check_f9c337ff9d6b_18 : Rule :=
  ⟨"经济适用住房的销售，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_f9c337ff9d6b_18 (e : Evidence) :
    review check_f9c337ff9d6b_18 e = .conforms ↔ aligned check_f9c337ff9d6b_18 e :=
  aligned_iff check_f9c337ff9d6b_18 e
example : tests check_f9c337ff9d6b_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第四十一条（节选）　房地产中介服务从业人员，应当依照国家有关规定，取得相应的从业资格证书，并申请注册后，方可在资格证书许可的范围内从事中介服务活动。
单类引用要求核对
-/
def check_f9c337ff9d6b_41 : Rule :=
  ⟨"房地产中介服务从业人员，应当", "依照国家有关规定", .national, none, "取得相应的从业资格证书，并申请注册后，方可在资格证书许可的范围内从事中介服务活动"⟩
theorem rule_f9c337ff9d6b_41 (e : Evidence) :
    review check_f9c337ff9d6b_41 e = .conforms ↔ aligned check_f9c337ff9d6b_41 e :=
  aligned_iff check_f9c337ff9d6b_41 e
example : tests check_f9c337ff9d6b_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第十二条（节选）　在寺观教堂内修建大型露天宗教造像的，按照国家有关规定办理。
单类引用要求核对
-/
def check_3db002981768_12 : Rule :=
  ⟨"在寺观教堂内修建大型露天宗教造像的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_3db002981768_12 (e : Evidence) :
    review check_3db002981768_12 e = .conforms ↔ aligned check_3db002981768_12 e :=
  aligned_iff check_3db002981768_12 e
example : tests check_3db002981768_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第六十条（节选）　促进义务教育均衡发展的具体办法，由省人民政府根据国家有关规定制定。
单类引用要求核对
-/
def check_2a9cad52974b_60 : Rule :=
  ⟨"促进义务教育均衡发展的具体办法，由省人民政府", "根据国家有关规定", .national, none, "制定"⟩
theorem rule_2a9cad52974b_60 (e : Evidence) :
    review check_2a9cad52974b_60 e = .conforms ↔ aligned check_2a9cad52974b_60 e :=
  aligned_iff check_2a9cad52974b_60 e
example : tests check_2a9cad52974b_60 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第三十二条（节选）　从事农业技术推广服务的单位或者个人，按照国家规定享受信贷、税收等方面的优惠。
单类引用要求核对
-/
def check_fee73ff7866d_32 : Rule :=
  ⟨"从事农业技术推广服务的单位或者个人，", "按照国家规定", .national, none, "享受信贷、税收等方面的优惠"⟩
theorem rule_fee73ff7866d_32 (e : Evidence) :
    review check_fee73ff7866d_32 e = .conforms ↔ aligned check_fee73ff7866d_32 e :=
  aligned_iff check_fee73ff7866d_32 e
example : tests check_fee73ff7866d_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第十四条（节选）　对保障妇女合法权益成绩显著的组织和个人，按照国家和省有关规定给予表彰奖励。
两类引用要求核对
-/
def check_fac3b17b4d69_14 : Rule :=
  ⟨"对保障妇女合法权益成绩显著的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰奖励"⟩
theorem rule_fac3b17b4d69_14 (e : Evidence) :
    review check_fac3b17b4d69_14 e = .conforms ↔ aligned check_fac3b17b4d69_14 e :=
  aligned_iff check_fac3b17b4d69_14 e
example : tests check_fac3b17b4d69_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第五条（节选）　工会依照法律规定，通过职工代表大会、职工大会或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督。
单类引用要求核对
-/
def check_d71271ee31c6_5 : Rule :=
  ⟨"工会", "依照法律规定", .laws, none, "通过职工代表大会、职工大会或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督"⟩
theorem rule_d71271ee31c6_5 (e : Evidence) :
    review check_d71271ee31c6_5 e = .conforms ↔ aligned check_d71271ee31c6_5 e :=
  aligned_iff check_d71271ee31c6_5 e
example : tests check_d71271ee31c6_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第五条（节选）　学校及其他教育机构根据国家和本省的有关规定，自主进行教师管理工作。
两类引用要求核对
-/
def check_5f6d882f3b18_5 : Rule :=
  ⟨"学校及其他教育机构", "根据国家和本省的有关规定", .national, (some .provincial), "自主进行教师管理工作"⟩
theorem rule_5f6d882f3b18_5 (e : Evidence) :
    review check_5f6d882f3b18_5 e = .conforms ↔ aligned check_5f6d882f3b18_5 e :=
  aligned_iff check_5f6d882f3b18_5 e
example : tests check_5f6d882f3b18_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第二十三条（节选）　国家补助、集体支付工资的中小学教师因老、弱、病、残，经县级教育行政部门批准离岗的按照本省的规定给予适当补助。
单类引用要求核对
-/
def check_5f6d882f3b18_23 : Rule :=
  ⟨"国家补助、集体支付工资的中小学教师因老、弱、病、残，经县级教育行政部门批准离岗的", "按照本省的规定", .provincial, none, "给予适当补助"⟩
theorem rule_5f6d882f3b18_23 (e : Evidence) :
    review check_5f6d882f3b18_23 e = .conforms ↔ aligned check_5f6d882f3b18_23 e :=
  aligned_iff check_5f6d882f3b18_23 e
example : tests check_5f6d882f3b18_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第二十四条（节选）　省教育行政部门依照国家有关规定，制定教师考核标准和办法。
单类引用要求核对
-/
def check_5f6d882f3b18_24 : Rule :=
  ⟨"省教育行政部门", "依照国家有关规定", .national, none, "制定教师考核标准和办法"⟩
theorem rule_5f6d882f3b18_24 (e : Evidence) :
    review check_5f6d882f3b18_24 e = .conforms ↔ aligned check_5f6d882f3b18_24 e :=
  aligned_iff check_5f6d882f3b18_24 e
example : tests check_5f6d882f3b18_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第二十五条（节选）　对在教育教学工作中成绩优异、贡献突出的教师，依照国家和本省有关规定，由各级人民政府及其有关部门或学校予以表彰奖励。
两类引用要求核对
-/
def check_5f6d882f3b18_25 : Rule :=
  ⟨"对在教育教学工作中成绩优异、贡献突出的教师，", "依照国家和本省有关规定", .national, (some .provincial), "由各级人民政府及其有关部门或学校予以表彰奖励"⟩
theorem rule_5f6d882f3b18_25 (e : Evidence) :
    review check_5f6d882f3b18_25 e = .conforms ↔ aligned check_5f6d882f3b18_25 e :=
  aligned_iff check_5f6d882f3b18_25 e
example : tests check_5f6d882f3b18_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第二十一条（节选）　对国家和省规定的野生动植物的保护和管理，依照有关法律法规的规定执行。
两类引用要求核对
-/
def check_06e6f8ea9e51_21 : Rule :=
  ⟨"对国家和省规定的野生动植物的保护和管理，", "依照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_06e6f8ea9e51_21 (e : Evidence) :
    review check_06e6f8ea9e51_21 e = .conforms ↔ aligned check_06e6f8ea9e51_21 e :=
  aligned_iff check_06e6f8ea9e51_21 e
example : tests check_06e6f8ea9e51_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第二十四条（节选）　出版发行科普类图书、期刊、报纸、音像制品以及电子出版物，依照国家有关规定享受优惠。
单类引用要求核对
-/
def check_af2c12cd3728_24 : Rule :=
  ⟨"出版发行科普类图书、期刊、报纸、音像制品以及电子出版物，", "依照国家有关规定", .national, none, "享受优惠"⟩
theorem rule_af2c12cd3728_24 (e : Evidence) :
    review check_af2c12cd3728_24 e = .conforms ↔ aligned check_af2c12cd3728_24 e :=
  aligned_iff check_af2c12cd3728_24 e
example : tests check_af2c12cd3728_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第十三条（节选）　县级以上人民政府和有关部门按照国家和省有关规定，做好职业技能竞赛获奖选手表彰奖励、升学、职业技能等级晋升等激励工作。
两类引用要求核对
-/
def check_aece02b685da_13 : Rule :=
  ⟨"县级以上人民政府和有关部门", "按照国家和省有关规定", .national, (some .provincial), "做好职业技能竞赛获奖选手表彰奖励、升学、职业技能等级晋升等激励工作"⟩
theorem rule_aece02b685da_13 (e : Evidence) :
    review check_aece02b685da_13 e = .conforms ↔ aligned check_aece02b685da_13 e :=
  aligned_iff check_aece02b685da_13 e
example : tests check_aece02b685da_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第九条（节选）　根据国家有关规定，各级财政部门应安排野生动物保护管理工作所需经费。
单类引用要求核对
-/
def check_d9f667b498b0_9 : Rule :=
  ⟨"", "根据国家有关规定", .national, none, "各级财政部门应安排野生动物保护管理工作所需经费"⟩
theorem rule_d9f667b498b0_9 (e : Evidence) :
    review check_d9f667b498b0_9 e = .conforms ↔ aligned check_d9f667b498b0_9 e :=
  aligned_iff check_d9f667b498b0_9 e
example : tests check_d9f667b498b0_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第十六条（节选）　根据国家有关规定，每十年组织一次野生动物及其栖息地普查，建立资源档案，并编制保护发展野生动物及其栖息地的方案。
单类引用要求核对
-/
def check_d9f667b498b0_16 : Rule :=
  ⟨"", "根据国家有关规定", .national, none, "每十年组织一次野生动物及其栖息地普查，建立资源档案，并编制保护发展野生动物及其栖息地的方案"⟩
theorem rule_d9f667b498b0_16 (e : Evidence) :
    review check_d9f667b498b0_16 e = .conforms ↔ aligned check_d9f667b498b0_16 e :=
  aligned_iff check_d9f667b498b0_16 e
example : tests check_d9f667b498b0_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省小杂粮保护促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
原文节选
第三十二条（节选）　从事小杂粮烘干、储藏、脱壳、去杂、磨制、包装等初加工的，按照国家规定执行农业生产用水、用电价格。
单类引用要求核对
-/
def check_8ff6659734f8_32 : Rule :=
  ⟨"从事小杂粮烘干、储藏、脱壳、去杂、磨制、包装等初加工的，", "按照国家规定", .national, none, "执行农业生产用水、用电价格"⟩
theorem rule_8ff6659734f8_32 (e : Evidence) :
    review check_8ff6659734f8_32 e = .conforms ↔ aligned check_8ff6659734f8_32 e :=
  aligned_iff check_8ff6659734f8_32 e
example : tests check_8ff6659734f8_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第十一条（节选）　依法必须招标的建设工程的具体范围、规模标准，按照国家有关规定执行。
单类引用要求核对
-/
def check_b7b396a2af4b_11 : Rule :=
  ⟨"依法必须招标的建设工程的具体范围、规模标准，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_b7b396a2af4b_11 (e : Evidence) :
    review check_b7b396a2af4b_11 e = .conforms ↔ aligned check_b7b396a2af4b_11 e :=
  aligned_iff check_b7b396a2af4b_11 e
example : tests check_b7b396a2af4b_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第十九条（节选）　依法必须实施监理的建设工程，应当按照法律、行政法规的规定实施监理；
两类引用要求核对
-/
def check_b7b396a2af4b_19 : Rule :=
  ⟨"依法必须实施监理的建设工程，应当", "按照法律、行政法规的规定", .laws, (some .administrative), "实施监理"⟩
theorem rule_b7b396a2af4b_19 (e : Evidence) :
    review check_b7b396a2af4b_19 e = .conforms ↔ aligned check_b7b396a2af4b_19 e :=
  aligned_iff check_b7b396a2af4b_19 e
example : tests check_b7b396a2af4b_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第二十一条（节选）　建设工程勘察费、设计费应当依照国家和省有关规定，由发包单位和承包单位在合同中约定。
两类引用要求核对
-/
def check_b38087747f40_21 : Rule :=
  ⟨"建设工程勘察费、设计费应当", "依照国家和省有关规定", .national, (some .provincial), "由发包单位和承包单位在合同中约定"⟩
theorem rule_b38087747f40_21 (e : Evidence) :
    review check_b38087747f40_21 e = .conforms ↔ aligned check_b38087747f40_21 e :=
  aligned_iff check_b38087747f40_21 e
example : tests check_b38087747f40_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第三十三条（节选）　女兵和直招军士的征集办法，按照国家有关规定执行。
单类引用要求核对
-/
def check_a825328a09d5_33 : Rule :=
  ⟨"女兵和直招军士的征集办法，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_a825328a09d5_33 (e : Evidence) :
    review check_a825328a09d5_33 e = .conforms ↔ aligned check_a825328a09d5_33 e :=
  aligned_iff check_a825328a09d5_33 e
example : tests check_a825328a09d5_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第二十四条（节选）　达到一定评估等级的慈善组织以及有良好捐赠记录、在扶贫济困等领域有突出贡献的捐赠人，按照国家有关规定适用守信联合激励措施。
单类引用要求核对
-/
def check_62dfd32adbe0_24 : Rule :=
  ⟨"达到一定评估等级的慈善组织以及有良好捐赠记录、在扶贫济困等领域有突出贡献的捐赠人，", "按照国家有关规定", .national, none, "适用守信联合激励措施"⟩
theorem rule_62dfd32adbe0_24 (e : Evidence) :
    review check_62dfd32adbe0_24 e = .conforms ↔ aligned check_62dfd32adbe0_24 e :=
  aligned_iff check_62dfd32adbe0_24 e
example : tests check_62dfd32adbe0_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第二十三条（节选）　新建、改建、扩建旅游景区、景点项目和旅游设施，应当征求旅游管理部门的书面意见，并依照国家和本省有关规定报批。
两类引用要求核对
-/
def check_d1eefdaebe9d_23 : Rule :=
  ⟨"新建、改建、扩建旅游景区、景点项目和旅游设施，应当征求旅游管理部门的书面意见，并", "依照国家和本省有关规定", .national, (some .provincial), "报批"⟩
theorem rule_d1eefdaebe9d_23 (e : Evidence) :
    review check_d1eefdaebe9d_23 e = .conforms ↔ aligned check_d1eefdaebe9d_23 e :=
  aligned_iff check_d1eefdaebe9d_23 e
example : tests check_d1eefdaebe9d_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第六条（节选）　县级以上人民政府对保护未成年人有显著成绩的组织和个人，按照国家和省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_cb49d8ffcad8_6 : Rule :=
  ⟨"县级以上人民政府对保护未成年人有显著成绩的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_cb49d8ffcad8_6 (e : Evidence) :
    review check_cb49d8ffcad8_6 e = .conforms ↔ aligned check_cb49d8ffcad8_6 e :=
  aligned_iff check_cb49d8ffcad8_6 e
example : tests check_cb49d8ffcad8_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第二条（节选）　工会的财产、经费和国家拨付给工会的不动产的使用和管理，按照相关法律规定执行。
单类引用要求核对
-/
def check_4f43aa8b1966_2 : Rule :=
  ⟨"工会的财产、经费和国家拨付给工会的不动产的使用和管理，", "按照相关法律规定", .laws, none, "执行"⟩
theorem rule_4f43aa8b1966_2 (e : Evidence) :
    review check_4f43aa8b1966_2 e = .conforms ↔ aligned check_4f43aa8b1966_2 e :=
  aligned_iff check_4f43aa8b1966_2 e
example : tests check_4f43aa8b1966_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第十九条（节选）　档案馆应当建立健全档案开放工作制度，并按照国家规定，通过其网站或者其他方式定期公布开放档案的目录。
单类引用要求核对
-/
def check_41982529919a_19 : Rule :=
  ⟨"档案馆应当建立健全档案开放工作制度，并", "按照国家规定", .national, none, "通过其网站或者其他方式定期公布开放档案的目录"⟩
theorem rule_41982529919a_19 (e : Evidence) :
    review check_41982529919a_19 e = .conforms ↔ aligned check_41982529919a_19 e :=
  aligned_iff check_41982529919a_19 e
example : tests check_41982529919a_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第九条（节选）　对在法律援助工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_5b0efa5aada2_9 : Rule :=
  ⟨"对在法律援助工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_5b0efa5aada2_9 (e : Evidence) :
    review check_5b0efa5aada2_9 e = .conforms ↔ aligned check_5b0efa5aada2_9 e :=
  aligned_iff check_5b0efa5aada2_9 e
example : tests check_5b0efa5aada2_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第三十八条（节选）　县级以上人民政府司法行政部门依照国家和省有关规定建立法律援助申请人信用档案，及时记录、归集相关信用信息，并共享至信用信息共享平台。
两类引用要求核对
-/
def check_5b0efa5aada2_38 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "依照国家和省有关规定", .national, (some .provincial), "建立法律援助申请人信用档案，及时记录、归集相关信用信息，并共享至信用信息共享平台"⟩
theorem rule_5b0efa5aada2_38 (e : Evidence) :
    review check_5b0efa5aada2_38 e = .conforms ↔ aligned check_5b0efa5aada2_38 e :=
  aligned_iff check_5b0efa5aada2_38 e
example : tests check_5b0efa5aada2_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第六条（节选）　县级以上人民政府对在消费者权益保护工作中做出突出贡献的组织和个人按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_1e40c6ff9d63_6 : Rule :=
  ⟨"县级以上人民政府对在消费者权益保护工作中做出突出贡献的组织和个人", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_1e40c6ff9d63_6 (e : Evidence) :
    review check_1e40c6ff9d63_6 e = .conforms ↔ aligned check_1e40c6ff9d63_6 e :=
  aligned_iff check_1e40c6ff9d63_6 e
example : tests check_1e40c6ff9d63_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第四十八条（节选）　电梯运行维护费、停车服务管理费由业主与物业服务企业按照国家和本省有关规定，在物业服务合同中约定收费标准和服务内容。
两类引用要求核对
-/
def check_17b1f4937134_48 : Rule :=
  ⟨"电梯运行维护费、停车服务管理费由业主与物业服务企业", "按照国家和本省有关规定", .national, (some .provincial), "在物业服务合同中约定收费标准和服务内容"⟩
theorem rule_17b1f4937134_48 (e : Evidence) :
    review check_17b1f4937134_48 e = .conforms ↔ aligned check_17b1f4937134_48 e :=
  aligned_iff check_17b1f4937134_48 e
example : tests check_17b1f4937134_48 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第二十一条（节选）　申请在已取得采矿权的国有矿山企业矿区范围内开采边缘零星资源，必须经原采矿权人同意并经其上级主管部门批准，依照国家有关规定办理采矿权转让、变更登记手续。
单类引用要求核对
-/
def check_d758c040305c_21 : Rule :=
  ⟨"申请在已取得采矿权的国有矿山企业矿区范围内开采边缘零星资源，必须经原采矿权人同意并经其上级主管部门批准，", "依照国家有关规定", .national, none, "办理采矿权转让、变更登记手续"⟩
theorem rule_d758c040305c_21 (e : Evidence) :
    review check_d758c040305c_21 e = .conforms ↔ aligned check_d758c040305c_21 e :=
  aligned_iff check_d758c040305c_21 e
example : tests check_d758c040305c_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第三十二条（节选）　矿山企业在矿区范围内的水体、建筑物和交通要道下采矿，必须严格按照国家规定采取保护措施。
单类引用要求核对
-/
def check_d758c040305c_32 : Rule :=
  ⟨"矿山企业在矿区范围内的水体、建筑物和交通要道下采矿，必须严格", "按照国家规定", .national, none, "采取保护措施"⟩
theorem rule_d758c040305c_32 (e : Evidence) :
    review check_d758c040305c_32 e = .conforms ↔ aligned check_d758c040305c_32 e :=
  aligned_iff check_d758c040305c_32 e
example : tests check_d758c040305c_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文节选
第二十条（节选）　县级以上人民政府按照国家和省有关规定，对在禁牧、轮牧、休牧工作中做出显著成绩的组织和个人给予表彰、奖励。
两类引用要求核对
-/
def check_7b8bf3112d48_20 : Rule :=
  ⟨"县级以上人民政府", "按照国家和省有关规定", .national, (some .provincial), "对在禁牧、轮牧、休牧工作中做出显著成绩的组织和个人给予表彰、奖励"⟩
theorem rule_7b8bf3112d48_20 (e : Evidence) :
    review check_7b8bf3112d48_20 e = .conforms ↔ aligned check_7b8bf3112d48_20 e :=
  aligned_iff check_7b8bf3112d48_20 e
example : tests check_7b8bf3112d48_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第三条（节选）　突发事件的等级和分级标准按照国家有关规定执行。
单类引用要求核对
-/
def check_3b529a425401_3 : Rule :=
  ⟨"突发事件的等级和分级标准", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_3b529a425401_3 (e : Evidence) :
    review check_3b529a425401_3 e = .conforms ↔ aligned check_3b529a425401_3 e :=
  aligned_iff check_3b529a425401_3 e
example : tests check_3b529a425401_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第二十三条（节选）　涉密计算机信息系统的安全保护工作，依照国家有关规定执行。
单类引用要求核对
-/
def check_8412fa87a1a9_23 : Rule :=
  ⟨"涉密计算机信息系统的安全保护工作，", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_8412fa87a1a9_23 (e : Evidence) :
    review check_8412fa87a1a9_23 e = .conforms ↔ aligned check_8412fa87a1a9_23 e :=
  aligned_iff check_8412fa87a1a9_23 e
example : tests check_8412fa87a1a9_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第四条（节选）　县级以上人民政府有关主管部门依照法律、法规规定，对本系统计量工作实施监督管理。
两类引用要求核对
-/
def check_e2127be64680_4 : Rule :=
  ⟨"县级以上人民政府有关主管部门", "依照法律、法规规定", .laws, (some .regulations), "对本系统计量工作实施监督管理"⟩
theorem rule_e2127be64680_4 (e : Evidence) :
    review check_e2127be64680_4 e = .conforms ↔ aligned check_e2127be64680_4 e :=
  aligned_iff check_e2127be64680_4 e
example : tests check_e2127be64680_4 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第十九条（节选）　出口商品按照国家有关规定执行。
单类引用要求核对
-/
def check_e2127be64680_19 : Rule :=
  ⟨"出口商品", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_e2127be64680_19 (e : Evidence) :
    review check_e2127be64680_19 e = .conforms ↔ aligned check_e2127be64680_19 e :=
  aligned_iff check_e2127be64680_19 e
example : tests check_e2127be64680_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第二十条（节选）　地震重点监视防御区的市、县人民政府应按照国家和省有关规定，开展地震小区划工作。
两类引用要求核对
-/
def check_b45f786b6136_20 : Rule :=
  ⟨"地震重点监视防御区的市、县人民政府应", "按照国家和省有关规定", .national, (some .provincial), "开展地震小区划工作"⟩
theorem rule_b45f786b6136_20 (e : Evidence) :
    review check_b45f786b6136_20 e = .conforms ↔ aligned check_b45f786b6136_20 e :=
  aligned_iff check_b45f786b6136_20 e
example : tests check_b45f786b6136_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第八条（节选）　对在非物质文化遗产保护工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_44f8e6b58630_8 : Rule :=
  ⟨"对在非物质文化遗产保护工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_44f8e6b58630_8 (e : Evidence) :
    review check_44f8e6b58630_8 e = .conforms ↔ aligned check_44f8e6b58630_8 e :=
  aligned_iff check_44f8e6b58630_8 e
example : tests check_44f8e6b58630_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第十五条（节选）　县级以上人民政府文化和旅游主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，按照国家和省有关规定认定代表性传承人、代表性传承团体（群体）。
两类引用要求核对
-/
def check_44f8e6b58630_15 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，", "按照国家和省有关规定", .national, (some .provincial), "认定代表性传承人、代表性传承团体（群体）"⟩
theorem rule_44f8e6b58630_15 (e : Evidence) :
    review check_44f8e6b58630_15 e = .conforms ↔ aligned check_44f8e6b58630_15 e :=
  aligned_iff check_44f8e6b58630_15 e
example : tests check_44f8e6b58630_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第五条（节选）　设区的市、县（市、区）人民政府建设行政主管部门，依照有关法律、法规的规定，负责本行政区域内风景名胜区的相关工作。
两类引用要求核对
-/
def check_3b799e172a21_5 : Rule :=
  ⟨"设区的市、县（市、区）人民政府建设行政主管部门，", "依照有关法律、法规的规定", .laws, (some .regulations), "负责本行政区域内风景名胜区的相关工作"⟩
theorem rule_3b799e172a21_5 (e : Evidence) :
    review check_3b799e172a21_5 e = .conforms ↔ aligned check_3b799e172a21_5 e :=
  aligned_iff check_3b799e172a21_5 e
example : tests check_3b799e172a21_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第十八条（节选）　高速公路的收费年限、收费标准按照国家有关规定确定。
单类引用要求核对
-/
def check_bc3d1024eb4a_18 : Rule :=
  ⟨"高速公路的收费年限、收费标准", "按照国家有关规定", .national, none, "确定"⟩
theorem rule_bc3d1024eb4a_18 (e : Evidence) :
    review check_bc3d1024eb4a_18 e = .conforms ↔ aligned check_bc3d1024eb4a_18 e :=
  aligned_iff check_bc3d1024eb4a_18 e
example : tests check_bc3d1024eb4a_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第六条（节选）　县级以上人民政府按照国家有关规定，在本行政区域组织实施水资源刚性约束制度。
单类引用要求核对
-/
def check_e0ce3311300c_6 : Rule :=
  ⟨"县级以上人民政府", "按照国家有关规定", .national, none, "在本行政区域组织实施水资源刚性约束制度"⟩
theorem rule_e0ce3311300c_6 (e : Evidence) :
    review check_e0ce3311300c_6 e = .conforms ↔ aligned check_e0ce3311300c_6 e :=
  aligned_iff check_e0ce3311300c_6 e
example : tests check_e0ce3311300c_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
