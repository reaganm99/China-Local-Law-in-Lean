import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第三条（节选）　本条例所称会展业，是指通过举办会展活动，促进经济社会发展的综合性产业。
术语与末尾属类同一对象核对
-/
def check_4043a63a668d_3 : Rule :=
  ⟨"会展业", "通过举办会展活动，促进经济社会发展", "综合性产业", none⟩
theorem rule_4043a63a668d_3 (e : Evidence) :
    positive (review check_4043a63a668d_3 e) ↔ confirmed check_4043a63a668d_3 e :=
  positive_iff check_4043a63a668d_3 e
example : tests check_4043a63a668d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第三条（节选）　本条例所称兴隆湖区域，是指由四川天府新区总体规划确定的兴隆湖、鹿溪河及其周边的生态用地和开发用地所构成的控制区。
术语与末尾属类同一对象核对
-/
def check_4c9598dcd48e_3 : Rule :=
  ⟨"兴隆湖区域", "由四川天府新区总体规划确定的兴隆湖、鹿溪河及其周边的生态用地和开发用地所构成", "控制区", none⟩
theorem rule_4c9598dcd48e_3 (e : Evidence) :
    positive (review check_4c9598dcd48e_3 e) ↔ confirmed check_4c9598dcd48e_3 e :=
  positive_iff check_4c9598dcd48e_3 e
example : tests check_4c9598dcd48e_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第三条（节选）　本条例所称单建式地下空间，是指独立开发建设的地下空间。
术语与末尾属类同一对象核对
-/
def check_0b453f2f8185_3 : Rule :=
  ⟨"单建式地下空间", "独立开发建设", "地下空间", none⟩
theorem rule_0b453f2f8185_3 (e : Evidence) :
    positive (review check_0b453f2f8185_3 e) ↔ confirmed check_0b453f2f8185_3 e :=
  positive_iff check_0b453f2f8185_3 e
example : tests check_0b453f2f8185_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第三条（节选）　本条例所称法规案，是指依照法定权限和程序向市人民代表大会及其常务委员会提出的制定、修改、废止或者解释法规的议案。
术语与末尾属类同一对象核对
-/
def check_13842227fe27_3 : Rule :=
  ⟨"法规案", "依照法定权限和程序向市人民代表大会及其常务委员会提出的制定、修改、废止或者解释法规", "议案", none⟩
theorem rule_13842227fe27_3 (e : Evidence) :
    positive (review check_13842227fe27_3 e) ↔ confirmed check_13842227fe27_3 e :=
  positive_iff check_13842227fe27_3 e
example : tests check_13842227fe27_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第八十二条（节选）　（三）非公共设施，是指开发用于商业、金融、旅游、娱乐、项目停车场等经营性用途的工程。
分项释义同一对象核对
-/
def check_e8fa2328d344_82 : Rule :=
  ⟨"非公共设施", "开发用于商业、金融、旅游、娱乐、项目停车场等经营性用途", "工程", none⟩
theorem rule_e8fa2328d344_82 (e : Evidence) :
    positive (review check_e8fa2328d344_82 e) ↔ confirmed check_e8fa2328d344_82 e :=
  positive_iff check_e8fa2328d344_82 e
example : tests check_e8fa2328d344_82 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第三条（节选）　本条例所称城市景观风貌是指体现本市地域特色、历史文化传承和公园城市等特征，具有自然生态或者人文价值的城市形象。
术语与末尾属类同一对象核对
-/
def check_9bd4cf5abcf3_3 : Rule :=
  ⟨"城市景观风貌", "体现本市地域特色、历史文化传承和公园城市等特征，具有自然生态或者人文价值", "城市形象", none⟩
theorem rule_9bd4cf5abcf3_3 (e : Evidence) :
    positive (review check_9bd4cf5abcf3_3 e) ↔ confirmed check_9bd4cf5abcf3_3 e :=
  positive_iff check_9bd4cf5abcf3_3 e
example : tests check_9bd4cf5abcf3_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第五十八条（节选）　本条例所称历史文化风貌片区，是指由城市总体规划确定的，历史建筑、文物古迹集中成片，建筑样式、空间格局和街区景观较完整地体现成都某一历史时期地域文化特点的地区。
术语与末尾属类同一对象核对
-/
def check_9bd4cf5abcf3_58 : Rule :=
  ⟨"历史文化风貌片区", "由城市总体规划确定的，历史建筑、文物古迹集中成片，建筑样式、空间格局和街区景观较完整地体现成都某一历史时期地域文化特点", "地区", none⟩
theorem rule_9bd4cf5abcf3_58 (e : Evidence) :
    positive (review check_9bd4cf5abcf3_58 e) ↔ confirmed check_9bd4cf5abcf3_58 e :=
  positive_iff check_9bd4cf5abcf3_58 e
example : tests check_9bd4cf5abcf3_58 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第三条（节选）　本条例所称城市轨道交通，是指地铁、轻轨、有轨电车等采用专用轨道导向运行的公共客运系统。
术语与末尾属类同一对象核对
-/
def check_41d7b33bcc53_3 : Rule :=
  ⟨"城市轨道交通", "地铁、轻轨、有轨电车等采用专用轨道导向运行", "公共客运系统", none⟩
theorem rule_41d7b33bcc53_3 (e : Evidence) :
    positive (review check_41d7b33bcc53_3 e) ↔ confirmed check_41d7b33bcc53_3 e :=
  positive_iff check_41d7b33bcc53_3 e
example : tests check_41d7b33bcc53_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第七十三条（节选）　（二）轻轨，是指适用于高架、地面或者地下在全封闭或者部分封闭线路上运行的中运量城市轨道交通方式。
分项释义同一对象核对
-/
def check_41d7b33bcc53_73 : Rule :=
  ⟨"轻轨", "适用于高架、地面或者地下在全封闭或者部分封闭线路上运行", "中运量城市轨道交通方式", none⟩
theorem rule_41d7b33bcc53_73 (e : Evidence) :
    positive (review check_41d7b33bcc53_73 e) ↔ confirmed check_41d7b33bcc53_73 e :=
  positive_iff check_41d7b33bcc53_73 e
example : tests check_41d7b33bcc53_73 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第七十五条（节选）　（二）私人小客车合乘，是指不以营利为目的，由合乘出行提供者事先发布出行信息，与出行线路相同的合乘者分摊部分出行成本（燃料费和通行费）或者免费互助的共享出行方式。
分项释义同一对象核对
-/
def check_113683b3c590_75 : Rule :=
  ⟨"私人小客车合乘", "不以营利为目的，由合乘出行提供者事先发布出行信息，与出行线路相同的合乘者分摊部分出行成本（燃料费和通行费）或者免费互助", "共享出行方式", none⟩
theorem rule_113683b3c590_75 (e : Evidence) :
    positive (review check_113683b3c590_75 e) ↔ confirmed check_113683b3c590_75 e :=
  positive_iff check_113683b3c590_75 e
example : tests check_113683b3c590_75 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第五十条（节选）　本条例所称夜间，是指晚二十二点至晨六点之间的期间。
术语与末尾属类同一对象核对
-/
def check_d299359a93b4_50 : Rule :=
  ⟨"夜间", "晚二十二点至晨六点之间", "期间", none⟩
theorem rule_d299359a93b4_50 (e : Evidence) :
    positive (review check_d299359a93b4_50 e) ↔ confirmed check_d299359a93b4_50 e :=
  positive_iff check_d299359a93b4_50 e
example : tests check_d299359a93b4_50 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第五十一条（节选）　（四）道路临时停车泊位，是指依法在城市道路范围内施划设置的供机动车临时停放的泊位。
分项释义同一对象核对
-/
def check_7ec8d810156a_51 : Rule :=
  ⟨"道路临时停车泊位", "依法在城市道路范围内施划设置的供机动车临时停放", "泊位", none⟩
theorem rule_7ec8d810156a_51 (e : Evidence) :
    positive (review check_7ec8d810156a_51 e) ↔ confirmed check_7ec8d810156a_51 e :=
  positive_iff check_7ec8d810156a_51 e
example : tests check_7ec8d810156a_51 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文节选
第二条（节选）　本规定所称清真食品，是指以清真名义并按照回族等食用清真食品的少数民族风俗习惯和工艺要求生产、经营的食品。
术语与末尾属类同一对象核对
-/
def check_9deddc531d50_2 : Rule :=
  ⟨"清真食品", "以清真名义并按照回族等食用清真食品的少数民族风俗习惯和工艺要求生产、经营", "食品", none⟩
theorem rule_9deddc531d50_2 (e : Evidence) :
    positive (review check_9deddc531d50_2 e) ↔ confirmed check_9deddc531d50_2 e :=
  positive_iff check_9deddc531d50_2 e
example : tests check_9deddc531d50_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第二条（节选）　本条例所称燃气，是指作为燃料使用并符合国家相关标准的气体燃料，包括天然气（含煤层气）、液化石油气、人工煤气等。
释义及其明列示例核对
-/
def check_4188d2d5268c_2 : Rule :=
  ⟨"燃气", "作为燃料使用并符合国家相关标准", "气体燃料", some "天然气（含煤层气）、液化石油气、人工煤气等"⟩
theorem rule_4188d2d5268c_2 (e : Evidence) :
    positive (review check_4188d2d5268c_2 e) ↔ confirmed check_4188d2d5268c_2 e :=
  positive_iff check_4188d2d5268c_2 e
example : tests check_4188d2d5268c_2 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第五十一条（节选）　（一）十五分钟社区生活服务圈，是指城市居民十五分钟步行或者农村居民十五分钟骑行可达范围内，配备生活所需基本服务功能与公共活动空间的社区生活单元。
分项释义同一对象核对
-/
def check_67152250d4cb_51 : Rule :=
  ⟨"十五分钟社区生活服务圈", "城市居民十五分钟步行或者农村居民十五分钟骑行可达范围内，配备生活所需基本服务功能与公共活动空间", "社区生活单元", none⟩
theorem rule_67152250d4cb_51 (e : Evidence) :
    positive (review check_67152250d4cb_51 e) ↔ confirmed check_67152250d4cb_51 e :=
  positive_iff check_67152250d4cb_51 e
example : tests check_67152250d4cb_51 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第三条（节选）　本条例所称绿色建筑，是指在建筑的全寿命期内，节约资源、保护环境、减少污染，为使用者提供健康、适用、高效的使用空间，最大限度地实现人与自然和谐共生的高质量建筑，包括民用建筑和工业建筑。
释义及其明列示例核对
-/
def check_f0914e60044f_3 : Rule :=
  ⟨"绿色建筑", "在建筑的全寿命期内，节约资源、保护环境、减少污染，为使用者提供健康、适用、高效的使用空间，最大限度地实现人与自然和谐共生", "高质量建筑", some "民用建筑和工业建筑"⟩
theorem rule_f0914e60044f_3 (e : Evidence) :
    positive (review check_f0914e60044f_3 e) ↔ confirmed check_f0914e60044f_3 e :=
  positive_iff check_f0914e60044f_3 e
example : tests check_f0914e60044f_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第六十一条（节选）　（一）大型公共建筑，是指单体建筑面积二万平方米以上的公共建筑。
分项释义同一对象核对
-/
def check_f0914e60044f_61 : Rule :=
  ⟨"大型公共建筑", "单体建筑面积二万平方米以上", "公共建筑", none⟩
theorem rule_f0914e60044f_61 (e : Evidence) :
    positive (review check_f0914e60044f_61 e) ↔ confirmed check_f0914e60044f_61 e :=
  positive_iff check_f0914e60044f_61 e
example : tests check_f0914e60044f_61 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第三条（节选）　本条例所称电动自行车，是指符合国家标准，以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动、电驱动功能的两轮自行车。
术语与末尾属类同一对象核对
-/
def check_096caa27ca8f_3 : Rule :=
  ⟨"电动自行车", "符合国家标准，以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动、电驱动功能", "两轮自行车", none⟩
theorem rule_096caa27ca8f_3 (e : Evidence) :
    positive (review check_096caa27ca8f_3 e) ↔ confirmed check_096caa27ca8f_3 e :=
  positive_iff check_096caa27ca8f_3 e
example : tests check_096caa27ca8f_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第三条（节选）　本条例所称分散式饮用水水源，是指供水人口不足一千人的供水水源。
术语与末尾属类同一对象核对
-/
def check_316db6803b46_3 : Rule :=
  ⟨"分散式饮用水水源", "供水人口不足一千人", "供水水源", none⟩
theorem rule_316db6803b46_3 (e : Evidence) :
    positive (review check_316db6803b46_3 e) ↔ confirmed check_316db6803b46_3 e :=
  positive_iff check_316db6803b46_3 e
example : tests check_316db6803b46_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
