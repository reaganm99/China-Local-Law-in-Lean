import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第二十九条（节选）　县级以上人民政府应当加强农药、肥料等农业投入品的包装废弃物、农用薄膜和过期农药的回收管理，建立农业投入品包装废弃物、农用薄膜和过期农药回收利用激励机制，鼓励、支持单位和个人回收农业投入品包装废弃物、农用薄膜和过期农药。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92d345c53998_29 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强农药、肥料等农业投入品的包装废弃物、农用薄膜和过期农药的回收管理，建立农业投入品包装废弃物、农用薄膜和过期农药回收利用激励机制，鼓励、支持单位和个人回收农业投入品包装废弃物、农用薄膜和过期农药", .duty⟩
theorem rule_92d345c53998_29 (e : Evidence) :
    review check_92d345c53998_29 e = outcome check_92d345c53998_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_92d345c53998_29.context = .yes ∧ e.party check_92d345c53998_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92d345c53998_29.action = .yes ∧ qualification check_92d345c53998_29 e = .yes :=
  review_iff check_92d345c53998_29 e
example : tests check_92d345c53998_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第三十条（节选）　县级以上人民政府农业农村主管部门应当加强对畜禽、水产养殖废弃物综合利用和无害化处理的指导和服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92d345c53998_30 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "县级以上人民政府农业农村主管部门", "", "加强对畜禽、水产养殖废弃物综合利用和无害化处理的指导和服务", .duty⟩
theorem rule_92d345c53998_30 (e : Evidence) :
    review check_92d345c53998_30 e = outcome check_92d345c53998_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_92d345c53998_30.context = .yes ∧ e.party check_92d345c53998_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92d345c53998_30.action = .yes ∧ qualification check_92d345c53998_30 e = .yes :=
  review_iff check_92d345c53998_30 e
example : tests check_92d345c53998_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第十六条（节选）　房地产开发企业从事房地产开发建设，应当依法取得土地使用权。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e556c6cd0450_16 : Rule :=
  ⟨"房地产开发企业从事房地产开发建设，", "本分句依上下文确定的适用主体", "依法", "取得土地使用权", .duty⟩
theorem rule_e556c6cd0450_16 (e : Evidence) :
    review check_e556c6cd0450_16 e = outcome check_e556c6cd0450_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e556c6cd0450_16.context = .yes ∧ e.party check_e556c6cd0450_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e556c6cd0450_16.action = .yes ∧ qualification check_e556c6cd0450_16 e = .yes :=
  review_iff check_e556c6cd0450_16 e
example : tests check_e556c6cd0450_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第七条（节选）　编制城市绿化规划和进行城市绿化建设，应当根据城市的自然特点和防治环境污染、风沙灾害等需要，设置不同类型的防护绿地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b31bf001f97b_7 : Rule :=
  ⟨"编制城市绿化规划和进行城市绿化建设，", "本分句依上下文确定的适用主体", "", "根据城市的自然特点和防治环境污染、风沙灾害等需要，设置不同类型的防护绿地", .duty⟩
theorem rule_b31bf001f97b_7 (e : Evidence) :
    review check_b31bf001f97b_7 e = outcome check_b31bf001f97b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b31bf001f97b_7.context = .yes ∧ e.party check_b31bf001f97b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b31bf001f97b_7.action = .yes ∧ qualification check_b31bf001f97b_7 e = .yes :=
  review_iff check_b31bf001f97b_7 e
example : tests check_b31bf001f97b_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第二十条（节选）　基本农田经依法划定后，任何单位和个人不得改变或者占用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8cc958491582_20 : Rule :=
  ⟨"基本农田经依法划定后", "任何单位和个人", "", "改变或者占用", .ban⟩
theorem rule_8cc958491582_20 (e : Evidence) :
    review check_8cc958491582_20 e = outcome check_8cc958491582_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc958491582_20.context = .yes ∧ e.party check_8cc958491582_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc958491582_20.action = .yes ∧ qualification check_8cc958491582_20 e = .yes :=
  review_iff check_8cc958491582_20 e
example : tests check_8cc958491582_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第二十三条（节选）　因发生事故或者其他突发性事件，造成或者可能造成基本农田环境污染的，当事人必须立即采取措施进行处理，并向当地环境保护行政主管部门、农业行政主管部门和土地行政主管部门报告，接受调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8cc958491582_23 : Rule :=
  ⟨"因发生事故或者其他突发性事件，造成或者可能造成基本农田环境污染的", "当事人", "立即", "采取措施进行处理，并向当地环境保护行政主管部门、农业行政主管部门和土地行政主管部门报告，接受调查处理", .duty⟩
theorem rule_8cc958491582_23 (e : Evidence) :
    review check_8cc958491582_23 e = outcome check_8cc958491582_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc958491582_23.context = .yes ∧ e.party check_8cc958491582_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc958491582_23.action = .yes ∧ qualification check_8cc958491582_23 e = .yes :=
  review_iff check_8cc958491582_23 e
example : tests check_8cc958491582_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第二十六条（节选）　在基本农田保护区内已建的零星砖瓦窑、坟墓、鱼池、果园和布局不合理的企业、房屋等，应当按照乡（镇）土地利用总体规划分期分批迁移，复垦还耕。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8cc958491582_26 : Rule :=
  ⟨"在基本农田保护区内已建的零星砖瓦窑、坟墓、鱼池、果园和布局不合理的企业、房屋等，", "本分句依上下文确定的适用主体", "", "按照乡（镇）土地利用总体规划分期分批迁移，复垦还耕", .duty⟩
theorem rule_8cc958491582_26 (e : Evidence) :
    review check_8cc958491582_26 e = outcome check_8cc958491582_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc958491582_26.context = .yes ∧ e.party check_8cc958491582_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc958491582_26.action = .yes ∧ qualification check_8cc958491582_26 e = .yes :=
  review_iff check_8cc958491582_26 e
example : tests check_8cc958491582_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第二十八条（节选）　县（区）、乡（镇）人民政府应当组织村民委员会或者农村集体经济组织进行农田水利、田间道路和农田防护林建设，减少风沙危害，防止水土流失，改良土壤，提高地力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8cc958491582_28 : Rule :=
  ⟨"县（区）、乡（镇）人民政府", "县（区）、乡（镇）人民政府", "", "组织村民委员会或者农村集体经济组织进行农田水利、田间道路和农田防护林建设，减少风沙危害，防止水土流失，改良土壤，提高地力", .duty⟩
theorem rule_8cc958491582_28 (e : Evidence) :
    review check_8cc958491582_28 e = outcome check_8cc958491582_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc958491582_28.context = .yes ∧ e.party check_8cc958491582_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc958491582_28.action = .yes ∧ qualification check_8cc958491582_28 e = .yes :=
  review_iff check_8cc958491582_28 e
example : tests check_8cc958491582_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第二十九条（节选）　使用基本农田的单位或者个人应当坚持用地与养地相结合，增施农家肥，合理施用化肥和农药，培肥地力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8cc958491582_29 : Rule :=
  ⟨"使用基本农田的单位或者个人", "使用基本农田的单位或者个人", "", "坚持用地与养地相结合，增施农家肥，合理施用化肥和农药，培肥地力", .duty⟩
theorem rule_8cc958491582_29 (e : Evidence) :
    review check_8cc958491582_29 e = outcome check_8cc958491582_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc958491582_29.context = .yes ∧ e.party check_8cc958491582_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc958491582_29.action = .yes ∧ qualification check_8cc958491582_29 e = .yes :=
  review_iff check_8cc958491582_29 e
example : tests check_8cc958491582_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第二十八条（节选）　各级人民政府应当采取退耕还林还草、封沙育林育草、建设防护林、保护湿地、小流域综合治理，以及合理调配生态用水等措施，开展荒漠化治理，恢复和增加植被，减轻沙尘对大气环境的影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_693667c12bda_28 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "采取退耕还林还草、封沙育林育草、建设防护林、保护湿地、小流域综合治理，以及合理调配生态用水等措施，开展荒漠化治理，恢复和增加植被，减轻沙尘对大气环境的影响", .duty⟩
theorem rule_693667c12bda_28 (e : Evidence) :
    review check_693667c12bda_28 e = outcome check_693667c12bda_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_693667c12bda_28.context = .yes ∧ e.party check_693667c12bda_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_693667c12bda_28.action = .yes ∧ qualification check_693667c12bda_28 e = .yes :=
  review_iff check_693667c12bda_28 e
example : tests check_693667c12bda_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第十九条（节选）　从事奶牛养殖，应当科学合理使用兽药、饲料、饲料添加剂等农业投入品，规范记录农业投入品使用情况，严格执行农业投入品使用安全间隔期或者休药期规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebafe9aca48f_19 : Rule :=
  ⟨"从事奶牛养殖，", "本分句依上下文确定的适用主体", "", "科学合理使用兽药、饲料、饲料添加剂等农业投入品，规范记录农业投入品使用情况，严格执行农业投入品使用安全间隔期或者休药期规定", .duty⟩
theorem rule_ebafe9aca48f_19 (e : Evidence) :
    review check_ebafe9aca48f_19 e = outcome check_ebafe9aca48f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebafe9aca48f_19.context = .yes ∧ e.party check_ebafe9aca48f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebafe9aca48f_19.action = .yes ∧ qualification check_ebafe9aca48f_19 e = .yes :=
  review_iff check_ebafe9aca48f_19 e
example : tests check_ebafe9aca48f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第二十九条（节选）　开展生鲜乳质量第三方检测的机构应当具备相应的检测条件和能力，并依法取得资质认定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebafe9aca48f_29 : Rule :=
  ⟨"开展生鲜乳质量第三方检测的机构", "开展生鲜乳质量第三方检测的机构", "", "具备相应的检测条件和能力，并依法取得资质认定", .duty⟩
theorem rule_ebafe9aca48f_29 (e : Evidence) :
    review check_ebafe9aca48f_29 e = outcome check_ebafe9aca48f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebafe9aca48f_29.context = .yes ∧ e.party check_ebafe9aca48f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebafe9aca48f_29.action = .yes ∧ qualification check_ebafe9aca48f_29 e = .yes :=
  review_iff check_ebafe9aca48f_29 e
example : tests check_ebafe9aca48f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第二十二条（节选）　矿山、金属冶炼、建筑施工、运输单位以及危险物品的生产、储存等单位，应当按照国家有关规定足额提取、使用安全生产费用；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8f7023be3ad0_22 : Rule :=
  ⟨"矿山、金属冶炼、建筑施工、运输单位以及危险物品的生产、储存等单位，", "本分句依上下文确定的适用主体", "", "按照国家有关规定足额提取、使用安全生产费用", .duty⟩
theorem rule_8f7023be3ad0_22 (e : Evidence) :
    review check_8f7023be3ad0_22 e = outcome check_8f7023be3ad0_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_22.context = .yes ∧ e.party check_8f7023be3ad0_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_22.action = .yes ∧ qualification check_8f7023be3ad0_22 e = .yes :=
  review_iff check_8f7023be3ad0_22 e
example : tests check_8f7023be3ad0_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第二十八条（节选）　安全设备的设计、制造、安装、使用、检测、维修、改造和报废，应当符合国家标准或者行业标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8f7023be3ad0_28 : Rule :=
  ⟨"安全设备的设计、制造、安装、使用、检测、维修、改造和报废，", "本分句依上下文确定的适用主体", "", "符合国家标准或者行业标准", .duty⟩
theorem rule_8f7023be3ad0_28 (e : Evidence) :
    review check_8f7023be3ad0_28 e = outcome check_8f7023be3ad0_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_28.context = .yes ∧ e.party check_8f7023be3ad0_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_28.action = .yes ∧ qualification check_8f7023be3ad0_28 e = .yes :=
  review_iff check_8f7023be3ad0_28 e
example : tests check_8f7023be3ad0_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第三十条（节选）　生产经营单位应当按照国家有关规定将本单位重大危险源及有关安全措施、应急保障措施向当地负有安全生产监督管理职责的部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8f7023be3ad0_30 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "按照国家有关规定将本单位重大危险源及有关安全措施、应急保障措施向当地负有安全生产监督管理职责的部门备案", .duty⟩
theorem rule_8f7023be3ad0_30 (e : Evidence) :
    review check_8f7023be3ad0_30 e = outcome check_8f7023be3ad0_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_30.context = .yes ∧ e.party check_8f7023be3ad0_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_30.action = .yes ∧ qualification check_8f7023be3ad0_30 e = .yes :=
  review_iff check_8f7023be3ad0_30 e
example : tests check_8f7023be3ad0_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第三十四条（节选）　生产经营单位委托其他单位进行危险作业的，应当在作业前与受委托方签订安全生产管理协议，明确各自安全生产管理职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8f7023be3ad0_34 : Rule :=
  ⟨"生产经营单位委托其他单位进行危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受委托方签订安全生产管理协议，明确各自安全生产管理职责", .duty⟩
theorem rule_8f7023be3ad0_34 (e : Evidence) :
    review check_8f7023be3ad0_34 e = outcome check_8f7023be3ad0_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_34.context = .yes ∧ e.party check_8f7023be3ad0_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_34.action = .yes ∧ qualification check_8f7023be3ad0_34 e = .yes :=
  review_iff check_8f7023be3ad0_34 e
example : tests check_8f7023be3ad0_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第三十六条（节选）　矿山、金属冶炼等生产经营单位应当将生产过程中产生的废渣、废料等废弃物品储存在专用的排放场所和设施、设备内。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8f7023be3ad0_36 : Rule :=
  ⟨"矿山、金属冶炼等生产经营单位", "矿山、金属冶炼等生产经营单位", "", "将生产过程中产生的废渣、废料等废弃物品储存在专用的排放场所和设施、设备内", .duty⟩
theorem rule_8f7023be3ad0_36 (e : Evidence) :
    review check_8f7023be3ad0_36 e = outcome check_8f7023be3ad0_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_36.context = .yes ∧ e.party check_8f7023be3ad0_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_36.action = .yes ∧ qualification check_8f7023be3ad0_36 e = .yes :=
  review_iff check_8f7023be3ad0_36 e
example : tests check_8f7023be3ad0_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第三十七条（节选）　对马拉松等户外大型群众性活动，相关部门应当提供医疗、气象、通讯等方面的保障，确保活动安全有序开展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8f7023be3ad0_37 : Rule :=
  ⟨"对马拉松等户外大型群众性活动", "相关部门", "", "提供医疗、气象、通讯等方面的保障，确保活动安全有序开展", .duty⟩
theorem rule_8f7023be3ad0_37 (e : Evidence) :
    review check_8f7023be3ad0_37 e = outcome check_8f7023be3ad0_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_37.context = .yes ∧ e.party check_8f7023be3ad0_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_37.action = .yes ∧ qualification check_8f7023be3ad0_37 e = .yes :=
  review_iff check_8f7023be3ad0_37 e
example : tests check_8f7023be3ad0_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第三十九条（节选）　学校、幼儿园、托育机构组织社会实践活动应当保证师生安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8f7023be3ad0_39 : Rule :=
  ⟨"学校、幼儿园、托育机构组织社会实践活动", "学校、幼儿园、托育机构组织社会实践活动", "", "保证师生安全", .duty⟩
theorem rule_8f7023be3ad0_39 (e : Evidence) :
    review check_8f7023be3ad0_39 e = outcome check_8f7023be3ad0_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_39.context = .yes ∧ e.party check_8f7023be3ad0_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_39.action = .yes ∧ qualification check_8f7023be3ad0_39 e = .yes :=
  review_iff check_8f7023be3ad0_39 e
example : tests check_8f7023be3ad0_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第五十七条（节选）　任何单位和个人不得阻挠和干涉对事故的依法调查处理。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8f7023be3ad0_57 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "阻挠和干涉对事故的依法调查处理", .ban⟩
theorem rule_8f7023be3ad0_57 (e : Evidence) :
    review check_8f7023be3ad0_57 e = outcome check_8f7023be3ad0_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_57.context = .yes ∧ e.party check_8f7023be3ad0_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_57.action = .yes ∧ qualification check_8f7023be3ad0_57 e = .yes :=
  review_iff check_8f7023be3ad0_57 e
example : tests check_8f7023be3ad0_57 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第八条（节选）　任何组织或者个人不得利用宗教进行危害国家安全、破坏社会秩序、损害公民身体健康，妨碍司法、选举、教育、婚姻、社会管理等制度实施，以及其他损害国家利益、社会公共利益和公民合法权益等违法活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb084507879e_8 : Rule :=
  ⟨"任何组织或者个人", "任何组织或者个人", "", "利用宗教进行危害国家安全、破坏社会秩序、损害公民身体健康，妨碍司法、选举、教育、婚姻、社会管理等制度实施，以及其他损害国家利益、社会公共利益和公民合法权益等违法活动", .ban⟩
theorem rule_cb084507879e_8 (e : Evidence) :
    review check_cb084507879e_8 e = outcome check_cb084507879e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb084507879e_8.context = .yes ∧ e.party check_cb084507879e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb084507879e_8.action = .yes ∧ qualification check_cb084507879e_8 e = .yes :=
  review_iff check_cb084507879e_8 e
example : tests check_cb084507879e_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第十九条（节选）　向农业劳动者推广农业技术，必须坚持自愿原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_70da0b228b39_19 : Rule :=
  ⟨"向农业劳动者推广农业技术，", "本分句依上下文确定的适用主体", "", "坚持自愿原则", .duty⟩
theorem rule_70da0b228b39_19 (e : Evidence) :
    review check_70da0b228b39_19 e = outcome check_70da0b228b39_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_70da0b228b39_19.context = .yes ∧ e.party check_70da0b228b39_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70da0b228b39_19.action = .yes ∧ qualification check_70da0b228b39_19 e = .yes :=
  review_iff check_70da0b228b39_19 e
example : tests check_70da0b228b39_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第十二条（节选）　农业生产用水和用作肥料的固体废物，应当符合法律、法规和国家有关强制性标准的要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06422e514f3a_12 : Rule :=
  ⟨"农业生产用水和用作肥料的固体废物，", "本分句依上下文确定的适用主体", "", "符合法律、法规和国家有关强制性标准的要求", .duty⟩
theorem rule_06422e514f3a_12 (e : Evidence) :
    review check_06422e514f3a_12 e = outcome check_06422e514f3a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_06422e514f3a_12.context = .yes ∧ e.party check_06422e514f3a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06422e514f3a_12.action = .yes ∧ qualification check_06422e514f3a_12 e = .yes :=
  review_iff check_06422e514f3a_12 e
example : tests check_06422e514f3a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第十七条（节选）　农产品生产者应当按照农产品质量安全标准和有关规定使用农业投入品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06422e514f3a_17 : Rule :=
  ⟨"农产品生产者", "本分句依上下文确定的适用主体", "", "按照农产品质量安全标准和有关规定使用农业投入品", .duty⟩
theorem rule_06422e514f3a_17 (e : Evidence) :
    review check_06422e514f3a_17 e = outcome check_06422e514f3a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_06422e514f3a_17.context = .yes ∧ e.party check_06422e514f3a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06422e514f3a_17.action = .yes ∧ qualification check_06422e514f3a_17 e = .yes :=
  review_iff check_06422e514f3a_17 e
example : tests check_06422e514f3a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第十八条（节选）　农业投入品批发市场的开办者，应当查验入场销售者的经营资格，与入场销售者签订产品安全责任协议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06422e514f3a_18 : Rule :=
  ⟨"农业投入品批发市场的开办者，", "本分句依上下文确定的适用主体", "", "查验入场销售者的经营资格，与入场销售者签订产品安全责任协议", .duty⟩
theorem rule_06422e514f3a_18 (e : Evidence) :
    review check_06422e514f3a_18 e = outcome check_06422e514f3a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_06422e514f3a_18.context = .yes ∧ e.party check_06422e514f3a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06422e514f3a_18.action = .yes ∧ qualification check_06422e514f3a_18 e = .yes :=
  review_iff check_06422e514f3a_18 e
example : tests check_06422e514f3a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第二十六条（节选）　农产品生产企业和农民专业合作社，应当自行或者委托具备相应检测条件和能力的检测机构对其生产的农产品进行质量安全检测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06422e514f3a_26 : Rule :=
  ⟨"农产品生产企业和农民专业合作社，", "本分句依上下文确定的适用主体", "", "自行或者委托具备相应检测条件和能力的检测机构对其生产的农产品进行质量安全检测", .duty⟩
theorem rule_06422e514f3a_26 (e : Evidence) :
    review check_06422e514f3a_26 e = outcome check_06422e514f3a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_06422e514f3a_26.context = .yes ∧ e.party check_06422e514f3a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06422e514f3a_26.action = .yes ∧ qualification check_06422e514f3a_26 e = .yes :=
  review_iff check_06422e514f3a_26 e
example : tests check_06422e514f3a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第三十九条（节选）　农业农村主管部门对农产品进行监督抽查检测时，被抽查人应当配合；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06422e514f3a_39 : Rule :=
  ⟨"农业农村主管部门对农产品进行监督抽查检测时，被抽查人", "本分句依上下文确定的适用主体", "", "配合", .duty⟩
theorem rule_06422e514f3a_39 (e : Evidence) :
    review check_06422e514f3a_39 e = outcome check_06422e514f3a_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_06422e514f3a_39.context = .yes ∧ e.party check_06422e514f3a_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06422e514f3a_39.action = .yes ∧ qualification check_06422e514f3a_39 e = .yes :=
  review_iff check_06422e514f3a_39 e
example : tests check_06422e514f3a_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第三条（节选）　常务委员会行使监督职权，应当坚持中国共产党的领导，以黄河流域生态保护和高质量发展先行区建设为牵引，以铸牢中华民族共同体意识为主线，围绕全面建设社会主义现代化美丽新宁夏，实行正确监督、有效监督、依法监督，确保行政权、监察权、审判权、检察权依法正确行使，确保宪法、法律、法规以及上级与本级人民代表大会及其常务委员会决议、决定在本行政区域内得到全面有效实施，维护国家法治统一、尊严、权威。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4591d5a5cb1_3 : Rule :=
  ⟨"常务委员会行使监督职权，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，以黄河流域生态保护和高质量发展先行区建设为牵引，以铸牢中华民族共同体意识为主线，围绕全面建设社会主义现代化美丽新宁夏，实行正确监督、有效监督、依法监督，确保行政权、监察权、审判权、检察权依法正确行使，确保宪法、法律、法规以及上级与本级人民代表大会及其常务委员会决议、决定在本行政区域内得到全面有效实施，维护国家法治统一、尊严、权威", .duty⟩
theorem rule_b4591d5a5cb1_3 (e : Evidence) :
    review check_b4591d5a5cb1_3 e = outcome check_b4591d5a5cb1_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4591d5a5cb1_3.context = .yes ∧ e.party check_b4591d5a5cb1_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4591d5a5cb1_3.action = .yes ∧ qualification check_b4591d5a5cb1_3 e = .yes :=
  review_iff check_b4591d5a5cb1_3 e
example : tests check_b4591d5a5cb1_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第十六条（节选）　台球室、点播影院、足浴店等经营场所的经营者不得留宿未成年人；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c3e7e9b926d_16 : Rule :=
  ⟨"台球室、点播影院、足浴店等经营场所的经营者", "台球室、点播影院、足浴店等经营场所的经营者", "", "留宿未成年人", .ban⟩
theorem rule_8c3e7e9b926d_16 (e : Evidence) :
    review check_8c3e7e9b926d_16 e = outcome check_8c3e7e9b926d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c3e7e9b926d_16.context = .yes ∧ e.party check_8c3e7e9b926d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c3e7e9b926d_16.action = .yes ∧ qualification check_8c3e7e9b926d_16 e = .yes :=
  review_iff check_8c3e7e9b926d_16 e
example : tests check_8c3e7e9b926d_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第十八条（节选）　心理、健康等咨询网络服务平台从业人员未经未成年人的父母或者其他监护人同意，不得与接受其心理、健康等咨询服务的未成年人单独线下接触。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c3e7e9b926d_18 : Rule :=
  ⟨"心理、健康等咨询网络服务平台从业人员未经未成年人的父母或者其他监护人同意，", "本分句依上下文确定的适用主体", "", "与接受其心理、健康等咨询服务的未成年人单独线下接触", .ban⟩
theorem rule_8c3e7e9b926d_18 (e : Evidence) :
    review check_8c3e7e9b926d_18 e = outcome check_8c3e7e9b926d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c3e7e9b926d_18.context = .yes ∧ e.party check_8c3e7e9b926d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c3e7e9b926d_18.action = .yes ∧ qualification check_8c3e7e9b926d_18 e = .yes :=
  review_iff check_8c3e7e9b926d_18 e
example : tests check_8c3e7e9b926d_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第十九条（节选）　密切接触未成年人的单位向公安机关、人民检察院申请查询入职人员违法犯罪记录，公安机关、人民检察院应当及时提供查询结果。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c3e7e9b926d_19 : Rule :=
  ⟨"密切接触未成年人的单位向公安机关、人民检察院申请查询入职人员违法犯罪记录", "公安机关、人民检察院", "及时", "提供查询结果", .duty⟩
theorem rule_8c3e7e9b926d_19 (e : Evidence) :
    review check_8c3e7e9b926d_19 e = outcome check_8c3e7e9b926d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c3e7e9b926d_19.context = .yes ∧ e.party check_8c3e7e9b926d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c3e7e9b926d_19.action = .yes ∧ qualification check_8c3e7e9b926d_19 e = .yes :=
  review_iff check_8c3e7e9b926d_19 e
example : tests check_8c3e7e9b926d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第二十三条（节选）　公安机关、人民检察院、人民法院、司法行政部门办理涉及未成年人的案件，可以会同民政部门、妇女联合会等群团组织或者委托社会服务机构等，开展家庭教育指导、社会调查、教育矫治、安置帮教、救助帮扶等工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c3e7e9b926d_23 : Rule :=
  ⟨"公安机关、人民检察院、人民法院、司法行政部门办理涉及未成年人的案件，", "本分句依上下文确定的适用主体", "", "会同民政部门、妇女联合会等群团组织或者委托社会服务机构等，开展家庭教育指导、社会调查、教育矫治、安置帮教、救助帮扶等工作", .choice⟩
theorem rule_8c3e7e9b926d_23 (e : Evidence) :
    review check_8c3e7e9b926d_23 e = outcome check_8c3e7e9b926d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c3e7e9b926d_23.context = .yes ∧ e.party check_8c3e7e9b926d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c3e7e9b926d_23.action = .yes ∧ qualification check_8c3e7e9b926d_23 e = .yes :=
  review_iff check_8c3e7e9b926d_23 e
example : tests check_8c3e7e9b926d_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第十二条（节选）　县级以上人民政府应当将功能性肢体残疾矫治、小儿脑瘫治疗、精神病治疗等符合规定的残疾人康复项目纳入城镇职工基本医疗保险、城镇居民基本医疗保险和农村合作医疗范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fba39083c630_12 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将功能性肢体残疾矫治、小儿脑瘫治疗、精神病治疗等符合规定的残疾人康复项目纳入城镇职工基本医疗保险、城镇居民基本医疗保险和农村合作医疗范围", .duty⟩
theorem rule_fba39083c630_12 (e : Evidence) :
    review check_fba39083c630_12 e = outcome check_fba39083c630_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_fba39083c630_12.context = .yes ∧ e.party check_fba39083c630_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fba39083c630_12.action = .yes ∧ qualification check_fba39083c630_12 e = .yes :=
  review_iff check_fba39083c630_12 e
example : tests check_fba39083c630_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第十二条（节选）　对五度以下的平缓坡耕地、川台地、塬地应当沿等高线筑地埂保持水土。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d1da0e2e8d2_12 : Rule :=
  ⟨"对五度以下的平缓坡耕地、川台地、塬地", "本分句依上下文确定的适用主体", "", "沿等高线筑地埂保持水土", .duty⟩
theorem rule_3d1da0e2e8d2_12 (e : Evidence) :
    review check_3d1da0e2e8d2_12 e = outcome check_3d1da0e2e8d2_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d1da0e2e8d2_12.context = .yes ∧ e.party check_3d1da0e2e8d2_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d1da0e2e8d2_12.action = .yes ∧ qualification check_3d1da0e2e8d2_12 e = .yes :=
  review_iff check_3d1da0e2e8d2_12 e
example : tests check_3d1da0e2e8d2_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第八条（节选）　个体工商户对其所经营场所的消防安全负责，应当配置必要的消防设备，并保证有效使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c603a37ff111_8 : Rule :=
  ⟨"个体工商户对其所经营场所的消防安全负责，", "本分句依上下文确定的适用主体", "", "配置必要的消防设备，并保证有效使用", .duty⟩
theorem rule_c603a37ff111_8 (e : Evidence) :
    review check_c603a37ff111_8 e = outcome check_c603a37ff111_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_8.context = .yes ∧ e.party check_c603a37ff111_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_8.action = .yes ∧ qualification check_c603a37ff111_8 e = .yes :=
  review_iff check_c603a37ff111_8 e
example : tests check_c603a37ff111_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第九条（节选）　村（居）民委员会应当确定消防安全管理人，制定防火安全公约；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c603a37ff111_9 : Rule :=
  ⟨"村（居）民委员会", "村（居）民委员会", "", "确定消防安全管理人，制定防火安全公约", .duty⟩
theorem rule_c603a37ff111_9 (e : Evidence) :
    review check_c603a37ff111_9 e = outcome check_c603a37ff111_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_9.context = .yes ∧ e.party check_c603a37ff111_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_9.action = .yes ∧ qualification check_c603a37ff111_9 e = .yes :=
  review_iff check_c603a37ff111_9 e
example : tests check_c603a37ff111_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第十条（节选）　公民应当遵守消防法律法规规章和有关消防安全规定；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c603a37ff111_10 : Rule :=
  ⟨"公民", "公民", "", "遵守消防法律法规规章和有关消防安全规定", .duty⟩
theorem rule_c603a37ff111_10 (e : Evidence) :
    review check_c603a37ff111_10 e = outcome check_c603a37ff111_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_10.context = .yes ∧ e.party check_c603a37ff111_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_10.action = .yes ∧ qualification check_c603a37ff111_10 e = .yes :=
  review_iff check_c603a37ff111_10 e
example : tests check_c603a37ff111_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第十七条（节选）　人员密集场所的经营管理单位应当执行国家消防技术标准和消防管理规定，落实消防安全管理制度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c603a37ff111_17 : Rule :=
  ⟨"人员密集场所的经营管理单位", "人员密集场所的经营管理单位", "", "执行国家消防技术标准和消防管理规定，落实消防安全管理制度", .duty⟩
theorem rule_c603a37ff111_17 (e : Evidence) :
    review check_c603a37ff111_17 e = outcome check_c603a37ff111_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_17.context = .yes ∧ e.party check_c603a37ff111_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_17.action = .yes ∧ qualification check_c603a37ff111_17 e = .yes :=
  review_iff check_c603a37ff111_17 e
example : tests check_c603a37ff111_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第二十五条（节选）　消防技术服务机构执业人员应当依法取得相应资格。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c603a37ff111_25 : Rule :=
  ⟨"消防技术服务机构执业人员", "消防技术服务机构执业人员", "依法", "取得相应资格", .duty⟩
theorem rule_c603a37ff111_25 (e : Evidence) :
    review check_c603a37ff111_25 e = outcome check_c603a37ff111_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_25.context = .yes ∧ e.party check_c603a37ff111_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_25.action = .yes ∧ qualification check_c603a37ff111_25 e = .yes :=
  review_iff check_c603a37ff111_25 e
example : tests check_c603a37ff111_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第十条（节选）　矿山开采必须具备保障安全生产的条件，执行本行业矿山安全规程和行业技术规范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e915245e41b_10 : Rule :=
  ⟨"矿山开采", "本分句依上下文确定的适用主体", "", "具备保障安全生产的条件，执行本行业矿山安全规程和行业技术规范", .duty⟩
theorem rule_0e915245e41b_10 (e : Evidence) :
    review check_0e915245e41b_10 e = outcome check_0e915245e41b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e915245e41b_10.context = .yes ∧ e.party check_0e915245e41b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e915245e41b_10.action = .yes ∧ qualification check_0e915245e41b_10 e = .yes :=
  review_iff check_0e915245e41b_10 e
example : tests check_0e915245e41b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第三十一条（节选）　矿山企业必须按照国家和自治区的有关规定向职工发放劳动防护用品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e915245e41b_31 : Rule :=
  ⟨"矿山企业", "矿山企业", "", "按照国家和自治区的有关规定向职工发放劳动防护用品", .duty⟩
theorem rule_0e915245e41b_31 (e : Evidence) :
    review check_0e915245e41b_31 e = outcome check_0e915245e41b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e915245e41b_31.context = .yes ∧ e.party check_0e915245e41b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e915245e41b_31.action = .yes ∧ qualification check_0e915245e41b_31 e = .yes :=
  review_iff check_0e915245e41b_31 e
example : tests check_0e915245e41b_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第三十九条（节选）　事故调查组在向发生事故的矿山企业和有关单位、有关人员了解情况和索取资料时，有关单位和人员必须如实提供。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e915245e41b_39 : Rule :=
  ⟨"事故调查组在向发生事故的矿山企业和有关单位、有关人员了解情况和索取资料时", "有关单位和人员", "", "如实提供", .duty⟩
theorem rule_0e915245e41b_39 (e : Evidence) :
    review check_0e915245e41b_39 e = outcome check_0e915245e41b_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e915245e41b_39.context = .yes ∧ e.party check_0e915245e41b_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e915245e41b_39.action = .yes ∧ qualification check_0e915245e41b_39 e = .yes :=
  review_iff check_0e915245e41b_39 e
example : tests check_0e915245e41b_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第二十四条（节选）　公共机构实施节能改造，应当进行能源审计和投资收益分析，明确节能目标，并在节能改造后采用计量方式对节能指标进行考核和综合评价。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc38368cd389_24 : Rule :=
  ⟨"公共机构实施节能改造，", "本分句依上下文确定的适用主体", "", "进行能源审计和投资收益分析，明确节能目标，并在节能改造后采用计量方式对节能指标进行考核和综合评价", .duty⟩
theorem rule_cc38368cd389_24 (e : Evidence) :
    review check_cc38368cd389_24 e = outcome check_cc38368cd389_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc38368cd389_24.context = .yes ∧ e.party check_cc38368cd389_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc38368cd389_24.action = .yes ∧ qualification check_cc38368cd389_24 e = .yes :=
  review_iff check_cc38368cd389_24 e
example : tests check_cc38368cd389_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第三十一条（节选）　县级以上人民政府及其有关部门应当引导和鼓励开发利用太阳能、风能、生物质能和其他可再生能源等新能源，推广和应用新能源技术和产品，加强新能源开发利用的宣传、推广和科技知识普及工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc38368cd389_31 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "引导和鼓励开发利用太阳能、风能、生物质能和其他可再生能源等新能源，推广和应用新能源技术和产品，加强新能源开发利用的宣传、推广和科技知识普及工作", .duty⟩
theorem rule_cc38368cd389_31 (e : Evidence) :
    review check_cc38368cd389_31 e = outcome check_cc38368cd389_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc38368cd389_31.context = .yes ∧ e.party check_cc38368cd389_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc38368cd389_31.action = .yes ∧ qualification check_cc38368cd389_31 e = .yes :=
  review_iff check_cc38368cd389_31 e
example : tests check_cc38368cd389_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第一条（节选）　全社会应当尊重、关爱退役军人，支持退役军人保障工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_1 : Rule :=
  ⟨"全社会", "本分句依上下文确定的适用主体", "", "尊重、关爱退役军人，支持退役军人保障工作", .duty⟩
theorem rule_0892df52fbc2_1 (e : Evidence) :
    review check_0892df52fbc2_1 e = outcome check_0892df52fbc2_1.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_1.context = .yes ∧ e.party check_0892df52fbc2_1.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_1.action = .yes ∧ qualification check_0892df52fbc2_1 e = .yes :=
  review_iff check_0892df52fbc2_1 e
example : tests check_0892df52fbc2_1 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第二条（节选）　县级以上人民政府应当将退役军人保障工作纳入国民经济和社会发展规划，加强退役军人保障体系建设，协调解决退役军人保障工作中的重大问题，将退役军人保障工作所需经费列入本级财政预算，并根据经济社会发展水平适时调整。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_2 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将退役军人保障工作纳入国民经济和社会发展规划，加强退役军人保障体系建设，协调解决退役军人保障工作中的重大问题，将退役军人保障工作所需经费列入本级财政预算，并根据经济社会发展水平适时调整", .duty⟩
theorem rule_0892df52fbc2_2 (e : Evidence) :
    review check_0892df52fbc2_2 e = outcome check_0892df52fbc2_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_2.context = .yes ∧ e.party check_0892df52fbc2_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_2.action = .yes ∧ qualification check_0892df52fbc2_2 e = .yes :=
  review_iff check_0892df52fbc2_2 e
example : tests check_0892df52fbc2_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第三条（节选）　县级以上人民政府退役军人工作主管部门负责本行政区域的退役军人保障工作，有关部门和单位应当在各自职责范围内做好退役军人保障工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_3 : Rule :=
  ⟨"县级以上人民政府退役军人工作主管部门负责本行政区域的退役军人保障工作", "有关部门和单位", "", "在各自职责范围内做好退役军人保障工作", .duty⟩
theorem rule_0892df52fbc2_3 (e : Evidence) :
    review check_0892df52fbc2_3 e = outcome check_0892df52fbc2_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_3.context = .yes ∧ e.party check_0892df52fbc2_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_3.action = .yes ∧ qualification check_0892df52fbc2_3 e = .yes :=
  review_iff check_0892df52fbc2_3 e
example : tests check_0892df52fbc2_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第六条（节选）　县级以上人民政府退役军人工作主管部门应当公开组织转业军官选择安置岗位，完善全过程监督方式，并将岗位选择结果和接收期限通知接收安置单位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_6 : Rule :=
  ⟨"县级以上人民政府退役军人工作主管部门", "县级以上人民政府退役军人工作主管部门", "", "公开组织转业军官选择安置岗位，完善全过程监督方式，并将岗位选择结果和接收期限通知接收安置单位", .duty⟩
theorem rule_0892df52fbc2_6 (e : Evidence) :
    review check_0892df52fbc2_6 e = outcome check_0892df52fbc2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_6.context = .yes ∧ e.party check_0892df52fbc2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_6.action = .yes ∧ qualification check_0892df52fbc2_6 e = .yes :=
  review_iff check_0892df52fbc2_6 e
example : tests check_0892df52fbc2_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第七条（节选）　国有企业应当按照本企业全系统新招录职工数量的规定比例核定年度接收计划，用于接收安置安排工作的退役军士和义务兵，并按照国家规定与接收安置的退役军士和义务兵签订劳动合同，保障相应待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_7 : Rule :=
  ⟨"国有企业", "国有企业", "", "按照本企业全系统新招录职工数量的规定比例核定年度接收计划，用于接收安置安排工作的退役军士和义务兵，并按照国家规定与接收安置的退役军士和义务兵签订劳动合同，保障相应待遇", .duty⟩
theorem rule_0892df52fbc2_7 (e : Evidence) :
    review check_0892df52fbc2_7 e = outcome check_0892df52fbc2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_7.context = .yes ∧ e.party check_0892df52fbc2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_7.action = .yes ∧ qualification check_0892df52fbc2_7 e = .yes :=
  review_iff check_0892df52fbc2_7 e
example : tests check_0892df52fbc2_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第八条（节选）　县级以上人民政府应当在接收自主就业退役军士和义务兵的六个月内，按照规定为自主就业退役军士和义务兵发放一次性经济补助金。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_8 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "在接收自主就业退役军士和义务兵的六个月内，按照规定为自主就业退役军士和义务兵发放一次性经济补助金", .duty⟩
theorem rule_0892df52fbc2_8 (e : Evidence) :
    review check_0892df52fbc2_8 e = outcome check_0892df52fbc2_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_8.context = .yes ∧ e.party check_0892df52fbc2_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_8.action = .yes ∧ qualification check_0892df52fbc2_8 e = .yes :=
  review_iff check_0892df52fbc2_8 e
example : tests check_0892df52fbc2_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第九条（节选）　县级以上人民政府退役军人工作主管部门应当会同公安、人力资源社会保障、医疗保障等部门以及兵役机关建立健全部门联办机制，为退役军人提供退役报到、户口登记、社会保险登记、预备役登记和有关资金申领等一站式服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_9 : Rule :=
  ⟨"县级以上人民政府退役军人工作主管部门", "县级以上人民政府退役军人工作主管部门", "", "会同公安、人力资源社会保障、医疗保障等部门以及兵役机关建立健全部门联办机制，为退役军人提供退役报到、户口登记、社会保险登记、预备役登记和有关资金申领等一站式服务", .duty⟩
theorem rule_0892df52fbc2_9 (e : Evidence) :
    review check_0892df52fbc2_9 e = outcome check_0892df52fbc2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_9.context = .yes ∧ e.party check_0892df52fbc2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_9.action = .yes ∧ qualification check_0892df52fbc2_9 e = .yes :=
  review_iff check_0892df52fbc2_9 e
example : tests check_0892df52fbc2_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第十条（节选）　各级人民政府及有关部门应当加强对退役军人就业创业的指导和服务，引导退役军人树立正确择业观念，通过教育培训、就业支持、创业扶持等措施促进退役军人高质量充分就业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_10 : Rule :=
  ⟨"各级人民政府及有关部门", "各级人民政府及有关部门", "", "加强对退役军人就业创业的指导和服务，引导退役军人树立正确择业观念，通过教育培训、就业支持、创业扶持等措施促进退役军人高质量充分就业", .duty⟩
theorem rule_0892df52fbc2_10 (e : Evidence) :
    review check_0892df52fbc2_10 e = outcome check_0892df52fbc2_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_10.context = .yes ∧ e.party check_0892df52fbc2_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_10.action = .yes ∧ qualification check_0892df52fbc2_10 e = .yes :=
  review_iff check_0892df52fbc2_10 e
example : tests check_0892df52fbc2_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第十一条（节选）　县级以上人民政府人力资源社会保障、农业农村、商务等部门应当将符合条件的退役军人纳入政府补贴性职业技能培训、高素质农民培育、农村电商培训等范围，提升退役军人就业创业和增收能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_11 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障、农业农村、商务等部门", "县级以上人民政府人力资源社会保障、农业农村、商务等部门", "", "将符合条件的退役军人纳入政府补贴性职业技能培训、高素质农民培育、农村电商培训等范围，提升退役军人就业创业和增收能力", .duty⟩
theorem rule_0892df52fbc2_11 (e : Evidence) :
    review check_0892df52fbc2_11 e = outcome check_0892df52fbc2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_11.context = .yes ∧ e.party check_0892df52fbc2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_11.action = .yes ∧ qualification check_0892df52fbc2_11 e = .yes :=
  review_iff check_0892df52fbc2_11 e
example : tests check_0892df52fbc2_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第十二条（节选）　公开招聘工会社会工作者、警务辅助人员、政府专职消防员、社区工作者等，可以采取设置一定比例岗位定向招聘、同等条件下优先招聘或者放宽报考条件等方式招聘退役军人。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_12 : Rule :=
  ⟨"公开招聘工会社会工作者、警务辅助人员、政府专职消防员、社区工作者等，", "本分句依上下文确定的适用主体", "", "采取设置一定比例岗位定向招聘、同等条件下优先招聘或者放宽报考条件等方式招聘退役军人", .choice⟩
theorem rule_0892df52fbc2_12 (e : Evidence) :
    review check_0892df52fbc2_12 e = outcome check_0892df52fbc2_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_12.context = .yes ∧ e.party check_0892df52fbc2_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_12.action = .yes ∧ qualification check_0892df52fbc2_12 e = .yes :=
  review_iff check_0892df52fbc2_12 e
example : tests check_0892df52fbc2_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第十三条（节选）　县级以上人民政府人力资源社会保障部门应当对符合条件的退役军人给予一次性创业补贴、社会保险补贴。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_13 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障部门", "县级以上人民政府人力资源社会保障部门", "", "对符合条件的退役军人给予一次性创业补贴、社会保险补贴", .duty⟩
theorem rule_0892df52fbc2_13 (e : Evidence) :
    review check_0892df52fbc2_13 e = outcome check_0892df52fbc2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_13.context = .yes ∧ e.party check_0892df52fbc2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_13.action = .yes ∧ qualification check_0892df52fbc2_13 e = .yes :=
  review_iff check_0892df52fbc2_13 e
example : tests check_0892df52fbc2_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第十六条（节选）　各级人民政府应当坚持普惠与优待叠加的原则，在保障退役军人享受普惠性政策和公共服务基础上，结合服现役期间所做贡献和各地实际情况给予优待。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_16 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "坚持普惠与优待叠加的原则，在保障退役军人享受普惠性政策和公共服务基础上，结合服现役期间所做贡献和各地实际情况给予优待", .duty⟩
theorem rule_0892df52fbc2_16 (e : Evidence) :
    review check_0892df52fbc2_16 e = outcome check_0892df52fbc2_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_16.context = .yes ∧ e.party check_0892df52fbc2_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_16.action = .yes ∧ qualification check_0892df52fbc2_16 e = .yes :=
  review_iff check_0892df52fbc2_16 e
example : tests check_0892df52fbc2_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第十九条（节选）　政府举办的医疗卫生机构应当为退役军人就医提供优待服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_19 : Rule :=
  ⟨"政府举办的医疗卫生机构", "政府举办的医疗卫生机构", "", "为退役军人就医提供优待服务", .duty⟩
theorem rule_0892df52fbc2_19 (e : Evidence) :
    review check_0892df52fbc2_19 e = outcome check_0892df52fbc2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_19.context = .yes ∧ e.party check_0892df52fbc2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_19.action = .yes ∧ qualification check_0892df52fbc2_19 e = .yes :=
  review_iff check_0892df52fbc2_19 e
example : tests check_0892df52fbc2_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第二十条（节选）　各类社会福利机构应当优先接收符合条件的退役军人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_20 : Rule :=
  ⟨"各类社会福利机构", "各类社会福利机构", "优先", "接收符合条件的退役军人", .duty⟩
theorem rule_0892df52fbc2_20 (e : Evidence) :
    review check_0892df52fbc2_20 e = outcome check_0892df52fbc2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_20.context = .yes ∧ e.party check_0892df52fbc2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_20.action = .yes ∧ qualification check_0892df52fbc2_20 e = .yes :=
  review_iff check_0892df52fbc2_20 e
example : tests check_0892df52fbc2_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第二十一条（节选）　县级以上人民政府及其有关部门应当对积极为退役军人提供优先、优惠等服务的企业、社会组织和个人给予支持，并完善相关激励政策。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_21 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "对积极为退役军人提供优先、优惠等服务的企业、社会组织和个人给予支持，并完善相关激励政策", .duty⟩
theorem rule_0892df52fbc2_21 (e : Evidence) :
    review check_0892df52fbc2_21 e = outcome check_0892df52fbc2_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_21.context = .yes ∧ e.party check_0892df52fbc2_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_21.action = .yes ∧ qualification check_0892df52fbc2_21 e = .yes :=
  review_iff check_0892df52fbc2_21 e
example : tests check_0892df52fbc2_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第二十二条（节选）　对生活困难的退役军人，各级人民政府及有关部门应当在养老、医疗、住房等方面给予帮扶援助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_22 : Rule :=
  ⟨"对生活困难的退役军人", "各级人民政府及有关部门", "", "在养老、医疗、住房等方面给予帮扶援助", .duty⟩
theorem rule_0892df52fbc2_22 (e : Evidence) :
    review check_0892df52fbc2_22 e = outcome check_0892df52fbc2_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_22.context = .yes ∧ e.party check_0892df52fbc2_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_22.action = .yes ∧ qualification check_0892df52fbc2_22 e = .yes :=
  review_iff check_0892df52fbc2_22 e
example : tests check_0892df52fbc2_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第二十四条（节选）　县级以上人民政府及其有关部门应当按照国家和自治区规定做好退役军人褒扬激励工作，加强退役军人先进事迹宣传，强化优秀退役军人示范引领作用，营造尊重退役军人、拥军崇军的社会氛围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_24 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "按照国家和自治区规定做好退役军人褒扬激励工作，加强退役军人先进事迹宣传，强化优秀退役军人示范引领作用，营造尊重退役军人、拥军崇军的社会氛围", .duty⟩
theorem rule_0892df52fbc2_24 (e : Evidence) :
    review check_0892df52fbc2_24 e = outcome check_0892df52fbc2_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_24.context = .yes ∧ e.party check_0892df52fbc2_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_24.action = .yes ∧ qualification check_0892df52fbc2_24 e = .yes :=
  review_iff check_0892df52fbc2_24 e
example : tests check_0892df52fbc2_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第二十六条（节选）　县级以上人民政府退役军人工作主管部门和教育、公安、民政、人力资源社会保障、住房和城乡建设、卫生健康、医疗保障等有关部门应当加强协作，按照规定及时推送退役军人相关信息数据，加强退役军人信息数据归集、更新与共享，并落实数据安全管理责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_26 : Rule :=
  ⟨"县级以上人民政府退役军人工作主管部门和教育、公安、民政、人力资源社会保障、住房和城乡建设、卫生健康、医疗保障等有关部门", "县级以上人民政府退役军人工作主管部门和教育、公安、民政、人力资源社会保障、住房和城乡建设、卫生健康、医疗保障等有关部门", "", "加强协作，按照规定及时推送退役军人相关信息数据，加强退役军人信息数据归集、更新与共享，并落实数据安全管理责任", .duty⟩
theorem rule_0892df52fbc2_26 (e : Evidence) :
    review check_0892df52fbc2_26 e = outcome check_0892df52fbc2_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_26.context = .yes ∧ e.party check_0892df52fbc2_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_26.action = .yes ∧ qualification check_0892df52fbc2_26 e = .yes :=
  review_iff check_0892df52fbc2_26 e
example : tests check_0892df52fbc2_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门应当在各自职责范围内，为退役军人志愿服务队伍开展志愿服务提供指导和帮助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_27 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "在各自职责范围内，为退役军人志愿服务队伍开展志愿服务提供指导和帮助", .duty⟩
theorem rule_0892df52fbc2_27 (e : Evidence) :
    review check_0892df52fbc2_27 e = outcome check_0892df52fbc2_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_27.context = .yes ∧ e.party check_0892df52fbc2_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_27.action = .yes ∧ qualification check_0892df52fbc2_27 e = .yes :=
  review_iff check_0892df52fbc2_27 e
example : tests check_0892df52fbc2_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第二十八条（节选）　县级以上人民政府退役军人工作主管部门和人力资源社会保障等部门应当建立健全退役军人事务员培训评价、聘任管理等制度，加强退役军人保障服务专业化队伍建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_28 : Rule :=
  ⟨"县级以上人民政府退役军人工作主管部门和人力资源社会保障等部门", "县级以上人民政府退役军人工作主管部门和人力资源社会保障等部门", "", "建立健全退役军人事务员培训评价、聘任管理等制度，加强退役军人保障服务专业化队伍建设", .duty⟩
theorem rule_0892df52fbc2_28 (e : Evidence) :
    review check_0892df52fbc2_28 e = outcome check_0892df52fbc2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_28.context = .yes ∧ e.party check_0892df52fbc2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_28.action = .yes ∧ qualification check_0892df52fbc2_28 e = .yes :=
  review_iff check_0892df52fbc2_28 e
example : tests check_0892df52fbc2_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第二十九条（节选）　县级以上人民政府退役军人工作主管部门应当通过走访慰问、联络沟通、座谈交流、学习宣讲等方式加强退役军人思想政治教育和保密教育，并对接收安置单位和其他组织做好退役军人思想政治教育、保密教育和有关保障工作给予指导和帮助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_29 : Rule :=
  ⟨"县级以上人民政府退役军人工作主管部门", "县级以上人民政府退役军人工作主管部门", "", "通过走访慰问、联络沟通、座谈交流、学习宣讲等方式加强退役军人思想政治教育和保密教育，并对接收安置单位和其他组织做好退役军人思想政治教育、保密教育和有关保障工作给予指导和帮助", .duty⟩
theorem rule_0892df52fbc2_29 (e : Evidence) :
    review check_0892df52fbc2_29 e = outcome check_0892df52fbc2_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_29.context = .yes ∧ e.party check_0892df52fbc2_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_29.action = .yes ∧ qualification check_0892df52fbc2_29 e = .yes :=
  review_iff check_0892df52fbc2_29 e
example : tests check_0892df52fbc2_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce
原文节选
第三十条（节选）　县级以上人民政府退役军人工作主管部门应当建立健全退役军人权益保障机制，畅通退役军人诉求表达渠道，会同有关部门和单位加强公共法律服务、心理健康服务等，为退役军人维护合法权益提供支持和帮助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0892df52fbc2_30 : Rule :=
  ⟨"县级以上人民政府退役军人工作主管部门", "县级以上人民政府退役军人工作主管部门", "", "建立健全退役军人权益保障机制，畅通退役军人诉求表达渠道，会同有关部门和单位加强公共法律服务、心理健康服务等，为退役军人维护合法权益提供支持和帮助", .duty⟩
theorem rule_0892df52fbc2_30 (e : Evidence) :
    review check_0892df52fbc2_30 e = outcome check_0892df52fbc2_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_0892df52fbc2_30.context = .yes ∧ e.party check_0892df52fbc2_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0892df52fbc2_30.action = .yes ∧ qualification check_0892df52fbc2_30 e = .yes :=
  review_iff check_0892df52fbc2_30 e
example : tests check_0892df52fbc2_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第十四条（节选）　家庭服务经营者应当为家庭服务人员提供符合国家规定的劳动安全卫生条件和必要的劳动防护用品、劳动保护设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a83b2fe9373_14 : Rule :=
  ⟨"家庭服务经营者", "家庭服务经营者", "", "为家庭服务人员提供符合国家规定的劳动安全卫生条件和必要的劳动防护用品、劳动保护设施", .duty⟩
theorem rule_0a83b2fe9373_14 (e : Evidence) :
    review check_0a83b2fe9373_14 e = outcome check_0a83b2fe9373_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a83b2fe9373_14.context = .yes ∧ e.party check_0a83b2fe9373_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a83b2fe9373_14.action = .yes ∧ qualification check_0a83b2fe9373_14 e = .yes :=
  review_iff check_0a83b2fe9373_14 e
example : tests check_0a83b2fe9373_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第二十八条（节选）　家庭服务消费者与家庭服务经营者订立家庭服务合同时，应当向家庭服务经营者提供有效身份证、户口簿等相关证件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a83b2fe9373_28 : Rule :=
  ⟨"家庭服务消费者与家庭服务经营者订立家庭服务合同时，", "本分句依上下文确定的适用主体", "", "向家庭服务经营者提供有效身份证、户口簿等相关证件", .duty⟩
theorem rule_0a83b2fe9373_28 (e : Evidence) :
    review check_0a83b2fe9373_28 e = outcome check_0a83b2fe9373_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a83b2fe9373_28.context = .yes ∧ e.party check_0a83b2fe9373_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a83b2fe9373_28.action = .yes ∧ qualification check_0a83b2fe9373_28 e = .yes :=
  review_iff check_0a83b2fe9373_28 e
example : tests check_0a83b2fe9373_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第十八条（节选）　岩画分布较为集中的区域，应当设置围栏或者其他必要的封闭防护措施，防止损毁岩画。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67b64eb1b442_18 : Rule :=
  ⟨"岩画分布较为集中的区域，", "本分句依上下文确定的适用主体", "", "设置围栏或者其他必要的封闭防护措施，防止损毁岩画", .duty⟩
theorem rule_67b64eb1b442_18 (e : Evidence) :
    review check_67b64eb1b442_18 e = outcome check_67b64eb1b442_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_67b64eb1b442_18.context = .yes ∧ e.party check_67b64eb1b442_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67b64eb1b442_18.action = .yes ∧ qualification check_67b64eb1b442_18 e = .yes :=
  review_iff check_67b64eb1b442_18 e
example : tests check_67b64eb1b442_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第三十一条（节选）　委托单位或者其他利害关系人对检测结果有异议的，可以委托共同认可的检测机构复检。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_270a545e5fe5_31 : Rule :=
  ⟨"委托单位或者其他利害关系人对检测结果有异议的，", "本分句依上下文确定的适用主体", "", "委托共同认可的检测机构复检", .choice⟩
theorem rule_270a545e5fe5_31 (e : Evidence) :
    review check_270a545e5fe5_31 e = outcome check_270a545e5fe5_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_270a545e5fe5_31.context = .yes ∧ e.party check_270a545e5fe5_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270a545e5fe5_31.action = .yes ∧ qualification check_270a545e5fe5_31 e = .yes :=
  review_iff check_270a545e5fe5_31 e
example : tests check_270a545e5fe5_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第三十七条（节选）　建筑业企业应当采取维护安全、防范危险、预防火灾等措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_270a545e5fe5_37 : Rule :=
  ⟨"建筑业企业", "建筑业企业", "", "采取维护安全、防范危险、预防火灾等措施", .duty⟩
theorem rule_270a545e5fe5_37 (e : Evidence) :
    review check_270a545e5fe5_37 e = outcome check_270a545e5fe5_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_270a545e5fe5_37.context = .yes ∧ e.party check_270a545e5fe5_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270a545e5fe5_37.action = .yes ∧ qualification check_270a545e5fe5_37 e = .yes :=
  review_iff check_270a545e5fe5_37 e
example : tests check_270a545e5fe5_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第四十五条（节选）　施工中发生事故时，建筑业企业应当采取紧急措施减少人员伤亡和事故损失，并按照国家有关规定及时向有关部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_270a545e5fe5_45 : Rule :=
  ⟨"施工中发生事故时", "建筑业企业", "", "采取紧急措施减少人员伤亡和事故损失，并按照国家有关规定及时向有关部门报告", .duty⟩
theorem rule_270a545e5fe5_45 (e : Evidence) :
    review check_270a545e5fe5_45 e = outcome check_270a545e5fe5_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_270a545e5fe5_45.context = .yes ∧ e.party check_270a545e5fe5_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270a545e5fe5_45.action = .yes ∧ qualification check_270a545e5fe5_45 e = .yes :=
  review_iff check_270a545e5fe5_45 e
example : tests check_270a545e5fe5_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第五十八条（节选）　工程监理单位转让监理业务的，责令改正，没收违法所得，可以责令停业整顿，降低资质等级；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_270a545e5fe5_58 : Rule :=
  ⟨"工程监理单位转让监理业务的，责令改正，没收违法所得，", "本分句依上下文确定的适用主体", "", "责令停业整顿，降低资质等级", .choice⟩
theorem rule_270a545e5fe5_58 (e : Evidence) :
    review check_270a545e5fe5_58 e = outcome check_270a545e5fe5_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_270a545e5fe5_58.context = .yes ∧ e.party check_270a545e5fe5_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_270a545e5fe5_58.action = .yes ∧ qualification check_270a545e5fe5_58 e = .yes :=
  review_iff check_270a545e5fe5_58 e
example : tests check_270a545e5fe5_58 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第十一条（节选）　具有法人资格、独立开展业务的建设工程勘察设计分支机构，应当按规定申请资质证书；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ee58cbdb214_11 : Rule :=
  ⟨"具有法人资格、独立开展业务的建设工程勘察设计分支机构，", "本分句依上下文确定的适用主体", "", "按规定申请资质证书", .duty⟩
theorem rule_6ee58cbdb214_11 (e : Evidence) :
    review check_6ee58cbdb214_11 e = outcome check_6ee58cbdb214_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ee58cbdb214_11.context = .yes ∧ e.party check_6ee58cbdb214_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ee58cbdb214_11.action = .yes ∧ qualification check_6ee58cbdb214_11 e = .yes :=
  review_iff check_6ee58cbdb214_11 e
example : tests check_6ee58cbdb214_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第二十三条（节选）　县级以上人民政府和开发区管理机构应当为创新平台提供场地、基础设施等，完善服务功能，促进创新要素集聚。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85dc92405fb4_23 : Rule :=
  ⟨"县级以上人民政府和开发区管理机构", "县级以上人民政府和开发区管理机构", "", "为创新平台提供场地、基础设施等，完善服务功能，促进创新要素集聚", .duty⟩
theorem rule_85dc92405fb4_23 (e : Evidence) :
    review check_85dc92405fb4_23 e = outcome check_85dc92405fb4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_85dc92405fb4_23.context = .yes ∧ e.party check_85dc92405fb4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85dc92405fb4_23.action = .yes ∧ qualification check_85dc92405fb4_23 e = .yes :=
  review_iff check_85dc92405fb4_23 e
example : tests check_85dc92405fb4_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第五条（节选）　机关、团体、企业事业组织和乡（镇）人民政府以及街道办事处，应当根据县级人民政府的安排和要求，办理本单位和本行政区域的征兵工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e6d9f9fe35d_5 : Rule :=
  ⟨"机关、团体、企业事业组织和乡（镇）人民政府以及街道办事处，", "本分句依上下文确定的适用主体", "", "根据县级人民政府的安排和要求，办理本单位和本行政区域的征兵工作", .duty⟩
theorem rule_2e6d9f9fe35d_5 (e : Evidence) :
    review check_2e6d9f9fe35d_5 e = outcome check_2e6d9f9fe35d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e6d9f9fe35d_5.context = .yes ∧ e.party check_2e6d9f9fe35d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e6d9f9fe35d_5.action = .yes ∧ qualification check_2e6d9f9fe35d_5 e = .yes :=
  review_iff check_2e6d9f9fe35d_5 e
example : tests check_2e6d9f9fe35d_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第八条（节选）　对遭受严重灾害或者有其他特殊情况的地区，可以酌情调整征兵任务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e6d9f9fe35d_8 : Rule :=
  ⟨"对遭受严重灾害或者有其他特殊情况的地区，", "本分句依上下文确定的适用主体", "", "酌情调整征兵任务", .choice⟩
theorem rule_2e6d9f9fe35d_8 (e : Evidence) :
    review check_2e6d9f9fe35d_8 e = outcome check_2e6d9f9fe35d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e6d9f9fe35d_8.context = .yes ∧ e.party check_2e6d9f9fe35d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e6d9f9fe35d_8.action = .yes ∧ qualification check_2e6d9f9fe35d_8 e = .yes :=
  review_iff check_2e6d9f9fe35d_8 e
example : tests check_2e6d9f9fe35d_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第二十八条（节选）　新兵入伍后，县级人民政府征兵办公室应当协助部队做好新兵入营后的思想教育工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e6d9f9fe35d_28 : Rule :=
  ⟨"新兵入伍后，县级人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "协助部队做好新兵入营后的思想教育工作", .duty⟩
theorem rule_2e6d9f9fe35d_28 (e : Evidence) :
    review check_2e6d9f9fe35d_28 e = outcome check_2e6d9f9fe35d_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e6d9f9fe35d_28.context = .yes ∧ e.party check_2e6d9f9fe35d_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e6d9f9fe35d_28.action = .yes ∧ qualification check_2e6d9f9fe35d_28 e = .yes :=
  review_iff check_2e6d9f9fe35d_28 e
example : tests check_2e6d9f9fe35d_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第三十四条（节选）　机关、团体、事业单位或者国有企业在招录或者聘用人员时，对退役士兵的年龄和学历条件可以适当放宽，同等条件下优先招录、聘用退役士兵。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e6d9f9fe35d_34 : Rule :=
  ⟨"机关、团体、事业单位或者国有企业在招录或者聘用人员时，对退役士兵的年龄和学历条件", "本分句依上下文确定的适用主体", "", "适当放宽，同等条件下优先招录、聘用退役士兵", .choice⟩
theorem rule_2e6d9f9fe35d_34 (e : Evidence) :
    review check_2e6d9f9fe35d_34 e = outcome check_2e6d9f9fe35d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e6d9f9fe35d_34.context = .yes ∧ e.party check_2e6d9f9fe35d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e6d9f9fe35d_34.action = .yes ∧ qualification check_2e6d9f9fe35d_34 e = .yes :=
  review_iff check_2e6d9f9fe35d_34 e
example : tests check_2e6d9f9fe35d_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第二十一条（节选）　志愿者、志愿服务组织开展应对重大自然灾害、事故灾难和公共卫生事件等突发事件的志愿服务活动，应当接受有关人民政府设立的应急指挥机构的统一指挥、协调。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ee503995010_21 : Rule :=
  ⟨"志愿者、志愿服务组织开展应对重大自然灾害、事故灾难和公共卫生事件等突发事件的志愿服务活动，", "本分句依上下文确定的适用主体", "", "接受有关人民政府设立的应急指挥机构的统一指挥、协调", .duty⟩
theorem rule_2ee503995010_21 (e : Evidence) :
    review check_2ee503995010_21 e = outcome check_2ee503995010_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ee503995010_21.context = .yes ∧ e.party check_2ee503995010_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ee503995010_21.action = .yes ∧ qualification check_2ee503995010_21 e = .yes :=
  review_iff check_2ee503995010_21 e
example : tests check_2ee503995010_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第四十一条（节选）　慈善组织为应对重大突发事件开展公开募捐，无法在开展公开募捐前办理募捐方案备案的，应当在募捐活动开始后十日内补办备案手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d1cdf90eea6_41 : Rule :=
  ⟨"慈善组织为应对重大突发事件开展公开募捐，无法在开展公开募捐前办理募捐方案备案的，", "本分句依上下文确定的适用主体", "", "在募捐活动开始后十日内补办备案手续", .duty⟩
theorem rule_7d1cdf90eea6_41 (e : Evidence) :
    review check_7d1cdf90eea6_41 e = outcome check_7d1cdf90eea6_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d1cdf90eea6_41.context = .yes ∧ e.party check_7d1cdf90eea6_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d1cdf90eea6_41.action = .yes ∧ qualification check_7d1cdf90eea6_41 e = .yes :=
  review_iff check_7d1cdf90eea6_41 e
example : tests check_7d1cdf90eea6_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第二十七条（节选）　紧急抗旱期结束后，应当立即停止应急措施，拆除临时取水、截水设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4cfe08f06ad_27 : Rule :=
  ⟨"紧急抗旱期结束后，", "本分句依上下文确定的适用主体", "立即", "停止应急措施，拆除临时取水、截水设施", .duty⟩
theorem rule_d4cfe08f06ad_27 (e : Evidence) :
    review check_d4cfe08f06ad_27 e = outcome check_d4cfe08f06ad_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4cfe08f06ad_27.context = .yes ∧ e.party check_d4cfe08f06ad_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4cfe08f06ad_27.action = .yes ∧ qualification check_d4cfe08f06ad_27 e = .yes :=
  review_iff check_d4cfe08f06ad_27 e
example : tests check_d4cfe08f06ad_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第二十九条（节选）　紧急防汛期结束后，取土、占地、砍伐林木的，应当依法向有关部门补办手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4cfe08f06ad_29 : Rule :=
  ⟨"紧急防汛期结束后，取土、占地、砍伐林木的，", "本分句依上下文确定的适用主体", "依法", "向有关部门补办手续", .duty⟩
theorem rule_d4cfe08f06ad_29 (e : Evidence) :
    review check_d4cfe08f06ad_29 e = outcome check_d4cfe08f06ad_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4cfe08f06ad_29.context = .yes ∧ e.party check_d4cfe08f06ad_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4cfe08f06ad_29.action = .yes ∧ qualification check_d4cfe08f06ad_29 e = .yes :=
  review_iff check_d4cfe08f06ad_29 e
example : tests check_d4cfe08f06ad_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第三十一条（节选）　在紧急防汛状态下，学校、影剧院、会堂、体育场（馆）等，应当按照当地人民政府的指令无条件作为应急避灾安置场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4cfe08f06ad_31 : Rule :=
  ⟨"在紧急防汛状态下，学校、影剧院、会堂、体育场（馆）等，", "本分句依上下文确定的适用主体", "", "按照当地人民政府的指令无条件作为应急避灾安置场所", .duty⟩
theorem rule_d4cfe08f06ad_31 (e : Evidence) :
    review check_d4cfe08f06ad_31 e = outcome check_d4cfe08f06ad_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4cfe08f06ad_31.context = .yes ∧ e.party check_d4cfe08f06ad_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4cfe08f06ad_31.action = .yes ∧ qualification check_d4cfe08f06ad_31 e = .yes :=
  review_iff check_d4cfe08f06ad_31 e
example : tests check_d4cfe08f06ad_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第九条（节选）　对在国家和自治区规定的绿色通道上运输鲜活农产品的车辆，可以减半或者免交车辆通行费。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c328f5835db_9 : Rule :=
  ⟨"对在国家和自治区规定的绿色通道上运输鲜活农产品的车辆，", "本分句依上下文确定的适用主体", "", "减半或者免交车辆通行费", .choice⟩
theorem rule_7c328f5835db_9 (e : Evidence) :
    review check_7c328f5835db_9 e = outcome check_7c328f5835db_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c328f5835db_9.context = .yes ∧ e.party check_7c328f5835db_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c328f5835db_9.action = .yes ∧ qualification check_7c328f5835db_9 e = .yes :=
  review_iff check_7c328f5835db_9 e
example : tests check_7c328f5835db_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第二十六条（节选）　遇有公路严重损毁、恶劣气象条件或者重大交通事故等严重影响车辆安全通行的情形时，公安机关应当及时采取限速通行、关闭公路等交通管制措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c328f5835db_26 : Rule :=
  ⟨"遇有公路严重损毁、恶劣气象条件或者重大交通事故等严重影响车辆安全通行的情形时", "公安机关", "及时", "采取限速通行、关闭公路等交通管制措施", .duty⟩
theorem rule_7c328f5835db_26 (e : Evidence) :
    review check_7c328f5835db_26 e = outcome check_7c328f5835db_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c328f5835db_26.context = .yes ∧ e.party check_7c328f5835db_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c328f5835db_26.action = .yes ∧ qualification check_7c328f5835db_26 e = .yes :=
  review_iff check_7c328f5835db_26 e
example : tests check_7c328f5835db_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第三十八条（节选）　当事人对自治区人民政府交通主管部门或者其委托的管理公路机构作出的具体行政行为不服的，可以依法申请复议或者提起行政诉讼；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c328f5835db_38 : Rule :=
  ⟨"当事人对自治区人民政府交通主管部门或者其委托的管理公路机构作出的具体行政行为不服的，", "本分句依上下文确定的适用主体", "依法", "申请复议或者提起行政诉讼", .choice⟩
theorem rule_7c328f5835db_38 (e : Evidence) :
    review check_7c328f5835db_38 e = outcome check_7c328f5835db_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c328f5835db_38.context = .yes ∧ e.party check_7c328f5835db_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c328f5835db_38.action = .yes ∧ qualification check_7c328f5835db_38 e = .yes :=
  review_iff check_7c328f5835db_38 e
example : tests check_7c328f5835db_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第四十六条（节选）　县级以上人民政府及其有关部门应当促进数据和服务业深度融合，挖掘文化旅游、现代物流、生物医药、健康养老、现代金融、电子商务产业数据资源价值，助力构建优质高效服务业体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a517d136b85e_46 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "促进数据和服务业深度融合，挖掘文化旅游、现代物流、生物医药、健康养老、现代金融、电子商务产业数据资源价值，助力构建优质高效服务业体系", .duty⟩
theorem rule_a517d136b85e_46 (e : Evidence) :
    review check_a517d136b85e_46 e = outcome check_a517d136b85e_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_a517d136b85e_46.context = .yes ∧ e.party check_a517d136b85e_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a517d136b85e_46.action = .yes ∧ qualification check_a517d136b85e_46 e = .yes :=
  review_iff check_a517d136b85e_46 e
example : tests check_a517d136b85e_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第十二条（节选）　生态环境主管部门、市场监督管理部门应当在各自职责范围内对机动车、非道路移动机械排放检验机构的排放检验情况进行监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5131b4984288_12 : Rule :=
  ⟨"生态环境主管部门、市场监督管理部门", "生态环境主管部门、市场监督管理部门", "", "在各自职责范围内对机动车、非道路移动机械排放检验机构的排放检验情况进行监督检查", .duty⟩
theorem rule_5131b4984288_12 (e : Evidence) :
    review check_5131b4984288_12 e = outcome check_5131b4984288_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_5131b4984288_12.context = .yes ∧ e.party check_5131b4984288_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5131b4984288_12.action = .yes ∧ qualification check_5131b4984288_12 e = .yes :=
  review_iff check_5131b4984288_12 e
example : tests check_5131b4984288_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第十五条（节选）　机动车排放检验、维修等行业协会应当加强行业自律，建立健全行业规范，发挥行业协会政策宣传、沟通协作、督促指导等作用，促进行业健康有序规范发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5131b4984288_15 : Rule :=
  ⟨"机动车排放检验、维修等行业协会", "机动车排放检验、维修等行业协会", "", "加强行业自律，建立健全行业规范，发挥行业协会政策宣传、沟通协作、督促指导等作用，促进行业健康有序规范发展", .duty⟩
theorem rule_5131b4984288_15 (e : Evidence) :
    review check_5131b4984288_15 e = outcome check_5131b4984288_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5131b4984288_15.context = .yes ∧ e.party check_5131b4984288_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5131b4984288_15.action = .yes ∧ qualification check_5131b4984288_15 e = .yes :=
  review_iff check_5131b4984288_15 e
example : tests check_5131b4984288_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第二十一条（节选）　生态环境主管部门应当会同公安、交通运输、市场监督管理、住房城乡建设等部门建立联合执法机制，依法查处机动车和非道路移动机械超过标准排放大气污染物等违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5131b4984288_21 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "", "会同公安、交通运输、市场监督管理、住房城乡建设等部门建立联合执法机制，依法查处机动车和非道路移动机械超过标准排放大气污染物等违法行为", .duty⟩
theorem rule_5131b4984288_21 (e : Evidence) :
    review check_5131b4984288_21 e = outcome check_5131b4984288_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_5131b4984288_21.context = .yes ∧ e.party check_5131b4984288_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5131b4984288_21.action = .yes ∧ qualification check_5131b4984288_21 e = .yes :=
  review_iff check_5131b4984288_21 e
example : tests check_5131b4984288_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第三十一条（节选）　苗木出圃和调运，应当具有苗木出圃合格标签。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_acb9fa39af93_31 : Rule :=
  ⟨"苗木出圃和调运，", "本分句依上下文确定的适用主体", "", "具有苗木出圃合格标签", .duty⟩
theorem rule_acb9fa39af93_31 (e : Evidence) :
    review check_acb9fa39af93_31 e = outcome check_acb9fa39af93_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_acb9fa39af93_31.context = .yes ∧ e.party check_acb9fa39af93_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acb9fa39af93_31.action = .yes ∧ qualification check_acb9fa39af93_31 e = .yes :=
  review_iff check_acb9fa39af93_31 e
example : tests check_acb9fa39af93_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第三十七条（节选）　县级以上人民政府市场监督管理部门应当定期组织实施对枸杞及其制品的抽查检验，按照规定向社会公布抽查检验结果、处置不合格枸杞及其制品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_acb9fa39af93_37 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "县级以上人民政府市场监督管理部门", "定期", "组织实施对枸杞及其制品的抽查检验，按照规定向社会公布抽查检验结果、处置不合格枸杞及其制品", .duty⟩
theorem rule_acb9fa39af93_37 (e : Evidence) :
    review check_acb9fa39af93_37 e = outcome check_acb9fa39af93_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_acb9fa39af93_37.context = .yes ∧ e.party check_acb9fa39af93_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acb9fa39af93_37.action = .yes ∧ qualification check_acb9fa39af93_37 e = .yes :=
  review_iff check_acb9fa39af93_37 e
example : tests check_acb9fa39af93_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第三十八条（节选）　发生重大枸杞产品质量安全事故时，枸杞生产经营者应当及时向所在地县级人民政府有关部门报告，并采取控制措施，召回问题枸杞及其制品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_acb9fa39af93_38 : Rule :=
  ⟨"发生重大枸杞产品质量安全事故时", "枸杞生产经营者", "及时", "向所在地县级人民政府有关部门报告，并采取控制措施，召回问题枸杞及其制品", .duty⟩
theorem rule_acb9fa39af93_38 (e : Evidence) :
    review check_acb9fa39af93_38 e = outcome check_acb9fa39af93_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_acb9fa39af93_38.context = .yes ∧ e.party check_acb9fa39af93_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acb9fa39af93_38.action = .yes ∧ qualification check_acb9fa39af93_38 e = .yes :=
  review_iff check_acb9fa39af93_38 e
example : tests check_acb9fa39af93_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第四十七条（节选）　各级人民政府应当做好军地铸牢中华民族共同体意识互学共建工作，推进民族团结进步教育和军地共建活动常态化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_486237c3273b_47 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "做好军地铸牢中华民族共同体意识互学共建工作，推进民族团结进步教育和军地共建活动常态化", .duty⟩
theorem rule_486237c3273b_47 (e : Evidence) :
    review check_486237c3273b_47 e = outcome check_486237c3273b_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_486237c3273b_47.context = .yes ∧ e.party check_486237c3273b_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486237c3273b_47.action = .yes ∧ qualification check_486237c3273b_47 e = .yes :=
  review_iff check_486237c3273b_47 e
example : tests check_486237c3273b_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第二十三条（节选）　从事雷电防护装置检测的单位应当取得国务院气象主管机构或者自治区气象主管机构颁发的资质证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f0ce48c8e81_23 : Rule :=
  ⟨"从事雷电防护装置检测的单位", "从事雷电防护装置检测的单位", "", "取得国务院气象主管机构或者自治区气象主管机构颁发的资质证", .duty⟩
theorem rule_4f0ce48c8e81_23 (e : Evidence) :
    review check_4f0ce48c8e81_23 e = outcome check_4f0ce48c8e81_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f0ce48c8e81_23.context = .yes ∧ e.party check_4f0ce48c8e81_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f0ce48c8e81_23.action = .yes ∧ qualification check_4f0ce48c8e81_23 e = .yes :=
  review_iff check_4f0ce48c8e81_23 e
example : tests check_4f0ce48c8e81_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第二十三条（节选）　县级以上人民政府应当建立跨地区、跨部门的气象灾害联合监测网络和气象灾害监测信息共享平台，完善气象灾害监测信息共享机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3041c040a94d_23 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立跨地区、跨部门的气象灾害联合监测网络和气象灾害监测信息共享平台，完善气象灾害监测信息共享机制", .duty⟩
theorem rule_3041c040a94d_23 (e : Evidence) :
    review check_3041c040a94d_23 e = outcome check_3041c040a94d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_23.context = .yes ∧ e.party check_3041c040a94d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_23.action = .yes ∧ qualification check_3041c040a94d_23 e = .yes :=
  review_iff check_3041c040a94d_23 e
example : tests check_3041c040a94d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第二十九条（节选）　县级以上人民政府启动和终止重大气象灾害应急预案，应当及时向社会公布，并报告上一级人民政府。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3041c040a94d_29 : Rule :=
  ⟨"县级以上人民政府启动和终止重大气象灾害应急预案，", "本分句依上下文确定的适用主体", "及时", "向社会公布，并报告上一级人民政府", .duty⟩
theorem rule_3041c040a94d_29 (e : Evidence) :
    review check_3041c040a94d_29 e = outcome check_3041c040a94d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_29.context = .yes ∧ e.party check_3041c040a94d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_29.action = .yes ∧ qualification check_3041c040a94d_29 e = .yes :=
  review_iff check_3041c040a94d_29 e
example : tests check_3041c040a94d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第十八条（节选）　在公共供水管道及其附属设施的地面和地下的安全保护范围内，不得从事挖坑取土或者修建建筑物、构筑物等危害供水设施安全的活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c7120a31bcb_18 : Rule :=
  ⟨"在公共供水管道及其附属设施的地面和地下的安全保护范围内，", "本分句依上下文确定的适用主体", "", "从事挖坑取土或者修建建筑物、构筑物等危害供水设施安全的活动", .ban⟩
theorem rule_1c7120a31bcb_18 (e : Evidence) :
    review check_1c7120a31bcb_18 e = outcome check_1c7120a31bcb_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c7120a31bcb_18.context = .yes ∧ e.party check_1c7120a31bcb_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c7120a31bcb_18.action = .yes ∧ qualification check_1c7120a31bcb_18 e = .yes :=
  review_iff check_1c7120a31bcb_18 e
example : tests check_1c7120a31bcb_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第二十八条（节选）　县级以上人民政府水行政主管部门应当按照自治区人民政府有关规定，在水工程管理范围相邻地域划定水工程保护范围，并确定保护职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c7120a31bcb_28 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "县级以上人民政府水行政主管部门", "", "按照自治区人民政府有关规定，在水工程管理范围相邻地域划定水工程保护范围，并确定保护职责", .duty⟩
theorem rule_1c7120a31bcb_28 (e : Evidence) :
    review check_1c7120a31bcb_28 e = outcome check_1c7120a31bcb_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c7120a31bcb_28.context = .yes ∧ e.party check_1c7120a31bcb_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c7120a31bcb_28.action = .yes ∧ qualification check_1c7120a31bcb_28 e = .yes :=
  review_iff check_1c7120a31bcb_28 e
example : tests check_1c7120a31bcb_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
