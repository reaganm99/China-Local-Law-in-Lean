import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《四川省促进川菜发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b
原文节选
第二十八条（节选）　川菜，是指形成、发展于巴蜀地区，体现巴蜀饮食文化和烹饪技艺的地方菜系，包括川味菜肴、面点小吃、火锅等类别。
释义及其明列示例核对
-/
def check_330e0bd7a221_28 : Rule :=
  ⟨"川菜", "形成、发展于巴蜀地区，体现巴蜀饮食文化和烹饪技艺", "地方菜系", some "川味菜肴、面点小吃、火锅等类别"⟩
theorem rule_330e0bd7a221_28 (e : Evidence) :
    positive (review check_330e0bd7a221_28 e) ↔ confirmed check_330e0bd7a221_28 e :=
  positive_iff check_330e0bd7a221_28 e
example : tests check_330e0bd7a221_28 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第三十条（节选）　（一）散装水泥，是指不使用包装袋，直接通过专用设备出厂、运输、储存和使用的水泥。
分项释义同一对象核对
-/
def check_94f90ffcbcdb_30 : Rule :=
  ⟨"散装水泥", "不使用包装袋，直接通过专用设备出厂、运输、储存和使用", "水泥", none⟩
theorem rule_94f90ffcbcdb_30 (e : Evidence) :
    positive (review check_94f90ffcbcdb_30 e) ↔ confirmed check_94f90ffcbcdb_30 e :=
  positive_iff check_94f90ffcbcdb_30 e
example : tests check_94f90ffcbcdb_30 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第十一条（节选）　村镇总体规划，指乡级行政区域内村、集镇布点规划及相应的各项建设的整体部署。
术语与末尾属类同一对象核对
-/
def check_2ae89507143a_11 : Rule :=
  ⟨"村镇总体规划", "乡级行政区域内村、集镇布点规划及相应的各项建设", "整体部署", none⟩
theorem rule_2ae89507143a_11 (e : Evidence) :
    positive (review check_2ae89507143a_11 e) ↔ confirmed check_2ae89507143a_11 e :=
  positive_iff check_2ae89507143a_11 e
example : tests check_2ae89507143a_11 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第五十七条（节选）　本条例所称重点取水户，是指河道外地表水年许可取水量二十万立方米以上、地下水年许可取水量五万立方米以上的非农取水户和设计灌溉面积五万亩以上的大中型灌区。
术语与末尾属类同一对象核对
-/
def check_f870708159c4_57 : Rule :=
  ⟨"重点取水户", "河道外地表水年许可取水量二十万立方米以上、地下水年许可取水量五万立方米以上的非农取水户和设计灌溉面积五万亩以上", "大中型灌区", none⟩
theorem rule_f870708159c4_57 (e : Evidence) :
    positive (review check_f870708159c4_57 e) ↔ confirmed check_f870708159c4_57 e :=
  positive_iff check_f870708159c4_57 e
example : tests check_f870708159c4_57 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第七十条（节选）　（一）亮海，是指泸沽湖水体中无挺水植物遮挡覆盖的敞亮水域；
分项释义同一对象核对
-/
def check_1c156a77d699_70 : Rule :=
  ⟨"亮海", "泸沽湖水体中无挺水植物遮挡覆盖", "敞亮水域", none⟩
theorem rule_1c156a77d699_70 (e : Evidence) :
    positive (review check_1c156a77d699_70 e) ↔ confirmed check_1c156a77d699_70 e :=
  positive_iff check_1c156a77d699_70 e
example : tests check_1c156a77d699_70 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第六十九条（节选）　（一）燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气、页岩气）、液化石油气和人工煤气等。
释义及其明列示例核对
-/
def check_ce5c5d4d2554_69 : Rule :=
  ⟨"燃气", "作为燃料使用并符合一定要求", "气体燃料", some "天然气（含煤层气、页岩气）、液化石油气和人工煤气等"⟩
theorem rule_ce5c5d4d2554_69 (e : Evidence) :
    positive (review check_ce5c5d4d2554_69 e) ↔ confirmed check_ce5c5d4d2554_69 e :=
  positive_iff check_ce5c5d4d2554_69 e
example : tests check_ce5c5d4d2554_69 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第十条（节选）　（四）风力发电保护区，是指风力发电设备区向外侧水平延伸50米并垂直于地面所形成的两平行面内的区域。
分项释义同一对象核对
-/
def check_3d0f2a230e2c_10 : Rule :=
  ⟨"风力发电保护区", "风力发电设备区向外侧水平延伸50米并垂直于地面所形成的两平行面内", "区域", none⟩
theorem rule_3d0f2a230e2c_10 (e : Evidence) :
    positive (review check_3d0f2a230e2c_10 e) ↔ confirmed check_3d0f2a230e2c_10 e :=
  positive_iff check_3d0f2a230e2c_10 e
example : tests check_3d0f2a230e2c_10 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文节选
第二十一条（节选）　食盐批发，是指食盐定点批发企业向其他食盐定点批发企业、零售单位（含个体经营者），以及直接对食品加工企业（含个体工商户）、餐饮、酒店及商业性集中用餐单位等销售食盐的活动。
术语与末尾属类同一对象核对
-/
def check_1e9cd5f54d14_21 : Rule :=
  ⟨"食盐批发", "食盐定点批发企业向其他食盐定点批发企业、零售单位（含个体经营者），以及直接对食品加工企业（含个体工商户）、餐饮、酒店及商业性集中用餐单位等销售食盐", "活动", none⟩
theorem rule_1e9cd5f54d14_21 (e : Evidence) :
    positive (review check_1e9cd5f54d14_21 e) ↔ confirmed check_1e9cd5f54d14_21 e :=
  positive_iff check_1e9cd5f54d14_21 e
example : tests check_1e9cd5f54d14_21 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织等信用主体，在社会和经济活动中履行法定义务、约定义务和践行承诺的状态。
术语与末尾属类同一对象核对
-/
def check_cce8bf4aba01_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织等信用主体，在社会和经济活动中履行法定义务、约定义务和践行承诺", "状态", none⟩
theorem rule_cce8bf4aba01_3 (e : Evidence) :
    positive (review check_cce8bf4aba01_3 e) ↔ confirmed check_cce8bf4aba01_3 e :=
  positive_iff check_cce8bf4aba01_3 e
example : tests check_cce8bf4aba01_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第三条（节选）　本条例所称绿化，是指对一切宜林、宜竹、宜草、宜花的地段以及沙化土地因地制宜地种植树竹花草等，保护和扩大土地的绿色植被。
术语与末尾属类同一对象核对
-/
def check_1da57659e7a6_3 : Rule :=
  ⟨"绿化", "对一切宜林、宜竹、宜草、宜花的地段以及沙化土地因地制宜地种植树竹花草等，保护和扩大土地", "绿色植被", none⟩
theorem rule_1da57659e7a6_3 (e : Evidence) :
    positive (review check_1da57659e7a6_3 e) ↔ confirmed check_1da57659e7a6_3 e :=
  positive_iff check_1da57659e7a6_3 e
example : tests check_1da57659e7a6_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第四十一条（节选）　（四）航道整治建筑物，是指用于整治航道的起束水、导流、导沙、固滩和护岸等作用的建筑物。
分项释义同一对象核对
-/
def check_ffaa3a4b6ce0_41 : Rule :=
  ⟨"航道整治建筑物", "用于整治航道的起束水、导流、导沙、固滩和护岸等作用", "建筑物", none⟩
theorem rule_ffaa3a4b6ce0_41 (e : Evidence) :
    positive (review check_ffaa3a4b6ce0_41 e) ↔ confirmed check_ffaa3a4b6ce0_41 e :=
  positive_iff check_ffaa3a4b6ce0_41 e
example : tests check_ffaa3a4b6ce0_41 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第三条（节选）　本条例所称行政执法监督，是指上级人民政府对下级人民政府、县级以上地方人民政府对所属工作部门、上级工作部门对下级工作部门行政执法活动的监督。
术语与末尾属类同一对象核对
-/
def check_1f564556526d_3 : Rule :=
  ⟨"行政执法监督", "上级人民政府对下级人民政府、县级以上地方人民政府对所属工作部门、上级工作部门对下级工作部门行政执法活动", "监督", none⟩
theorem rule_1f564556526d_3 (e : Evidence) :
    positive (review check_1f564556526d_3 e) ↔ confirmed check_1f564556526d_3 e :=
  positive_iff check_1f564556526d_3 e
example : tests check_1f564556526d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第三十三条（节选）　本条例所称电磁辐射污染是指人类活动产生的超过国家电磁辐射排放标准的非电离辐射。
术语与末尾属类同一对象核对
-/
def check_a693e8884dc3_33 : Rule :=
  ⟨"电磁辐射污染", "人类活动产生的超过国家电磁辐射排放标准", "非电离辐射", none⟩
theorem rule_a693e8884dc3_33 (e : Evidence) :
    positive (review check_a693e8884dc3_33 e) ↔ confirmed check_a693e8884dc3_33 e :=
  positive_iff check_a693e8884dc3_33 e
example : tests check_a693e8884dc3_33 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第二条（节选）　本条例所称长江水源涵养保护，是指在四川省境内长江流域的江河发源地和集水区对植被、土壤、水源的保护。
术语与末尾属类同一对象核对
-/
def check_7a3dcbde77b3_2 : Rule :=
  ⟨"长江水源涵养保护", "在四川省境内长江流域的江河发源地和集水区对植被、土壤、水源", "保护", none⟩
theorem rule_7a3dcbde77b3_2 (e : Evidence) :
    positive (review check_7a3dcbde77b3_2 e) ↔ confirmed check_7a3dcbde77b3_2 e :=
  positive_iff check_7a3dcbde77b3_2 e
example : tests check_7a3dcbde77b3_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第四十二条（节选）　（一）行政事业性收费，是指国家机关、事业单位、代行政府职能的社会团体和其他组织向公民、法人和其他组织提供特定服务过程中按照成本补偿和非盈利性原则收取的费用。
分项释义同一对象核对
-/
def check_9285a0a8458d_42 : Rule :=
  ⟨"行政事业性收费", "国家机关、事业单位、代行政府职能的社会团体和其他组织向公民、法人和其他组织提供特定服务过程中按照成本补偿和非盈利性原则收取", "费用", none⟩
theorem rule_9285a0a8458d_42 (e : Evidence) :
    positive (review check_9285a0a8458d_42 e) ↔ confirmed check_9285a0a8458d_42 e :=
  positive_iff check_9285a0a8458d_42 e
example : tests check_9285a0a8458d_42 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第五十条（节选）　（二）风景名胜区，是指风景名胜资源集中、自然环境优美、具有一定规模和游览条件，经国务院或者省人民政府批准公布、划定范围，供人游览、观赏、休息和进行科学文化活动的地域。
分项释义同一对象核对
-/
def check_176ca4b79cef_50 : Rule :=
  ⟨"风景名胜区", "风景名胜资源集中、自然环境优美、具有一定规模和游览条件，经国务院或者省人民政府批准公布、划定范围，供人游览、观赏、休息和进行科学文化活动", "地域", none⟩
theorem rule_176ca4b79cef_50 (e : Evidence) :
    positive (review check_176ca4b79cef_50 e) ↔ confirmed check_176ca4b79cef_50 e :=
  positive_iff check_176ca4b79cef_50 e
example : tests check_176ca4b79cef_50 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第四十六条（节选）　分散式饮用水水源，是指集中式饮用水水源之外的其他提供饮用水的水体。
术语与末尾属类同一对象核对
-/
def check_9a7ad601dfb4_46 : Rule :=
  ⟨"分散式饮用水水源", "集中式饮用水水源之外的其他提供饮用水", "水体", none⟩
theorem rule_9a7ad601dfb4_46 (e : Evidence) :
    positive (review check_9a7ad601dfb4_46 e) ↔ confirmed check_9a7ad601dfb4_46 e :=
  positive_iff check_9a7ad601dfb4_46 e
example : tests check_9a7ad601dfb4_46 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第六十一条（节选）　（一）高速公路，是指按照国家公路工程技术标准建设的专供汽车分道高速行驶并全部控制出入的多车道公路及其附属设施，以及划定为高速公路管理的区域。
分项释义同一对象核对
-/
def check_e5669cdbddaf_61 : Rule :=
  ⟨"高速公路", "按照国家公路工程技术标准建设的专供汽车分道高速行驶并全部控制出入的多车道公路及其附属设施，以及划定为高速公路管理", "区域", none⟩
theorem rule_e5669cdbddaf_61 (e : Evidence) :
    positive (review check_e5669cdbddaf_61 e) ↔ confirmed check_e5669cdbddaf_61 e :=
  positive_iff check_e5669cdbddaf_61 e
example : tests check_e5669cdbddaf_61 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
