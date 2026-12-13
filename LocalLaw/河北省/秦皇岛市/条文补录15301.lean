import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第二十条（节选）　农业农村、生态环境、林业等主管部门应当指导农林生产者大力发展精细、高效生态循环农业，推广精准施肥技术和器具，降低化肥流失率，科学使用农药、地膜等投入品，推进秸秆综合利用，控制面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81b68c1c9d14_20 : Rule :=
  ⟨"农业农村、生态环境、林业等主管部门", "农业农村、生态环境、林业等主管部门", "", "指导农林生产者大力发展精细、高效生态循环农业，推广精准施肥技术和器具，降低化肥流失率，科学使用农药、地膜等投入品，推进秸秆综合利用，控制面源污染", .duty⟩
theorem rule_81b68c1c9d14_20 (e : Evidence) :
    review check_81b68c1c9d14_20 e = outcome check_81b68c1c9d14_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_81b68c1c9d14_20.context = .yes ∧ e.party check_81b68c1c9d14_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81b68c1c9d14_20.action = .yes ∧ qualification check_81b68c1c9d14_20 e = .yes :=
  review_iff check_81b68c1c9d14_20 e
example : tests check_81b68c1c9d14_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第五条（节选）　市场监管、财政、发改、审批、民政、住建等相关主管部门应当按照各自职责，协同做好养犬管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0827efcffa1_5 : Rule :=
  ⟨"市场监管、财政、发改、审批、民政、住建等相关主管部门", "市场监管、财政、发改、审批、民政、住建等相关主管部门", "", "按照各自职责，协同做好养犬管理工作", .duty⟩
theorem rule_f0827efcffa1_5 (e : Evidence) :
    review check_f0827efcffa1_5 e = outcome check_f0827efcffa1_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0827efcffa1_5.context = .yes ∧ e.party check_f0827efcffa1_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0827efcffa1_5.action = .yes ∧ qualification check_f0827efcffa1_5 e = .yes :=
  review_iff check_f0827efcffa1_5 e
example : tests check_f0827efcffa1_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第二十八条（节选）　外地犬只在重点管理区逗留时间超过一个月的，携犬人应当按照本条例的规定办理养犬登记手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0827efcffa1_28 : Rule :=
  ⟨"外地犬只在重点管理区逗留时间超过一个月的，携犬人", "本分句依上下文确定的适用主体", "", "按照本条例的规定办理养犬登记手续", .duty⟩
theorem rule_f0827efcffa1_28 (e : Evidence) :
    review check_f0827efcffa1_28 e = outcome check_f0827efcffa1_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0827efcffa1_28.context = .yes ∧ e.party check_f0827efcffa1_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0827efcffa1_28.action = .yes ∧ qualification check_f0827efcffa1_28 e = .yes :=
  review_iff check_f0827efcffa1_28 e
example : tests check_f0827efcffa1_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第二十三条（节选）　市、县（区）人民政府应当构建城市组团间、山海间、滨海地区分层交通网络，建设集机场、港口、铁路、公路和滨海、滨河、城区慢行道等于一体的“快进慢游深体验”综合交通设施体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2c9a1e27bee_23 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "构建城市组团间、山海间、滨海地区分层交通网络，建设集机场、港口、铁路、公路和滨海、滨河、城区慢行道等于一体的“快进慢游深体验”综合交通设施体系", .duty⟩
theorem rule_c2c9a1e27bee_23 (e : Evidence) :
    review check_c2c9a1e27bee_23 e = outcome check_c2c9a1e27bee_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2c9a1e27bee_23.context = .yes ∧ e.party check_c2c9a1e27bee_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2c9a1e27bee_23.action = .yes ∧ qualification check_c2c9a1e27bee_23 e = .yes :=
  review_iff check_c2c9a1e27bee_23 e
example : tests check_c2c9a1e27bee_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第三十四条（节选）　市、县（区）旅游主管部门应当会同公安、交通运输、市场监管、城管执法、应急管理等有关主管部门，统筹旅游市场秩序治理工作，明确职责分工，健全旅游综合协调、行政执法、投诉受理、信息共享等监管机制，及时查处旅游违法行为，维护旅游者、旅游经营者和旅游从业人员的合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2c9a1e27bee_34 : Rule :=
  ⟨"市、县（区）旅游主管部门", "市、县（区）旅游主管部门", "", "会同公安、交通运输、市场监管、城管执法、应急管理等有关主管部门，统筹旅游市场秩序治理工作，明确职责分工，健全旅游综合协调、行政执法、投诉受理、信息共享等监管机制，及时查处旅游违法行为，维护旅游者、旅游经营者和旅游从业人员的合法权益", .duty⟩
theorem rule_c2c9a1e27bee_34 (e : Evidence) :
    review check_c2c9a1e27bee_34 e = outcome check_c2c9a1e27bee_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2c9a1e27bee_34.context = .yes ∧ e.party check_c2c9a1e27bee_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2c9a1e27bee_34.action = .yes ∧ qualification check_c2c9a1e27bee_34 e = .yes :=
  review_iff check_c2c9a1e27bee_34 e
example : tests check_c2c9a1e27bee_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第四十二条（节选）　市、县（区）人民政府应当加快推进北戴河生命健康产业创新示范区、秦皇岛经济技术开发区康复辅助器具产业园区、北戴河地区培训疗养机构转型发展养老服务集中示范区和国家区域医疗中心建设，打造一批康养小镇，加强健康养生产品开发、服务和旅游路线设计，培育“医、药、养、健、游”五位一体的生命健康产业集群和知名品牌，发展滨海康养、森林康养、运动康养和医疗康养等新业态，打造中国康养名城。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2c9a1e27bee_42 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "加快推进北戴河生命健康产业创新示范区、秦皇岛经济技术开发区康复辅助器具产业园区、北戴河地区培训疗养机构转型发展养老服务集中示范区和国家区域医疗中心建设，打造一批康养小镇，加强健康养生产品开发、服务和旅游路线设计，培育“医、药、养、健、游”五位一体的生命健康产业集群和知名品牌，发展滨海康养、森林康养、运动康养和医疗康养等新业态，打造中国康养名城", .duty⟩
theorem rule_c2c9a1e27bee_42 (e : Evidence) :
    review check_c2c9a1e27bee_42 e = outcome check_c2c9a1e27bee_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2c9a1e27bee_42.context = .yes ∧ e.party check_c2c9a1e27bee_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2c9a1e27bee_42.action = .yes ∧ qualification check_c2c9a1e27bee_42 e = .yes :=
  review_iff check_c2c9a1e27bee_42 e
example : tests check_c2c9a1e27bee_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第十八条（节选）　任何单位和个人未取得旅行社业务经营许可，不得以购物（会员）送旅游、旅游赠礼品和康养活动等名义，或者以行业组织、学会、车友会、驴友会、俱乐部等形式，从事旅行社业务。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c815a808ddc9_18 : Rule :=
  ⟨"任何单位和个人未取得旅行社业务经营许可，", "本分句依上下文确定的适用主体", "", "以购物（会员）送旅游、旅游赠礼品和康养活动等名义，或者以行业组织、学会、车友会、驴友会、俱乐部等形式，从事旅行社业务", .ban⟩
theorem rule_c815a808ddc9_18 (e : Evidence) :
    review check_c815a808ddc9_18 e = outcome check_c815a808ddc9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c815a808ddc9_18.context = .yes ∧ e.party check_c815a808ddc9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c815a808ddc9_18.action = .yes ∧ qualification check_c815a808ddc9_18 e = .yes :=
  review_iff check_c815a808ddc9_18 e
example : tests check_c815a808ddc9_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第十三条（节选）　沿海防护林建设应当坚持生态优先的原则，采取建设生态景观林的方式，建成常绿树种与落叶树种互补、乔木林与灌木林并存、乔灌花草相结合的多树种、多类型、多景观、多功能的森林生态防御体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca4279ab4aa8_13 : Rule :=
  ⟨"沿海防护林建设", "沿海防护林建设", "", "坚持生态优先的原则，采取建设生态景观林的方式，建成常绿树种与落叶树种互补、乔木林与灌木林并存、乔灌花草相结合的多树种、多类型、多景观、多功能的森林生态防御体系", .duty⟩
theorem rule_ca4279ab4aa8_13 (e : Evidence) :
    review check_ca4279ab4aa8_13 e = outcome check_ca4279ab4aa8_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca4279ab4aa8_13.context = .yes ∧ e.party check_ca4279ab4aa8_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca4279ab4aa8_13.action = .yes ∧ qualification check_ca4279ab4aa8_13 e = .yes :=
  review_iff check_ca4279ab4aa8_13 e
example : tests check_ca4279ab4aa8_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第十八条（节选）　市、县（区）林业行政主管部门或者其委托单位应当与林权权利人签订管护责任书或者管护协议，明确沿海防护林管护中各方的权利、义务，约定管护责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca4279ab4aa8_18 : Rule :=
  ⟨"市、县（区）林业行政主管部门或者其委托单位", "市、县（区）林业行政主管部门或者其委托单位", "", "与林权权利人签订管护责任书或者管护协议，明确沿海防护林管护中各方的权利、义务，约定管护责任", .duty⟩
theorem rule_ca4279ab4aa8_18 (e : Evidence) :
    review check_ca4279ab4aa8_18 e = outcome check_ca4279ab4aa8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca4279ab4aa8_18.context = .yes ∧ e.party check_ca4279ab4aa8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca4279ab4aa8_18.action = .yes ∧ qualification check_ca4279ab4aa8_18 e = .yes :=
  review_iff check_ca4279ab4aa8_18 e
example : tests check_ca4279ab4aa8_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第二十五条（节选）　在不改变沿海防护林林地性质、不破坏沿海防护林生态系统功能和森林植被，并符合各类保护地有关法律、法规规定的前提下，经市林业行政主管部门组织专家组评审论证，可以合理利用沿海防护林林地资源和森林景观资源，适度开展林下经济和森林旅游。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca4279ab4aa8_25 : Rule :=
  ⟨"在不改变沿海防护林林地性质、不破坏沿海防护林生态系统功能和森林植被，并符合各类保护地有关法律、法规规定的前提下，经市林业行政主管部门组织专家组评审论证，", "本分句依上下文确定的适用主体", "", "合理利用沿海防护林林地资源和森林景观资源，适度开展林下经济和森林旅游", .choice⟩
theorem rule_ca4279ab4aa8_25 (e : Evidence) :
    review check_ca4279ab4aa8_25 e = outcome check_ca4279ab4aa8_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca4279ab4aa8_25.context = .yes ∧ e.party check_ca4279ab4aa8_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca4279ab4aa8_25.action = .yes ∧ qualification check_ca4279ab4aa8_25 e = .yes :=
  review_iff check_ca4279ab4aa8_25 e
example : tests check_ca4279ab4aa8_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第二十七条（节选）　沿海防护林的抚育或者更新采伐由市、县（区）林业行政主管部门批准并办理林木采伐许可手续，采伐量不得超过批准的年采伐限额。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca4279ab4aa8_27 : Rule :=
  ⟨"沿海防护林的抚育或者更新采伐由市、县（区）林业行政主管部门批准并办理林木采伐许可手续，采伐量", "本分句依上下文确定的适用主体", "", "超过批准的年采伐限额", .ban⟩
theorem rule_ca4279ab4aa8_27 (e : Evidence) :
    review check_ca4279ab4aa8_27 e = outcome check_ca4279ab4aa8_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca4279ab4aa8_27.context = .yes ∧ e.party check_ca4279ab4aa8_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca4279ab4aa8_27.action = .yes ∧ qualification check_ca4279ab4aa8_27 e = .yes :=
  review_iff check_ca4279ab4aa8_27 e
example : tests check_ca4279ab4aa8_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第二十四条（节选）　海水浴场经营项目使用的设施设备，应当取得产品质量合格证书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89e5066661fc_24 : Rule :=
  ⟨"海水浴场经营项目使用的设施设备，", "本分句依上下文确定的适用主体", "", "取得产品质量合格证书", .duty⟩
theorem rule_89e5066661fc_24 (e : Evidence) :
    review check_89e5066661fc_24 e = outcome check_89e5066661fc_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_89e5066661fc_24.context = .yes ∧ e.party check_89e5066661fc_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89e5066661fc_24.action = .yes ∧ qualification check_89e5066661fc_24 e = .yes :=
  review_iff check_89e5066661fc_24 e
example : tests check_89e5066661fc_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第十条（节选）　海绵城市建设应当依托本市生态本底，确定重要的海绵生态板块，打通海绵生态廊道，重塑城市海绵基质，构建北部山体水源涵养区、丘陵平原面源污染控制区、滨海地区海绵重点建设区和海洋生态保护带自然生态格局，严守城市蓝、绿线，灵活采用“渗、滞、蓄、净、用、排”等多种措施，实现源头减排、过程控制、系统治理，缓解城市内涝和海水入侵，削减雨水径流污染，提高雨水收集和利用水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b9e448314bf_10 : Rule :=
  ⟨"海绵城市建设", "海绵城市建设", "", "依托本市生态本底，确定重要的海绵生态板块，打通海绵生态廊道，重塑城市海绵基质，构建北部山体水源涵养区、丘陵平原面源污染控制区、滨海地区海绵重点建设区和海洋生态保护带自然生态格局，严守城市蓝、绿线，灵活采用“渗、滞、蓄、净、用、排”等多种措施，实现源头减排、过程控制、系统治理，缓解城市内涝和海水入侵，削减雨水径流污染，提高雨水收集和利用水平", .duty⟩
theorem rule_0b9e448314bf_10 (e : Evidence) :
    review check_0b9e448314bf_10 e = outcome check_0b9e448314bf_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b9e448314bf_10.context = .yes ∧ e.party check_0b9e448314bf_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b9e448314bf_10.action = .yes ∧ qualification check_0b9e448314bf_10 e = .yes :=
  review_iff check_0b9e448314bf_10 e
example : tests check_0b9e448314bf_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第十一条（节选）　城市新区、各类园区、成片开发区域应当坚持目标导向，加强顶层设计，全面落实海绵城市建设要求，连片进行海绵城市建设和全过程管控，科学配套海绵城市建设设施，保持雨水径流特征在城市开发建设前后基本一致；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b9e448314bf_11 : Rule :=
  ⟨"城市新区、各类园区、成片开发区域", "本分句依上下文确定的适用主体", "", "坚持目标导向，加强顶层设计，全面落实海绵城市建设要求，连片进行海绵城市建设和全过程管控，科学配套海绵城市建设设施，保持雨水径流特征在城市开发建设前后基本一致", .duty⟩
theorem rule_0b9e448314bf_11 (e : Evidence) :
    review check_0b9e448314bf_11 e = outcome check_0b9e448314bf_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b9e448314bf_11.context = .yes ∧ e.party check_0b9e448314bf_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b9e448314bf_11.action = .yes ∧ qualification check_0b9e448314bf_11 e = .yes :=
  review_iff check_0b9e448314bf_11 e
example : tests check_0b9e448314bf_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第十条（节选）　乡（镇）人民政府、街道办事处以及居（村）民委员会应当加强对物业服务企业的指导，督促其做好爱国卫生相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56ab34e53f30_10 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处以及居（村）民委员会", "乡（镇）人民政府、街道办事处以及居（村）民委员会", "", "加强对物业服务企业的指导，督促其做好爱国卫生相关工作", .duty⟩
theorem rule_56ab34e53f30_10 (e : Evidence) :
    review check_56ab34e53f30_10 e = outcome check_56ab34e53f30_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_56ab34e53f30_10.context = .yes ∧ e.party check_56ab34e53f30_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56ab34e53f30_10.action = .yes ∧ qualification check_56ab34e53f30_10 e = .yes :=
  review_iff check_56ab34e53f30_10 e
example : tests check_56ab34e53f30_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第二十七条（节选）　旅游景区、公园、医院、宾馆、机场、港口、火车站、汽车站、交通工具等人员密集场所和饭店、集贸市场、花卉市场、公共厕所、建筑工地、资源回收站、垃圾中转站、垃圾处理场、市政管井、下水道系统等易招致或者孳生病媒生物的场所，其管理单位或者经营单位应当指定人员负责病媒生物的预防控制工作，并设置病媒生物防范和消杀设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56ab34e53f30_27 : Rule :=
  ⟨"旅游景区、公园、医院、宾馆、机场、港口、火车站、汽车站、交通工具等人员密集场所和饭店、集贸市场、花卉市场、公共厕所、建筑工地、资源回收站、垃圾中转站、垃圾处理场、市政管井、下水道系统等易招致或者孳生病媒生物的场所", "其管理单位或者经营单位", "", "指定人员负责病媒生物的预防控制工作，并设置病媒生物防范和消杀设施", .duty⟩
theorem rule_56ab34e53f30_27 (e : Evidence) :
    review check_56ab34e53f30_27 e = outcome check_56ab34e53f30_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_56ab34e53f30_27.context = .yes ∧ e.party check_56ab34e53f30_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56ab34e53f30_27.action = .yes ∧ qualification check_56ab34e53f30_27 e = .yes :=
  review_iff check_56ab34e53f30_27 e
example : tests check_56ab34e53f30_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第十七条（节选）　发生自然灾害、突发性事件或者为避免触电人身伤害以及消除有可能造成严重后果的紧急情形，电力设施所有权人或者管理人可以先行采取应急措施，防止危害电力设施安全的事故发生或者最大程度地减轻事故损失，并及时报告电力行政主管部门、告知相关利害关系人。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c52397c7c526_17 : Rule :=
  ⟨"发生自然灾害、突发性事件或者为避免触电人身伤害以及消除有可能造成严重后果的紧急情形", "电力设施所有权人或者管理人", "", "先行采取应急措施，防止危害电力设施安全的事故发生或者最大程度地减轻事故损失，并及时报告电力行政主管部门、告知相关利害关系人", .choice⟩
theorem rule_c52397c7c526_17 (e : Evidence) :
    review check_c52397c7c526_17 e = outcome check_c52397c7c526_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c52397c7c526_17.context = .yes ∧ e.party check_c52397c7c526_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c52397c7c526_17.action = .yes ∧ qualification check_c52397c7c526_17 e = .yes :=
  review_iff check_c52397c7c526_17 e
example : tests check_c52397c7c526_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第十二条（节选）　酿酒葡萄种植基地内种植的酿酒葡萄苗木应当符合酿酒葡萄品种保护要求和相关苗木标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0eaa9326ff2_12 : Rule :=
  ⟨"酿酒葡萄种植基地内种植的酿酒葡萄苗木", "本分句依上下文确定的适用主体", "", "符合酿酒葡萄品种保护要求和相关苗木标准", .duty⟩
theorem rule_f0eaa9326ff2_12 (e : Evidence) :
    review check_f0eaa9326ff2_12 e = outcome check_f0eaa9326ff2_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0eaa9326ff2_12.context = .yes ∧ e.party check_f0eaa9326ff2_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0eaa9326ff2_12.action = .yes ∧ qualification check_f0eaa9326ff2_12 e = .yes :=
  review_iff check_f0eaa9326ff2_12 e
example : tests check_f0eaa9326ff2_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
