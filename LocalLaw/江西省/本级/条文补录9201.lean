import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第三条（节选）　本条例所称人力资源市场，是指人力资源的供给方与需求方通过市场机制实现人力资源流动配置，以及人力资源服务机构为供需双方提供相关服务的市场。
术语与末尾属类同一对象核对
-/
def check_c2c209d22cd7_3 : Rule :=
  ⟨"人力资源市场", "人力资源的供给方与需求方通过市场机制实现人力资源流动配置，以及人力资源服务机构为供需双方提供相关服务", "市场", none⟩
theorem rule_c2c209d22cd7_3 (e : Evidence) :
    positive (review check_c2c209d22cd7_3 e) ↔ confirmed check_c2c209d22cd7_3 e :=
  positive_iff check_c2c209d22cd7_3 e
example : tests check_c2c209d22cd7_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第三条（节选）　本条例所称传统村落，是指形成较早，拥有较为丰富的物质和非物质文化遗产，具备一定历史、文化、科学、艺术、社会、经济价值，具有地域文化特色或者传统风貌的村落。
术语与末尾属类同一对象核对
-/
def check_ec49ceb88006_3 : Rule :=
  ⟨"传统村落", "形成较早，拥有较为丰富的物质和非物质文化遗产，具备一定历史、文化、科学、艺术、社会、经济价值，具有地域文化特色或者传统风貌", "村落", none⟩
theorem rule_ec49ceb88006_3 (e : Evidence) :
    positive (review check_ec49ceb88006_3 e) ↔ confirmed check_ec49ceb88006_3 e :=
  positive_iff check_ec49ceb88006_3 e
example : tests check_ec49ceb88006_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第五十一条（节选）　(三)候鸟集中分布区，是指只有国家重点保护候鸟种群或大量候鸟生存、繁衍、集群活动的特定区域；
分项释义同一对象核对
-/
def check_8654a3aeaf9c_51 : Rule :=
  ⟨"候鸟集中分布区", "只有国家重点保护候鸟种群或大量候鸟生存、繁衍、集群活动", "特定区域", none⟩
theorem rule_8654a3aeaf9c_51 (e : Evidence) :
    positive (review check_8654a3aeaf9c_51 e) ↔ confirmed check_8654a3aeaf9c_51 e :=
  positive_iff check_8654a3aeaf9c_51 e
example : tests check_8654a3aeaf9c_51 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第五十二条（节选）　（一）公路路政管理，是指为保障公路完好、安全和畅通，依法保护公路、公路用地及公路附属设施，管理公路两侧建筑控制区的行政管理行为。
分项释义同一对象核对
-/
def check_ce5dd1c93fb7_52 : Rule :=
  ⟨"公路路政管理", "为保障公路完好、安全和畅通，依法保护公路、公路用地及公路附属设施，管理公路两侧建筑控制区", "行政管理行为", none⟩
theorem rule_ce5dd1c93fb7_52 (e : Evidence) :
    positive (review check_ce5dd1c93fb7_52 e) ↔ confirmed check_ce5dd1c93fb7_52 e :=
  positive_iff check_ce5dd1c93fb7_52 e
example : tests check_ce5dd1c93fb7_52 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第三条（节选）　本条例所称城市和镇控制性详细规划，是指以依法批准的城市、镇总体规划为依据，对城市、镇建设用地的使用性质、使用强度和道路、工程管线、公共配套设施以及空间环境等控制要求作出的规划。
术语与末尾属类同一对象核对
-/
def check_466bca7dd46a_3 : Rule :=
  ⟨"城市和镇控制性详细规划", "以依法批准的城市、镇总体规划为依据，对城市、镇建设用地的使用性质、使用强度和道路、工程管线、公共配套设施以及空间环境等控制要求作出", "规划", none⟩
theorem rule_466bca7dd46a_3 (e : Evidence) :
    positive (review check_466bca7dd46a_3 e) ↔ confirmed check_466bca7dd46a_3 e :=
  positive_iff check_466bca7dd46a_3 e
example : tests check_466bca7dd46a_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第四十七条（节选）　（三）城市更新片区策划方案，是指以城市体检为基础，落实城市更新专项规划和相关政策要求，应用城市设计手段，综合考虑未来发展定位、存量资源统筹、公共要素配置、空间布局完善等因素，确定更新总量控制、规划调整建议和原则、更新项目划定等相关内容的综合性方案。
分项释义同一对象核对
-/
def check_17ff11528cde_47 : Rule :=
  ⟨"城市更新片区策划方案", "以城市体检为基础，落实城市更新专项规划和相关政策要求，应用城市设计手段，综合考虑未来发展定位、存量资源统筹、公共要素配置、空间布局完善等因素，确定更新总量控制、规划调整建议和原则、更新项目划定等相关内容", "综合性方案", none⟩
theorem rule_17ff11528cde_47 (e : Evidence) :
    positive (review check_17ff11528cde_47 e) ↔ confirmed check_17ff11528cde_47 e :=
  positive_iff check_17ff11528cde_47 e
example : tests check_17ff11528cde_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第五十二条（节选）　（一）耕地，是指种植农作物的土地，包括熟地、新开发复垦整理地、休闲地、轮歇地、草田轮作地；
释义及其明列示例核对
-/
def check_e091b4510f99_52 : Rule :=
  ⟨"耕地", "种植农作物", "土地", some "熟地、新开发复垦整理地、休闲地、轮歇地、草田轮作地"⟩
theorem rule_e091b4510f99_52 (e : Evidence) :
    positive (review check_e091b4510f99_52 e) ↔ confirmed check_e091b4510f99_52 e :=
  positive_iff check_e091b4510f99_52 e
example : tests check_e091b4510f99_52 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第三条（节选）　本条例所称河长制湖长制，是指在江河水域设立河长、湖泊水域设立湖长，由河长、湖长对其责任水域的水资源保护、水域岸线管理、水污染防治和水环境治理等工作予以监督和协调，督促或者建议政府及相关部门履行法定职责，解决突出问题的机制。
术语与末尾属类同一对象核对
-/
def check_87b30ca91a15_3 : Rule :=
  ⟨"河长制湖长制", "在江河水域设立河长、湖泊水域设立湖长，由河长、湖长对其责任水域的水资源保护、水域岸线管理、水污染防治和水环境治理等工作予以监督和协调，督促或者建议政府及相关部门履行法定职责，解决突出问题", "机制", none⟩
theorem rule_87b30ca91a15_3 (e : Evidence) :
    positive (review check_87b30ca91a15_3 e) ↔ confirmed check_87b30ca91a15_3 e :=
  positive_iff check_87b30ca91a15_3 e
example : tests check_87b30ca91a15_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第三十七条（节选）　（五）四至，是指山林坐落地东、南、西、北或周边的具体界址。
分项释义同一对象核对
-/
def check_a044e6e804ab_37 : Rule :=
  ⟨"四至", "山林坐落地东、南、西、北或周边", "具体界址", none⟩
theorem rule_a044e6e804ab_37 (e : Evidence) :
    positive (review check_a044e6e804ab_37 e) ↔ confirmed check_a044e6e804ab_37 e :=
  positive_iff check_a044e6e804ab_37 e
example : tests check_a044e6e804ab_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第四十九条（节选）　（一）轻度干旱，是指旱情对农作物正常生长开始造成不利影响，受旱地区受旱面积占耕地面积的百分之五至百分之二十；
分项释义同一对象核对
-/
def check_71cb889bf1d7_49 : Rule :=
  ⟨"轻度干旱", "旱情对农作物正常生长开始造成不利影响，受旱地区受旱面积占耕地面积", "百分之五至百分之二十", none⟩
theorem rule_71cb889bf1d7_49 (e : Evidence) :
    positive (review check_71cb889bf1d7_49 e) ↔ confirmed check_71cb889bf1d7_49 e :=
  positive_iff check_71cb889bf1d7_49 e
example : tests check_71cb889bf1d7_49 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第三条（节选）　（一）村庄是指农村村民居住和从事各种生产的聚居点；
分项释义同一对象核对
-/
def check_c1bc5351dba3_3 : Rule :=
  ⟨"村庄", "农村村民居住和从事各种生产", "聚居点", none⟩
theorem rule_c1bc5351dba3_3 (e : Evidence) :
    positive (review check_c1bc5351dba3_3 e) ↔ confirmed check_c1bc5351dba3_3 e :=
  positive_iff check_c1bc5351dba3_3 e
example : tests check_c1bc5351dba3_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第三十七条（节选）　本条例所称的红色档案，是指中国共产党领导下，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、教育功能、纪念意义的档案。
术语与末尾属类同一对象核对
-/
def check_df63097d177b_37 : Rule :=
  ⟨"红色档案", "中国共产党领导下，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、教育功能、纪念意义", "档案", none⟩
theorem rule_df63097d177b_37 (e : Evidence) :
    positive (review check_df63097d177b_37 e) ↔ confirmed check_df63097d177b_37 e :=
  positive_iff check_df63097d177b_37 e
example : tests check_df63097d177b_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第三十六条（节选）　（一）气候资源区划，是指对一定区域范围内的气候资源，按照相关特征的差异程度，依据特定指标参数划分出若干等级的区域单位的活动。
分项释义同一对象核对
-/
def check_0e237a72c83b_36 : Rule :=
  ⟨"气候资源区划", "对一定区域范围内的气候资源，按照相关特征的差异程度，依据特定指标参数划分出若干等级的区域单位", "活动", none⟩
theorem rule_0e237a72c83b_36 (e : Evidence) :
    positive (review check_0e237a72c83b_36 e) ↔ confirmed check_0e237a72c83b_36 e :=
  positive_iff check_0e237a72c83b_36 e
example : tests check_0e237a72c83b_36 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第十七条（节选）　纯公益性水利工程管理单位，是指承担防洪、排涝等水利工程管理运行维护任务的水利工程管理单位；
术语与末尾属类同一对象核对
-/
def check_1719c6a94816_17 : Rule :=
  ⟨"纯公益性水利工程管理单位", "承担防洪、排涝等水利工程管理运行维护任务", "水利工程管理单位", none⟩
theorem rule_1719c6a94816_17 (e : Evidence) :
    positive (review check_1719c6a94816_17 e) ↔ confirmed check_1719c6a94816_17 e :=
  positive_iff check_1719c6a94816_17 e
example : tests check_1719c6a94816_17 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第六十二条（节选）　（二）乡镇自用船舶，是指用于农业生产、日常生活等用途的非营业性船舶。
分项释义同一对象核对
-/
def check_44737141bb83_62 : Rule :=
  ⟨"乡镇自用船舶", "用于农业生产、日常生活等用途", "非营业性船舶", none⟩
theorem rule_44737141bb83_62 (e : Evidence) :
    positive (review check_44737141bb83_62 e) ↔ confirmed check_44737141bb83_62 e :=
  positive_iff check_44737141bb83_62 e
example : tests check_44737141bb83_62 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第三条（节选）　本条例所称职业资格证书，是指县级以上人民政府劳动保障行政部门为考核鉴定合格的人员核发的，证明其具备某种职业所需要的专业知识、操作技能和工作能力的凭证。
术语与末尾属类同一对象核对
-/
def check_1ca409835cf5_3 : Rule :=
  ⟨"职业资格证书", "县级以上人民政府劳动保障行政部门为考核鉴定合格的人员核发的，证明其具备某种职业所需要的专业知识、操作技能和工作能力", "凭证", none⟩
theorem rule_1ca409835cf5_3 (e : Evidence) :
    positive (review check_1ca409835cf5_3 e) ↔ confirmed check_1ca409835cf5_3 e :=
  positive_iff check_1ca409835cf5_3 e
example : tests check_1ca409835cf5_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第二条（节选）　本条例所称的股份合作企业，是指以合作制为基础，参照股份制原则，实行劳动合作和资本合作相结合，财产按股份所有，依法设立的企业法人。
术语与末尾属类同一对象核对
-/
def check_05dc7d1961b0_2 : Rule :=
  ⟨"股份合作企业", "以合作制为基础，参照股份制原则，实行劳动合作和资本合作相结合，财产按股份所有，依法设立", "企业法人", none⟩
theorem rule_05dc7d1961b0_2 (e : Evidence) :
    positive (review check_05dc7d1961b0_2 e) ↔ confirmed check_05dc7d1961b0_2 e :=
  positive_iff check_05dc7d1961b0_2 e
example : tests check_05dc7d1961b0_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
