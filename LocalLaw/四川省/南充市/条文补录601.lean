import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第二十一条（节选）　餐饮、洗车、洗衣、洗浴、美容美发等行业经营者向城镇排水设施排放污水的，应当按照国家有关规定申请领取排水许可证，并接受城镇排水、生态环境等主管部门的监督。
条件下的两项义务
-/
def check_ca9bca9bef45_21 : Branch := ⟨.dd, "餐饮、洗车、洗衣、洗浴、美容美发等行业经营者向城镇排水设施排放污水的", "", "按照国家有关规定申请领取排水许可证", "接受城镇排水、生态环境等主管部门的监督"⟩
theorem rule_ca9bca9bef45_21 (e) :
    evaluate check_ca9bca9bef45_21 e = .opposed ↔ Violated check_ca9bca9bef45_21 e :=
  conflict_iff _ _
example : tests check_ca9bca9bef45_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第二十条（节选）　既有建筑风貌不符合城市景观风貌管控要求的，市辖区人民政府应当进行统一规划设计，并依法进行改造。
条件下的两项义务
-/
def check_cff42ec3936d_20 : Branch := ⟨.dd, "既有建筑风貌不符合城市景观风貌管控要求的", "市辖区人民政府", "进行统一规划设计", "依法进行改造"⟩
theorem rule_cff42ec3936d_20 (e) :
    evaluate check_cff42ec3936d_20 e = .opposed ↔ Violated check_cff42ec3936d_20 e :=
  conflict_iff _ _
example : tests check_cff42ec3936d_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第五十一条（节选）　确实无法达到现行消防技术规范的，应当由消防部门制定相应的防火安全措施。
分句条件义务
-/
def check_cff42ec3936d_51 : Branch := ⟨.d, "确实无法达到现行消防技术规范的", "", "由消防部门制定相应的防火安全措施", ""⟩
theorem rule_cff42ec3936d_51 (e) :
    evaluate check_cff42ec3936d_51 e = .opposed ↔ Violated check_cff42ec3936d_51 e :=
  conflict_iff _ _
example : tests check_cff42ec3936d_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第十四条（节选）　暂时不能进入站点的，应当在最右侧车道单排等候进站，不得在站点以外上下乘客；
条件下的义务与禁止
-/
def check_6e3f3fc1d996_14 : Branch := ⟨.db, "暂时不能进入站点的", "", "在最右侧车道单排等候进站", "在站点以外上下乘客"⟩
theorem rule_6e3f3fc1d996_14 (e) :
    evaluate check_6e3f3fc1d996_14 e = .opposed ↔ Violated check_6e3f3fc1d996_14 e :=
  conflict_iff _ _
example : tests check_6e3f3fc1d996_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第十五条（节选）　停车泊位不足的，应当及时改建或者扩建。
分句条件义务
-/
def check_6e3f3fc1d996_15 : Branch := ⟨.d, "停车泊位不足的", "", "及时改建或者扩建", ""⟩
theorem rule_6e3f3fc1d996_15 (e) :
    evaluate check_6e3f3fc1d996_15 e = .opposed ↔ Violated check_6e3f3fc1d996_15 e :=
  conflict_iff _ _
example : tests check_6e3f3fc1d996_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第十七条（节选）　任何单位和个人不得擅自设置或者撤除道路停车泊位，不得设置障碍影响道路停车泊位的使用。
两项禁止
-/
def check_6e3f3fc1d996_17 : Branch := ⟨.bb, "", "任何单位和个人", "擅自设置或者撤除道路停车泊位", "设置障碍影响道路停车泊位的使用"⟩
theorem rule_6e3f3fc1d996_17 (e) :
    evaluate check_6e3f3fc1d996_17 e = .opposed ↔ Violated check_6e3f3fc1d996_17 e :=
  conflict_iff _ _
example : tests check_6e3f3fc1d996_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第十条（节选）　任何单位和个人应当尊重环卫人员的劳动，不得妨碍、阻扰环卫人员作业。
义务与禁止
-/
def check_421bb1e539e8_10 : Branch := ⟨.db, "", "任何单位和个人", "尊重环卫人员的劳动", "妨碍、阻扰环卫人员作业"⟩
theorem rule_421bb1e539e8_10 (e) :
    evaluate check_421bb1e539e8_10 e = .opposed ↔ Violated check_421bb1e539e8_10 e :=
  conflict_iff _ _
example : tests check_421bb1e539e8_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第三十六条（节选）　新区开发、旧区改建、居住区建设、道路拓建以及其他大型公用建筑建设时，应当按照规定的标准配套建设公共厕所、垃圾收集站、垃圾转运站、环卫工人休息室等环境卫生设施，并与其主体工程同时设计、同时施工、同时验收。
条件下的两项义务
-/
def check_421bb1e539e8_36 : Branch := ⟨.dd, "新区开发、旧区改建、居住区建设、道路拓建以及其他大型公用建筑建设时", "", "按照规定的标准配套建设公共厕所、垃圾收集站、垃圾转运站、环卫工人休息室等环境卫生设施", "与其主体工程同时设计、同时施工、同时验收"⟩
theorem rule_421bb1e539e8_36 (e) :
    evaluate check_421bb1e539e8_36 e = .opposed ↔ Violated check_421bb1e539e8_36 e :=
  conflict_iff _ _
example : tests check_421bb1e539e8_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第十条（节选）　建设单位、物业服务人、业主大会筹备组、业主委员会、居（村）民委员会等在处理业主或者物业使用人个人信息时，应当遵循合法、正当、必要和诚信原则，不得泄露个人信息或者将个人信息用于与物业服务无关的活动。
条件下的义务与禁止
-/
def check_9f4dbcbcf9e2_10 : Branch := ⟨.db, "建设单位、物业服务人、业主大会筹备组、业主委员会、居（村）民委员会等在处理业主或者物业使用人个人信息时", "", "遵循合法、正当、必要和诚信原则", "泄露个人信息或者将个人信息用于与物业服务无关的活动"⟩
theorem rule_9f4dbcbcf9e2_10 (e) :
    evaluate check_9f4dbcbcf9e2_10 e = .opposed ↔ Violated check_9f4dbcbcf9e2_10 e :=
  conflict_iff _ _
example : tests check_9f4dbcbcf9e2_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第三十三条（节选）　对二次供水储水设施开展清洗消毒时，物业服务人应当从二次供水使用人中随机邀请两名以上具备监督能力的业主代表参加，并将维护设施名称、具体内容、水质测检结果、参加人员等相关信息在显著位置予以公示。
条件下的两项义务
-/
def check_9f4dbcbcf9e2_33 : Branch := ⟨.dd, "对二次供水储水设施开展清洗消毒时", "物业服务人", "从二次供水使用人中随机邀请两名以上具备监督能力的业主代表参加", "将维护设施名称、具体内容、水质测检结果、参加人员等相关信息在显著位置予以公示"⟩
theorem rule_9f4dbcbcf9e2_33 (e) :
    evaluate check_9f4dbcbcf9e2_33 e = .opposed ↔ Violated check_9f4dbcbcf9e2_33 e :=
  conflict_iff _ _
example : tests check_9f4dbcbcf9e2_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第十三条（节选）　任何单位和个人不得损坏、随意占用、迁移或者擅自关闭、拆除生活垃圾收集、运输和处理设施、场所，不得擅自改变其用途。
两项禁止
-/
def check_5c8363c90964_13 : Branch := ⟨.bb, "", "任何单位和个人", "损坏、随意占用、迁移或者擅自关闭、拆除生活垃圾收集、运输和处理设施、场所", "擅自改变其用途"⟩
theorem rule_5c8363c90964_13 (e) :
    evaluate check_5c8363c90964_13 e = .opposed ↔ Violated check_5c8363c90964_13 e :=
  conflict_iff _ _
example : tests check_5c8363c90964_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第三十五条（节选）　发现违法行为涉及其他行政主管部门职责的，应当及时向相关行政主管部门通报或者依法移交处理。
分句条件义务
-/
def check_5c8363c90964_35 : Branch := ⟨.d, "发现违法行为涉及其他行政主管部门职责的", "", "及时向相关行政主管部门通报或者依法移交处理", ""⟩
theorem rule_5c8363c90964_35 (e) :
    evaluate check_5c8363c90964_35 e = .opposed ↔ Violated check_5c8363c90964_35 e :=
  conflict_iff _ _
example : tests check_5c8363c90964_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第三十八条（节选）　拒不改正的，管理责任人应当及时报告城市管理主管部门或者乡（镇）人民政府、街道办事处；
分句条件义务
-/
def check_5c8363c90964_38 : Branch := ⟨.d, "拒不改正的", "管理责任人", "及时报告城市管理主管部门或者乡（镇）人民政府、街道办事处", ""⟩
theorem rule_5c8363c90964_38 (e) :
    evaluate check_5c8363c90964_38 e = .opposed ↔ Violated check_5c8363c90964_38 e :=
  conflict_iff _ _
example : tests check_5c8363c90964_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
