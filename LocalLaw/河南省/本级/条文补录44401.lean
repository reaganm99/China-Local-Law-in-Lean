import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第二十七条（节选）　支持国家生物育种产业创新中心、神农种业实验室、中国农业科学院中原研究中心、种质资源库（圃、场）等发挥公益属性，为中原农谷的种业科技成果转化提供数据开放、技术验证、检验检测、示范应用等服务，为中原农谷科技成果的落地推广提供便利。
适用对象与法定事项的地方条文列举
-/
-- 只列政策支持所列单位为中原农谷成果转化提供的公益服务类别。第一项取「国家生物育种产业创新中心」这类主体或条件，第二项取「数据开放」这类对应事项。
def listedPair_1fe9cc259ca2_27 (scope item : String) : Bool :=
  (["国家生物育种产业创新中心", "神农种业实验室", "中国农业科学院中原研究中心", "种质资源库（圃、场）"] : List String).contains scope && (["数据开放", "技术验证", "检验检测", "示范应用"] : List String).contains item
theorem rule_1fe9cc259ca2_27 (s i : String) :
    listedPair_1fe9cc259ca2_27 s i = true ↔ s ∈ (["国家生物育种产业创新中心", "神农种业实验室", "中国农业科学院中原研究中心", "种质资源库（圃、场）"] : List String) ∧ i ∈ (["数据开放", "技术验证", "检验检测", "示范应用"] : List String) := by
  simp only [listedPair_1fe9cc259ca2_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1fe9cc259ca2_27 "国家生物育种产业创新中心" "数据开放" = true := by decide
example : listedPair_1fe9cc259ca2_27 "种质资源库（圃、场）" "示范应用" = true := by decide
example : listedPair_1fe9cc259ca2_27 "国家生物育种产业创新中心" "未列事项" = false := by decide
example : listedPair_1fe9cc259ca2_27 "未列对象" "示范应用" = false := by decide

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第三十六条（节选）　中原农谷应当根据种业研发实际需要，完善隔离检疫、冷链物流、电商仓储等配套设施，建设标准化种子、种苗、种畜（禽）交易市场，为种业产业发展提供基础支撑。
适用对象与法定事项的地方条文列举
-/
-- 按种业研发实际需要完善的配套设施类别。第一项取「中原农谷」这类主体或条件，第二项取「隔离检疫」这类对应事项。
def listedPair_1fe9cc259ca2_36 (scope item : String) : Bool :=
  (["中原农谷"] : List String).contains scope && (["隔离检疫", "冷链物流", "电商仓储"] : List String).contains item
theorem rule_1fe9cc259ca2_36 (s i : String) :
    listedPair_1fe9cc259ca2_36 s i = true ↔ s ∈ (["中原农谷"] : List String) ∧ i ∈ (["隔离检疫", "冷链物流", "电商仓储"] : List String) := by
  simp only [listedPair_1fe9cc259ca2_36, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1fe9cc259ca2_36 "中原农谷" "隔离检疫" = true := by decide
example : listedPair_1fe9cc259ca2_36 "中原农谷" "电商仓储" = true := by decide
example : listedPair_1fe9cc259ca2_36 "中原农谷" "未列事项" = false := by decide
example : listedPair_1fe9cc259ca2_36 "未列对象" "电商仓储" = false := by decide

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第十九条（节选）　支持农业资源综合开发，推行绿色生产方式，采用节水、节肥、节药、节能等先进种植养殖技术和设备，发展高效生态循环农业。
适用对象与法定事项的地方条文列举
-/
-- 支持农业资源综合开发中所列的资源节约目标。第一项取「绿色生产方式」这类主体或条件，第二项取「节水」这类对应事项。
def listedPair_5f8b6588fa94_19 (scope item : String) : Bool :=
  (["绿色生产方式"] : List String).contains scope && (["节水", "节肥", "节药", "节能"] : List String).contains item
theorem rule_5f8b6588fa94_19 (s i : String) :
    listedPair_5f8b6588fa94_19 s i = true ↔ s ∈ (["绿色生产方式"] : List String) ∧ i ∈ (["节水", "节肥", "节药", "节能"] : List String) := by
  simp only [listedPair_5f8b6588fa94_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5f8b6588fa94_19 "绿色生产方式" "节水" = true := by decide
example : listedPair_5f8b6588fa94_19 "绿色生产方式" "节能" = true := by decide
example : listedPair_5f8b6588fa94_19 "绿色生产方式" "未列事项" = false := by decide
example : listedPair_5f8b6588fa94_19 "未列对象" "节能" = false := by decide

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第三十一条（节选）　交通、气象、环保、卫生防疫、社会保障和公用事业等社会公共服务单位应当准确、及时、全面地提供与群众生产生活相关的信息服务，逐步应用信息技术开展业务。
适用对象与法定事项的地方条文列举
-/
-- 所列公共服务单位对群众生产生活相关信息服务的三项要求。第一项取「交通」这类主体或条件，第二项取「准确」这类对应事项。
def listedPair_87e005b3f4a7_31 (scope item : String) : Bool :=
  (["交通", "气象", "环保", "卫生防疫", "社会保障", "公用事业"] : List String).contains scope && (["准确", "及时", "全面"] : List String).contains item
theorem rule_87e005b3f4a7_31 (s i : String) :
    listedPair_87e005b3f4a7_31 s i = true ↔ s ∈ (["交通", "气象", "环保", "卫生防疫", "社会保障", "公用事业"] : List String) ∧ i ∈ (["准确", "及时", "全面"] : List String) := by
  simp only [listedPair_87e005b3f4a7_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_87e005b3f4a7_31 "交通" "准确" = true := by decide
example : listedPair_87e005b3f4a7_31 "公用事业" "全面" = true := by decide
example : listedPair_87e005b3f4a7_31 "交通" "未列事项" = false := by decide
example : listedPair_87e005b3f4a7_31 "未列对象" "全面" = false := by decide

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第二十七条（节选）　经检疫合格的动物、动物产品，由动物防疫监督机构出具检疫证明，动物产品同时加盖或者加封动物防疫监督机构统一使用的验讫标志。
适用对象与法定事项的地方条文列举
-/
-- 仅核对检疫合格后出具证明的机关，产品验讫标志另计。第一项取「动物」这类主体或条件，第二项取「动物防疫监督机构」这类对应事项。
def listedPair_7cfaf9c5b680_27 (scope item : String) : Bool :=
  (["动物", "动物产品"] : List String).contains scope && (["动物防疫监督机构"] : List String).contains item
theorem rule_7cfaf9c5b680_27 (s i : String) :
    listedPair_7cfaf9c5b680_27 s i = true ↔ s ∈ (["动物", "动物产品"] : List String) ∧ i ∈ (["动物防疫监督机构"] : List String) := by
  simp only [listedPair_7cfaf9c5b680_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7cfaf9c5b680_27 "动物" "动物防疫监督机构" = true := by decide
example : listedPair_7cfaf9c5b680_27 "动物产品" "动物防疫监督机构" = true := by decide
example : listedPair_7cfaf9c5b680_27 "动物" "未列事项" = false := by decide
example : listedPair_7cfaf9c5b680_27 "未列对象" "动物防疫监督机构" = false := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第六十三条（节选）　农民自建三层以下住宅、抢险救灾及其他临时性房屋建筑和军事等国家规定的工程等建筑市场活动不适用本条例。
适用对象与法定事项的地方条文列举
-/
-- 限上述建筑市场活动。第一项取「农民自建三层以下住宅」这类主体或条件，第二项取「不适用本条例」这类对应事项。
def listedPair_7e283fb819b8_63 (scope item : String) : Bool :=
  (["农民自建三层以下住宅", "抢险救灾及其他临时性房屋建筑"] : List String).contains scope && (["不适用本条例"] : List String).contains item
theorem rule_7e283fb819b8_63 (s i : String) :
    listedPair_7e283fb819b8_63 s i = true ↔ s ∈ (["农民自建三层以下住宅", "抢险救灾及其他临时性房屋建筑"] : List String) ∧ i ∈ (["不适用本条例"] : List String) := by
  simp only [listedPair_7e283fb819b8_63, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7e283fb819b8_63 "农民自建三层以下住宅" "不适用本条例" = true := by decide
example : listedPair_7e283fb819b8_63 "抢险救灾及其他临时性房屋建筑" "不适用本条例" = true := by decide
example : listedPair_7e283fb819b8_63 "农民自建三层以下住宅" "未列事项" = false := by decide
example : listedPair_7e283fb819b8_63 "未列对象" "不适用本条例" = false := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第五条（节选）　植物检疫人员在执行植物检疫任务时，应穿着植物检疫制服和佩带检疫标志，出示植物检疫员证和行政执法证件。
适用对象与法定事项的地方条文列举
-/
-- 执行任务时应当出示的两种证件。第一项取「植物检疫人员」这类主体或条件，第二项取「植物检疫员证」这类对应事项。
def listedPair_1dfc8830a085_5 (scope item : String) : Bool :=
  (["植物检疫人员"] : List String).contains scope && (["植物检疫员证", "行政执法证件"] : List String).contains item
theorem rule_1dfc8830a085_5 (s i : String) :
    listedPair_1dfc8830a085_5 s i = true ↔ s ∈ (["植物检疫人员"] : List String) ∧ i ∈ (["植物检疫员证", "行政执法证件"] : List String) := by
  simp only [listedPair_1dfc8830a085_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1dfc8830a085_5 "植物检疫人员" "植物检疫员证" = true := by decide
example : listedPair_1dfc8830a085_5 "植物检疫人员" "行政执法证件" = true := by decide
example : listedPair_1dfc8830a085_5 "植物检疫人员" "未列事项" = false := by decide
example : listedPair_1dfc8830a085_5 "未列对象" "行政执法证件" = false := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第十九条（节选）　各级植物检疫机构对本地区的种子、苗木等繁殖材料的繁育、生产基地，应当实施产地检疫。
适用对象与法定事项的地方条文列举
-/
-- 各级植物检疫机构对本地区所列繁殖材料繁育生产基地的职责。第一项取「种子」这类主体或条件，第二项取「产地检疫」这类对应事项。
def listedPair_1dfc8830a085_19 (scope item : String) : Bool :=
  (["种子", "苗木"] : List String).contains scope && (["产地检疫"] : List String).contains item
theorem rule_1dfc8830a085_19 (s i : String) :
    listedPair_1dfc8830a085_19 s i = true ↔ s ∈ (["种子", "苗木"] : List String) ∧ i ∈ (["产地检疫"] : List String) := by
  simp only [listedPair_1dfc8830a085_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1dfc8830a085_19 "种子" "产地检疫" = true := by decide
example : listedPair_1dfc8830a085_19 "苗木" "产地检疫" = true := by decide
example : listedPair_1dfc8830a085_19 "种子" "未列事项" = false := by decide
example : listedPair_1dfc8830a085_19 "未列对象" "产地检疫" = false := by decide

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第八条（节选）　专职人民武装干部应当优先从人民武装学校毕业学员、军队转业军官和其他大中专院校毕业生中选配；
适用对象与法定事项的地方条文列举
-/
-- 列明优先选配来源，不排除后续列举的其他来源。第一项取「专职人民武装干部」这类主体或条件，第二项取「人民武装学校毕业学员」这类对应事项。
def listedPair_94404d7f15c9_8 (scope item : String) : Bool :=
  (["专职人民武装干部"] : List String).contains scope && (["人民武装学校毕业学员", "军队转业军官", "其他大中专院校毕业生"] : List String).contains item
theorem rule_94404d7f15c9_8 (s i : String) :
    listedPair_94404d7f15c9_8 s i = true ↔ s ∈ (["专职人民武装干部"] : List String) ∧ i ∈ (["人民武装学校毕业学员", "军队转业军官", "其他大中专院校毕业生"] : List String) := by
  simp only [listedPair_94404d7f15c9_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_94404d7f15c9_8 "专职人民武装干部" "人民武装学校毕业学员" = true := by decide
example : listedPair_94404d7f15c9_8 "专职人民武装干部" "其他大中专院校毕业生" = true := by decide
example : listedPair_94404d7f15c9_8 "专职人民武装干部" "未列事项" = false := by decide
example : listedPair_94404d7f15c9_8 "未列对象" "其他大中专院校毕业生" = false := by decide

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第十条（节选）　河南省科学院设立理事会，实行院长负责制，采用以研究所、实验室、产业研究院、中试基地、实验装置等为主体的运行模式。
适用对象与法定事项的地方条文列举
-/
-- 核对组织管理体制。第一项取「河南省科学院」这类主体或条件，第二项取「设立理事会」这类对应事项。
def listedPair_beedab703199_10 (scope item : String) : Bool :=
  (["河南省科学院"] : List String).contains scope && (["设立理事会", "实行院长负责制"] : List String).contains item
theorem rule_beedab703199_10 (s i : String) :
    listedPair_beedab703199_10 s i = true ↔ s ∈ (["河南省科学院"] : List String) ∧ i ∈ (["设立理事会", "实行院长负责制"] : List String) := by
  simp only [listedPair_beedab703199_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_beedab703199_10 "河南省科学院" "设立理事会" = true := by decide
example : listedPair_beedab703199_10 "河南省科学院" "实行院长负责制" = true := by decide
example : listedPair_beedab703199_10 "河南省科学院" "未列事项" = false := by decide
example : listedPair_beedab703199_10 "未列对象" "实行院长负责制" = false := by decide

end LocalLaw.Supplement
