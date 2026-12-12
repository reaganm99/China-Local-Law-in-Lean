import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第五十四条（节选）　国家对自贸试验区深化改革创新的政策措施有新规定的，自贸试验区应当按照国家规定及时调整落实。
单类引用要求核对
-/
def check_13bb0ee18277_54 : Rule :=
  ⟨"国家对自贸试验区深化改革创新的政策措施有新规定的，自贸试验区应当", "按照国家规定", .national, none, "及时调整落实"⟩
theorem rule_13bb0ee18277_54 (e : Evidence) :
    review check_13bb0ee18277_54 e = .conforms ↔ aligned check_13bb0ee18277_54 e :=
  aligned_iff check_13bb0ee18277_54 e
example : tests check_13bb0ee18277_54 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第八条（节选）　建立产品质量奖励制度，按照国家和本市有关规定对产品质量管理先进、产品质量达到国际先进水平和为产品质量检验检测技术研究作出突出贡献的单位和个人，给予奖励。
两类引用要求核对
-/
def check_0dd2d8b7571c_8 : Rule :=
  ⟨"建立产品质量奖励制度，", "按照国家和本市有关规定", .national, (some .municipal), "对产品质量管理先进、产品质量达到国际先进水平和为产品质量检验检测技术研究作出突出贡献的单位和个人，给予奖励"⟩
theorem rule_0dd2d8b7571c_8 (e : Evidence) :
    review check_0dd2d8b7571c_8 e = .conforms ↔ aligned check_0dd2d8b7571c_8 e :=
  aligned_iff check_0dd2d8b7571c_8 e
example : tests check_0dd2d8b7571c_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第五条（节选）　各行业主管部门要结合产业结构调整和产品结构调整，促进科技成果转化，并根据国家有关规定公布限制使用或淘汰的落后技术及产品。
单类引用要求核对
-/
def check_a891e7501187_5 : Rule :=
  ⟨"各行业主管部门要结合产业结构调整和产品结构调整，促进科技成果转化，并", "根据国家有关规定", .national, none, "公布限制使用或淘汰的落后技术及产品"⟩
theorem rule_a891e7501187_5 (e : Evidence) :
    review check_a891e7501187_5 e = .conforms ↔ aligned check_a891e7501187_5 e :=
  aligned_iff check_a891e7501187_5 e
example : tests check_a891e7501187_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第十四条（节选）　公路养护工程程序按照国家和本市规定执行。
两类引用要求核对
-/
def check_bd6e978d743a_14 : Rule :=
  ⟨"公路养护工程程序", "按照国家和本市规定", .national, (some .municipal), "执行"⟩
theorem rule_bd6e978d743a_14 (e : Evidence) :
    review check_bd6e978d743a_14 e = .conforms ↔ aligned check_bd6e978d743a_14 e :=
  aligned_iff check_bd6e978d743a_14 e
example : tests check_bd6e978d743a_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第三十五条（节选）　从事农业机械科研开发、制造以及农业机械生产作业服务等活动的，按照国家规定给予税收优惠。
单类引用要求核对
-/
def check_546193f402a3_35 : Rule :=
  ⟨"从事农业机械科研开发、制造以及农业机械生产作业服务等活动的，", "按照国家规定", .national, none, "给予税收优惠"⟩
theorem rule_546193f402a3_35 (e : Evidence) :
    review check_546193f402a3_35 e = .conforms ↔ aligned check_546193f402a3_35 e :=
  aligned_iff check_546193f402a3_35 e
example : tests check_546193f402a3_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文节选
第三十八条（节选）　对在动物疫病预防、控制、净化、消灭过程中强制扑杀的动物、销毁的动物产品和相关物品，市、区县（自治县）人民政府按照国家有关规定给予补偿。
单类引用要求核对
-/
def check_366746c519ba_38 : Rule :=
  ⟨"对在动物疫病预防、控制、净化、消灭过程中强制扑杀的动物、销毁的动物产品和相关物品，市、区县（自治县）人民政府", "按照国家有关规定", .national, none, "给予补偿"⟩
theorem rule_366746c519ba_38 (e : Evidence) :
    review check_366746c519ba_38 e = .conforms ↔ aligned check_366746c519ba_38 e :=
  aligned_iff check_366746c519ba_38 e
example : tests check_366746c519ba_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第十七条（节选）　台湾同胞投资企业的土地使用权期限届满后的续期，依照法律规定办理。
单类引用要求核对
-/
def check_da46986c004a_17 : Rule :=
  ⟨"台湾同胞投资企业的土地使用权期限届满后的续期，", "依照法律规定", .laws, none, "办理"⟩
theorem rule_da46986c004a_17 (e : Evidence) :
    review check_da46986c004a_17 e = .conforms ↔ aligned check_da46986c004a_17 e :=
  aligned_iff check_da46986c004a_17 e
example : tests check_da46986c004a_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第二十八条（节选）　对哲学社会科学领域的优秀成果以及在哲学社会科学发展促进工作中作出突出贡献的组织和个人，按照国家和本市有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_c7dc6621b01a_28 : Rule :=
  ⟨"对哲学社会科学领域的优秀成果以及在哲学社会科学发展促进工作中作出突出贡献的组织和个人，", "按照国家和本市有关规定", .national, (some .municipal), "给予表彰、奖励"⟩
theorem rule_c7dc6621b01a_28 (e : Evidence) :
    review check_c7dc6621b01a_28 e = .conforms ↔ aligned check_c7dc6621b01a_28 e :=
  aligned_iff check_c7dc6621b01a_28 e
example : tests check_c7dc6621b01a_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第十三条（节选）　市教育考试机构按照国家有关规定，可委托符合条件的单位对部分考试科目命题，并加强监督和指导。
单类引用要求核对
-/
def check_dcc49163d979_13 : Rule :=
  ⟨"市教育考试机构", "按照国家有关规定", .national, none, "可委托符合条件的单位对部分考试科目命题，并加强监督和指导"⟩
theorem rule_dcc49163d979_13 (e : Evidence) :
    review check_dcc49163d979_13 e = .conforms ↔ aligned check_dcc49163d979_13 e :=
  aligned_iff check_dcc49163d979_13 e
example : tests check_dcc49163d979_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第十九条（节选）　地名的拼写按照国家相关规定执行。
单类引用要求核对
-/
def check_57ba35863e8a_19 : Rule :=
  ⟨"地名的拼写", "按照国家相关规定", .national, none, "执行"⟩
theorem rule_57ba35863e8a_19 (e : Evidence) :
    review check_57ba35863e8a_19 e = .conforms ↔ aligned check_57ba35863e8a_19 e :=
  aligned_iff check_57ba35863e8a_19 e
example : tests check_57ba35863e8a_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第二十一条（节选）　对最低生活保障家庭中符合市人民政府确定给予重点救助的人员，按照国家和本市有关规定提高其保障水平。
两类引用要求核对
-/
def check_5d91112b9b8a_21 : Rule :=
  ⟨"对最低生活保障家庭中符合市人民政府确定给予重点救助的人员，", "按照国家和本市有关规定", .national, (some .municipal), "提高其保障水平"⟩
theorem rule_5d91112b9b8a_21 (e : Evidence) :
    review check_5d91112b9b8a_21 e = .conforms ↔ aligned check_5d91112b9b8a_21 e :=
  aligned_iff check_5d91112b9b8a_21 e
example : tests check_5d91112b9b8a_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第三十一条（节选）　区县（自治县）民政部门、乡（镇）人民政府、街道办事处应当建立健全档案管理制度，分级对最低生活保障工作资料归类、建档，并按照国家和本市有关规定保存或者销毁。
两类引用要求核对
-/
def check_5d91112b9b8a_31 : Rule :=
  ⟨"区县（自治县）民政部门、乡（镇）人民政府、街道办事处应当建立健全档案管理制度，分级对最低生活保障工作资料归类、建档，并", "按照国家和本市有关规定", .national, (some .municipal), "保存或者销毁"⟩
theorem rule_5d91112b9b8a_31 (e : Evidence) :
    review check_5d91112b9b8a_31 e = .conforms ↔ aligned check_5d91112b9b8a_31 e :=
  aligned_iff check_5d91112b9b8a_31 e
example : tests check_5d91112b9b8a_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第七条（节选）　房地产开发企业资质等级条件按照国家规定执行。
单类引用要求核对
-/
def check_3f74a22250d8_7 : Rule :=
  ⟨"房地产开发企业资质等级条件", "按照国家规定", .national, none, "执行"⟩
theorem rule_3f74a22250d8_7 (e : Evidence) :
    review check_3f74a22250d8_7 e = .conforms ↔ aligned check_3f74a22250d8_7 e :=
  aligned_iff check_3f74a22250d8_7 e
example : tests check_3f74a22250d8_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第三十五条（节选）　收费标准按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_7b5d1b11c9b6_35 : Rule :=
  ⟨"收费标准", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_7b5d1b11c9b6_35 (e : Evidence) :
    review check_7b5d1b11c9b6_35 e = .conforms ↔ aligned check_7b5d1b11c9b6_35 e :=
  aligned_iff check_7b5d1b11c9b6_35 e
example : tests check_7b5d1b11c9b6_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第四十二条（节选）　房地产价格评估，按照国家和本市相关规定执行。
两类引用要求核对
-/
def check_5ac1555f3637_42 : Rule :=
  ⟨"房地产价格评估，", "按照国家和本市相关规定", .national, (some .municipal), "执行"⟩
theorem rule_5ac1555f3637_42 (e : Evidence) :
    review check_5ac1555f3637_42 e = .conforms ↔ aligned check_5ac1555f3637_42 e :=
  aligned_iff check_5ac1555f3637_42 e
example : tests check_5ac1555f3637_42 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第二十二条（节选）　大足石刻馆藏文物和单体文物的修复、复制、拓印，应当由具有相应资质的单位，按照国家有关规定经批准后，在大足石刻保护管理机构的监督下进行。
单类引用要求核对
-/
def check_b84bd87824c1_22 : Rule :=
  ⟨"大足石刻馆藏文物和单体文物的修复、复制、拓印，应当由具有相应资质的单位，", "按照国家有关规定", .national, none, "经批准后，在大足石刻保护管理机构的监督下进行"⟩
theorem rule_b84bd87824c1_22 (e : Evidence) :
    review check_b84bd87824c1_22 e = .conforms ↔ aligned check_b84bd87824c1_22 e :=
  aligned_iff check_b84bd87824c1_22 e
example : tests check_b84bd87824c1_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第十六条（节选）　失业保险基金的财务制度和会计制度按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_e06597f54209_16 : Rule :=
  ⟨"失业保险基金的财务制度和会计制度", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_e06597f54209_16 (e : Evidence) :
    review check_e06597f54209_16 e = .conforms ↔ aligned check_e06597f54209_16 e :=
  aligned_iff check_e06597f54209_16 e
example : tests check_e06597f54209_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第二条（节选）　本市各级人民代表大会代表依照法律规定选举产生，是本市各级国家权力机关组成人员。
单类引用要求核对
-/
def check_a75e051f3c19_2 : Rule :=
  ⟨"本市各级人民代表大会代表", "依照法律规定", .laws, none, "选举产生，是本市各级国家权力机关组成人员"⟩
theorem rule_a75e051f3c19_2 (e : Evidence) :
    review check_a75e051f3c19_2 e = .conforms ↔ aligned check_a75e051f3c19_2 e :=
  aligned_iff check_a75e051f3c19_2 e
example : tests check_a75e051f3c19_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第三十一条（节选）　农民专业合作社按照国家和本市规定享受农业机械购置补贴、农业机械生产作业补贴。
两类引用要求核对
-/
def check_e7d876fb22de_31 : Rule :=
  ⟨"农民专业合作社", "按照国家和本市规定", .national, (some .municipal), "享受农业机械购置补贴、农业机械生产作业补贴"⟩
theorem rule_e7d876fb22de_31 (e : Evidence) :
    review check_e7d876fb22de_31 e = .conforms ↔ aligned check_e7d876fb22de_31 e :=
  aligned_iff check_e7d876fb22de_31 e
example : tests check_e7d876fb22de_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第九条（节选）　归侨、侨眷在本市投资兴办的企业，根据国家和本市有关规定享受减免税收优惠政策。
两类引用要求核对
-/
def check_9c2f813d52fd_9 : Rule :=
  ⟨"归侨、侨眷在本市投资兴办的企业，", "根据国家和本市有关规定", .national, (some .municipal), "享受减免税收优惠政策"⟩
theorem rule_9c2f813d52fd_9 (e : Evidence) :
    review check_9c2f813d52fd_9 e = .conforms ↔ aligned check_9c2f813d52fd_9 e :=
  aligned_iff check_9c2f813d52fd_9 e
example : tests check_9c2f813d52fd_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第十九条（节选）　社会力量所办学校的教师，在职称评定、业务培训、社会活动等方面，享有与公办学校教师同等待遇，其他待遇由举办者按照国家的规定予以保障。
单类引用要求核对
-/
def check_24fccb016346_19 : Rule :=
  ⟨"社会力量所办学校的教师，在职称评定、业务培训、社会活动等方面，享有与公办学校教师同等待遇，其他待遇由举办者", "按照国家的规定", .national, none, "予以保障"⟩
theorem rule_24fccb016346_19 (e : Evidence) :
    review check_24fccb016346_19 e = .conforms ↔ aligned check_24fccb016346_19 e :=
  aligned_iff check_24fccb016346_19 e
example : tests check_24fccb016346_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第二十条（节选）　市或区县（自治县）文物行政部门对保护现场、立即报告的单位和个人按照国家的有关规定给予奖励。
单类引用要求核对
-/
def check_03ddb6e88d9a_20 : Rule :=
  ⟨"市或区县（自治县）文物行政部门对保护现场、立即报告的单位和个人", "按照国家的有关规定", .national, none, "给予奖励"⟩
theorem rule_03ddb6e88d9a_20 (e : Evidence) :
    review check_03ddb6e88d9a_20 e = .conforms ↔ aligned check_03ddb6e88d9a_20 e :=
  aligned_iff check_03ddb6e88d9a_20 e
example : tests check_03ddb6e88d9a_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第二十五条（节选）　复制、拓印文物按照国家有关规定办理审批手续。
单类引用要求核对
-/
def check_03ddb6e88d9a_25 : Rule :=
  ⟨"复制、拓印文物", "按照国家有关规定", .national, none, "办理审批手续"⟩
theorem rule_03ddb6e88d9a_25 (e : Evidence) :
    review check_03ddb6e88d9a_25 e = .conforms ↔ aligned check_03ddb6e88d9a_25 e :=
  aligned_iff check_03ddb6e88d9a_25 e
example : tests check_03ddb6e88d9a_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第二十二条（节选）　市、区县（自治县）人民政府及有关部门、职业学校应当落实对职业学校学生的奖励和资助制度，按照国家有关规定对符合条件的学生进行奖励、资助，规范资金管理使用。
单类引用要求核对
-/
def check_7886f47ea6fe_22 : Rule :=
  ⟨"市、区县（自治县）人民政府及有关部门、职业学校应当落实对职业学校学生的奖励和资助制度，", "按照国家有关规定", .national, none, "对符合条件的学生进行奖励、资助，规范资金管理使用"⟩
theorem rule_7886f47ea6fe_22 (e : Evidence) :
    review check_7886f47ea6fe_22 e = .conforms ↔ aligned check_7886f47ea6fe_22 e :=
  aligned_iff check_7886f47ea6fe_22 e
example : tests check_7886f47ea6fe_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第九条（节选）　本市按照国家有关规定实行市、区县（自治县）审计机关管理体制改革，增强审计监督整体合力，保障审计机关依法独立履行审计监督职责。
单类引用要求核对
-/
def check_81c1be8200d1_9 : Rule :=
  ⟨"本市", "按照国家有关规定", .national, none, "实行市、区县（自治县）审计机关管理体制改革，增强审计监督整体合力，保障审计机关依法独立履行审计监督职责"⟩
theorem rule_81c1be8200d1_9 (e : Evidence) :
    review check_81c1be8200d1_9 e = .conforms ↔ aligned check_81c1be8200d1_9 e :=
  aligned_iff check_81c1be8200d1_9 e
example : tests check_81c1be8200d1_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第二十三条（节选）　工会按照国家有关规定监督新建、扩建、改建和技术改造工程项目中有关劳动条件和安全卫生设施的设计审查和竣工验收。
单类引用要求核对
-/
def check_bbaa37f8d789_23 : Rule :=
  ⟨"工会", "按照国家有关规定", .national, none, "监督新建、扩建、改建和技术改造工程项目中有关劳动条件和安全卫生设施的设计审查和竣工验收"⟩
theorem rule_bbaa37f8d789_23 (e : Evidence) :
    review check_bbaa37f8d789_23 e = .conforms ↔ aligned check_bbaa37f8d789_23 e :=
  aligned_iff check_bbaa37f8d789_23 e
example : tests check_bbaa37f8d789_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第三十二条（节选）　企业劳动竞赛奖金从企业依照国家规定提取的工资总额中支出，具体支付办法由工会与单位协商确定。
单类引用要求核对
-/
def check_bbaa37f8d789_32 : Rule :=
  ⟨"企业劳动竞赛奖金从企业", "依照国家规定", .national, none, "提取的工资总额中支出，具体支付办法由工会与单位协商确定"⟩
theorem rule_bbaa37f8d789_32 (e : Evidence) :
    review check_bbaa37f8d789_32 e = .conforms ↔ aligned check_bbaa37f8d789_32 e :=
  aligned_iff check_bbaa37f8d789_32 e
example : tests check_bbaa37f8d789_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第二十三条（节选）　实行监理的建设工程范围按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_9502480e74c6_23 : Rule :=
  ⟨"实行监理的建设工程范围", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_9502480e74c6_23 (e : Evidence) :
    review check_9502480e74c6_23 e = .conforms ↔ aligned check_9502480e74c6_23 e :=
  aligned_iff check_9502480e74c6_23 e
example : tests check_9502480e74c6_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第二十七条（节选）　市住房城乡建设主管部门会同发展改革等有关部门根据国家有关规定，制定本市建设工程计价依据和计价规则，经市住房城乡建设主管部门发布执行。
单类引用要求核对
-/
def check_9502480e74c6_27 : Rule :=
  ⟨"市住房城乡建设主管部门会同发展改革等有关部门", "根据国家有关规定", .national, none, "制定本市建设工程计价依据和计价规则，经市住房城乡建设主管部门发布执行"⟩
theorem rule_9502480e74c6_27 (e : Evidence) :
    review check_9502480e74c6_27 e = .conforms ↔ aligned check_9502480e74c6_27 e :=
  aligned_iff check_9502480e74c6_27 e
example : tests check_9502480e74c6_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第三十三条（节选）　建筑节能产品经认定符合国家和本市公布的新型墙体材料目录或者资源综合利用目录的，按照国家规定享受相应的税收优惠。
单类引用要求核对
-/
def check_16d9b2888cc0_33 : Rule :=
  ⟨"建筑节能产品经认定符合国家和本市公布的新型墙体材料目录或者资源综合利用目录的，", "按照国家规定", .national, none, "享受相应的税收优惠"⟩
theorem rule_16d9b2888cc0_33 (e : Evidence) :
    review check_16d9b2888cc0_33 e = .conforms ↔ aligned check_16d9b2888cc0_33 e :=
  aligned_iff check_16d9b2888cc0_33 e
example : tests check_16d9b2888cc0_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第三十五条（节选）　涉外技术贸易按照国家有关规定办理。
单类引用要求核对
-/
def check_a3e27370ee86_35 : Rule :=
  ⟨"涉外技术贸易", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_a3e27370ee86_35 (e : Evidence) :
    review check_a3e27370ee86_35 e = .conforms ↔ aligned check_a3e27370ee86_35 e :=
  aligned_iff check_a3e27370ee86_35 e
example : tests check_a3e27370ee86_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第二十三条（节选）　散居少数民族公民应依照国家和本市的有关规定，实行计划生育，提倡晚婚、晚育、优生、优育。
两类引用要求核对
-/
def check_e64bb3ae9cd4_23 : Rule :=
  ⟨"散居少数民族公民应", "依照国家和本市的有关规定", .national, (some .municipal), "实行计划生育，提倡晚婚、晚育、优生、优育"⟩
theorem rule_e64bb3ae9cd4_23 (e : Evidence) :
    review check_e64bb3ae9cd4_23 e = .conforms ↔ aligned check_e64bb3ae9cd4_23 e :=
  aligned_iff check_e64bb3ae9cd4_23 e
example : tests check_e64bb3ae9cd4_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第四十九条（节选）　本市按照国家规定对涉及个人信息、人工智能等有关数字经济领域科技活动开展科技伦理审查。
单类引用要求核对
-/
def check_99ba332f51f2_49 : Rule :=
  ⟨"本市", "按照国家规定", .national, none, "对涉及个人信息、人工智能等有关数字经济领域科技活动开展科技伦理审查"⟩
theorem rule_99ba332f51f2_49 (e : Evidence) :
    review check_99ba332f51f2_49 e = .conforms ↔ aligned check_99ba332f51f2_49 e :=
  aligned_iff check_99ba332f51f2_49 e
example : tests check_99ba332f51f2_49 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第三十五条（节选）　数据安全检测评估、认证等第三方机构应当按照国家有关规定取得相应资质，依法开展服务活动。
单类引用要求核对
-/
def check_6bd4072b5580_35 : Rule :=
  ⟨"数据安全检测评估、认证等第三方机构应当", "按照国家有关规定", .national, none, "取得相应资质，依法开展服务活动"⟩
theorem rule_6bd4072b5580_35 (e : Evidence) :
    review check_6bd4072b5580_35 e = .conforms ↔ aligned check_6bd4072b5580_35 e :=
  aligned_iff check_6bd4072b5580_35 e
example : tests check_6bd4072b5580_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第四十五条（节选）　无人配送、邮政快递、无人清扫等功能型无人车的管理按照国家有关规定执行。
单类引用要求核对
-/
def check_9b47cd5a9146_45 : Rule :=
  ⟨"无人配送、邮政快递、无人清扫等功能型无人车的管理", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_9b47cd5a9146_45 (e : Evidence) :
    review check_9b47cd5a9146_45 e = .conforms ↔ aligned check_9b47cd5a9146_45 e :=
  aligned_iff check_9b47cd5a9146_45 e
example : tests check_9b47cd5a9146_45 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第三十三条（节选）　地方国家档案馆应当按照国家和本市有关规定，结合重大纪念日和重大历史事件纪念活动，展示有关红色档案。
两类引用要求核对
-/
def check_c2fc4ef72123_33 : Rule :=
  ⟨"地方国家档案馆应当", "按照国家和本市有关规定", .national, (some .municipal), "结合重大纪念日和重大历史事件纪念活动，展示有关红色档案"⟩
theorem rule_c2fc4ef72123_33 (e : Evidence) :
    review check_c2fc4ef72123_33 e = .conforms ↔ aligned check_c2fc4ef72123_33 e :=
  aligned_iff check_c2fc4ef72123_33 e
example : tests check_c2fc4ef72123_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第三十六条（节选）　对未达到法律援助条件的贫困残疾人，律师事务所应当按照国家和本市规定减免服务收费,公证机构应当按照国家和本市规定减免公证费。
两类引用要求核对
-/
def check_f2bf49c1e2d0_36 : Rule :=
  ⟨"对未达到法律援助条件的贫困残疾人，律师事务所应当", "按照国家和本市规定", .national, (some .municipal), "减免服务收费,公证机构应当按照国家和本市规定减免公证费"⟩
theorem rule_f2bf49c1e2d0_36 (e : Evidence) :
    review check_f2bf49c1e2d0_36 e = .conforms ↔ aligned check_f2bf49c1e2d0_36 e :=
  aligned_iff check_f2bf49c1e2d0_36 e
example : tests check_f2bf49c1e2d0_36 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第五十条（节选）　市、区县（自治县）残疾人组织按照国家有关规定组织残疾评定，核发、管理残疾人证。
单类引用要求核对
-/
def check_f2bf49c1e2d0_50 : Rule :=
  ⟨"市、区县（自治县）残疾人组织", "按照国家有关规定", .national, none, "组织残疾评定，核发、管理残疾人证"⟩
theorem rule_f2bf49c1e2d0_50 (e : Evidence) :
    review check_f2bf49c1e2d0_50 e = .conforms ↔ aligned check_f2bf49c1e2d0_50 e :=
  aligned_iff check_f2bf49c1e2d0_50 e
example : tests check_f2bf49c1e2d0_50 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第九条（节选）　预可行性研究报告、可行性研究报告编制完成后，运输机场建设项目法人或者投资人应当将预可行性研究报告、可行性研究报告报市投资主管部门，由市投资主管部门按照国家规定提出审查申请。
单类引用要求核对
-/
def check_aeaff8dfa986_9 : Rule :=
  ⟨"预可行性研究报告、可行性研究报告编制完成后，运输机场建设项目法人或者投资人应当将预可行性研究报告、可行性研究报告报市投资主管部门，由市投资主管部门", "按照国家规定", .national, none, "提出审查申请"⟩
theorem rule_aeaff8dfa986_9 (e : Evidence) :
    review check_aeaff8dfa986_9 e = .conforms ↔ aligned check_aeaff8dfa986_9 e :=
  aligned_iff check_aeaff8dfa986_9 e
example : tests check_aeaff8dfa986_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第二十条（节选）　运输机场地区内的停车、广告、零售、餐饮、通信和航空地面服务等经营性业务，机场管理机构可以按照国家规定有偿转让经营权。
单类引用要求核对
-/
def check_aeaff8dfa986_20 : Rule :=
  ⟨"运输机场地区内的停车、广告、零售、餐饮、通信和航空地面服务等经营性业务，机场管理机构可以", "按照国家规定", .national, none, "有偿转让经营权"⟩
theorem rule_aeaff8dfa986_20 (e : Evidence) :
    review check_aeaff8dfa986_20 e = .conforms ↔ aligned check_aeaff8dfa986_20 e :=
  aligned_iff check_aeaff8dfa986_20 e
example : tests check_aeaff8dfa986_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第八条（节选）　市水行政主管部门按照国家有关规定，会同市发展和改革等部门组织编制本市水文事业发展规划，报市人民政府批准实施，并报国务院水行政主管部门备案。
单类引用要求核对
-/
def check_0a720ed8e961_8 : Rule :=
  ⟨"市水行政主管部门", "按照国家有关规定", .national, none, "会同市发展和改革等部门组织编制本市水文事业发展规划，报市人民政府批准实施，并报国务院水行政主管部门备案"⟩
theorem rule_0a720ed8e961_8 (e : Evidence) :
    review check_0a720ed8e961_8 e = .conforms ↔ aligned check_0a720ed8e961_8 e :=
  aligned_iff check_0a720ed8e961_8 e
example : tests check_0a720ed8e961_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第二十二条（节选）　市水文机构根据国家有关规定负责本区域内水文监测资料的汇交和管理工作。
单类引用要求核对
-/
def check_0a720ed8e961_22 : Rule :=
  ⟨"市水文机构", "根据国家有关规定", .national, none, "负责本区域内水文监测资料的汇交和管理工作"⟩
theorem rule_0a720ed8e961_22 (e : Evidence) :
    review check_0a720ed8e961_22 e = .conforms ↔ aligned check_0a720ed8e961_22 e :=
  aligned_iff check_0a720ed8e961_22 e
example : tests check_0a720ed8e961_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第五十条（节选）　本市按照国家规定，建立饮用水水源保护区制度，并划定一级保护区、二级保护区；
单类引用要求核对
-/
def check_a2ce1adef102_50 : Rule :=
  ⟨"本市", "按照国家规定", .national, none, "建立饮用水水源保护区制度，并划定一级保护区、二级保护区"⟩
theorem rule_a2ce1adef102_50 (e : Evidence) :
    review check_a2ce1adef102_50 e = .conforms ↔ aligned check_a2ce1adef102_50 e :=
  aligned_iff check_a2ce1adef102_50 e
example : tests check_a2ce1adef102_50 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第九条（节选）　各级总河长、副总河长、河长的确定和调整，依照国家和本市有关规定执行。
两类引用要求核对
-/
def check_f39c581669da_9 : Rule :=
  ⟨"各级总河长、副总河长、河长的确定和调整，", "依照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_f39c581669da_9 (e : Evidence) :
    review check_f39c581669da_9 e = .conforms ↔ aligned check_f39c581669da_9 e :=
  aligned_iff check_f39c581669da_9 e
example : tests check_f39c581669da_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文节选
第九条（节选）　对在法律援助工作中做出突出贡献的组织和个人，按照国家和本市有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_f6e3715d753a_9 : Rule :=
  ⟨"对在法律援助工作中做出突出贡献的组织和个人，", "按照国家和本市有关规定", .national, (some .municipal), "给予表彰、奖励"⟩
theorem rule_f6e3715d753a_9 (e : Evidence) :
    review check_f6e3715d753a_9 e = .conforms ↔ aligned check_f6e3715d753a_9 e :=
  aligned_iff check_f6e3715d753a_9 e
example : tests check_f6e3715d753a_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第二十五条（节选）　从事测绘地理信息活动的单位，应当按照国家和本市有关规定取得相应等级的测绘资质证书。
两类引用要求核对
-/
def check_df27ece25c7e_25 : Rule :=
  ⟨"从事测绘地理信息活动的单位，应当", "按照国家和本市有关规定", .national, (some .municipal), "取得相应等级的测绘资质证书"⟩
theorem rule_df27ece25c7e_25 (e : Evidence) :
    review check_df27ece25c7e_25 e = .conforms ↔ aligned check_df27ece25c7e_25 e :=
  aligned_iff check_df27ece25c7e_25 e
example : tests check_df27ece25c7e_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第二十六条（节选）　市人力资源社会保障、市规划自然资源主管部门应当在职责范围内按照国家有关规定对注册测绘师的注册、执业、继续教育等开展监督管理和服务工作。
单类引用要求核对
-/
def check_df27ece25c7e_26 : Rule :=
  ⟨"市人力资源社会保障、市规划自然资源主管部门应当在职责范围内", "按照国家有关规定", .national, none, "对注册测绘师的注册、执业、继续教育等开展监督管理和服务工作"⟩
theorem rule_df27ece25c7e_26 (e : Evidence) :
    review check_df27ece25c7e_26 e = .conforms ↔ aligned check_df27ece25c7e_26 e :=
  aligned_iff check_df27ece25c7e_26 e
example : tests check_df27ece25c7e_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第十三条（节选）　港口岸线按照国家规定实行有期限使用制度。
单类引用要求核对
-/
def check_cc0e1a55e400_13 : Rule :=
  ⟨"港口岸线", "按照国家规定", .national, none, "实行有期限使用制度"⟩
theorem rule_cc0e1a55e400_13 (e : Evidence) :
    review check_cc0e1a55e400_13 e = .conforms ↔ aligned check_cc0e1a55e400_13 e :=
  aligned_iff check_cc0e1a55e400_13 e
example : tests check_cc0e1a55e400_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第三十五条（节选）　使用单位应当将电梯层门钥匙、场（厂）内专用机动车辆启动钥匙交由按照国家规定取得相应资格的人员使用。
单类引用要求核对
-/
def check_27101f8a98b3_35 : Rule :=
  ⟨"使用单位应当将电梯层门钥匙、场（厂）内专用机动车辆启动钥匙交由", "按照国家规定", .national, none, "取得相应资格的人员使用"⟩
theorem rule_27101f8a98b3_35 (e : Evidence) :
    review check_27101f8a98b3_35 e = .conforms ↔ aligned check_27101f8a98b3_35 e :=
  aligned_iff check_27101f8a98b3_35 e
example : tests check_27101f8a98b3_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第三十条（节选）　本市依照法律规定实行排污许可管理制度。
单类引用要求核对
-/
def check_35b3ceb95a12_30 : Rule :=
  ⟨"本市", "依照法律规定", .laws, none, "实行排污许可管理制度"⟩
theorem rule_35b3ceb95a12_30 (e : Evidence) :
    review check_35b3ceb95a12_30 e = .conforms ↔ aligned check_35b3ceb95a12_30 e :=
  aligned_iff check_35b3ceb95a12_30 e
example : tests check_35b3ceb95a12_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第三十一条（节选）　排污许可管理按照国家有关规定执行。
单类引用要求核对
-/
def check_35b3ceb95a12_31 : Rule :=
  ⟨"排污许可管理", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_35b3ceb95a12_31 (e : Evidence) :
    review check_35b3ceb95a12_31 e = .conforms ↔ aligned check_35b3ceb95a12_31 e :=
  aligned_iff check_35b3ceb95a12_31 e
example : tests check_35b3ceb95a12_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第三十一条（节选）　从事生活垃圾经营性清扫、收集、运输和处理的单位，应当按照国家规定依法取得相应许可证。
单类引用要求核对
-/
def check_087a2ec4ec71_31 : Rule :=
  ⟨"从事生活垃圾经营性清扫、收集、运输和处理的单位，应当", "按照国家规定", .national, none, "依法取得相应许可证"⟩
theorem rule_087a2ec4ec71_31 (e : Evidence) :
    review check_087a2ec4ec71_31 e = .conforms ↔ aligned check_087a2ec4ec71_31 e :=
  aligned_iff check_087a2ec4ec71_31 e
example : tests check_087a2ec4ec71_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文节选
第八条（节选）　电信建设项目应当严格按照国家规定履行有关的项目审批手续。
单类引用要求核对
-/
def check_e02e0e62e5fa_8 : Rule :=
  ⟨"电信建设项目应当严格", "按照国家规定", .national, none, "履行有关的项目审批手续"⟩
theorem rule_e02e0e62e5fa_8 (e : Evidence) :
    review check_e02e0e62e5fa_8 e = .conforms ↔ aligned check_e02e0e62e5fa_8 e :=
  aligned_iff check_e02e0e62e5fa_8 e
example : tests check_e02e0e62e5fa_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第八条（节选）　社会保障卡可以依照国家和本市的规定作为办理公共服务、政务服务等事项的有效身份凭证。
两类引用要求核对
-/
def check_c0ee4c4494de_8 : Rule :=
  ⟨"社会保障卡可以", "依照国家和本市的规定", .national, (some .municipal), "作为办理公共服务、政务服务等事项的有效身份凭证"⟩
theorem rule_c0ee4c4494de_8 (e : Evidence) :
    review check_c0ee4c4494de_8 e = .conforms ↔ aligned check_c0ee4c4494de_8 e :=
  aligned_iff check_c0ee4c4494de_8 e
example : tests check_c0ee4c4494de_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第四十六条（节选）　市场信用信息的异议、投诉和其他救济，按照有关法律、行政法规规定办理。
两类引用要求核对
-/
def check_380fb232551f_46 : Rule :=
  ⟨"市场信用信息的异议、投诉和其他救济，", "按照有关法律、行政法规规定", .laws, (some .administrative), "办理"⟩
theorem rule_380fb232551f_46 (e : Evidence) :
    review check_380fb232551f_46 e = .conforms ↔ aligned check_380fb232551f_46 e :=
  aligned_iff check_380fb232551f_46 e
example : tests check_380fb232551f_46 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第十九条（节选）　科协、学会的事业组织和科技咨询服务组织从事技术开发、技术转让、技术咨询、技术服务、技术培训、技术承包等，依照国家有关规定享受优惠待遇。
单类引用要求核对
-/
def check_0f5af2aa51fa_19 : Rule :=
  ⟨"科协、学会的事业组织和科技咨询服务组织从事技术开发、技术转让、技术咨询、技术服务、技术培训、技术承包等，", "依照国家有关规定", .national, none, "享受优惠待遇"⟩
theorem rule_0f5af2aa51fa_19 (e : Evidence) :
    review check_0f5af2aa51fa_19 e = .conforms ↔ aligned check_0f5af2aa51fa_19 e :=
  aligned_iff check_0f5af2aa51fa_19 e
example : tests check_0f5af2aa51fa_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第十三条（节选）　对突发事件应对工作中做出突出贡献的单位和个人，按照国家和本市有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_423c1931157d_13 : Rule :=
  ⟨"对突发事件应对工作中做出突出贡献的单位和个人，", "按照国家和本市有关规定", .national, (some .municipal), "给予表彰、奖励"⟩
theorem rule_423c1931157d_13 (e : Evidence) :
    review check_423c1931157d_13 e = .conforms ↔ aligned check_423c1931157d_13 e :=
  aligned_iff check_423c1931157d_13 e
example : tests check_423c1931157d_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第四十五条（节选）　预警级别的划分标准按照国家有关规定执行。
单类引用要求核对
-/
def check_423c1931157d_45 : Rule :=
  ⟨"预警级别的划分标准", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_423c1931157d_45 (e : Evidence) :
    review check_423c1931157d_45 e = .conforms ↔ aligned check_423c1931157d_45 e :=
  aligned_iff check_423c1931157d_45 e
example : tests check_423c1931157d_45 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第十一条（节选）　对在精神卫生工作中做出突出贡献的组织和个人，按照国家和本市有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_a2c7177e9fd0_11 : Rule :=
  ⟨"对在精神卫生工作中做出突出贡献的组织和个人，", "按照国家和本市有关规定", .national, (some .municipal), "给予表彰、奖励"⟩
theorem rule_a2c7177e9fd0_11 (e : Evidence) :
    review check_a2c7177e9fd0_11 e = .conforms ↔ aligned check_a2c7177e9fd0_11 e :=
  aligned_iff check_a2c7177e9fd0_11 e
example : tests check_a2c7177e9fd0_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第二十一条（节选）　市、区县（自治县）人民政府及红色资源工作部门对在红色资源保护传承工作中做出突出贡献的组织和个人，按照国家和本市有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_460a103c8bc2_21 : Rule :=
  ⟨"市、区县（自治县）人民政府及红色资源工作部门对在红色资源保护传承工作中做出突出贡献的组织和个人，", "按照国家和本市有关规定", .national, (some .municipal), "给予表彰、奖励"⟩
theorem rule_460a103c8bc2_21 (e : Evidence) :
    review check_460a103c8bc2_21 e = .conforms ↔ aligned check_460a103c8bc2_21 e :=
  aligned_iff check_460a103c8bc2_21 e
example : tests check_460a103c8bc2_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第二十三条（节选）　市、区县（自治县）人民政府有关部门统计调查取得的统计资料，由本部门按照国家有关规定公布；
单类引用要求核对
-/
def check_842985b7e795_23 : Rule :=
  ⟨"市、区县（自治县）人民政府有关部门统计调查取得的统计资料，由本部门", "按照国家有关规定", .national, none, "公布"⟩
theorem rule_842985b7e795_23 (e : Evidence) :
    review check_842985b7e795_23 e = .conforms ↔ aligned check_842985b7e795_23 e :=
  aligned_iff check_842985b7e795_23 e
example : tests check_842985b7e795_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第四十六条（节选）　在本市行政区域内进行的民间统计调查活动以及境外的组织、个人进行的统计调查活动，按照国家和本市有关规定执行。
两类引用要求核对
-/
def check_842985b7e795_46 : Rule :=
  ⟨"在本市行政区域内进行的民间统计调查活动以及境外的组织、个人进行的统计调查活动，", "按照国家和本市有关规定", .national, (some .municipal), "执行"⟩
theorem rule_842985b7e795_46 (e : Evidence) :
    review check_842985b7e795_46 e = .conforms ↔ aligned check_842985b7e795_46 e :=
  aligned_iff check_842985b7e795_46 e
example : tests check_842985b7e795_46 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第三十一条（节选）　蚕种价格风险金，由市蚕种管理机构按照国家有关规定，统一向蚕种生产单位收取，应纳入预算外资金管理。
单类引用要求核对
-/
def check_bc4b0a915e8e_31 : Rule :=
  ⟨"蚕种价格风险金，由市蚕种管理机构", "按照国家有关规定", .national, none, "统一向蚕种生产单位收取，应纳入预算外资金管理"⟩
theorem rule_bc4b0a915e8e_31 (e : Evidence) :
    review check_bc4b0a915e8e_31 e = .conforms ↔ aligned check_bc4b0a915e8e_31 e :=
  aligned_iff check_bc4b0a915e8e_31 e
example : tests check_bc4b0a915e8e_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第二十一条（节选）　见义勇为人员按照国家规定享受的奖金、补助金、抚恤金、抚慰金和奖品等依法免征个人所得税。
单类引用要求核对
-/
def check_96d0ed89e8f3_21 : Rule :=
  ⟨"见义勇为人员", "按照国家规定", .national, none, "享受的奖金、补助金、抚恤金、抚慰金和奖品等依法免征个人所得税"⟩
theorem rule_96d0ed89e8f3_21 (e : Evidence) :
    review check_96d0ed89e8f3_21 e = .conforms ↔ aligned check_96d0ed89e8f3_21 e :=
  aligned_iff check_96d0ed89e8f3_21 e
example : tests check_96d0ed89e8f3_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第九十三条（节选）　拖拉机登记和检验、拖拉机驾驶证申领和使用按照国家有关规定办理。
单类引用要求核对
-/
def check_01e10a361e8c_93 : Rule :=
  ⟨"拖拉机登记和检验、拖拉机驾驶证申领和使用", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_01e10a361e8c_93 (e : Evidence) :
    review check_01e10a361e8c_93 e = .conforms ↔ aligned check_01e10a361e8c_93 e :=
  aligned_iff check_01e10a361e8c_93 e
example : tests check_01e10a361e8c_93 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第二十二条（节选）　邮政企业按照国家规定承担提供邮政普遍服务和特殊服务的义务。
单类引用要求核对
-/
def check_579a902cfc87_22 : Rule :=
  ⟨"邮政企业", "按照国家规定", .national, none, "承担提供邮政普遍服务和特殊服务的义务"⟩
theorem rule_579a902cfc87_22 (e : Evidence) :
    review check_579a902cfc87_22 e = .conforms ↔ aligned check_579a902cfc87_22 e :=
  aligned_iff check_579a902cfc87_22 e
example : tests check_579a902cfc87_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第三十三条（节选）　无法投递又无法退回的其他邮件，按照国家有关规定处理；
单类引用要求核对
-/
def check_579a902cfc87_33 : Rule :=
  ⟨"无法投递又无法退回的其他邮件，", "按照国家有关规定", .national, none, "处理"⟩
theorem rule_579a902cfc87_33 (e : Evidence) :
    review check_579a902cfc87_33 e = .conforms ↔ aligned check_579a902cfc87_33 e :=
  aligned_iff check_579a902cfc87_33 e
example : tests check_579a902cfc87_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第五十三条（节选）　邮政管理部门按照国家规定，指导职业技能等级认定机构开展邮政行业特有工种职业技能等级认定工作，提高从业人员素质和技能。
单类引用要求核对
-/
def check_579a902cfc87_53 : Rule :=
  ⟨"邮政管理部门", "按照国家规定", .national, none, "指导职业技能等级认定机构开展邮政行业特有工种职业技能等级认定工作，提高从业人员素质和技能"⟩
theorem rule_579a902cfc87_53 (e : Evidence) :
    review check_579a902cfc87_53 e = .conforms ↔ aligned check_579a902cfc87_53 e :=
  aligned_iff check_579a902cfc87_53 e
example : tests check_579a902cfc87_53 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第六十四条（节选）　邮政特殊服务，是指邮政企业按照国家规定办理机要通信、国家规定报刊的发行，以及义务兵平常信函、盲人读物和革命烈士遗物的免费寄递等特殊服务业务。
单类引用要求核对
-/
def check_579a902cfc87_64 : Rule :=
  ⟨"邮政特殊服务，是指邮政企业", "按照国家规定", .national, none, "办理机要通信、国家规定报刊的发行，以及义务兵平常信函、盲人读物和革命烈士遗物的免费寄递等特殊服务业务"⟩
theorem rule_579a902cfc87_64 (e : Evidence) :
    review check_579a902cfc87_64 e = .conforms ↔ aligned check_579a902cfc87_64 e :=
  aligned_iff check_579a902cfc87_64 e
example : tests check_579a902cfc87_64 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文节选
第十七条（节选）　在已建或已批准规划建设管线范围内建设高等级公路的，按照国家有关规定，建设单位应先征得管线单位同意，签订改建管线工程的有关协议，并依法予以补偿。
单类引用要求核对
-/
def check_6a3a61f06dc8_17 : Rule :=
  ⟨"在已建或已批准规划建设管线范围内建设高等级公路的，", "按照国家有关规定", .national, none, "建设单位应先征得管线单位同意，签订改建管线工程的有关协议，并依法予以补偿"⟩
theorem rule_6a3a61f06dc8_17 (e : Evidence) :
    review check_6a3a61f06dc8_17 e = .conforms ↔ aligned check_6a3a61f06dc8_17 e :=
  aligned_iff check_6a3a61f06dc8_17 e
example : tests check_6a3a61f06dc8_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
