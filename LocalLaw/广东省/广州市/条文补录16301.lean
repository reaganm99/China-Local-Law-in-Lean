import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第三十五条（节选）　不动产登记机构发现有下列情形之一，造成不动产登记簿记载事项错误的，应当按照有关规定办理更正登记或者注销登记，但不动产权利已由善意第三人取得或者更正登记、注销登记将给公共利益造成重大损害的除外：（一）司法机关、行政机关、仲裁机构生效法律文书或者文件证明当事人通过隐瞒真实情况或者伪造有关证件、文件等非法手段获取不动产登记的；（二）不动产登记所依据的权属来源证明文件被生效法律文书撤销、确认无效、解除的；
按引导语核对前两项的归属
-/
def check_7def60b050f4_35 : Rule :=
  ⟨"不动产登记机构发现有下列情形之一，造成不动产登记簿记载事项错误的，应当按照有关规定办理更正登记或者注销登记，但不动产权利已由善意第三人取得或者更正登记、注销登记将给公共利益造成重大损害的除外", .member, "司法机关、行政机关、仲裁机构生效法律文书或者文件证明当事人通过隐瞒真实情况或者伪造有关证件、文件等非法手段获取不动产登记的", "不动产登记所依据的权属来源证明文件被生效法律文书撤销、确认无效、解除的"⟩
theorem rule_7def60b050f4_35 (e : Evidence) (i : Position) :
    review check_7def60b050f4_35 e i = .listed ↔
    e.applies check_7def60b050f4_35 i (words check_7def60b050f4_35 i) = .yes ∧
    e.fact check_7def60b050f4_35 i (words check_7def60b050f4_35 i) = .yes :=
  positive_iff check_7def60b050f4_35 e i
example : tests check_7def60b050f4_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第十一条（节选）　公共停车场、专用停车场应当符合以下条件：（一）按照有关标准和规范设置停车场的出入口、标志牌，进行地面硬底化处理；（二）按照有关标准和规范安装车轮挡，设置交通标志、标线；
按引导语核对前两项义务
-/
def check_bf1f06d0e7b9_11 : Rule :=
  ⟨"公共停车场、专用停车场应当符合以下条件", .must, "按照有关标准和规范设置停车场的出入口、标志牌，进行地面硬底化处理", "按照有关标准和规范安装车轮挡，设置交通标志、标线"⟩
theorem rule_bf1f06d0e7b9_11 (e : Evidence) (i : Position) :
    review check_bf1f06d0e7b9_11 e i = .fulfilled ↔
    e.applies check_bf1f06d0e7b9_11 i (words check_bf1f06d0e7b9_11 i) = .yes ∧
    e.fact check_bf1f06d0e7b9_11 i (words check_bf1f06d0e7b9_11 i) = .yes :=
  positive_iff check_bf1f06d0e7b9_11 e i
example : tests check_bf1f06d0e7b9_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第二十七条（节选）　公园管理机构应当按照下列要求养护公园绿化，维护各类设施，做好环卫保洁工作：（一）植物栽培符合园林栽培技术规程，植被长势良好，植物造型美观；（二）建（构）筑物以及园内各类设施、标牌外观完好，符合规范，及时更换或者补设损毁、缺失的设施；
按引导语核对前两项的归属
-/
def check_7f49e8eb3eca_27 : Rule :=
  ⟨"公园管理机构应当按照下列要求养护公园绿化，维护各类设施，做好环卫保洁工作", .member, "植物栽培符合园林栽培技术规程，植被长势良好，植物造型美观", "建（构）筑物以及园内各类设施、标牌外观完好，符合规范，及时更换或者补设损毁、缺失的设施"⟩
theorem rule_7f49e8eb3eca_27 (e : Evidence) (i : Position) :
    review check_7f49e8eb3eca_27 e i = .listed ↔
    e.applies check_7f49e8eb3eca_27 i (words check_7f49e8eb3eca_27 i) = .yes ∧
    e.fact check_7f49e8eb3eca_27 i (words check_7f49e8eb3eca_27 i) = .yes :=
  positive_iff check_7f49e8eb3eca_27 e i
example : tests check_7f49e8eb3eca_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第四十条（节选）　公园管理机构应当规范服务行为，为游人提供方便、舒适的游园服务：（一）在公园主要出入口的显著位置设置公园简介、游园示意图、游园须知、公园管理机构名称和投诉、举报电话，在主要路口设置指示标牌；（二）各类标志标牌设置应当符合公共信息标志标准化的要求，文字和图形符合标准，内容明确清晰，采用中英文或者其他外文对照标识，对有历史意义和文化内涵的建（构）筑物和园林景观设置景物介绍牌；
按引导语核对前两项的归属
-/
def check_7f49e8eb3eca_40 : Rule :=
  ⟨"公园管理机构应当规范服务行为，为游人提供方便、舒适的游园服务", .member, "在公园主要出入口的显著位置设置公园简介、游园示意图、游园须知、公园管理机构名称和投诉、举报电话，在主要路口设置指示标牌", "各类标志标牌设置应当符合公共信息标志标准化的要求，文字和图形符合标准，内容明确清晰，采用中英文或者其他外文对照标识，对有历史意义和文化内涵的建（构）筑物和园林景观设置景物介绍牌"⟩
theorem rule_7f49e8eb3eca_40 (e : Evidence) (i : Position) :
    review check_7f49e8eb3eca_40 e i = .listed ↔
    e.applies check_7f49e8eb3eca_40 i (words check_7f49e8eb3eca_40 i) = .yes ∧
    e.fact check_7f49e8eb3eca_40 i (words check_7f49e8eb3eca_40 i) = .yes :=
  positive_iff check_7f49e8eb3eca_40 e i
example : tests check_7f49e8eb3eca_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第二十二条（节选）　区公安机关应当建立犬只登记电子档案，记载下列事项：（一）养犬人姓名或者名称、地址、联系方式；（二）犬只的品种、出生时间、主要体貌特征和照片；
按引导语核对前两项的归属
-/
def check_c559b71113f0_22 : Rule :=
  ⟨"区公安机关应当建立犬只登记电子档案，记载下列事项", .member, "养犬人姓名或者名称、地址、联系方式", "犬只的品种、出生时间、主要体貌特征和照片"⟩
theorem rule_c559b71113f0_22 (e : Evidence) (i : Position) :
    review check_c559b71113f0_22 e i = .listed ↔
    e.applies check_c559b71113f0_22 i (words check_c559b71113f0_22 i) = .yes ∧
    e.fact check_c559b71113f0_22 i (words check_c559b71113f0_22 i) = .yes :=
  positive_iff check_c559b71113f0_22 e i
example : tests check_c559b71113f0_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第四十一条（节选）　相关行政管理部门及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员给予通报批评、行政处分；构成犯罪的，由司法机关依法追究刑事责任：（一）公安机关为不符合条件的养犬人办理养犬登记或者续期手续的；（二）公安机关对符合条件的养犬人，无正当理由不予办理或者未在规定的期限内办理养犬登记、续期、变更、注销等手续的；
按引导语核对前两项的归属
-/
def check_c559b71113f0_41 : Rule :=
  ⟨"相关行政管理部门及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员给予通报批评、行政处分；构成犯罪的，由司法机关依法追究刑事责任", .member, "公安机关为不符合条件的养犬人办理养犬登记或者续期手续的", "公安机关对符合条件的养犬人，无正当理由不予办理或者未在规定的期限内办理养犬登记、续期、变更、注销等手续的"⟩
theorem rule_c559b71113f0_41 (e : Evidence) (i : Position) :
    review check_c559b71113f0_41 e i = .listed ↔
    e.applies check_c559b71113f0_41 i (words check_c559b71113f0_41 i) = .yes ∧
    e.fact check_c559b71113f0_41 i (words check_c559b71113f0_41 i) = .yes :=
  positive_iff check_c559b71113f0_41 e i
example : tests check_c559b71113f0_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第四十二条（节选）　卫生健康部门应当完善医疗服务网络，支持各类医疗卫生机构建立合作关系，指导、督促和激励基层医疗卫生机构为老年人提供下列服务：（一）建立和完善家庭医生签约制度；（二）建立老年人健康档案，提供健康教育、健康管理、慢性病管理等基本公共卫生服务；
按引导语核对前两项的归属
-/
def check_9082bdd79955_42 : Rule :=
  ⟨"卫生健康部门应当完善医疗服务网络，支持各类医疗卫生机构建立合作关系，指导、督促和激励基层医疗卫生机构为老年人提供下列服务", .member, "建立和完善家庭医生签约制度", "建立老年人健康档案，提供健康教育、健康管理、慢性病管理等基本公共卫生服务"⟩
theorem rule_9082bdd79955_42 (e : Evidence) (i : Position) :
    review check_9082bdd79955_42 e i = .listed ↔
    e.applies check_9082bdd79955_42 i (words check_9082bdd79955_42 i) = .yes ∧
    e.fact check_9082bdd79955_42 i (words check_9082bdd79955_42 i) = .yes :=
  positive_iff check_9082bdd79955_42 e i
example : tests check_9082bdd79955_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第五十条（节选）　地名、交通、建设、教育等有关行政管理部门及其工作人员有下列行为之一的，由本级人民政府或者上级人民政府有关行政管理部门责令改正，通报批评；情节严重的，由任免机关或者监察机关对负有直接责任的主管人员和其他直接责任人员，依法追究行政责任：（一）未按照本规定第十八条第二款规定将博物馆纳入城市标识系统的；（二）未按照本规定第四十条第三款规定制定鼓励利用博物馆资源开展教学、社会实践活动的规范性文件的；3.其他玩忽职守、滥用职权、徇私舞弊的行为。
按引导语核对前两项的归属
-/
def check_a7d4bffbd845_50 : Rule :=
  ⟨"地名、交通、建设、教育等有关行政管理部门及其工作人员有下列行为之一的，由本级人民政府或者上级人民政府有关行政管理部门责令改正，通报批评；情节严重的，由任免机关或者监察机关对负有直接责任的主管人员和其他直接责任人员，依法追究行政责任", .member, "未按照本规定第十八条第二款规定将博物馆纳入城市标识系统的", "未按照本规定第四十条第三款规定制定鼓励利用博物馆资源开展教学、社会实践活动的规范性文件的；3.其他玩忽职守、滥用职权、徇私舞弊的行为"⟩
theorem rule_a7d4bffbd845_50 (e : Evidence) (i : Position) :
    review check_a7d4bffbd845_50 e i = .listed ↔
    e.applies check_a7d4bffbd845_50 i (words check_a7d4bffbd845_50 i) = .yes ∧
    e.fact check_a7d4bffbd845_50 i (words check_a7d4bffbd845_50 i) = .yes :=
  positive_iff check_a7d4bffbd845_50 e i
example : tests check_a7d4bffbd845_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第五十一条（节选）　利用或者主要利用市、区级财政性资金设立的博物馆及其工作人员有下列行为之一的，由文物行政主管部门或者监察机关责令限期改正；情节严重的，由任免机关或者监察机关对负有直接责任的主管人员和其他直接责任人员依法追究行政责任：（一）未按照本规定第十五条第四款规定出具接受捐赠凭证或者未编制、公布受赠目录的；（二）未按照本规定第二十六条规定编制、公布藏品征集规划和年度计划的；
按引导语核对前两项的归属
-/
def check_a7d4bffbd845_51 : Rule :=
  ⟨"利用或者主要利用市、区级财政性资金设立的博物馆及其工作人员有下列行为之一的，由文物行政主管部门或者监察机关责令限期改正；情节严重的，由任免机关或者监察机关对负有直接责任的主管人员和其他直接责任人员依法追究行政责任", .member, "未按照本规定第十五条第四款规定出具接受捐赠凭证或者未编制、公布受赠目录的", "未按照本规定第二十六条规定编制、公布藏品征集规划和年度计划的"⟩
theorem rule_a7d4bffbd845_51 (e : Evidence) (i : Position) :
    review check_a7d4bffbd845_51 e i = .listed ↔
    e.applies check_a7d4bffbd845_51 i (words check_a7d4bffbd845_51 i) = .yes ∧
    e.fact check_a7d4bffbd845_51 i (words check_a7d4bffbd845_51 i) = .yes :=
  positive_iff check_a7d4bffbd845_51 e i
example : tests check_a7d4bffbd845_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第三十条（节选）　在历史城区内以及历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落和历史建筑的保护范围内，禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用园林绿地、河湖水系、传统街巷、道路等；
按引导语核对前两项禁止事项
-/
def check_f9130055c8cc_30 : Rule :=
  ⟨"在历史城区内以及历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落和历史建筑的保护范围内，禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用园林绿地、河湖水系、传统街巷、道路等"⟩
theorem rule_f9130055c8cc_30 (e : Evidence) (i : Position) :
    review check_f9130055c8cc_30 e i = .prohibited ↔
    e.applies check_f9130055c8cc_30 i (words check_f9130055c8cc_30 i) = .yes ∧
    e.fact check_f9130055c8cc_30 i (words check_f9130055c8cc_30 i) = .yes :=
  positive_iff check_f9130055c8cc_30 e i
example : tests check_f9130055c8cc_30 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第五十四条（节选）　有关部门及其有关工作人员有下列行为之一的，由本级人民政府或者上级人民政府有关部门依据管理权限责令改正、予以通报批评；情节严重的，由有权机关对负有直接责任的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照法定程序制定保护对象认定、调整标准和程序的；（二）未按照法定程序组织编制或者未在规定的期限内编制完成历史建筑或者历史风貌区保护规划的；
按引导语核对前两项的归属
-/
def check_f9130055c8cc_54 : Rule :=
  ⟨"有关部门及其有关工作人员有下列行为之一的，由本级人民政府或者上级人民政府有关部门依据管理权限责令改正、予以通报批评；情节严重的，由有权机关对负有直接责任的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照法定程序制定保护对象认定、调整标准和程序的", "未按照法定程序组织编制或者未在规定的期限内编制完成历史建筑或者历史风貌区保护规划的"⟩
theorem rule_f9130055c8cc_54 (e : Evidence) (i : Position) :
    review check_f9130055c8cc_54 e i = .listed ↔
    e.applies check_f9130055c8cc_54 i (words check_f9130055c8cc_54 i) = .yes ∧
    e.fact check_f9130055c8cc_54 i (words check_f9130055c8cc_54 i) = .yes :=
  positive_iff check_f9130055c8cc_54 e i
example : tests check_f9130055c8cc_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文节选
第十条（节选）　任何单位和个人不得有下列行为：（一）污染、损毁快速路及其附属设施；（二）在快速路上试刹车、自行拖车；
按引导语核对前两项禁止事项
-/
def check_2697bb2360ec_10 : Rule :=
  ⟨"任何单位和个人不得有下列行为", .ban, "污染、损毁快速路及其附属设施", "在快速路上试刹车、自行拖车"⟩
theorem rule_2697bb2360ec_10 (e : Evidence) (i : Position) :
    review check_2697bb2360ec_10 e i = .prohibited ↔
    e.applies check_2697bb2360ec_10 i (words check_2697bb2360ec_10 i) = .yes ∧
    e.fact check_2697bb2360ec_10 i (words check_2697bb2360ec_10 i) = .yes :=
  positive_iff check_2697bb2360ec_10 e i
example : tests check_2697bb2360ec_10 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第二十二条（节选）　在城市轨道交通设施内，禁止下列影响城市轨道交通公共场所容貌、环境卫生的行为：（一）擅自停放车辆、堆放杂物、摆设摊档或者派发印刷品；（二）随地吐痰，便溺，吐口香糖，乱扔果皮、纸屑等废弃物；
按引导语核对前两项禁止事项
-/
def check_bd6d64d17615_22 : Rule :=
  ⟨"在城市轨道交通设施内，禁止下列影响城市轨道交通公共场所容貌、环境卫生的行为", .ban, "擅自停放车辆、堆放杂物、摆设摊档或者派发印刷品", "随地吐痰，便溺，吐口香糖，乱扔果皮、纸屑等废弃物"⟩
theorem rule_bd6d64d17615_22 (e : Evidence) (i : Position) :
    review check_bd6d64d17615_22 e i = .prohibited ↔
    e.applies check_bd6d64d17615_22 i (words check_bd6d64d17615_22 i) = .yes ∧
    e.fact check_bd6d64d17615_22 i (words check_bd6d64d17615_22 i) = .yes :=
  positive_iff check_bd6d64d17615_22 e i
example : tests check_bd6d64d17615_22 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第十五条（节选）　从事下列生产经营活动的单位应当按照国家、省的规定提取安全生产费用：（一）矿山开采；（二）建筑施工；
按引导语核对前两项的归属
-/
def check_bf01e52da037_15 : Rule :=
  ⟨"从事下列生产经营活动的单位应当按照国家、省的规定提取安全生产费用", .member, "矿山开采", "建筑施工"⟩
theorem rule_bf01e52da037_15 (e : Evidence) (i : Position) :
    review check_bf01e52da037_15 e i = .listed ↔
    e.applies check_bf01e52da037_15 i (words check_bf01e52da037_15 i) = .yes ∧
    e.fact check_bf01e52da037_15 i (words check_bf01e52da037_15 i) = .yes :=
  positive_iff check_bf01e52da037_15 e i
example : tests check_bf01e52da037_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第三十三条（节选）　公共场所禁止下列影响环境卫生的行为:（一）随地吐痰、便溺；（二）乱吐口香糖，乱扔果皮、纸屑、烟蒂、饮料瓶罐等废弃物；
按引导语核对前两项禁止事项
-/
def check_96bfb17d468d_33 : Rule :=
  ⟨"公共场所禁止下列影响环境卫生的行为", .ban, "随地吐痰、便溺", "乱吐口香糖，乱扔果皮、纸屑、烟蒂、饮料瓶罐等废弃物"⟩
theorem rule_96bfb17d468d_33 (e : Evidence) (i : Position) :
    review check_96bfb17d468d_33 e i = .prohibited ↔
    e.applies check_96bfb17d468d_33 i (words check_96bfb17d468d_33 i) = .yes ∧
    e.fact check_96bfb17d468d_33 i (words check_96bfb17d468d_33 i) = .yes :=
  positive_iff check_96bfb17d468d_33 e i
example : tests check_96bfb17d468d_33 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第三十四条（节选）　幼儿园不得聘任有下列情形的人员：（一）被剥夺政治权利或者因故意犯罪受过刑事处罚的；（二）品行不良、损害幼儿利益，有严重违反师德行为的；
按引导语核对前两项禁止事项
-/
def check_9d783a2744d0_34 : Rule :=
  ⟨"幼儿园不得聘任有下列情形的人员", .ban, "被剥夺政治权利或者因故意犯罪受过刑事处罚的", "品行不良、损害幼儿利益，有严重违反师德行为的"⟩
theorem rule_9d783a2744d0_34 (e : Evidence) (i : Position) :
    review check_9d783a2744d0_34 e i = .prohibited ↔
    e.applies check_9d783a2744d0_34 i (words check_9d783a2744d0_34 i) = .yes ∧
    e.fact check_9d783a2744d0_34 i (words check_9d783a2744d0_34 i) = .yes :=
  positive_iff check_9d783a2744d0_34 e i
example : tests check_9d783a2744d0_34 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第十二条（节选）　房屋使用过程中，禁止实施下列危及房屋建筑结构安全的行为：（一）未经原设计单位或者具有相应资质等级的设计单位设计，变动建筑主体、承重结构或者具有房屋抗震、防火整体功能的非承重结构；（二）超过原设计标准加大楼（屋）面荷载；
按引导语核对前两项禁止事项
-/
def check_f9097eda5949_12 : Rule :=
  ⟨"房屋使用过程中，禁止实施下列危及房屋建筑结构安全的行为", .ban, "未经原设计单位或者具有相应资质等级的设计单位设计，变动建筑主体、承重结构或者具有房屋抗震、防火整体功能的非承重结构", "超过原设计标准加大楼（屋）面荷载"⟩
theorem rule_f9097eda5949_12 (e : Evidence) (i : Position) :
    review check_f9097eda5949_12 e i = .prohibited ↔
    e.applies check_f9097eda5949_12 i (words check_f9097eda5949_12 i) = .yes ∧
    e.fact check_f9097eda5949_12 i (words check_f9097eda5949_12 i) = .yes :=
  positive_iff check_f9097eda5949_12 e i
example : tests check_f9097eda5949_12 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广州市房屋租赁管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a
原文节选
第二十条（节选）　房屋、规划、消防、税务、市场监督、来穗人员、城市管理综合执法等行政管理部门、公安机关、区人民政府和镇人民政府及其工作人员有下列行为之一的，由所在单位或者上级主管单位责令改正，对单位给予通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）违反本规定第五条规定，未建立房屋租赁市场主体信用记录，或者未通过政务服务平台采集、录入、更新租赁房屋有关信息的；（二）违反本规定第十五条规定，未按照规定办理登记备案，或者办理登记备案收取费用的；
按引导语核对前两项的归属
-/
def check_10f9a8bd0f4f_20 : Rule :=
  ⟨"房屋、规划、消防、税务、市场监督、来穗人员、城市管理综合执法等行政管理部门、公安机关、区人民政府和镇人民政府及其工作人员有下列行为之一的，由所在单位或者上级主管单位责令改正，对单位给予通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "违反本规定第五条规定，未建立房屋租赁市场主体信用记录，或者未通过政务服务平台采集、录入、更新租赁房屋有关信息的", "违反本规定第十五条规定，未按照规定办理登记备案，或者办理登记备案收取费用的"⟩
theorem rule_10f9a8bd0f4f_20 (e : Evidence) (i : Position) :
    review check_10f9a8bd0f4f_20 e i = .listed ↔
    e.applies check_10f9a8bd0f4f_20 i (words check_10f9a8bd0f4f_20 i) = .yes ∧
    e.fact check_10f9a8bd0f4f_20 i (words check_10f9a8bd0f4f_20 i) = .yes :=
  positive_iff check_10f9a8bd0f4f_20 e i
example : tests check_10f9a8bd0f4f_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第四十条（节选）　自用排水设施维护运营单位应当履行下列义务：（一）按照有关技术标准和规范对自用排水设施及其连接公共排水设施的接驳管进行日常巡查、养护、维修、改造，保障设施正常运行；在汛前和汛期，增加对排水设施的检查、清疏频次。（二）发现管道堵塞、污水外溢、设施损坏或者丢失等安全隐患的，即时采取措施予以排除，保障设施安全运行；造成严重影响的，及时向所在地的区水务行政主管部门报告。
按引导语核对前两项义务
-/
def check_a15888d3b283_40 : Rule :=
  ⟨"自用排水设施维护运营单位应当履行下列义务", .must, "按照有关技术标准和规范对自用排水设施及其连接公共排水设施的接驳管进行日常巡查、养护、维修、改造，保障设施正常运行；在汛前和汛期，增加对排水设施的检查、清疏频次", "发现管道堵塞、污水外溢、设施损坏或者丢失等安全隐患的，即时采取措施予以排除，保障设施安全运行；造成严重影响的，及时向所在地的区水务行政主管部门报告"⟩
theorem rule_a15888d3b283_40 (e : Evidence) (i : Position) :
    review check_a15888d3b283_40 e i = .fulfilled ↔
    e.applies check_a15888d3b283_40 i (words check_a15888d3b283_40 i) = .yes ∧
    e.fact check_a15888d3b283_40 i (words check_a15888d3b283_40 i) = .yes :=
  positive_iff check_a15888d3b283_40 e i
example : tests check_a15888d3b283_40 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第四十五条（节选）　禁止从事下列危及排水与污水处理设施安全的活动：（一）损毁、盗窃排水与污水处理设施；（二）拆卸、填埋、穿凿、堵塞排水与污水处理设施；
按引导语核对前两项禁止事项
-/
def check_a15888d3b283_45 : Rule :=
  ⟨"禁止从事下列危及排水与污水处理设施安全的活动", .ban, "损毁、盗窃排水与污水处理设施", "拆卸、填埋、穿凿、堵塞排水与污水处理设施"⟩
theorem rule_a15888d3b283_45 (e : Evidence) (i : Position) :
    review check_a15888d3b283_45 e i = .prohibited ↔
    e.applies check_a15888d3b283_45 i (words check_a15888d3b283_45 i) = .yes ∧
    e.fact check_a15888d3b283_45 i (words check_a15888d3b283_45 i) = .yes :=
  positive_iff check_a15888d3b283_45 e i
example : tests check_a15888d3b283_45 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第五十八条（节选）　违反本条例规定，有下列违法行为之一，被责令停止或者改正违法行为，拒不停止或者改正违法行为的，依法作出处理决定的水务行政主管部门可以自责令停止或者改正违法行为的次日起，依照《中华人民共和国环境保护法》《中华人民共和国水污染防治法》的规定实施按日连续罚款处罚：（一）在公共排水设施覆盖范围以内，未按照规定将污水排入公共排水设施的；（二）在实行雨水、污水分流区域，将污水排入雨水管网的；
按引导语核对前两项的归属
-/
def check_a15888d3b283_58 : Rule :=
  ⟨"违反本条例规定，有下列违法行为之一，被责令停止或者改正违法行为，拒不停止或者改正违法行为的，依法作出处理决定的水务行政主管部门可以自责令停止或者改正违法行为的次日起，依照《中华人民共和国环境保护法》《中华人民共和国水污染防治法》的规定实施按日连续罚款处罚", .member, "在公共排水设施覆盖范围以内，未按照规定将污水排入公共排水设施的", "在实行雨水、污水分流区域，将污水排入雨水管网的"⟩
theorem rule_a15888d3b283_58 (e : Evidence) (i : Position) :
    review check_a15888d3b283_58 e i = .listed ↔
    e.applies check_a15888d3b283_58 i (words check_a15888d3b283_58 i) = .yes ∧
    e.fact check_a15888d3b283_58 i (words check_a15888d3b283_58 i) = .yes :=
  positive_iff check_a15888d3b283_58 e i
example : tests check_a15888d3b283_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第二十四条（节选）　违反本条例第六条规定，由本条例第三条第二款规定的相关行政管理部门或者本条例第三条第五款规定的单位按照下列规定对该场所的经营者或者管理者实施行政处罚：（一）应当设置吸烟室或者划定吸烟区而没有设置或者划定的，责令限期改正；拒不改正的，处以一万元以上三万元以下罚款；（二）应当设置无烟客房或者无烟楼层而没有设置的，责令限期改正；拒不改正的，处以一万元以上三万元以下罚款。
按引导语核对前两项的归属
-/
def check_6da637f67460_24 : Rule :=
  ⟨"违反本条例第六条规定，由本条例第三条第二款规定的相关行政管理部门或者本条例第三条第五款规定的单位按照下列规定对该场所的经营者或者管理者实施行政处罚", .member, "应当设置吸烟室或者划定吸烟区而没有设置或者划定的，责令限期改正；拒不改正的，处以一万元以上三万元以下罚款", "应当设置无烟客房或者无烟楼层而没有设置的，责令限期改正；拒不改正的，处以一万元以上三万元以下罚款"⟩
theorem rule_6da637f67460_24 (e : Evidence) (i : Position) :
    review check_6da637f67460_24 e i = .listed ↔
    e.applies check_6da637f67460_24 i (words check_6da637f67460_24 i) = .yes ∧
    e.fact check_6da637f67460_24 i (words check_6da637f67460_24 i) = .yes :=
  positive_iff check_6da637f67460_24 e i
example : tests check_6da637f67460_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第二十九条（节选）　有下列行为之一的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚；构成犯罪的，依法追究其刑事责任：（一）阻碍禁止吸烟场所或者区域的经营者或者管理者、禁止吸烟检查员履行职责，并且扰乱公共秩序或者侵犯人身权利、财产权利的；（二）阻碍行政执法人员执行公务的。
按引导语核对前两项的归属
-/
def check_6da637f67460_29 : Rule :=
  ⟨"有下列行为之一的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚；构成犯罪的，依法追究其刑事责任", .member, "阻碍禁止吸烟场所或者区域的经营者或者管理者、禁止吸烟检查员履行职责，并且扰乱公共秩序或者侵犯人身权利、财产权利的", "阻碍行政执法人员执行公务的"⟩
theorem rule_6da637f67460_29 (e : Evidence) (i : Position) :
    review check_6da637f67460_29 e i = .listed ↔
    e.applies check_6da637f67460_29 i (words check_6da637f67460_29 i) = .yes ∧
    e.fact check_6da637f67460_29 i (words check_6da637f67460_29 i) = .yes :=
  positive_iff check_6da637f67460_29 e i
example : tests check_6da637f67460_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第三十一条（节选）　从事机动车排气污染防治的行政管理部门的工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）环境保护行政主管部门的工作人员未依法履行机动车排气污染抽检等监督管理职责的；（二）质量技术监督行政管理部门、环境保护行政主管部门的工作人员，对从事机动车排气污染检测的机构及其检测行为，不依照本规定进行监督管理情节严重的；
按引导语核对前两项的归属
-/
def check_a1515c96c81a_31 : Rule :=
  ⟨"从事机动车排气污染防治的行政管理部门的工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "环境保护行政主管部门的工作人员未依法履行机动车排气污染抽检等监督管理职责的", "质量技术监督行政管理部门、环境保护行政主管部门的工作人员，对从事机动车排气污染检测的机构及其检测行为，不依照本规定进行监督管理情节严重的"⟩
theorem rule_a1515c96c81a_31 (e : Evidence) (i : Position) :
    review check_a1515c96c81a_31 e i = .listed ↔
    e.applies check_a1515c96c81a_31 i (words check_a1515c96c81a_31 i) = .yes ∧
    e.fact check_a1515c96c81a_31 i (words check_a1515c96c81a_31 i) = .yes :=
  positive_iff check_a1515c96c81a_31 e i
example : tests check_a1515c96c81a_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第四十条（节选）　禁止实施下列危及排水设施安全的行为：（一）损毁、盗窃井盖、雨水篦子等排水设施；（二）穿凿、堵塞、违反规定拆卸排水管道等排水设施；
按引导语核对前两项禁止事项
-/
def check_ec3525720597_40 : Rule :=
  ⟨"禁止实施下列危及排水设施安全的行为", .ban, "损毁、盗窃井盖、雨水篦子等排水设施", "穿凿、堵塞、违反规定拆卸排水管道等排水设施"⟩
theorem rule_ec3525720597_40 (e : Evidence) (i : Position) :
    review check_ec3525720597_40 e i = .prohibited ↔
    e.applies check_ec3525720597_40 i (words check_ec3525720597_40 i) = .yes ∧
    e.fact check_ec3525720597_40 i (words check_ec3525720597_40 i) = .yes :=
  positive_iff check_ec3525720597_40 e i
example : tests check_ec3525720597_40 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第四十八条（节选）　违反环境卫生设施管理的行为，由城市管理行政主管部门按下列规定予以处罚：（一）违反本条例第三十六条第二款、第三款规定，未按照设置计划配置水域环境卫生设施，或者配套建设的环境卫生设施未与主体工程同时设计、同时施工、同时验收、同时交付使用的，依照《中华人民共和国固体废物污染环境防治法》有关规定处理；（二）违反本条例第三十八条规定，损坏和擅自移动、占用、闲置、拆除、关闭水域市容环境卫生设施，或者擅自拆除环境卫生设施，关闭、闲置生活垃圾处置设施、场所的，依照《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等相关法律、法规的规定处理。
按引导语核对前两项的归属
-/
def check_d3b001ac09d2_48 : Rule :=
  ⟨"违反环境卫生设施管理的行为，由城市管理行政主管部门按下列规定予以处罚", .member, "违反本条例第三十六条第二款、第三款规定，未按照设置计划配置水域环境卫生设施，或者配套建设的环境卫生设施未与主体工程同时设计、同时施工、同时验收、同时交付使用的，依照《中华人民共和国固体废物污染环境防治法》有关规定处理", "违反本条例第三十八条规定，损坏和擅自移动、占用、闲置、拆除、关闭水域市容环境卫生设施，或者擅自拆除环境卫生设施，关闭、闲置生活垃圾处置设施、场所的，依照《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等相关法律、法规的规定处理"⟩
theorem rule_d3b001ac09d2_48 (e : Evidence) (i : Position) :
    review check_d3b001ac09d2_48 e i = .listed ↔
    e.applies check_d3b001ac09d2_48 i (words check_d3b001ac09d2_48 i) = .yes ∧
    e.fact check_d3b001ac09d2_48 i (words check_d3b001ac09d2_48 i) = .yes :=
  positive_iff check_d3b001ac09d2_48 e i
example : tests check_d3b001ac09d2_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第十三条（节选）　专业批发市场、物流仓库、货运站场的所有人、使用人或者管理人应当履行下列消防安全职责：（一）储存货物的仓储区域应当与办公、餐饮等其他经营管理区域实施有效的防火分隔；（二）仓储、办公、餐饮等经营管理区域不得用于生活居住；
按引导语核对前两项的归属
-/
def check_6ed59a425910_13 : Rule :=
  ⟨"专业批发市场、物流仓库、货运站场的所有人、使用人或者管理人应当履行下列消防安全职责", .member, "储存货物的仓储区域应当与办公、餐饮等其他经营管理区域实施有效的防火分隔", "仓储、办公、餐饮等经营管理区域不得用于生活居住"⟩
theorem rule_6ed59a425910_13 (e : Evidence) (i : Position) :
    review check_6ed59a425910_13 e i = .listed ↔
    e.applies check_6ed59a425910_13 i (words check_6ed59a425910_13 i) = .yes ∧
    e.fact check_6ed59a425910_13 i (words check_6ed59a425910_13 i) = .yes :=
  positive_iff check_6ed59a425910_13 e i
example : tests check_6ed59a425910_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第十一条（节选）　未被认定为省级以上重要湿地且符合以下条件之一的湿地，应当认定为市级重要湿地：（一）天然红树林、面积八公顷以上的人工红树林湿地，或者面积一百公顷以上的其他近海与海岸湿地；（二）平均宽度十米以上、长度二十千米以上的河流湿地；
按引导语核对前两项的归属
-/
def check_67d15eb20b3b_11 : Rule :=
  ⟨"未被认定为省级以上重要湿地且符合以下条件之一的湿地，应当认定为市级重要湿地", .member, "天然红树林、面积八公顷以上的人工红树林湿地，或者面积一百公顷以上的其他近海与海岸湿地", "平均宽度十米以上、长度二十千米以上的河流湿地"⟩
theorem rule_67d15eb20b3b_11 (e : Evidence) (i : Position) :
    review check_67d15eb20b3b_11 e i = .listed ↔
    e.applies check_67d15eb20b3b_11 i (words check_67d15eb20b3b_11 i) = .yes ∧
    e.fact check_67d15eb20b3b_11 i (words check_67d15eb20b3b_11 i) = .yes :=
  positive_iff check_67d15eb20b3b_11 e i
example : tests check_67d15eb20b3b_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第二十条（节选）　未设立省级以上湿地公园，具备以下条件之一的湿地，可以设立市级或者区级湿地公园：（一）湿地生态景观优美，适宜开展游览休闲活动；（二）湿地生物多样性丰富，具有科学研究价值；
按引导语核对前两项的归属
-/
def check_67d15eb20b3b_20 : Rule :=
  ⟨"未设立省级以上湿地公园，具备以下条件之一的湿地，可以设立市级或者区级湿地公园", .member, "湿地生态景观优美，适宜开展游览休闲活动", "湿地生物多样性丰富，具有科学研究价值"⟩
theorem rule_67d15eb20b3b_20 (e : Evidence) (i : Position) :
    review check_67d15eb20b3b_20 e i = .listed ↔
    e.applies check_67d15eb20b3b_20 i (words check_67d15eb20b3b_20 i) = .yes ∧
    e.fact check_67d15eb20b3b_20 i (words check_67d15eb20b3b_20 i) = .yes :=
  positive_iff check_67d15eb20b3b_20 e i
example : tests check_67d15eb20b3b_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第五十二条（节选）　任何车辆、船舶以及电动独轮车、电动平衡车等电动滑行工具不得进入海珠湿地保护范围，但下列车辆和船舶除外：（一）执行公安、消防等公务的车辆和船舶；（二）执行救护、抢险等紧急任务的车辆和船舶；
按引导语核对前两项的归属
-/
def check_67d15eb20b3b_52 : Rule :=
  ⟨"任何车辆、船舶以及电动独轮车、电动平衡车等电动滑行工具不得进入海珠湿地保护范围，但下列车辆和船舶除外", .member, "执行公安、消防等公务的车辆和船舶", "执行救护、抢险等紧急任务的车辆和船舶"⟩
theorem rule_67d15eb20b3b_52 (e : Evidence) (i : Position) :
    review check_67d15eb20b3b_52 e i = .listed ↔
    e.applies check_67d15eb20b3b_52 i (words check_67d15eb20b3b_52 i) = .yes ∧
    e.fact check_67d15eb20b3b_52 i (words check_67d15eb20b3b_52 i) = .yes :=
  positive_iff check_67d15eb20b3b_52 e i
example : tests check_67d15eb20b3b_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第一百零九条（节选）　本条例中下列用语的含义是指：（一）专有部分，是指具有构造上、利用上的独立性，能够明确区分、可以排他使用并且能够登记成为特定业主所有权的房屋以及车位、摊位等特定空间；（二）共用部位，是指根据法律、法规和房屋买卖合同，属于业主共有的部位，一般包括建筑物的基础、承重结构（包括内外承重墙体、柱、梁、楼板等）、外墙、屋顶等基本结构部分，通道、楼梯、大堂等公共通行部分，电梯井、架空层、避难层、设备层或者设备间等结构部分，绿地、道路、公共场所、物业服务用房等；
按引导语核对前两项的归属
-/
def check_0297df22a88d_109 : Rule :=
  ⟨"本条例中下列用语的含义是指", .member, "专有部分，是指具有构造上、利用上的独立性，能够明确区分、可以排他使用并且能够登记成为特定业主所有权的房屋以及车位、摊位等特定空间", "共用部位，是指根据法律、法规和房屋买卖合同，属于业主共有的部位，一般包括建筑物的基础、承重结构（包括内外承重墙体、柱、梁、楼板等）、外墙、屋顶等基本结构部分，通道、楼梯、大堂等公共通行部分，电梯井、架空层、避难层、设备层或者设备间等结构部分，绿地、道路、公共场所、物业服务用房等"⟩
theorem rule_0297df22a88d_109 (e : Evidence) (i : Position) :
    review check_0297df22a88d_109 e i = .listed ↔
    e.applies check_0297df22a88d_109 i (words check_0297df22a88d_109 i) = .yes ∧
    e.fact check_0297df22a88d_109 i (words check_0297df22a88d_109 i) = .yes :=
  positive_iff check_0297df22a88d_109 e i
example : tests check_0297df22a88d_109 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第三十三条（节选）　林业行政主管部门等有关行政管理部门、管护单位违反本条例规定，有下列情形之一的，由主管机关或者监察机关对直接负责的主管人员和其他责任人员依法给予责令改正、通报批评的处理或者处分；构成犯罪的，依法追究刑事责任：（一）违反本条例第八条、第九条、第十条规定，未按照规定程序编制生态公益林规划的；（二）违反本条例第十一条、第十二条规定，未按照规定程序界定、申报和公布生态公益林的；
按引导语核对前两项的归属
-/
def check_94541b94951b_33 : Rule :=
  ⟨"林业行政主管部门等有关行政管理部门、管护单位违反本条例规定，有下列情形之一的，由主管机关或者监察机关对直接负责的主管人员和其他责任人员依法给予责令改正、通报批评的处理或者处分；构成犯罪的，依法追究刑事责任", .member, "违反本条例第八条、第九条、第十条规定，未按照规定程序编制生态公益林规划的", "违反本条例第十一条、第十二条规定，未按照规定程序界定、申报和公布生态公益林的"⟩
theorem rule_94541b94951b_33 (e : Evidence) (i : Position) :
    review check_94541b94951b_33 e i = .listed ↔
    e.applies check_94541b94951b_33 i (words check_94541b94951b_33 i) = .yes ∧
    e.fact check_94541b94951b_33 i (words check_94541b94951b_33 i) = .yes :=
  positive_iff check_94541b94951b_33 e i
example : tests check_94541b94951b_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第二十六条（节选）　驾驶电动自行车上道路行驶，不得实施下列行为：（一）违反《中华人民共和国道路交通安全法》规定，在非机动车道内行驶时最高时速超过十五公里。（二）逆向行驶。
按引导语核对前两项禁止事项
-/
def check_4d4de3aad202_26 : Rule :=
  ⟨"驾驶电动自行车上道路行驶，不得实施下列行为", .ban, "违反《中华人民共和国道路交通安全法》规定，在非机动车道内行驶时最高时速超过十五公里", "逆向行驶"⟩
theorem rule_4d4de3aad202_26 (e : Evidence) (i : Position) :
    review check_4d4de3aad202_26 e i = .prohibited ↔
    e.applies check_4d4de3aad202_26 i (words check_4d4de3aad202_26 i) = .yes ∧
    e.fact check_4d4de3aad202_26 i (words check_4d4de3aad202_26 i) = .yes :=
  positive_iff check_4d4de3aad202_26 e i
example : tests check_4d4de3aad202_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第六十条（节选）　社会保险经办机构及其工作人员有下列行为之一的，由社会保险行政主管部门责令限期改正；由任免机关或者监察机关按照管理权限依法对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）违反本条例第七条第一款的规定，未履行社会医疗保险法定职责的；（二）违反本条例第十三条第二款规定，违法使用社会医疗保险基金的；
按引导语核对前两项的归属
-/
def check_c44b958f285e_60 : Rule :=
  ⟨"社会保险经办机构及其工作人员有下列行为之一的，由社会保险行政主管部门责令限期改正；由任免机关或者监察机关按照管理权限依法对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任", .member, "违反本条例第七条第一款的规定，未履行社会医疗保险法定职责的", "违反本条例第十三条第二款规定，违法使用社会医疗保险基金的"⟩
theorem rule_c44b958f285e_60 (e : Evidence) (i : Position) :
    review check_c44b958f285e_60 e i = .listed ↔
    e.applies check_c44b958f285e_60 i (words check_c44b958f285e_60 i) = .yes ∧
    e.fact check_c44b958f285e_60 i (words check_c44b958f285e_60 i) = .yes :=
  positive_iff check_c44b958f285e_60 e i
example : tests check_c44b958f285e_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第六十二条（节选）　社会保险行政主管部门及其工作人员有下列行为之一的，由任免机关或者监察机关责令改正，对社会保险行政主管部门给予通报批评，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）违反本条例第十条第二款、第二十三条第二款、第三十一条第二款的规定，未按照规定征求社会医疗保险公众咨询监督委员会意见的；（二）违反本条例第二十三条、第三十一条规定，未按照规定程序调整社会医疗保险基金起付标准、支付比例和年（月）度最高支付限额或者缴费标准的；
按引导语核对前两项的归属
-/
def check_c44b958f285e_62 : Rule :=
  ⟨"社会保险行政主管部门及其工作人员有下列行为之一的，由任免机关或者监察机关责令改正，对社会保险行政主管部门给予通报批评，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任", .member, "违反本条例第十条第二款、第二十三条第二款、第三十一条第二款的规定，未按照规定征求社会医疗保险公众咨询监督委员会意见的", "违反本条例第二十三条、第三十一条规定，未按照规定程序调整社会医疗保险基金起付标准、支付比例和年（月）度最高支付限额或者缴费标准的"⟩
theorem rule_c44b958f285e_62 (e : Evidence) (i : Position) :
    review check_c44b958f285e_62 e i = .listed ↔
    e.applies check_c44b958f285e_62 i (words check_c44b958f285e_62 i) = .yes ∧
    e.fact check_c44b958f285e_62 i (words check_c44b958f285e_62 i) = .yes :=
  positive_iff check_c44b958f285e_62 e i
example : tests check_c44b958f285e_62 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第六十三条（节选）　有关行政管理部门及其工作人员有下列行为之一的，由任免机关或者监察机关责令改正，对有关行政管理部门给予通报批评，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）工商、民政、教育行政管理部门和机构编制管理机关、公安机关违反本条例第四十六条规定，拒绝信息共享的；（二）市财政部门违反本条例第五十条第二款规定，未依法行使监督职责，情节严重的；
按引导语核对前两项的归属
-/
def check_c44b958f285e_63 : Rule :=
  ⟨"有关行政管理部门及其工作人员有下列行为之一的，由任免机关或者监察机关责令改正，对有关行政管理部门给予通报批评，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任", .member, "工商、民政、教育行政管理部门和机构编制管理机关、公安机关违反本条例第四十六条规定，拒绝信息共享的", "市财政部门违反本条例第五十条第二款规定，未依法行使监督职责，情节严重的"⟩
theorem rule_c44b958f285e_63 (e : Evidence) (i : Position) :
    review check_c44b958f285e_63 e i = .listed ↔
    e.applies check_c44b958f285e_63 i (words check_c44b958f285e_63 i) = .yes ∧
    e.fact check_c44b958f285e_63 i (words check_c44b958f285e_63 i) = .yes :=
  positive_iff check_c44b958f285e_63 e i
example : tests check_c44b958f285e_63 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第三条（节选）　本条例所称违法建设，是指违反城乡规划管理有关法律、法规规定的下列情形：（一）未依法取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的。（二）未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的。
按引导语核对前两项的归属
-/
def check_a4f4e0273283_3 : Rule :=
  ⟨"本条例所称违法建设，是指违反城乡规划管理有关法律、法规规定的下列情形", .member, "未依法取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的"⟩
theorem rule_a4f4e0273283_3 (e : Evidence) (i : Position) :
    review check_a4f4e0273283_3 e i = .listed ↔
    e.applies check_a4f4e0273283_3 i (words check_a4f4e0273283_3 i) = .yes ∧
    e.fact check_a4f4e0273283_3 i (words check_a4f4e0273283_3 i) = .yes :=
  positive_iff check_a4f4e0273283_3 e i
example : tests check_a4f4e0273283_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第二十九条（节选）　查处机关查处已建成违法建设负有责任的领导人员和直接责任人员有下列情形之一的，由有权机关依法给予处理：（一）违反本条例第六条规定，接到投诉、举报后不登记、受理、处理，或者不在规定的期限内将处理情况和处理结果书面告知投诉、举报人的。（二）违反本条例第二十条、第二十一条规定，对应当依法拆除、没收实物或者违法收入的违法建筑物、构筑物不予拆除或者没收，或者以罚款代替拆除或者没收的。
按引导语核对前两项的归属
-/
def check_a4f4e0273283_29 : Rule :=
  ⟨"查处机关查处已建成违法建设负有责任的领导人员和直接责任人员有下列情形之一的，由有权机关依法给予处理", .member, "违反本条例第六条规定，接到投诉、举报后不登记、受理、处理，或者不在规定的期限内将处理情况和处理结果书面告知投诉、举报人的", "违反本条例第二十条、第二十一条规定，对应当依法拆除、没收实物或者违法收入的违法建筑物、构筑物不予拆除或者没收，或者以罚款代替拆除或者没收的"⟩
theorem rule_a4f4e0273283_29 (e : Evidence) (i : Position) :
    review check_a4f4e0273283_29 e i = .listed ↔
    e.applies check_a4f4e0273283_29 i (words check_a4f4e0273283_29 i) = .yes ∧
    e.fact check_a4f4e0273283_29 i (words check_a4f4e0273283_29 i) = .yes :=
  positive_iff check_a4f4e0273283_29 e i
example : tests check_a4f4e0273283_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第二十七条（节选）　单位有下列损害饮用水水源环境质量情形之一的，除依法追究法律责任外，由生态环境主管部门公布名单并通报有关部门：（一）造成水环境污染事故的；（二）超标准排污情节严重的；
按引导语核对前两项的归属
-/
def check_3f6dbab5c7fe_27 : Rule :=
  ⟨"单位有下列损害饮用水水源环境质量情形之一的，除依法追究法律责任外，由生态环境主管部门公布名单并通报有关部门", .member, "造成水环境污染事故的", "超标准排污情节严重的"⟩
theorem rule_3f6dbab5c7fe_27 (e : Evidence) (i : Position) :
    review check_3f6dbab5c7fe_27 e i = .listed ↔
    e.applies check_3f6dbab5c7fe_27 i (words check_3f6dbab5c7fe_27 i) = .yes ∧
    e.fact check_3f6dbab5c7fe_27 i (words check_3f6dbab5c7fe_27 i) = .yes :=
  positive_iff check_3f6dbab5c7fe_27 e i
example : tests check_3f6dbab5c7fe_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
