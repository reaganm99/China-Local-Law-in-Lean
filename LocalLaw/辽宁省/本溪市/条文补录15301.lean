import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第二十三条（节选）　县（区）人大常委会讨论、决定本行政区域内的重大事项，可以参照本规定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e38eebb4a9e8_23 : Rule :=
  ⟨"县（区）人大常委会讨论、决定本行政区域内的重大事项，", "本分句依上下文确定的适用主体", "", "参照本规定", .choice⟩
theorem rule_e38eebb4a9e8_23 (e : Evidence) :
    review check_e38eebb4a9e8_23 e = outcome check_e38eebb4a9e8_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e38eebb4a9e8_23.context = .yes ∧ e.party check_e38eebb4a9e8_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e38eebb4a9e8_23.action = .yes ∧ qualification check_e38eebb4a9e8_23 e = .yes :=
  review_iff check_e38eebb4a9e8_23 e
example : tests check_e38eebb4a9e8_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第十五条（节选）　主要道路两侧和景观区域内的建筑物、构筑物和设施的所有者、使用者或者管理者，应当按照城市容貌标准对建筑物、构筑物和其他设施的外部定期进行清洗或粉饰，对破损、危险或者影响市容环境的建筑物、构筑物和其他设施应及时组织整修或拆除。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_706c2240a204_15 : Rule :=
  ⟨"主要道路两侧和景观区域内的建筑物、构筑物和设施的所有者、使用者或者管理者，", "本分句依上下文确定的适用主体", "", "按照城市容貌标准对建筑物、构筑物和其他设施的外部定期进行清洗或粉饰，对破损、危险或者影响市容环境的建筑物、构筑物和其他设施应及时组织整修或拆除", .duty⟩
theorem rule_706c2240a204_15 (e : Evidence) :
    review check_706c2240a204_15 e = outcome check_706c2240a204_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_706c2240a204_15.context = .yes ∧ e.party check_706c2240a204_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_706c2240a204_15.action = .yes ∧ qualification check_706c2240a204_15 e = .yes :=
  review_iff check_706c2240a204_15 e
example : tests check_706c2240a204_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第三十九条（节选）　超时停放的车辆阻碍交通或者妨碍执行其他紧急任务的，市公安机关交通管理部门可以暂扣车辆并将车辆移至指定地点，并以适当方式告知机动车驾驶人。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e342a16ff523_39 : Rule :=
  ⟨"超时停放的车辆阻碍交通或者妨碍执行其他紧急任务的", "市公安机关交通管理部门", "", "暂扣车辆并将车辆移至指定地点，并以适当方式告知机动车驾驶人", .choice⟩
theorem rule_e342a16ff523_39 (e : Evidence) :
    review check_e342a16ff523_39 e = outcome check_e342a16ff523_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_e342a16ff523_39.context = .yes ∧ e.party check_e342a16ff523_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e342a16ff523_39.action = .yes ∧ qualification check_e342a16ff523_39 e = .yes :=
  review_iff check_e342a16ff523_39 e
example : tests check_e342a16ff523_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第十九条（节选）　任何单位或者个人不得擅自移植、砍伐城市树木。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccc165c7283c_19 : Rule :=
  ⟨"任何单位或者个人", "任何单位或者个人", "擅自", "移植、砍伐城市树木", .ban⟩
theorem rule_ccc165c7283c_19 (e : Evidence) :
    review check_ccc165c7283c_19 e = outcome check_ccc165c7283c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccc165c7283c_19.context = .yes ∧ e.party check_ccc165c7283c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccc165c7283c_19.action = .yes ∧ qualification check_ccc165c7283c_19 e = .yes :=
  review_iff check_ccc165c7283c_19 e
example : tests check_ccc165c7283c_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第三条（节选）　文明行为促进工作应当坚持党委领导、政府实施、社会共建、全民参与，坚持法治和德治相结合，坚持倡导为主、奖惩并举，形成共建、共治、共享的长效机制；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_757fea11c5aa_3 : Rule :=
  ⟨"文明行为促进工作", "文明行为促进工作", "", "坚持党委领导、政府实施、社会共建、全民参与，坚持法治和德治相结合，坚持倡导为主、奖惩并举，形成共建、共治、共享的长效机制", .duty⟩
theorem rule_757fea11c5aa_3 (e : Evidence) :
    review check_757fea11c5aa_3 e = outcome check_757fea11c5aa_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_757fea11c5aa_3.context = .yes ∧ e.party check_757fea11c5aa_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_757fea11c5aa_3.action = .yes ∧ qualification check_757fea11c5aa_3 e = .yes :=
  review_iff check_757fea11c5aa_3 e
example : tests check_757fea11c5aa_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第十四条（节选）　森林资源流转应当签订书面合同。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f68e13a011d1_14 : Rule :=
  ⟨"森林资源流转", "本分句依上下文确定的适用主体", "", "签订书面合同", .duty⟩
theorem rule_f68e13a011d1_14 (e : Evidence) :
    review check_f68e13a011d1_14 e = outcome check_f68e13a011d1_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f68e13a011d1_14.context = .yes ∧ e.party check_f68e13a011d1_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f68e13a011d1_14.action = .yes ∧ qualification check_f68e13a011d1_14 e = .yes :=
  review_iff check_f68e13a011d1_14 e
example : tests check_f68e13a011d1_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第二十四条（节选）　无人认领的遗体火化后，骨灰由殡仪馆暂时保存，超过3个月无人认领的，可以自行处理，并将有关资料报公安机关备案。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8e4aec44149c_24 : Rule :=
  ⟨"无人认领的遗体火化后，骨灰由殡仪馆暂时保存，超过3个月无人认领的，", "本分句依上下文确定的适用主体", "", "自行处理，并将有关资料报公安机关备案", .choice⟩
theorem rule_8e4aec44149c_24 (e : Evidence) :
    review check_8e4aec44149c_24 e = outcome check_8e4aec44149c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e4aec44149c_24.context = .yes ∧ e.party check_8e4aec44149c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e4aec44149c_24.action = .yes ∧ qualification check_8e4aec44149c_24 e = .yes :=
  review_iff check_8e4aec44149c_24 e
example : tests check_8e4aec44149c_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第十三条（节选）　市、县（区）人民政府应当保障气象探测设施、气象信息专用传输设施和大型气象专用技术装备等防御设施的建设用地，将其纳入城乡公用设施用地范围，并按照国务院气象主管机构的规定，在气象设施附近显著位置设立保护标志，标明保护要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85c3ef75d930_13 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "保障气象探测设施、气象信息专用传输设施和大型气象专用技术装备等防御设施的建设用地，将其纳入城乡公用设施用地范围，并按照国务院气象主管机构的规定，在气象设施附近显著位置设立保护标志，标明保护要求", .duty⟩
theorem rule_85c3ef75d930_13 (e : Evidence) :
    review check_85c3ef75d930_13 e = outcome check_85c3ef75d930_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_85c3ef75d930_13.context = .yes ∧ e.party check_85c3ef75d930_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85c3ef75d930_13.action = .yes ∧ qualification check_85c3ef75d930_13 e = .yes :=
  review_iff check_85c3ef75d930_13 e
example : tests check_85c3ef75d930_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第十八条（节选）　防雷装置设计未经审核或者审核不合格的，不得施工；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85c3ef75d930_18 : Rule :=
  ⟨"防雷装置设计未经审核或者审核不合格的，", "本分句依上下文确定的适用主体", "", "施工", .ban⟩
theorem rule_85c3ef75d930_18 (e : Evidence) :
    review check_85c3ef75d930_18 e = outcome check_85c3ef75d930_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_85c3ef75d930_18.context = .yes ∧ e.party check_85c3ef75d930_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85c3ef75d930_18.action = .yes ∧ qualification check_85c3ef75d930_18 e = .yes :=
  review_iff check_85c3ef75d930_18 e
example : tests check_85c3ef75d930_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第十九条（节选）　从事防雷装置检测的单位，应当取得省级以上气象主管机构颁发的资质证书，并在资质等级范围内从事防雷检测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85c3ef75d930_19 : Rule :=
  ⟨"从事防雷装置检测的单位，", "本分句依上下文确定的适用主体", "", "取得省级以上气象主管机构颁发的资质证书，并在资质等级范围内从事防雷检测", .duty⟩
theorem rule_85c3ef75d930_19 (e : Evidence) :
    review check_85c3ef75d930_19 e = outcome check_85c3ef75d930_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_85c3ef75d930_19.context = .yes ∧ e.party check_85c3ef75d930_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85c3ef75d930_19.action = .yes ∧ qualification check_85c3ef75d930_19 e = .yes :=
  review_iff check_85c3ef75d930_19 e
example : tests check_85c3ef75d930_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第二十条（节选）　防雷减灾工作应当纳入安全生产监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85c3ef75d930_20 : Rule :=
  ⟨"防雷减灾工作", "防雷减灾工作", "", "纳入安全生产监督管理", .duty⟩
theorem rule_85c3ef75d930_20 (e : Evidence) :
    review check_85c3ef75d930_20 e = outcome check_85c3ef75d930_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_85c3ef75d930_20.context = .yes ∧ e.party check_85c3ef75d930_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85c3ef75d930_20.action = .yes ∧ qualification check_85c3ef75d930_20 e = .yes :=
  review_iff check_85c3ef75d930_20 e
example : tests check_85c3ef75d930_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第二十八条（节选）　发生或者可能发生气象灾害危险区域内的单位和个人应当服从当地人民政府的指挥和安排，及时开展自救互救和恢复重建工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85c3ef75d930_28 : Rule :=
  ⟨"发生或者可能发生气象灾害危险区域内的单位和个人", "发生或者可能发生气象灾害危险区域内的单位和个人", "", "服从当地人民政府的指挥和安排，及时开展自救互救和恢复重建工作", .duty⟩
theorem rule_85c3ef75d930_28 (e : Evidence) :
    review check_85c3ef75d930_28 e = outcome check_85c3ef75d930_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_85c3ef75d930_28.context = .yes ∧ e.party check_85c3ef75d930_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85c3ef75d930_28.action = .yes ∧ qualification check_85c3ef75d930_28 e = .yes :=
  review_iff check_85c3ef75d930_28 e
example : tests check_85c3ef75d930_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第二十六条（节选）　市、县（区）人民政府应当在饮用水水源保护区内，组织建设生产生活污水收集管网；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc71a3922a2c_26 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "在饮用水水源保护区内，组织建设生产生活污水收集管网", .duty⟩
theorem rule_cc71a3922a2c_26 (e : Evidence) :
    review check_cc71a3922a2c_26 e = outcome check_cc71a3922a2c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc71a3922a2c_26.context = .yes ∧ e.party check_cc71a3922a2c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc71a3922a2c_26.action = .yes ∧ qualification check_cc71a3922a2c_26 e = .yes :=
  review_iff check_cc71a3922a2c_26 e
example : tests check_cc71a3922a2c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第四十一条（节选）　排入城市排水管网并进入污水集中处理设施进行处理的污水，应当符合污水集中处理设施的进水水质标准要求；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc71a3922a2c_41 : Rule :=
  ⟨"排入城市排水管网并进入污水集中处理设施进行处理的污水，", "本分句依上下文确定的适用主体", "", "符合污水集中处理设施的进水水质标准要求", .duty⟩
theorem rule_cc71a3922a2c_41 (e : Evidence) :
    review check_cc71a3922a2c_41 e = outcome check_cc71a3922a2c_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc71a3922a2c_41.context = .yes ∧ e.party check_cc71a3922a2c_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc71a3922a2c_41.action = .yes ∧ qualification check_cc71a3922a2c_41 e = .yes :=
  review_iff check_cc71a3922a2c_41 e
example : tests check_cc71a3922a2c_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第四十二条（节选）　选（洗）矿企业应当按照设计规范要求建设尾矿库或尾矿池。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc71a3922a2c_42 : Rule :=
  ⟨"选（洗）矿企业", "选（洗）矿企业", "", "按照设计规范要求建设尾矿库或尾矿池", .duty⟩
theorem rule_cc71a3922a2c_42 (e : Evidence) :
    review check_cc71a3922a2c_42 e = outcome check_cc71a3922a2c_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc71a3922a2c_42.context = .yes ∧ e.party check_cc71a3922a2c_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc71a3922a2c_42.action = .yes ∧ qualification check_cc71a3922a2c_42 e = .yes :=
  review_iff check_cc71a3922a2c_42 e
example : tests check_cc71a3922a2c_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
