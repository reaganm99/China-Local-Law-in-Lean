import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第十一条（节选）　市人民政府拟提请常务委员会会议审议的法规案应当与常务委员会年度立法计划相衔接。
衔接关系核对
-/
def check_9a18f0e06cd7_11 : Rule := ⟨"市人民政府拟提请常务委员会会议审议的法规案", .relation, "与", "常务委员会年度立法计划", "相衔接"⟩
theorem rule_9a18f0e06cd7_11 (e : Evidence) :
    review check_9a18f0e06cd7_11 e = .met ↔ fulfilled check_9a18f0e06cd7_11 e :=
  met_iff check_9a18f0e06cd7_11 e
example : tests check_9a18f0e06cd7_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第十六条（节选）　起草法规草案，应当采取座谈会、论证会等形式，广泛听取各方面的意见建议。
明示途径核对
-/
def check_9a18f0e06cd7_16 : Rule := ⟨"起草法规草案，", .means, "采取", "座谈会、论证会等形式", "广泛听取各方面的意见建议"⟩
theorem rule_9a18f0e06cd7_16 (e : Evidence) :
    review check_9a18f0e06cd7_16 e = .met ↔ fulfilled check_9a18f0e06cd7_16 e :=
  met_iff check_9a18f0e06cd7_16 e
example : tests check_9a18f0e06cd7_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市保护城市中学小学幼儿园建设用地若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927
原文节选
第三条（节选）　中学、小学、幼儿园的规划和建设，应当根据《福州市城市总体规划》和教育事业发展规划，合理布局，
遵照依据核对
-/
def check_1979440c2432_3 : Rule := ⟨"中学、小学、幼儿园的规划和建设，", .source, "根据", "《福州市城市总体规划》和教育事业发展规划", "合理布局"⟩
theorem rule_1979440c2432_3 (e : Evidence) :
    review check_1979440c2432_3 e = .met ↔ fulfilled check_1979440c2432_3 e :=
  met_iff check_1979440c2432_3 e
example : tests check_1979440c2432_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第六十一条（节选）　市、县（市、区）人民政府应当按照便民利民的原则，合理利用闽江（福州段）、大樟溪、敖江、龙江等江河以及城市内河两岸建设滨水园林，
遵照依据核对
-/
def check_7b43cc60864e_61 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "便民利民的原则", "合理利用闽江（福州段）、大樟溪、敖江、龙江等江河以及城市内河两岸建设滨水园林"⟩
theorem rule_7b43cc60864e_61 (e : Evidence) :
    review check_7b43cc60864e_61 e = .met ↔ fulfilled check_7b43cc60864e_61 e :=
  met_iff check_7b43cc60864e_61 e
example : tests check_7b43cc60864e_61 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文节选
第二条（节选）　农业技术推广应当依照有关农业技术推广的法律、法规和本规定执行。
遵照依据核对
-/
def check_10ebe3a58610_2 : Rule := ⟨"农业技术推广", .source, "依照", "有关农业技术推广的法律、法规和本规定", "执行"⟩
theorem rule_10ebe3a58610_2 (e : Evidence) :
    review check_10ebe3a58610_2 e = .met ↔ fulfilled check_10ebe3a58610_2 e :=
  met_iff check_10ebe3a58610_2 e
example : tests check_10ebe3a58610_2 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第四十五条（节选）　控制性详细规划动态维护应当依照法定程序实施，
遵照依据核对
-/
def check_563a7d952d40_45 : Rule := ⟨"控制性详细规划动态维护", .source, "依照", "法定程序", "实施"⟩
theorem rule_563a7d952d40_45 (e : Evidence) :
    review check_563a7d952d40_45 e = .met ↔ fulfilled check_563a7d952d40_45 e :=
  met_iff check_563a7d952d40_45 e
example : tests check_563a7d952d40_45 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市城市部分社会事业设施建设和保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d
原文节选
第八条（节选）　因城市建设需要拆迁社会事业设施的，拆迁人应当按照原性质、原规模予以重建；
遵照依据核对
-/
def check_e974e3eb899a_8 : Rule := ⟨"因城市建设需要拆迁社会事业设施的，拆迁人", .source, "按照", "原性质、原规模", "予以重建"⟩
theorem rule_e974e3eb899a_8 (e : Evidence) :
    review check_e974e3eb899a_8 e = .met ↔ fulfilled check_e974e3eb899a_8 e :=
  met_iff check_e974e3eb899a_8 e
example : tests check_e974e3eb899a_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第十一条（节选）　市、县（市、区）人民政府应当依据区域气象条件、自然地貌形态和大气环境承载能力，将城市通风廊道纳入国土空间规划，
遵照依据核对
-/
def check_d6b2df6b6a33_11 : Rule := ⟨"市、县（市、区）人民政府", .source, "依据", "区域气象条件、自然地貌形态和大气环境承载能力", "将城市通风廊道纳入国土空间规划"⟩
theorem rule_d6b2df6b6a33_11 (e : Evidence) :
    review check_d6b2df6b6a33_11 e = .met ↔ fulfilled check_d6b2df6b6a33_11 e :=
  met_iff check_d6b2df6b6a33_11 e
example : tests check_d6b2df6b6a33_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第二十三条（节选）　机关、团体、部队、企业事业单位和居民应当按照当地爱国卫生组织的统一安排，定期消杀蚊子、苍蝇、老鼠、蟑螂，
遵照依据核对
-/
def check_37220ab34002_23 : Rule := ⟨"机关、团体、部队、企业事业单位和居民", .source, "按照", "当地爱国卫生组织的统一安排", "定期消杀蚊子、苍蝇、老鼠、蟑螂"⟩
theorem rule_37220ab34002_23 (e : Evidence) :
    review check_37220ab34002_23 e = .met ↔ fulfilled check_37220ab34002_23 e :=
  met_iff check_37220ab34002_23 e
example : tests check_37220ab34002_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第十六条（节选）　志愿服务组织安排志愿者参加志愿服务活动时，应当与志愿者的年龄、健康状况等条件相适应，
适应关系核对
-/
def check_7493a0f21be0_16 : Rule := ⟨"志愿服务组织安排志愿者参加志愿服务活动时，", .relation, "与", "志愿者的年龄、健康状况等条件", "相适应"⟩
theorem rule_7493a0f21be0_16 (e : Evidence) :
    review check_7493a0f21be0_16 e = .met ↔ fulfilled check_7493a0f21be0_16 e :=
  met_iff check_7493a0f21be0_16 e
example : tests check_7493a0f21be0_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第九条（节选）　户外广告设置专项规划应当根据城市的风貌、格局和区域功能、道路特点等统一规划、整体设计，符合城乡规划、道路交通安全和城市容貌标准。
遵照依据核对
-/
def check_b3f0046e0a4e_9 : Rule := ⟨"户外广告设置专项规划", .source, "根据", "城市的风貌、格局和区域功能、道路特点等统一规划、整体设计", "符合城乡规划、道路交通安全和城市容貌标准"⟩
theorem rule_b3f0046e0a4e_9 (e : Evidence) :
    review check_b3f0046e0a4e_9 e = .met ↔ fulfilled check_b3f0046e0a4e_9 e :=
  met_iff check_b3f0046e0a4e_9 e
example : tests check_b3f0046e0a4e_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第十九条（节选）　实行二级保护的摩崖石刻，在其周边新建建筑物、构筑物，相关选址、布局、规模、高度、体量、造型、色调等应当与摩崖石刻的历史风貌以及周边环境相协调。
协调关系核对
-/
def check_f727615c6232_19 : Rule := ⟨"实行二级保护的摩崖石刻，在其周边新建建筑物、构筑物，相关选址、布局、规模、高度、体量、造型、色调等", .relation, "与", "摩崖石刻的历史风貌以及周边环境", "相协调"⟩
theorem rule_f727615c6232_19 (e : Evidence) :
    review check_f727615c6232_19 e = .met ↔ fulfilled check_f727615c6232_19 e :=
  met_iff check_f727615c6232_19 e
example : tests check_f727615c6232_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第十三条（节选）　国家兴办的水工程，水行政主管部门应当按照设计规范要求提出工程管理单位的设置方案，报同级人民政府批准。
遵照依据核对
-/
def check_2a1923a44b40_13 : Rule := ⟨"国家兴办的水工程，水行政主管部门", .source, "按照", "设计规范要求提出工程管理单位的设置方案", "报同级人民政府批准"⟩
theorem rule_2a1923a44b40_13 (e : Evidence) :
    review check_2a1923a44b40_13 e = .met ↔ fulfilled check_2a1923a44b40_13 e :=
  met_iff check_2a1923a44b40_13 e
example : tests check_2a1923a44b40_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第二十六条（节选）　晋安河、西湖等城市湿地，住房和城乡建设、园林绿化主管部门应当采取水系连通、引水补水、污染防治等保护修复措施，提升城市湿地生态质量，
明示途径核对
-/
def check_39f63e2f1184_26 : Rule := ⟨"晋安河、西湖等城市湿地，住房和城乡建设、园林绿化主管部门", .means, "采取", "水系连通、引水补水、污染防治等保护修复措施", "提升城市湿地生态质量"⟩
theorem rule_39f63e2f1184_26 (e : Evidence) :
    review check_39f63e2f1184_26 e = .met ↔ fulfilled check_39f63e2f1184_26 e :=
  met_iff check_39f63e2f1184_26 e
example : tests check_39f63e2f1184_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第十六条（节选）　经批准使用绿化保护带林地的单位和个人应当采取保护林地的有效措施，维护绿化景观，
明示途径核对
-/
def check_f7de1b83eb1d_16 : Rule := ⟨"经批准使用绿化保护带林地的单位和个人", .means, "采取", "保护林地的有效措施", "维护绿化景观"⟩
theorem rule_f7de1b83eb1d_16 (e : Evidence) :
    review check_f7de1b83eb1d_16 e = .met ↔ fulfilled check_f7de1b83eb1d_16 e :=
  met_iff check_f7de1b83eb1d_16 e
example : tests check_f7de1b83eb1d_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第六条（节选）　广播、电视、报刊、网络媒体等应当通过多种形式宣传老年教育工作，
明示途径核对
-/
def check_d7bf4fdee09a_6 : Rule := ⟨"广播、电视、报刊、网络媒体等", .means, "通过", "多种形式", "宣传老年教育工作"⟩
theorem rule_d7bf4fdee09a_6 (e : Evidence) :
    review check_d7bf4fdee09a_6 e = .met ↔ fulfilled check_d7bf4fdee09a_6 e :=
  met_iff check_d7bf4fdee09a_6 e
example : tests check_d7bf4fdee09a_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第十二条（节选）　在规划轨道交通车站周边用地时，应当结合客流量、换乘需要，预留必要的机动车和非机动车停车场、公共汽车和出租汽车站点、公共便民自行车站点等公共设施和疏散空间。
结合情形核对
-/
def check_c1c8ed7b74ac_12 : Rule := ⟨"在规划轨道交通车站周边用地时，", .circumstance, "结合", "客流量、换乘需要", "预留必要的机动车和非机动车停车场、公共汽车和出租汽车站点、公共便民自行车站点等公共设施和疏散空间"⟩
theorem rule_c1c8ed7b74ac_12 (e : Evidence) :
    review check_c1c8ed7b74ac_12 e = .met ↔ fulfilled check_c1c8ed7b74ac_12 e :=
  met_iff check_c1c8ed7b74ac_12 e
example : tests check_c1c8ed7b74ac_12 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第十三条（节选）　负责土地储备的机构应当根据轨道交通规划和周边情况，将符合条件的用地纳入土地储备。
遵照依据核对
-/
def check_c1c8ed7b74ac_13 : Rule := ⟨"负责土地储备的机构", .source, "根据", "轨道交通规划和周边情况", "将符合条件的用地纳入土地储备"⟩
theorem rule_c1c8ed7b74ac_13 (e : Evidence) :
    review check_c1c8ed7b74ac_13 e = .met ↔ fulfilled check_c1c8ed7b74ac_13 e :=
  met_iff check_c1c8ed7b74ac_13 e
example : tests check_c1c8ed7b74ac_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第十五条（节选）　轨道交通工程建设期间，轨道交通建设单位应当采取措施，保护沿线上方和周边已有建（构）筑物、设施以及管线的安全。
明示途径核对
-/
def check_c1c8ed7b74ac_15 : Rule := ⟨"轨道交通工程建设期间，轨道交通建设单位", .means, "采取", "措施", "保护沿线上方和周边已有建（构）筑物、设施以及管线的安全"⟩
theorem rule_c1c8ed7b74ac_15 (e : Evidence) :
    review check_c1c8ed7b74ac_15 e = .met ↔ fulfilled check_c1c8ed7b74ac_15 e :=
  met_iff check_c1c8ed7b74ac_15 e
example : tests check_c1c8ed7b74ac_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第十四条（节选）　市、县（市、区）文化主管部门和保护单位应当通过向社会招募学员等方式，推广实施家族传承、师徒传承与现代职业教育相结合的传承人培养模式。
明示途径核对
-/
def check_f3a21e21da68_14 : Rule := ⟨"市、县（市、区）文化主管部门和保护单位", .means, "通过", "向社会招募学员等方式", "推广实施家族传承、师徒传承与现代职业教育相结合的传承人培养模式"⟩
theorem rule_f3a21e21da68_14 (e : Evidence) :
    review check_f3a21e21da68_14 e = .met ↔ fulfilled check_f3a21e21da68_14 e :=
  met_iff check_f3a21e21da68_14 e
example : tests check_f3a21e21da68_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第十三条（节选）　风景名胜区建设应当按照批准的规划进行。
遵照依据核对
-/
def check_f0449ff03fe0_13 : Rule := ⟨"风景名胜区建设", .source, "按照", "批准的规划", "进行"⟩
theorem rule_f0449ff03fe0_13 (e : Evidence) :
    review check_f0449ff03fe0_13 e = .met ↔ fulfilled check_f0449ff03fe0_13 e :=
  met_iff check_f0449ff03fe0_13 e
example : tests check_f0449ff03fe0_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
