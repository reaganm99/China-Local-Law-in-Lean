import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第三十条（节选）　乡镇人民代表大会设主席，并可以设副主席一人至二人。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b2708d2804de_30 : Rule :=
  ⟨"乡镇人民代表大会设主席，并", "本分句依上下文确定的适用主体", "", "设副主席一人至二人", .choice⟩
theorem rule_b2708d2804de_30 (e : Evidence) :
    review check_b2708d2804de_30 e = outcome check_b2708d2804de_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2708d2804de_30.context = .yes ∧ e.party check_b2708d2804de_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2708d2804de_30.action = .yes ∧ qualification check_b2708d2804de_30 e = .yes :=
  review_iff check_b2708d2804de_30 e
example : tests check_b2708d2804de_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第三十二条（节选）　持《独生子女父母光荣证》的职工，在办理退休手续后，可以按照其退休前月工资的百分之五每月增发退休金，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eb2e8e50a99c_32 : Rule :=
  ⟨"持《独生子女父母光荣证》的职工，在办理退休手续后，", "本分句依上下文确定的适用主体", "", "按照其退休前月工资的百分之五每月增发退休金", .choice⟩
theorem rule_eb2e8e50a99c_32 (e : Evidence) :
    review check_eb2e8e50a99c_32 e = outcome check_eb2e8e50a99c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb2e8e50a99c_32.context = .yes ∧ e.party check_eb2e8e50a99c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb2e8e50a99c_32.action = .yes ∧ qualification check_eb2e8e50a99c_32 e = .yes :=
  review_iff check_eb2e8e50a99c_32 e
example : tests check_eb2e8e50a99c_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第三十五条（节选）　任何组织或者个人不得违反法律、法规规定对港澳投资企业、个体工商户进行检查，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9387840c209b_35 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织或者个人", "", "违反法律、法规规定对港澳投资企业、个体工商户进行检查", .ban⟩
theorem rule_9387840c209b_35 (e : Evidence) :
    review check_9387840c209b_35 e = outcome check_9387840c209b_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_9387840c209b_35.context = .yes ∧ e.party check_9387840c209b_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9387840c209b_35.action = .yes ∧ qualification check_9387840c209b_35 e = .yes :=
  review_iff check_9387840c209b_35 e
example : tests check_9387840c209b_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第二十三条（节选）　发现涉嫌违法犯罪人员，应当立即向公安机关报告。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc8eb89f6135_23 : Rule :=
  ⟨"发现涉嫌违法犯罪人员，", "本分句依上下文确定的适用主体", "立即", "向公安机关报告", .duty⟩
theorem rule_fc8eb89f6135_23 (e : Evidence) :
    review check_fc8eb89f6135_23 e = outcome check_fc8eb89f6135_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc8eb89f6135_23.context = .yes ∧ e.party check_fc8eb89f6135_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc8eb89f6135_23.action = .yes ∧ qualification check_fc8eb89f6135_23 e = .yes :=
  review_iff check_fc8eb89f6135_23 e
example : tests check_fc8eb89f6135_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第三十二条（节选）　城市轨道交通工程初期运营前安全评估，涉及前款规定内容的，应当征求公安机关意见。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc8eb89f6135_32 : Rule :=
  ⟨"城市轨道交通工程初期运营前安全评估，涉及前款规定内容的，", "本分句依上下文确定的适用主体", "", "征求公安机关意见", .duty⟩
theorem rule_fc8eb89f6135_32 (e : Evidence) :
    review check_fc8eb89f6135_32 e = outcome check_fc8eb89f6135_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc8eb89f6135_32.context = .yes ∧ e.party check_fc8eb89f6135_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc8eb89f6135_32.action = .yes ∧ qualification check_fc8eb89f6135_32 e = .yes :=
  review_iff check_fc8eb89f6135_32 e
example : tests check_fc8eb89f6135_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第三十九条（节选）　有关部门、单位及其工作人员对在公共交通治安管理工作中知悉的个人隐私、个人信息、商业秘密、保密商务信息等依法予以保密，不得泄露或者非法向他人提供。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc8eb89f6135_39 : Rule :=
  ⟨"有关部门、单位及其工作人员对在公共交通治安管理工作中知悉的个人隐私、个人信息、商业秘密、保密商务信息等依法予以保密，", "本分句依上下文确定的适用主体", "", "泄露或者非法向他人提供", .ban⟩
theorem rule_fc8eb89f6135_39 (e : Evidence) :
    review check_fc8eb89f6135_39 e = outcome check_fc8eb89f6135_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc8eb89f6135_39.context = .yes ∧ e.party check_fc8eb89f6135_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc8eb89f6135_39.action = .yes ∧ qualification check_fc8eb89f6135_39 e = .yes :=
  review_iff check_fc8eb89f6135_39 e
example : tests check_fc8eb89f6135_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第八条（节选）　公民、法人和其他组织享有获得公共法律服务的权利，有权对公共法律服务工作进行监督，提出意见和建议。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c30386814eb_8 : Rule :=
  ⟨"公民、法人和其他组织享有获得公共法律服务的权利，", "本分句依上下文确定的适用主体", "", "对公共法律服务工作进行监督，提出意见和建议", .right⟩
theorem rule_0c30386814eb_8 (e : Evidence) :
    review check_0c30386814eb_8 e = outcome check_0c30386814eb_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c30386814eb_8.context = .yes ∧ e.party check_0c30386814eb_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c30386814eb_8.action = .yes ∧ qualification check_0c30386814eb_8 e = .yes :=
  review_iff check_0c30386814eb_8 e
example : tests check_0c30386814eb_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第二十条（节选）　通过网络平台销售农药、兽药、肥料、饲料和饲料添加剂等农业投入品的，经营者应当在其首页显著位置或者经营活动主页面，持续公示营业执照信息、与其经营业务相关的行政许可信息、依法不需要办理市场主体登记情形等信息，或者上述相关信息链接标识，在醒目位置展示产品标签和实物照片，并对所展示内容与实物一致性负责。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_712c51b3bf79_20 : Rule :=
  ⟨"通过网络平台销售农药、兽药、肥料、饲料和饲料添加剂等农业投入品的", "经营者", "", "在其首页显著位置或者经营活动主页面，持续公示营业执照信息、与其经营业务相关的行政许可信息、依法不需要办理市场主体登记情形等信息，或者上述相关信息链接标识，在醒目位置展示产品标签和实物照片，并对所展示内容与实物一致性负责", .duty⟩
theorem rule_712c51b3bf79_20 (e : Evidence) :
    review check_712c51b3bf79_20 e = outcome check_712c51b3bf79_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_712c51b3bf79_20.context = .yes ∧ e.party check_712c51b3bf79_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_712c51b3bf79_20.action = .yes ∧ qualification check_712c51b3bf79_20 e = .yes :=
  review_iff check_712c51b3bf79_20 e
example : tests check_712c51b3bf79_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第二十八条（节选）　禁止出售或者收购未经结核、布鲁氏菌监测或者监测不合格的乳用动物及其产品。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1328765c49c7_28 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "出售或者收购未经结核、布鲁氏菌监测或者监测不合格的乳用动物及其产品", .ban⟩
theorem rule_1328765c49c7_28 (e : Evidence) :
    review check_1328765c49c7_28 e = outcome check_1328765c49c7_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_1328765c49c7_28.context = .yes ∧ e.party check_1328765c49c7_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1328765c49c7_28.action = .yes ∧ qualification check_1328765c49c7_28 e = .yes :=
  review_iff check_1328765c49c7_28 e
example : tests check_1328765c49c7_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第十七条（节选）　代表参加本级人民代表大会表决，可以表示赞成，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_082aca1a2496_17 : Rule :=
  ⟨"代表参加本级人民代表大会表决，", "本分句依上下文确定的适用主体", "", "表示赞成", .choice⟩
theorem rule_082aca1a2496_17 (e : Evidence) :
    review check_082aca1a2496_17 e = outcome check_082aca1a2496_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_082aca1a2496_17.context = .yes ∧ e.party check_082aca1a2496_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_082aca1a2496_17.action = .yes ∧ qualification check_082aca1a2496_17 e = .yes :=
  review_iff check_082aca1a2496_17 e
example : tests check_082aca1a2496_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第十五条（节选）　用人单位应当以货币形式支付劳动者工资，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3a48a7636af6_15 : Rule :=
  ⟨"本条适用范围与共同条件", "用人单位", "", "以货币形式支付劳动者工资", .duty⟩
theorem rule_3a48a7636af6_15 (e : Evidence) :
    review check_3a48a7636af6_15 e = outcome check_3a48a7636af6_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a48a7636af6_15.context = .yes ∧ e.party check_3a48a7636af6_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a48a7636af6_15.action = .yes ∧ qualification check_3a48a7636af6_15 e = .yes :=
  review_iff check_3a48a7636af6_15 e
example : tests check_3a48a7636af6_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第二十五条（节选）　对违反本条例规定，专门用于生产不符合保障人体健康和人身、财产安全的国家标准、行业标准的商品，生产国家明令淘汰的商品，或者以假充真的商品的原辅材料、包装物、生产工具，应当予以没收。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_afb0a8326d07_25 : Rule :=
  ⟨"对违反本条例规定，专门用于生产不符合保障人体健康和人身、财产安全的国家标准、行业标准的商品，生产国家明令淘汰的商品，或者以假充真的商品的原辅材料、包装物、生产工具，", "本分句依上下文确定的适用主体", "", "予以没收", .duty⟩
theorem rule_afb0a8326d07_25 (e : Evidence) :
    review check_afb0a8326d07_25 e = outcome check_afb0a8326d07_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_afb0a8326d07_25.context = .yes ∧ e.party check_afb0a8326d07_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afb0a8326d07_25.action = .yes ∧ qualification check_afb0a8326d07_25 e = .yes :=
  review_iff check_afb0a8326d07_25 e
example : tests check_afb0a8326d07_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第十三条（节选）　督学实施教育督导，应当依法督导、文明督导，恪守职业操守，客观公正反映情况、作出评价，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_762e8b9b192b_13 : Rule :=
  ⟨"督学实施教育督导，", "本分句依上下文确定的适用主体", "依法", "督导、文明督导，恪守职业操守，客观公正反映情况、作出评价", .duty⟩
theorem rule_762e8b9b192b_13 (e : Evidence) :
    review check_762e8b9b192b_13 e = outcome check_762e8b9b192b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_762e8b9b192b_13.context = .yes ∧ e.party check_762e8b9b192b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_762e8b9b192b_13.action = .yes ∧ qualification check_762e8b9b192b_13 e = .yes :=
  review_iff check_762e8b9b192b_13 e
example : tests check_762e8b9b192b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第六十五条（节选）　县级以上地方人民政府旅游主管部门依法对旅游经营者和旅游从业人员的旅游经营行为实施监督检查，有权对涉嫌违法的合同、票据、账簿以及其他相关资料进行查阅、复制。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_744ed1c0d3b9_65 : Rule :=
  ⟨"县级以上地方人民政府旅游主管部门依法对旅游经营者和旅游从业人员的旅游经营行为实施监督检查，", "本分句依上下文确定的适用主体", "", "对涉嫌违法的合同、票据、账簿以及其他相关资料进行查阅、复制", .right⟩
theorem rule_744ed1c0d3b9_65 (e : Evidence) :
    review check_744ed1c0d3b9_65 e = outcome check_744ed1c0d3b9_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_744ed1c0d3b9_65.context = .yes ∧ e.party check_744ed1c0d3b9_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_744ed1c0d3b9_65.action = .yes ∧ qualification check_744ed1c0d3b9_65 e = .yes :=
  review_iff check_744ed1c0d3b9_65 e
example : tests check_744ed1c0d3b9_65 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第二十二条（节选）　无线电管理技术设施受法律保护，任何单位和个人不得损坏或者擅自拆除，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2af60b177f9_22 : Rule :=
  ⟨"无线电管理技术设施受法律保护", "任何单位和个人", "", "损坏或者擅自拆除", .ban⟩
theorem rule_e2af60b177f9_22 (e : Evidence) :
    review check_e2af60b177f9_22 e = outcome check_e2af60b177f9_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2af60b177f9_22.context = .yes ∧ e.party check_e2af60b177f9_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2af60b177f9_22.action = .yes ∧ qualification check_e2af60b177f9_22 e = .yes :=
  review_iff check_e2af60b177f9_22 e
example : tests check_e2af60b177f9_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第二十条（节选）　机动车和非道路移动机械所有人、使用人应当确保在用机动车和非道路移动机械的污染控制装置、车载排放诊断系统、远程排放管理车载终端等排放控制系统正常使用，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8efdf5b0b9d4_20 : Rule :=
  ⟨"机动车和非道路移动机械所有人、使用人", "本分句依上下文确定的适用主体", "", "确保在用机动车和非道路移动机械的污染控制装置、车载排放诊断系统、远程排放管理车载终端等排放控制系统正常使用", .duty⟩
theorem rule_8efdf5b0b9d4_20 (e : Evidence) :
    review check_8efdf5b0b9d4_20 e = outcome check_8efdf5b0b9d4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_8efdf5b0b9d4_20.context = .yes ∧ e.party check_8efdf5b0b9d4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8efdf5b0b9d4_20.action = .yes ∧ qualification check_8efdf5b0b9d4_20 e = .yes :=
  review_iff check_8efdf5b0b9d4_20 e
example : tests check_8efdf5b0b9d4_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第三十八条（节选）　工程建设单位和施工单位在松属植物分布区使用前款规定的松木及包装材料的，应当事先将施工时间、地点报告所在地林业主管部门。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e69e766c658f_38 : Rule :=
  ⟨"工程建设单位和施工单位在松属植物分布区使用前款规定的松木及包装材料的，", "本分句依上下文确定的适用主体", "事先", "将施工时间、地点报告所在地林业主管部门", .duty⟩
theorem rule_e69e766c658f_38 (e : Evidence) :
    review check_e69e766c658f_38 e = outcome check_e69e766c658f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_e69e766c658f_38.context = .yes ∧ e.party check_e69e766c658f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e69e766c658f_38.action = .yes ∧ qualification check_e69e766c658f_38 e = .yes :=
  review_iff check_e69e766c658f_38 e
example : tests check_e69e766c658f_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第三十一条（节选）　前款规定的防雷装置施工图设计文件未经审核或者审核不合格的，建设单位不得交付施工。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4eaed6f18972_31 : Rule :=
  ⟨"前款规定的防雷装置施工图设计文件未经审核或者审核不合格的", "建设单位", "", "交付施工", .ban⟩
theorem rule_4eaed6f18972_31 (e : Evidence) :
    review check_4eaed6f18972_31 e = outcome check_4eaed6f18972_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_4eaed6f18972_31.context = .yes ∧ e.party check_4eaed6f18972_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4eaed6f18972_31.action = .yes ∧ qualification check_4eaed6f18972_31 e = .yes :=
  review_iff check_4eaed6f18972_31 e
example : tests check_4eaed6f18972_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第二十八条（节选）　前款规定范围内现存的化工园区和化工企业应当按照国家和省有关规定进行改造；
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_68c7c935e7ba_28 : Rule :=
  ⟨"本条适用范围与共同条件", "前款规定范围内现存的化工园区和化工企业", "", "按照国家和省有关规定进行改造", .duty⟩
theorem rule_68c7c935e7ba_28 (e : Evidence) :
    review check_68c7c935e7ba_28 e = outcome check_68c7c935e7ba_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_68c7c935e7ba_28.context = .yes ∧ e.party check_68c7c935e7ba_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68c7c935e7ba_28.action = .yes ∧ qualification check_68c7c935e7ba_28 e = .yes :=
  review_iff check_68c7c935e7ba_28 e
example : tests check_68c7c935e7ba_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第六条（节选）　消费者购买、使用商品或者接受服务，依法享有人身财产安全权、知情权、选择权、公平交易权、获得赔偿权等各项权利，有权对侵犯消费者合法权益的行为进行投诉、举报，对消费者权益保护工作提出意见和建议。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5105daa0642a_6 : Rule :=
  ⟨"消费者购买、使用商品或者接受服务，依法享有人身财产安全权、知情权、选择权、公平交易权、获得赔偿权等各项权利，", "本分句依上下文确定的适用主体", "", "对侵犯消费者合法权益的行为进行投诉、举报，对消费者权益保护工作提出意见和建议", .right⟩
theorem rule_5105daa0642a_6 (e : Evidence) :
    review check_5105daa0642a_6 e = outcome check_5105daa0642a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_5105daa0642a_6.context = .yes ∧ e.party check_5105daa0642a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5105daa0642a_6.action = .yes ∧ qualification check_5105daa0642a_6 e = .yes :=
  review_iff check_5105daa0642a_6 e
example : tests check_5105daa0642a_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第四十四条（节选）　保健食品、医疗器械等商品的经营者利用临时场地开展集中式体验、宣传、销售活动的，场地提供者应当核查经营者的名称、地址和有效联系方式等信息，并向查询经营者情况的消费者提供上述真实信息。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5105daa0642a_44 : Rule :=
  ⟨"保健食品、医疗器械等商品的经营者利用临时场地开展集中式体验、宣传、销售活动的，场地提供者", "本分句依上下文确定的适用主体", "", "核查经营者的名称、地址和有效联系方式等信息，并向查询经营者情况的消费者提供上述真实信息", .duty⟩
theorem rule_5105daa0642a_44 (e : Evidence) :
    review check_5105daa0642a_44 e = outcome check_5105daa0642a_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_5105daa0642a_44.context = .yes ∧ e.party check_5105daa0642a_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5105daa0642a_44.action = .yes ∧ qualification check_5105daa0642a_44 e = .yes :=
  review_iff check_5105daa0642a_44 e
example : tests check_5105daa0642a_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第二十一条（节选）　禁止携带炸鱼、毒鱼、电鱼等破坏渔业资源和渔业水域生态环境的装置、器具等进入渔业水域，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9467bd115ba2_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "携带炸鱼、毒鱼、电鱼等破坏渔业资源和渔业水域生态环境的装置、器具等进入渔业水域", .ban⟩
theorem rule_9467bd115ba2_21 (e : Evidence) :
    review check_9467bd115ba2_21 e = outcome check_9467bd115ba2_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9467bd115ba2_21.context = .yes ∧ e.party check_9467bd115ba2_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9467bd115ba2_21.action = .yes ∧ qualification check_9467bd115ba2_21 e = .yes :=
  review_iff check_9467bd115ba2_21 e
example : tests check_9467bd115ba2_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第五十一条（节选）　任何单位和个人发现燃气事故隐患时，可以拨打燃气经营者的抢险抢修电话或者政府统一设立的服务热线，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bd58f25bb91e_51 : Rule :=
  ⟨"任何单位和个人发现燃气事故隐患时，", "本分句依上下文确定的适用主体", "", "拨打燃气经营者的抢险抢修电话或者政府统一设立的服务热线", .choice⟩
theorem rule_bd58f25bb91e_51 (e : Evidence) :
    review check_bd58f25bb91e_51 e = outcome check_bd58f25bb91e_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd58f25bb91e_51.context = .yes ∧ e.party check_bd58f25bb91e_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd58f25bb91e_51.action = .yes ∧ qualification check_bd58f25bb91e_51 e = .yes :=
  review_iff check_bd58f25bb91e_51 e
example : tests check_bd58f25bb91e_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第十条（节选）　发生自然灾害、重大事故等突发事件，出现需要大量用血的紧急情况，当地人民政府可以指定有关单位组织公民应急献血，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1d40a7474914_10 : Rule :=
  ⟨"发生自然灾害、重大事故等突发事件，出现需要大量用血的紧急情况", "当地人民政府", "", "指定有关单位组织公民应急献血", .choice⟩
theorem rule_1d40a7474914_10 (e : Evidence) :
    review check_1d40a7474914_10 e = outcome check_1d40a7474914_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d40a7474914_10.context = .yes ∧ e.party check_1d40a7474914_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d40a7474914_10.action = .yes ∧ qualification check_1d40a7474914_10 e = .yes :=
  review_iff check_1d40a7474914_10 e
example : tests check_1d40a7474914_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第二十七条（节选）　互联网信息服务提供者应当建立信息巡查制度，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e3534dd3b7ce_27 : Rule :=
  ⟨"互联网信息服务提供者", "本分句依上下文确定的适用主体", "", "建立信息巡查制度", .duty⟩
theorem rule_e3534dd3b7ce_27 (e : Evidence) :
    review check_e3534dd3b7ce_27 e = outcome check_e3534dd3b7ce_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3534dd3b7ce_27.context = .yes ∧ e.party check_e3534dd3b7ce_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3534dd3b7ce_27.action = .yes ∧ qualification check_e3534dd3b7ce_27 e = .yes :=
  review_iff check_e3534dd3b7ce_27 e
example : tests check_e3534dd3b7ce_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第三十条（节选）　政府统计调查对象应当按照法律、行政法规和本条例以及统计调查制度的规定，真实、准确、完整、及时地提供统计调查所需的资料，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b2af5621c42d_30 : Rule :=
  ⟨"政府统计调查对象", "本分句依上下文确定的适用主体", "", "按照法律、行政法规和本条例以及统计调查制度的规定，真实、准确、完整、及时地提供统计调查所需的资料", .duty⟩
theorem rule_b2af5621c42d_30 (e : Evidence) :
    review check_b2af5621c42d_30 e = outcome check_b2af5621c42d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2af5621c42d_30.context = .yes ∧ e.party check_b2af5621c42d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2af5621c42d_30.action = .yes ∧ qualification check_b2af5621c42d_30 e = .yes :=
  review_iff check_b2af5621c42d_30 e
example : tests check_b2af5621c42d_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第五十六条（节选）　在划有停车泊位的路段，机动车应当按照顺行方向或者标示的方向在停车泊位内停放，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ea992f929534_56 : Rule :=
  ⟨"在划有停车泊位的路段，机动车", "本分句依上下文确定的适用主体", "", "按照顺行方向或者标示的方向在停车泊位内停放", .duty⟩
theorem rule_ea992f929534_56 (e : Evidence) :
    review check_ea992f929534_56 e = outcome check_ea992f929534_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea992f929534_56.context = .yes ∧ e.party check_ea992f929534_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea992f929534_56.action = .yes ∧ qualification check_ea992f929534_56 e = .yes :=
  review_iff check_ea992f929534_56 e
example : tests check_ea992f929534_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第二十二条（节选）　任何单位和个人不得占压、拆卸、穿凿、挖掘、堵塞、填埋城市防洪排涝设施，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3744af96fb70_22 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "占压、拆卸、穿凿、挖掘、堵塞、填埋城市防洪排涝设施", .ban⟩
theorem rule_3744af96fb70_22 (e : Evidence) :
    review check_3744af96fb70_22 e = outcome check_3744af96fb70_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3744af96fb70_22.context = .yes ∧ e.party check_3744af96fb70_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3744af96fb70_22.action = .yes ∧ qualification check_3744af96fb70_22 e = .yes :=
  review_iff check_3744af96fb70_22 e
example : tests check_3744af96fb70_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
