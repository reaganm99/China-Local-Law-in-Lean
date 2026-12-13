import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第三条（节选）　本条例所称议案,是指在省人民代表大会会议期间1个代表团或者10名以上的代表联名,向省人民代表大会提出的属于省人民代表大会职权范围内的议事原案。
术语与末尾属类同一对象核对
-/
def check_50fde4d989b9_3 : Rule :=
  ⟨"议案,", "在省人民代表大会会议期间1个代表团或者10名以上的代表联名,向省人民代表大会提出的属于省人民代表大会职权范围内", "议事原案", none⟩
theorem rule_50fde4d989b9_3 (e : Evidence) :
    positive (review check_50fde4d989b9_3 e) ↔ confirmed check_50fde4d989b9_3 e :=
  positive_iff check_50fde4d989b9_3 e
example : tests check_50fde4d989b9_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第六十七条（节选）　本条例所称农作物，是指农业上栽培的各种植物，包括粮食作物、经济作物等。
释义及其明列示例核对
-/
def check_b2202d0dd9e2_67 : Rule :=
  ⟨"农作物", "农业上栽培", "各种植物", some "粮食作物、经济作物等"⟩
theorem rule_b2202d0dd9e2_67 (e : Evidence) :
    positive (review check_b2202d0dd9e2_67 e) ↔ confirmed check_b2202d0dd9e2_67 e :=
  positive_iff check_b2202d0dd9e2_67 e
example : tests check_b2202d0dd9e2_67 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第三十七条（节选）　农业固体废物，是指在农业生产活动中产生的固体废物。
术语与末尾属类同一对象核对
-/
def check_8be41f09ca4b_37 : Rule :=
  ⟨"农业固体废物", "在农业生产活动中产生", "固体废物", none⟩
theorem rule_8be41f09ca4b_37 (e : Evidence) :
    positive (review check_8be41f09ca4b_37 e) ↔ confirmed check_8be41f09ca4b_37 e :=
  positive_iff check_8be41f09ca4b_37 e
example : tests check_8be41f09ca4b_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第三十五条（节选）　本条例所称的指标流转价款是指非农建设占用耕地的单位为履行耕地占补平衡义务购买新增耕地指标的价款。
术语与末尾属类同一对象核对
-/
def check_02ae5f3ccc9d_35 : Rule :=
  ⟨"指标流转价款", "非农建设占用耕地的单位为履行耕地占补平衡义务购买新增耕地指标", "价款", none⟩
theorem rule_02ae5f3ccc9d_35 (e : Evidence) :
    positive (review check_02ae5f3ccc9d_35 e) ↔ confirmed check_02ae5f3ccc9d_35 e :=
  positive_iff check_02ae5f3ccc9d_35 e
example : tests check_02ae5f3ccc9d_35 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第四十八条（节选）　（四）燃气经营区域，是指燃气经营者依据市州、县级人民政府燃气管理部门的许可，依法对居民用户、公共建筑用户、商业用户、采暖空调用户、工业用户等提供经营服务的地域范围。
分项释义同一对象核对
-/
def check_fd9490a6d090_48 : Rule :=
  ⟨"燃气经营区域", "燃气经营者依据市州、县级人民政府燃气管理部门的许可，依法对居民用户、公共建筑用户、商业用户、采暖空调用户、工业用户等提供经营服务", "地域范围", none⟩
theorem rule_fd9490a6d090_48 (e : Evidence) :
    positive (review check_fd9490a6d090_48 e) ↔ confirmed check_fd9490a6d090_48 e :=
  positive_iff check_fd9490a6d090_48 e
example : tests check_fd9490a6d090_48 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第五十条（节选）　（一）公共数据，是指各级政务部门、具有公共管理和服务职能的组织及其技术支撑单位，在依法履行公共事务管理职责或者提供公共服务过程中收集、产生的数据；
分项释义同一对象核对
-/
def check_825fbb2010b8_50 : Rule :=
  ⟨"公共数据", "各级政务部门、具有公共管理和服务职能的组织及其技术支撑单位，在依法履行公共事务管理职责或者提供公共服务过程中收集、产生", "数据", none⟩
theorem rule_825fbb2010b8_50 (e : Evidence) :
    positive (review check_825fbb2010b8_50 e) ↔ confirmed check_825fbb2010b8_50 e :=
  positive_iff check_825fbb2010b8_50 e
example : tests check_825fbb2010b8_50 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第五十五条（节选）　招标投标交易平台，是指以数据电文形式完成招标投标交易活动的信息平台。
术语与末尾属类同一对象核对
-/
def check_f3c80488bb5b_55 : Rule :=
  ⟨"招标投标交易平台", "以数据电文形式完成招标投标交易活动", "信息平台", none⟩
theorem rule_f3c80488bb5b_55 (e : Evidence) :
    positive (review check_f3c80488bb5b_55 e) ↔ confirmed check_f3c80488bb5b_55 e :=
  positive_iff check_f3c80488bb5b_55 e
example : tests check_f3c80488bb5b_55 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第五十三条（节选）　（二）民用建筑节能，是指在保证民用建筑使用功能和室内热环境质量的前提下，降低其使用过程中能源消耗的活动。
分项释义同一对象核对
-/
def check_0149c14be79d_53 : Rule :=
  ⟨"民用建筑节能", "在保证民用建筑使用功能和室内热环境质量的前提下，降低其使用过程中能源消耗", "活动", none⟩
theorem rule_0149c14be79d_53 (e : Evidence) :
    positive (review check_0149c14be79d_53 e) ↔ confirmed check_0149c14be79d_53 e :=
  positive_iff check_0149c14be79d_53 e
example : tests check_0149c14be79d_53 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文节选
第三条（节选）　本条例所称气候资源，是指能被人类生产和生活所利用的光照、热量、降水、云水和风能、太阳能以及其他可开发利用的大气资源。
术语与末尾属类同一对象核对
-/
def check_d084b077a4f8_3 : Rule :=
  ⟨"气候资源", "能被人类生产和生活所利用的光照、热量、降水、云水和风能、太阳能以及其他可开发利用", "大气资源", none⟩
theorem rule_d084b077a4f8_3 (e : Evidence) :
    positive (review check_d084b077a4f8_3 e) ↔ confirmed check_d084b077a4f8_3 e :=
  positive_iff check_d084b077a4f8_3 e
example : tests check_d084b077a4f8_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第三十四条（节选）　（一）成排障碍物，是指在观测场围栏距障碍物最近点，向障碍物方向看去，单个物体或者两个单个物体的横向距离小于或者等于30米的集合物体在水平方向的最大遮挡角度大于22.5度的障碍物。
分项释义同一对象核对
-/
def check_f284913e1242_34 : Rule :=
  ⟨"成排障碍物", "在观测场围栏距障碍物最近点，向障碍物方向看去，单个物体或者两个单个物体的横向距离小于或者等于30米的集合物体在水平方向的最大遮挡角度大于22.5度", "障碍物", none⟩
theorem rule_f284913e1242_34 (e : Evidence) :
    positive (review check_f284913e1242_34 e) ↔ confirmed check_f284913e1242_34 e :=
  positive_iff check_f284913e1242_34 e
example : tests check_f284913e1242_34 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第三条（节选）　本条例所称气象灾害，是指因干旱、暴雨、冰雹、大风、雷电、大（浓）雾、高温、低温冷害等造成的灾害。
术语与末尾属类同一对象核对
-/
def check_4b4f544c5e69_3 : Rule :=
  ⟨"气象灾害", "因干旱、暴雨、冰雹、大风、雷电、大（浓）雾、高温、低温冷害等造成", "灾害", none⟩
theorem rule_4b4f544c5e69_3 (e : Evidence) :
    positive (review check_4b4f544c5e69_3 e) ↔ confirmed check_4b4f544c5e69_3 e :=
  positive_iff check_4b4f544c5e69_3 e
example : tests check_4b4f544c5e69_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第五十三条（节选）　港口，是指具有船舶进出、停泊、靠泊，旅客上下，货物装卸、驳运、储存等功能，具有相应的码头设施，由一定范围的水域和陆域组成的区域。
术语与末尾属类同一对象核对
-/
def check_0b4121f8d584_53 : Rule :=
  ⟨"港口", "具有船舶进出、停泊、靠泊，旅客上下，货物装卸、驳运、储存等功能，具有相应的码头设施，由一定范围的水域和陆域组成", "区域", none⟩
theorem rule_0b4121f8d584_53 (e : Evidence) :
    positive (review check_0b4121f8d584_53 e) ↔ confirmed check_0b4121f8d584_53 e :=
  positive_iff check_0b4121f8d584_53 e
example : tests check_0b4121f8d584_53 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第二十六条（节选）　本条例所称城市是指县级以上人民政府所在地的城镇。
术语与末尾属类同一对象核对
-/
def check_75633743746a_26 : Rule :=
  ⟨"城市", "县级以上人民政府所在地", "城镇", none⟩
theorem rule_75633743746a_26 (e : Evidence) :
    positive (review check_75633743746a_26 e) ↔ confirmed check_75633743746a_26 e :=
  positive_iff check_75633743746a_26 e
example : tests check_75633743746a_26 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第三条（节选）　本条例所称生态文明，是指以尊重自然、顺应自然和保护自然为理念，人与人和睦相处，人与自然、人与社会和谐共生、良性循环、全面发展、持续繁荣的社会形态。
术语与末尾属类同一对象核对
-/
def check_7dcdcdea39ef_3 : Rule :=
  ⟨"生态文明", "以尊重自然、顺应自然和保护自然为理念，人与人和睦相处，人与自然、人与社会和谐共生、良性循环、全面发展、持续繁荣", "社会形态", none⟩
theorem rule_7dcdcdea39ef_3 (e : Evidence) :
    positive (review check_7dcdcdea39ef_3 e) ↔ confirmed check_7dcdcdea39ef_3 e :=
  positive_iff check_7dcdcdea39ef_3 e
example : tests check_7dcdcdea39ef_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第三条（节选）　本条例所称的酱香型白酒，是指酱香型白酒国家标准中所定义的白酒类型。
术语与末尾属类同一对象核对
-/
def check_8d2333d41077_3 : Rule :=
  ⟨"酱香型白酒", "酱香型白酒国家标准中所定义", "白酒类型", none⟩
theorem rule_8d2333d41077_3 (e : Evidence) :
    positive (review check_8d2333d41077_3 e) ↔ confirmed check_8d2333d41077_3 e :=
  positive_iff check_8d2333d41077_3 e
example : tests check_8d2333d41077_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第六十条（节选）　本条例所称景区，是指在风景名胜区规划中，根据景源类型、景观特征或者游赏需求而划分的一定用地范围，包含有较多的景物和景点或者若干景群，形成相对独立的分区特征。
术语与末尾属类同一对象核对
-/
def check_5398ec2875e1_60 : Rule :=
  ⟨"景区", "在风景名胜区规划中，根据景源类型、景观特征或者游赏需求而划分的一定用地范围，包含有较多的景物和景点或者若干景群，形成相对独立", "分区特征", none⟩
theorem rule_5398ec2875e1_60 (e : Evidence) :
    positive (review check_5398ec2875e1_60 e) ↔ confirmed check_5398ec2875e1_60 e :=
  positive_iff check_5398ec2875e1_60 e
example : tests check_5398ec2875e1_60 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第三条（节选）　本条例所称高新技术产业，是指列入国家、省高新技术产业规划和高新技术产业化领域指南,具有知识密集、技术密集、资本密集和高风险、高经济效益等特征，能够推进新兴产业发展和促进传统产业改造提升，对国民经济和社会的全面协调可持续发展产生重要作用的产业。
术语与末尾属类同一对象核对
-/
def check_bb0aaecca007_3 : Rule :=
  ⟨"高新技术产业", "列入国家、省高新技术产业规划和高新技术产业化领域指南,具有知识密集、技术密集、资本密集和高风险、高经济效益等特征，能够推进新兴产业发展和促进传统产业改造提升，对国民经济和社会的全面协调可持续发展产生重要作用", "产业", none⟩
theorem rule_bb0aaecca007_3 (e : Evidence) :
    positive (review check_bb0aaecca007_3 e) ↔ confirmed check_bb0aaecca007_3 e :=
  positive_iff check_bb0aaecca007_3 e
example : tests check_bb0aaecca007_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第六十四条（节选）　（一）高速公路，是指符合国家高速公路工程技术标准，经验收合格向社会公告，专供车辆分道高速行驶，并全部控制出入的公路。
分项释义同一对象核对
-/
def check_286b61528f3a_64 : Rule :=
  ⟨"高速公路", "符合国家高速公路工程技术标准，经验收合格向社会公告，专供车辆分道高速行驶，并全部控制出入", "公路", none⟩
theorem rule_286b61528f3a_64 (e : Evidence) :
    positive (review check_286b61528f3a_64 e) ↔ confirmed check_286b61528f3a_64 e :=
  positive_iff check_286b61528f3a_64 e
example : tests check_286b61528f3a_64 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第二条（节选）　本条例所称黔中水利枢纽工程，是指经国家和省批准的，涉及贵阳市、安顺市、六盘水市、毕节市、黔南州及贵安新区，以城镇供水、农业灌溉为主，兼顾发电等综合利用的水库（含调蓄水库）、水源枢纽和输配水组成的水资源配置体系。
术语与末尾属类同一对象核对
-/
def check_707974229dac_2 : Rule :=
  ⟨"黔中水利枢纽工程", "经国家和省批准的，涉及贵阳市、安顺市、六盘水市、毕节市、黔南州及贵安新区，以城镇供水、农业灌溉为主，兼顾发电等综合利用的水库（含调蓄水库）、水源枢纽和输配水组成", "水资源配置体系", none⟩
theorem rule_707974229dac_2 (e : Evidence) :
    positive (review check_707974229dac_2 e) ↔ confirmed check_707974229dac_2 e :=
  positive_iff check_707974229dac_2 e
example : tests check_707974229dac_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
