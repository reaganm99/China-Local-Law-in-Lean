import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第二条（节选）　本规定所称人民建议，是指公民、法人和其他组织等（以下称建议人）为了维护国家利益、社会公共利益，促进城市建设和发展，提升城市治理水平，改进国家机关工作，向本市各级国家机关提出的建议。
术语与末尾属类同一对象核对
-/
def check_0235666387e4_2 : Rule :=
  ⟨"人民建议", "公民、法人和其他组织等（以下称建议人）为了维护国家利益、社会公共利益，促进城市建设和发展，提升城市治理水平，改进国家机关工作，向本市各级国家机关提出", "建议", none⟩
theorem rule_0235666387e4_2 (e : Evidence) :
    positive (review check_0235666387e4_2 e) ↔ confirmed check_0235666387e4_2 e :=
  positive_iff check_0235666387e4_2 e
example : tests check_0235666387e4_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第五十四条（节选）　（一）举办单位，是指负责制定和实施会展活动计划方案，对会展活动进行统筹、组织和安排的单位；
分项释义同一对象核对
-/
def check_56181f5cf451_54 : Rule :=
  ⟨"举办单位", "负责制定和实施会展活动计划方案，对会展活动进行统筹、组织和安排", "单位", none⟩
theorem rule_56181f5cf451_54 (e : Evidence) :
    positive (review check_56181f5cf451_54 e) ↔ confirmed check_56181f5cf451_54 e :=
  positive_iff check_56181f5cf451_54 e
example : tests check_56181f5cf451_54 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第九十二条（节选）　（一）专有部分，是指在构造上及利用上具有独立性，由单个业主独立使用、处分的物业部位。
分项释义同一对象核对
-/
def check_8951bc663b8b_92 : Rule :=
  ⟨"专有部分", "在构造上及利用上具有独立性，由单个业主独立使用、处分", "物业部位", none⟩
theorem rule_8951bc663b8b_92 (e : Evidence) :
    positive (review check_8951bc663b8b_92 e) ↔ confirmed check_8951bc663b8b_92 e :=
  positive_iff check_8951bc663b8b_92 e
example : tests check_8951bc663b8b_92 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第二条（节选）　本条例所称的公路，是指本市行政区域内的国道、省道、县道、乡道和纳入公路规划的村道，包括公路桥梁、公路涵洞和公路隧道。
释义及其明列示例核对
-/
def check_a738fb39af4d_2 : Rule :=
  ⟨"公路", "本市行政区域内的国道、省道、县道、乡道和纳入公路规划", "村道", some "公路桥梁、公路涵洞和公路隧道"⟩
theorem rule_a738fb39af4d_2 (e : Evidence) :
    positive (review check_a738fb39af4d_2 e) ↔ confirmed check_a738fb39af4d_2 e :=
  positive_iff check_a738fb39af4d_2 e
example : tests check_a738fb39af4d_2 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第二十七条（节选）　报纸，是指有固定名称、刊期、开版，每周至少出版一期的连续出版物。
术语与末尾属类同一对象核对
-/
def check_d51453dc2516_27 : Rule :=
  ⟨"报纸", "有固定名称、刊期、开版，每周至少出版一期", "连续出版物", none⟩
theorem rule_d51453dc2516_27 (e : Evidence) :
    positive (review check_d51453dc2516_27 e) ↔ confirmed check_d51453dc2516_27 e :=
  positive_iff check_d51453dc2516_27 e
example : tests check_d51453dc2516_27 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第二条（节选）　本条例所称的出租汽车，是指按照乘客和用户意愿提供客运服务或者车辆租赁服务的客车。
术语与末尾属类同一对象核对
-/
def check_b73823c17155_2 : Rule :=
  ⟨"出租汽车", "按照乘客和用户意愿提供客运服务或者车辆租赁服务", "客车", none⟩
theorem rule_b73823c17155_2 (e : Evidence) :
    positive (review check_b73823c17155_2 e) ↔ confirmed check_b73823c17155_2 e :=
  positive_iff check_b73823c17155_2 e
example : tests check_b73823c17155_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第三十九条（节选）　（一）预收资金，是指经营者通过发行单用途卡所预收的资金总额；
分项释义同一对象核对
-/
def check_99fe222c87bb_39 : Rule :=
  ⟨"预收资金", "经营者通过发行单用途卡所预收", "资金总额", none⟩
theorem rule_99fe222c87bb_39 (e : Evidence) :
    positive (review check_99fe222c87bb_39 e) ↔ confirmed check_99fe222c87bb_39 e :=
  positive_iff check_99fe222c87bb_39 e
example : tests check_99fe222c87bb_39 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第四十五条（节选）　快速路，是指城市道路中设有中央分隔带，具有四条以上的车道，全部或者部分采用立体交叉与控制出入，供车辆以较高的速度行驶的城市道路。
术语与末尾属类同一对象核对
-/
def check_228b198d9dc6_45 : Rule :=
  ⟨"快速路", "城市道路中设有中央分隔带，具有四条以上的车道，全部或者部分采用立体交叉与控制出入，供车辆以较高的速度行驶", "城市道路", none⟩
theorem rule_228b198d9dc6_45 (e : Evidence) :
    positive (review check_228b198d9dc6_45 e) ↔ confirmed check_228b198d9dc6_45 e :=
  positive_iff check_228b198d9dc6_45 e
example : tests check_228b198d9dc6_45 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第五条（节选）　生产经营单位主要负责人，是指生产经营单位的法定代表人、实际负有本单位生产经营最高管理权限的人员。
术语与末尾属类同一对象核对
-/
def check_52431c4bad2c_5 : Rule :=
  ⟨"生产经营单位主要负责人", "生产经营单位的法定代表人、实际负有本单位生产经营最高管理权限", "人员", none⟩
theorem rule_52431c4bad2c_5 (e : Evidence) :
    positive (review check_52431c4bad2c_5 e) ↔ confirmed check_52431c4bad2c_5 e :=
  positive_iff check_52431c4bad2c_5 e
example : tests check_52431c4bad2c_5 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第六十二条（节选）　（三）政府投资，是指在本市行政区域内使用政府性资金进行的固定资产投资活动。
分项释义同一对象核对
-/
def check_0520e5e1d2ae_62 : Rule :=
  ⟨"政府投资", "在本市行政区域内使用政府性资金进行", "固定资产投资活动", none⟩
theorem rule_0520e5e1d2ae_62 (e : Evidence) :
    positive (review check_0520e5e1d2ae_62 e) ↔ confirmed check_0520e5e1d2ae_62 e :=
  positive_iff check_0520e5e1d2ae_62 e
example : tests check_0520e5e1d2ae_62 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第二条（节选）　（一）数据，是指任何以电子或者其他方式对信息的记录。
分项释义同一对象核对
-/
def check_73ae098bb7c2_2 : Rule :=
  ⟨"数据", "任何以电子或者其他方式对信息", "记录", none⟩
theorem rule_73ae098bb7c2_2 (e : Evidence) :
    positive (review check_73ae098bb7c2_2 e) ↔ confirmed check_73ae098bb7c2_2 e :=
  positive_iff check_73ae098bb7c2_2 e
example : tests check_73ae098bb7c2_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第四十一条（节选）　本条例所称游艺机是指经市文化行政管理部门审核，允许向未成年人开放的游戏机。
术语与末尾属类同一对象核对
-/
def check_108575d75441_41 : Rule :=
  ⟨"游艺机", "经市文化行政管理部门审核，允许向未成年人开放", "游戏机", none⟩
theorem rule_108575d75441_41 (e : Evidence) :
    positive (review check_108575d75441_41 e) ↔ confirmed check_108575d75441_41 e :=
  positive_iff check_108575d75441_41 e
example : tests check_108575d75441_41 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第三十七条（节选）　本条例所称的红色档案，是指中国共产党领导下，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、教育意义、纪念意义的档案。
术语与末尾属类同一对象核对
-/
def check_d5645e67f5b6_37 : Rule :=
  ⟨"红色档案", "中国共产党领导下，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、教育意义、纪念意义", "档案", none⟩
theorem rule_d5645e67f5b6_37 (e : Evidence) :
    positive (review check_d5645e67f5b6_37 e) ↔ confirmed check_d5645e67f5b6_37 e :=
  positive_iff check_d5645e67f5b6_37 e
example : tests check_d5645e67f5b6_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第四十七条（节选）　（一）营业性水路运输，是指为社会服务，发生各种方式运费结算的水路运输。
分项释义同一对象核对
-/
def check_8e8be50d9280_47 : Rule :=
  ⟨"营业性水路运输", "为社会服务，发生各种方式运费结算", "水路运输", none⟩
theorem rule_8e8be50d9280_47 (e : Evidence) :
    positive (review check_8e8be50d9280_47 e) ↔ confirmed check_8e8be50d9280_47 e :=
  positive_iff check_8e8be50d9280_47 e
example : tests check_8e8be50d9280_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第二条（节选）　本条例所称社会信用,是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称信息主体），在社会和经济活动中遵守法定义务或者履行约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_a75a1106ebe2_2 : Rule :=
  ⟨"社会信用,", "具有完全民事行为能力的自然人、法人和非法人组织（以下统称信息主体），在社会和经济活动中遵守法定义务或者履行约定义务", "状态", none⟩
theorem rule_a75a1106ebe2_2 (e : Evidence) :
    positive (review check_a75a1106ebe2_2 e) ↔ confirmed check_a75a1106ebe2_2 e :=
  positive_iff check_a75a1106ebe2_2 e
example : tests check_a75a1106ebe2_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第十一条（节选）　最低生活保障边缘家庭，是指未纳入最低生活保障范围，在本市共同生活的家庭成员人均可支配收入和家庭财产符合本市最低生活保障边缘家庭申请专项救助经济状况认定标准的本市户籍家庭。
术语与末尾属类同一对象核对
-/
def check_f63336d1b683_11 : Rule :=
  ⟨"最低生活保障边缘家庭", "未纳入最低生活保障范围，在本市共同生活的家庭成员人均可支配收入和家庭财产符合本市最低生活保障边缘家庭申请专项救助经济状况认定标准", "本市户籍家庭", none⟩
theorem rule_f63336d1b683_11 (e : Evidence) :
    positive (review check_f63336d1b683_11 e) ↔ confirmed check_f63336d1b683_11 e :=
  positive_iff check_f63336d1b683_11 e
example : tests check_f63336d1b683_11 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第七十六条（节选）　（一）重点用能单位，是指年综合能源消费量五千吨标准煤以上的用能单位。
分项释义同一对象核对
-/
def check_0ed908e1adff_76 : Rule :=
  ⟨"重点用能单位", "年综合能源消费量五千吨标准煤以上", "用能单位", none⟩
theorem rule_0ed908e1adff_76 (e : Evidence) :
    positive (review check_0ed908e1adff_76 e) ↔ confirmed check_0ed908e1adff_76 e :=
  positive_iff check_0ed908e1adff_76 e
example : tests check_0ed908e1adff_76 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第四十条（节选）　定量包装商品，是指以销售为目的，在一定量限范围内具有统一的质量、体积、长度标注的预包装商品。
术语与末尾属类同一对象核对
-/
def check_65e3201e740e_40 : Rule :=
  ⟨"定量包装商品", "以销售为目的，在一定量限范围内具有统一的质量、体积、长度标注", "预包装商品", none⟩
theorem rule_65e3201e740e_40 (e : Evidence) :
    positive (review check_65e3201e740e_40 e) ↔ confirmed check_65e3201e740e_40 e :=
  positive_iff check_65e3201e740e_40 e
example : tests check_65e3201e740e_40 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
