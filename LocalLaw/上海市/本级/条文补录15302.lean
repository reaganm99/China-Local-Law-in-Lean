import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第八十条（节选）　对存在监护不当情形的家庭，公安机关、人民检察院、人民法院以及妇女联合会和民政、教育部门可以参考家庭监护能力评估结果，为未成年人及其家庭提供家庭教育指导服务，开展家庭监护干预。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c997d5bb5253_80 : Rule :=
  ⟨"对存在监护不当情形的家庭", "公安机关、人民检察院、人民法院以及妇女联合会和民政、教育部门", "", "参考家庭监护能力评估结果，为未成年人及其家庭提供家庭教育指导服务，开展家庭监护干预", .choice⟩
theorem rule_c997d5bb5253_80 (e : Evidence) :
    review check_c997d5bb5253_80 e = outcome check_c997d5bb5253_80.mode true ↔ e.sameEvent = true ∧
    e.applies check_c997d5bb5253_80.context = .yes ∧ e.party check_c997d5bb5253_80.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c997d5bb5253_80.action = .yes ∧ qualification check_c997d5bb5253_80 e = .yes :=
  review_iff check_c997d5bb5253_80 e
example : tests check_c997d5bb5253_80 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第八条（节选）　地方标准、团体标准、企业标准以及地方标准化指导性技术文件的技术要求不得低于强制性标准的相关技术要求。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4b3f4024383_8 : Rule :=
  ⟨"地方标准、团体标准、企业标准以及地方标准化指导性技术文件的技术要求", "地方标准、团体标准、企业标准以及地方标准化指导性技术文件的技术要求", "", "低于强制性标准的相关技术要求", .ban⟩
theorem rule_d4b3f4024383_8 (e : Evidence) :
    review check_d4b3f4024383_8 e = outcome check_d4b3f4024383_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4b3f4024383_8.context = .yes ∧ e.party check_d4b3f4024383_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4b3f4024383_8.action = .yes ∧ qualification check_d4b3f4024383_8 e = .yes :=
  review_iff check_d4b3f4024383_8 e
example : tests check_d4b3f4024383_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第十九条（节选）　检验检测机构接受委托开展检验检测活动，应当与委托人签订检验检测服务合同，约定检验检测项目、依据、样品获取及处置方式、报告形式等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7efc45a17005_19 : Rule :=
  ⟨"检验检测机构接受委托开展检验检测活动，", "本分句依上下文确定的适用主体", "", "与委托人签订检验检测服务合同，约定检验检测项目、依据、样品获取及处置方式、报告形式等内容", .duty⟩
theorem rule_7efc45a17005_19 (e : Evidence) :
    review check_7efc45a17005_19 e = outcome check_7efc45a17005_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7efc45a17005_19.context = .yes ∧ e.party check_7efc45a17005_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7efc45a17005_19.action = .yes ∧ qualification check_7efc45a17005_19 e = .yes :=
  review_iff check_7efc45a17005_19 e
example : tests check_7efc45a17005_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第二十条（节选）　检验检测机构属于事业单位法人且面向社会接受委托的，应当向社会公布其资质许可范围内能够提供的检验检测项目。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7efc45a17005_20 : Rule :=
  ⟨"检验检测机构属于事业单位法人且面向社会接受委托的，", "本分句依上下文确定的适用主体", "", "向社会公布其资质许可范围内能够提供的检验检测项目", .duty⟩
theorem rule_7efc45a17005_20 (e : Evidence) :
    review check_7efc45a17005_20 e = outcome check_7efc45a17005_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_7efc45a17005_20.context = .yes ∧ e.party check_7efc45a17005_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7efc45a17005_20.action = .yes ∧ qualification check_7efc45a17005_20 e = .yes :=
  review_iff check_7efc45a17005_20 e
example : tests check_7efc45a17005_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第二十一条（节选）　本市各级国家机关、事业单位、社会团体等因履行职责或者提供公共服务的需要，使用财政性资金委托他人进行检验检测的，应当通过政府购买服务的方式进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7efc45a17005_21 : Rule :=
  ⟨"本市各级国家机关、事业单位、社会团体等因履行职责或者提供公共服务的需要，使用财政性资金委托他人进行检验检测的，", "本分句依上下文确定的适用主体", "", "通过政府购买服务的方式进行", .duty⟩
theorem rule_7efc45a17005_21 (e : Evidence) :
    review check_7efc45a17005_21 e = outcome check_7efc45a17005_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_7efc45a17005_21.context = .yes ∧ e.party check_7efc45a17005_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7efc45a17005_21.action = .yes ∧ qualification check_7efc45a17005_21 e = .yes :=
  review_iff check_7efc45a17005_21 e
example : tests check_7efc45a17005_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第二十条（节选）　对于医疗机构内死亡（含到院时已死亡）的无名、无人认领遗体，医疗机构应当通知公安机关协助查找死者身份信息、亲属信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39929d89fc2b_20 : Rule :=
  ⟨"对于医疗机构内死亡（含到院时已死亡）的无名、无人认领遗体", "医疗机构", "", "通知公安机关协助查找死者身份信息、亲属信息", .duty⟩
theorem rule_39929d89fc2b_20 (e : Evidence) :
    review check_39929d89fc2b_20 e = outcome check_39929d89fc2b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_39929d89fc2b_20.context = .yes ∧ e.party check_39929d89fc2b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39929d89fc2b_20.action = .yes ∧ qualification check_39929d89fc2b_20 e = .yes :=
  review_iff check_39929d89fc2b_20 e
example : tests check_39929d89fc2b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第十九条（节选）　从事婚前医学检查业务的医务人员及有关人员应当依法为受检者保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_014077948906_19 : Rule :=
  ⟨"从事婚前医学检查业务的医务人员及有关人员", "从事婚前医学检查业务的医务人员及有关人员", "依法", "为受检者保密", .duty⟩
theorem rule_014077948906_19 (e : Evidence) :
    review check_014077948906_19 e = outcome check_014077948906_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_014077948906_19.context = .yes ∧ e.party check_014077948906_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_014077948906_19.action = .yes ∧ qualification check_014077948906_19 e = .yes :=
  review_iff check_014077948906_19 e
example : tests check_014077948906_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第二十八条（节选）　由于接触致畸物质，妊娠可能危及孕妇生命安全或者可能严重影响孕妇健康和胎儿正常发育的，医疗保健机构应当提出医学意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_014077948906_28 : Rule :=
  ⟨"由于接触致畸物质，妊娠可能危及孕妇生命安全或者可能严重影响孕妇健康和胎儿正常发育的", "医疗保健机构", "", "提出医学意见", .duty⟩
theorem rule_014077948906_28 (e : Evidence) :
    review check_014077948906_28 e = outcome check_014077948906_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_014077948906_28.context = .yes ∧ e.party check_014077948906_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_014077948906_28.action = .yes ∧ qualification check_014077948906_28 e = .yes :=
  review_iff check_014077948906_28 e
example : tests check_014077948906_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第三十九条（节选）　新生儿出生后一个月内，监护人应当携新生儿到其母亲户口所在地的地段医院或者乡、镇卫生院进行登记，领取儿童保健卡。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_014077948906_39 : Rule :=
  ⟨"新生儿出生后一个月内，监护人", "本分句依上下文确定的适用主体", "", "携新生儿到其母亲户口所在地的地段医院或者乡、镇卫生院进行登记，领取儿童保健卡", .duty⟩
theorem rule_014077948906_39 (e : Evidence) :
    review check_014077948906_39 e = outcome check_014077948906_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_014077948906_39.context = .yes ∧ e.party check_014077948906_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_014077948906_39.action = .yes ∧ qualification check_014077948906_39 e = .yes :=
  review_iff check_014077948906_39 e
example : tests check_014077948906_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第十二条（节选）　机场控制区和其内部功能区的范围及其通道的划定或者调整，应当由机场管理机构和机场地区公安部门按照国家有关规定共同决定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a263785f8cf4_12 : Rule :=
  ⟨"机场控制区和其内部功能区的范围及其通道的划定或者调整，", "本分句依上下文确定的适用主体", "", "由机场管理机构和机场地区公安部门按照国家有关规定共同决定", .duty⟩
theorem rule_a263785f8cf4_12 (e : Evidence) :
    review check_a263785f8cf4_12 e = outcome check_a263785f8cf4_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a263785f8cf4_12.context = .yes ∧ e.party check_a263785f8cf4_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a263785f8cf4_12.action = .yes ∧ qualification check_a263785f8cf4_12 e = .yes :=
  review_iff check_a263785f8cf4_12 e
example : tests check_a263785f8cf4_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第二十五条（节选）　机场地区应急管理机构应当建立应急管理值班制度，向社会公布值班电话，受理事故报告和举报。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a263785f8cf4_25 : Rule :=
  ⟨"机场地区应急管理机构", "机场地区应急管理机构", "", "建立应急管理值班制度，向社会公布值班电话，受理事故报告和举报", .duty⟩
theorem rule_a263785f8cf4_25 (e : Evidence) :
    review check_a263785f8cf4_25 e = outcome check_a263785f8cf4_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a263785f8cf4_25.context = .yes ∧ e.party check_a263785f8cf4_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a263785f8cf4_25.action = .yes ∧ qualification check_a263785f8cf4_25 e = .yes :=
  review_iff check_a263785f8cf4_25 e
example : tests check_a263785f8cf4_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第二十九条（节选）　在机场控制区行驶的作业机动车辆的驾驶人员必须经机场地区公安部门考核合格，取得机场地区公安部门制发的驾驶证件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a263785f8cf4_29 : Rule :=
  ⟨"在机场控制区行驶的作业机动车辆的驾驶人员", "在机场控制区行驶的作业机动车辆的驾驶人员", "", "经机场地区公安部门考核合格，取得机场地区公安部门制发的驾驶证件", .duty⟩
theorem rule_a263785f8cf4_29 (e : Evidence) :
    review check_a263785f8cf4_29 e = outcome check_a263785f8cf4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a263785f8cf4_29.context = .yes ∧ e.party check_a263785f8cf4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a263785f8cf4_29.action = .yes ∧ qualification check_a263785f8cf4_29 e = .yes :=
  review_iff check_a263785f8cf4_29 e
example : tests check_a263785f8cf4_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第二十四条（节选）　气象主管机构和水务（海洋）、交通、应急管理、农业农村、生态环境、住房城乡建设管理、绿化市容、公安、消防救援、海事等部门以及铁路、公路、民航、通信、供电、供排水、燃气等单位，应当按照城市运行“一网统管”建设要求和相关技术标准，依托市大数据资源平台，及时共享灾害性天气以及与气象相关的火险、农业灾害、环境污染、道路拥堵、客运延误、内涝和电网、通信故障等信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d1bc764b829_24 : Rule :=
  ⟨"气象主管机构和水务（海洋）、交通、应急管理、农业农村、生态环境、住房城乡建设管理、绿化市容、公安、消防救援、海事等部门以及铁路、公路、民航、通信、供电、供排水、燃气等单位，", "本分句依上下文确定的适用主体", "", "按照城市运行“一网统管”建设要求和相关技术标准，依托市大数据资源平台，及时共享灾害性天气以及与气象相关的火险、农业灾害、环境污染、道路拥堵、客运延误、内涝和电网、通信故障等信息", .duty⟩
theorem rule_3d1bc764b829_24 (e : Evidence) :
    review check_3d1bc764b829_24 e = outcome check_3d1bc764b829_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d1bc764b829_24.context = .yes ∧ e.party check_3d1bc764b829_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d1bc764b829_24.action = .yes ∧ qualification check_3d1bc764b829_24 e = .yes :=
  review_iff check_3d1bc764b829_24 e
example : tests check_3d1bc764b829_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第十四条（节选）　搜救中心、搜救分中心应当根据水上搜救应急预案，定期组织开展水上搜救专项演练和综合演习。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2f81e80b2e6_14 : Rule :=
  ⟨"搜救中心、搜救分中心", "本分句依上下文确定的适用主体", "", "根据水上搜救应急预案，定期组织开展水上搜救专项演练和综合演习", .duty⟩
theorem rule_c2f81e80b2e6_14 (e : Evidence) :
    review check_c2f81e80b2e6_14 e = outcome check_c2f81e80b2e6_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2f81e80b2e6_14.context = .yes ∧ e.party check_c2f81e80b2e6_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2f81e80b2e6_14.action = .yes ∧ qualification check_c2f81e80b2e6_14 e = .yes :=
  review_iff check_c2f81e80b2e6_14 e
example : tests check_c2f81e80b2e6_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第二十六条（节选）　船舶、设施、航空器收到遇险求救信号或者发现有人遭遇生命危险，应当在不严重危及自身安全的情况下，尽力救助遇险人员，并将有关情况及时报告搜救中心或者相关搜救分中心。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2f81e80b2e6_26 : Rule :=
  ⟨"船舶、设施、航空器收到遇险求救信号或者发现有人遭遇生命危险，", "本分句依上下文确定的适用主体", "", "在不严重危及自身安全的情况下，尽力救助遇险人员，并将有关情况及时报告搜救中心或者相关搜救分中心", .duty⟩
theorem rule_c2f81e80b2e6_26 (e : Evidence) :
    review check_c2f81e80b2e6_26 e = outcome check_c2f81e80b2e6_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2f81e80b2e6_26.context = .yes ∧ e.party check_c2f81e80b2e6_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2f81e80b2e6_26.action = .yes ∧ qualification check_c2f81e80b2e6_26 e = .yes :=
  review_iff check_c2f81e80b2e6_26 e
example : tests check_c2f81e80b2e6_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第三十三条（节选）　根据河道堤防的重要程度以及堤基土质条件，经市水行政主管部门或者区河道行政主管部门报同级人民政府批准后，可以在河道管理范围的相连地域划定堤防安全保护区。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b15b03ef2e8b_33 : Rule :=
  ⟨"根据河道堤防的重要程度以及堤基土质条件，经市水行政主管部门或者区河道行政主管部门报同级人民政府批准后，", "本分句依上下文确定的适用主体", "", "在河道管理范围的相连地域划定堤防安全保护区", .choice⟩
theorem rule_b15b03ef2e8b_33 (e : Evidence) :
    review check_b15b03ef2e8b_33 e = outcome check_b15b03ef2e8b_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_b15b03ef2e8b_33.context = .yes ∧ e.party check_b15b03ef2e8b_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b15b03ef2e8b_33.action = .yes ∧ qualification check_b15b03ef2e8b_33 e = .yes :=
  review_iff check_b15b03ef2e8b_33 e
example : tests check_b15b03ef2e8b_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第三十条（节选）　印刷保密地图和内部地图的单位，必须具备规定的保密条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8babb139263a_30 : Rule :=
  ⟨"印刷保密地图和内部地图的单位，", "本分句依上下文确定的适用主体", "", "具备规定的保密条件", .duty⟩
theorem rule_8babb139263a_30 (e : Evidence) :
    review check_8babb139263a_30 e = outcome check_8babb139263a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8babb139263a_30.context = .yes ∧ e.party check_8babb139263a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8babb139263a_30.action = .yes ∧ qualification check_8babb139263a_30 e = .yes :=
  review_iff check_8babb139263a_30 e
example : tests check_8babb139263a_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第十一条（节选）　乡、镇人民政府和街道办事处应当组织、指导、督促本区域内的单位和个人做好消防工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fa2c991aff9_11 : Rule :=
  ⟨"乡、镇人民政府和街道办事处", "乡、镇人民政府和街道办事处", "", "组织、指导、督促本区域内的单位和个人做好消防工作", .duty⟩
theorem rule_7fa2c991aff9_11 (e : Evidence) :
    review check_7fa2c991aff9_11 e = outcome check_7fa2c991aff9_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fa2c991aff9_11.context = .yes ∧ e.party check_7fa2c991aff9_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fa2c991aff9_11.action = .yes ∧ qualification check_7fa2c991aff9_11 e = .yes :=
  review_iff check_7fa2c991aff9_11 e
example : tests check_7fa2c991aff9_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第十六条（节选）　同一建筑物由两个以上单位管理或者使用的，应当由建筑物的管理、使用各方共同协商，在签订的协议中明确各自消防安全工作的权利、义务和违约责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fa2c991aff9_16 : Rule :=
  ⟨"同一建筑物由两个以上单位管理或者使用的，", "本分句依上下文确定的适用主体", "", "由建筑物的管理、使用各方共同协商，在签订的协议中明确各自消防安全工作的权利、义务和违约责任", .duty⟩
theorem rule_7fa2c991aff9_16 (e : Evidence) :
    review check_7fa2c991aff9_16 e = outcome check_7fa2c991aff9_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fa2c991aff9_16.context = .yes ∧ e.party check_7fa2c991aff9_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fa2c991aff9_16.action = .yes ∧ qualification check_7fa2c991aff9_16 e = .yes :=
  review_iff check_7fa2c991aff9_16 e
example : tests check_7fa2c991aff9_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第十九条（节选）　监护人应当对被监护人进行火灾预防教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fa2c991aff9_19 : Rule :=
  ⟨"监护人", "本分句依上下文确定的适用主体", "", "对被监护人进行火灾预防教育", .duty⟩
theorem rule_7fa2c991aff9_19 (e : Evidence) :
    review check_7fa2c991aff9_19 e = outcome check_7fa2c991aff9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fa2c991aff9_19.context = .yes ∧ e.party check_7fa2c991aff9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fa2c991aff9_19.action = .yes ∧ qualification check_7fa2c991aff9_19 e = .yes :=
  review_iff check_7fa2c991aff9_19 e
example : tests check_7fa2c991aff9_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第三十八条（节选）　进行电焊、气焊等具有火灾危险作业的人员和自动消防系统的操作人员，应当持证上岗；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fa2c991aff9_38 : Rule :=
  ⟨"进行电焊、气焊等具有火灾危险作业的人员和自动消防系统的操作人员，", "本分句依上下文确定的适用主体", "", "持证上岗", .duty⟩
theorem rule_7fa2c991aff9_38 (e : Evidence) :
    review check_7fa2c991aff9_38 e = outcome check_7fa2c991aff9_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fa2c991aff9_38.context = .yes ∧ e.party check_7fa2c991aff9_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fa2c991aff9_38.action = .yes ∧ qualification check_7fa2c991aff9_38 e = .yes :=
  review_iff check_7fa2c991aff9_38 e
example : tests check_7fa2c991aff9_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第十条（节选）　市、区人民政府及其有关部门、乡镇人民政府、街道办事处和新闻媒体应当加强燃气安全使用、应急知识的宣传教育和科学普及，增强全民燃气安全意识，提高防范和应对燃气安全事故的能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_177d5a71248a_10 : Rule :=
  ⟨"市、区人民政府及其有关部门、乡镇人民政府、街道办事处和新闻媒体", "本分句依上下文确定的适用主体", "", "加强燃气安全使用、应急知识的宣传教育和科学普及，增强全民燃气安全意识，提高防范和应对燃气安全事故的能力", .duty⟩
theorem rule_177d5a71248a_10 (e : Evidence) :
    review check_177d5a71248a_10 e = outcome check_177d5a71248a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_177d5a71248a_10.context = .yes ∧ e.party check_177d5a71248a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_177d5a71248a_10.action = .yes ∧ qualification check_177d5a71248a_10 e = .yes :=
  review_iff check_177d5a71248a_10 e
example : tests check_177d5a71248a_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第四十一条（节选）　建设单位应当将燃气设施保护方案确定的安全保护措施纳入施工组织设计文件和工程安全措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_177d5a71248a_41 : Rule :=
  ⟨"建设单位", "建设单位", "", "将燃气设施保护方案确定的安全保护措施纳入施工组织设计文件和工程安全措施", .duty⟩
theorem rule_177d5a71248a_41 (e : Evidence) :
    review check_177d5a71248a_41 e = outcome check_177d5a71248a_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_177d5a71248a_41.context = .yes ∧ e.party check_177d5a71248a_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_177d5a71248a_41.action = .yes ∧ qualification check_177d5a71248a_41 e = .yes :=
  review_iff check_177d5a71248a_41 e
example : tests check_177d5a71248a_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文节选
第七条（节选）　经营公共场所的，应当登记从业人员的姓名、身份证件种类和号码、外国人就业许可等信息，并向公安机关报送。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_645beb1a974f_7 : Rule :=
  ⟨"经营公共场所的，", "本分句依上下文确定的适用主体", "", "登记从业人员的姓名、身份证件种类和号码、外国人就业许可等信息，并向公安机关报送", .duty⟩
theorem rule_645beb1a974f_7 (e : Evidence) :
    review check_645beb1a974f_7 e = outcome check_645beb1a974f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_645beb1a974f_7.context = .yes ∧ e.party check_645beb1a974f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_645beb1a974f_7.action = .yes ∧ qualification check_645beb1a974f_7 e = .yes :=
  review_iff check_645beb1a974f_7 e
example : tests check_645beb1a974f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文节选
第十八条（节选）　公安机关应当依法及时调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_645beb1a974f_18 : Rule :=
  ⟨"公安机关", "公安机关", "依法及时", "调查处理", .duty⟩
theorem rule_645beb1a974f_18 (e : Evidence) :
    review check_645beb1a974f_18 e = outcome check_645beb1a974f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_645beb1a974f_18.context = .yes ∧ e.party check_645beb1a974f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_645beb1a974f_18.action = .yes ∧ qualification check_645beb1a974f_18 e = .yes :=
  review_iff check_645beb1a974f_18 e
example : tests check_645beb1a974f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第三十九条（节选）　在本市的外国公民、华侨、香港特别行政区居民、澳门特别行政区居民和台湾地区居民可以凭有效身份证件参加献血；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_467b73f31d73_39 : Rule :=
  ⟨"在本市的外国公民、华侨、香港特别行政区居民、澳门特别行政区居民和台湾地区居民", "在本市的外国公民、华侨、香港特别行政区居民、澳门特别行政区居民和台湾地区居民", "", "凭有效身份证件参加献血", .choice⟩
theorem rule_467b73f31d73_39 (e : Evidence) :
    review check_467b73f31d73_39 e = outcome check_467b73f31d73_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_467b73f31d73_39.context = .yes ∧ e.party check_467b73f31d73_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_467b73f31d73_39.action = .yes ∧ qualification check_467b73f31d73_39 e = .yes :=
  review_iff check_467b73f31d73_39 e
example : tests check_467b73f31d73_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第六十三条（节选）　设置产生电磁辐射污染的设施或者设备，设置单位应当采取有效的屏蔽防护措施，确保环境中电场、磁场符合国家有关规定和防护要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5065a928fc91_63 : Rule :=
  ⟨"设置产生电磁辐射污染的设施或者设备", "设置单位", "", "采取有效的屏蔽防护措施，确保环境中电场、磁场符合国家有关规定和防护要求", .duty⟩
theorem rule_5065a928fc91_63 (e : Evidence) :
    review check_5065a928fc91_63 e = outcome check_5065a928fc91_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_5065a928fc91_63.context = .yes ∧ e.party check_5065a928fc91_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5065a928fc91_63.action = .yes ∧ qualification check_5065a928fc91_63 e = .yes :=
  review_iff check_5065a928fc91_63 e
example : tests check_5065a928fc91_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第二十二条（节选）　对需要住院治疗的最低生活保障家庭成员、最低生活保障边缘家庭成员和刚性支出困难家庭成员，医疗机构应当按照本市有关规定免收或者减收其住院押金。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f63336d1b683_22 : Rule :=
  ⟨"对需要住院治疗的最低生活保障家庭成员、最低生活保障边缘家庭成员和刚性支出困难家庭成员", "医疗机构", "", "按照本市有关规定免收或者减收其住院押金", .duty⟩
theorem rule_f63336d1b683_22 (e : Evidence) :
    review check_f63336d1b683_22 e = outcome check_f63336d1b683_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f63336d1b683_22.context = .yes ∧ e.party check_f63336d1b683_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f63336d1b683_22.action = .yes ∧ qualification check_f63336d1b683_22 e = .yes :=
  review_iff check_f63336d1b683_22 e
example : tests check_f63336d1b683_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第二十八条（节选）　自然灾害危险消除后，区应急管理等相关部门应当及时核实本行政区域内居民住房恢复重建补助对象，并给予资金、物资等救助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f63336d1b683_28 : Rule :=
  ⟨"自然灾害危险消除后", "区应急管理等相关部门", "及时", "核实本行政区域内居民住房恢复重建补助对象，并给予资金、物资等救助", .duty⟩
theorem rule_f63336d1b683_28 (e : Evidence) :
    review check_f63336d1b683_28 e = outcome check_f63336d1b683_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_f63336d1b683_28.context = .yes ∧ e.party check_f63336d1b683_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f63336d1b683_28.action = .yes ∧ qualification check_f63336d1b683_28 e = .yes :=
  review_iff check_f63336d1b683_28 e
example : tests check_f63336d1b683_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第三十五条（节选）　民政、公安、市场监管、税务、人力资源社会保障、教育、金融管理、房屋管理、不动产登记、公积金管理等部门或者机构，工会、红十字会等有关团体，以及金融机构等单位应当予以配合，及时提供相关信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f63336d1b683_35 : Rule :=
  ⟨"民政、公安、市场监管、税务、人力资源社会保障、教育、金融管理、房屋管理、不动产登记、公积金管理等部门或者机构，工会、红十字会等有关团体", "以及金融机构等单位", "", "予以配合，及时提供相关信息", .duty⟩
theorem rule_f63336d1b683_35 (e : Evidence) :
    review check_f63336d1b683_35 e = outcome check_f63336d1b683_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f63336d1b683_35.context = .yes ∧ e.party check_f63336d1b683_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f63336d1b683_35.action = .yes ∧ qualification check_f63336d1b683_35 e = .yes :=
  review_iff check_f63336d1b683_35 e
example : tests check_f63336d1b683_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第四十八条（节选）　乡镇人民政府、街道办事处、相关社会救助管理部门和居民经济状况核对机构的工作人员对在社会救助工作中获取的救助对象个人信息，除按照规定应予公示的信息外，应当予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f63336d1b683_48 : Rule :=
  ⟨"乡镇人民政府、街道办事处、相关社会救助管理部门和居民经济状况核对机构的工作人员对在社会救助工作中获取的救助对象个人信息，除按照规定应予公示的信息外，", "本分句依上下文确定的适用主体", "", "予以保密", .duty⟩
theorem rule_f63336d1b683_48 (e : Evidence) :
    review check_f63336d1b683_48 e = outcome check_f63336d1b683_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_f63336d1b683_48.context = .yes ∧ e.party check_f63336d1b683_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f63336d1b683_48.action = .yes ∧ qualification check_f63336d1b683_48 e = .yes :=
  review_iff check_f63336d1b683_48 e
example : tests check_f63336d1b683_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第九条（节选）　本市宣传、教育和卫生、科技、建设交通、金融、经济和信息化、国有资产等系统设立的综治委应当根据市或者区综治委的要求，完善本系统社会治安综合治理的工作体系，做好社会治安综合治理工作，指导并督促所属单位参与所在地区社会治安综合治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b665fd80fd95_9 : Rule :=
  ⟨"本市宣传、教育和卫生、科技、建设交通、金融、经济和信息化、国有资产等系统设立的综治委", "本分句依上下文确定的适用主体", "", "根据市或者区综治委的要求，完善本系统社会治安综合治理的工作体系，做好社会治安综合治理工作，指导并督促所属单位参与所在地区社会治安综合治理", .duty⟩
theorem rule_b665fd80fd95_9 (e : Evidence) :
    review check_b665fd80fd95_9 e = outcome check_b665fd80fd95_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b665fd80fd95_9.context = .yes ∧ e.party check_b665fd80fd95_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b665fd80fd95_9.action = .yes ∧ qualification check_b665fd80fd95_9 e = .yes :=
  review_iff check_b665fd80fd95_9 e
example : tests check_b665fd80fd95_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第十四条（节选）　各级综治委应当加强对本地区社会治安形势的分析和评估，建立对社会治安问题和影响社会治安的突出矛盾纠纷进行排查的制度，组织、协调排查工作，对发现的治安问题和突出矛盾纠纷督促有关地区、单位及其责任人予以治理和调处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b665fd80fd95_14 : Rule :=
  ⟨"各级综治委", "本分句依上下文确定的适用主体", "", "加强对本地区社会治安形势的分析和评估，建立对社会治安问题和影响社会治安的突出矛盾纠纷进行排查的制度，组织、协调排查工作，对发现的治安问题和突出矛盾纠纷督促有关地区、单位及其责任人予以治理和调处", .duty⟩
theorem rule_b665fd80fd95_14 (e : Evidence) :
    review check_b665fd80fd95_14 e = outcome check_b665fd80fd95_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b665fd80fd95_14.context = .yes ∧ e.party check_b665fd80fd95_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b665fd80fd95_14.action = .yes ∧ qualification check_b665fd80fd95_14 e = .yes :=
  review_iff check_b665fd80fd95_14 e
example : tests check_b665fd80fd95_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第二十一条（节选）　药品监督管理、卫生健康等部门应当加强监督检查，及时发现和处置异常情形，依法查处违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65323869b786_21 : Rule :=
  ⟨"药品监督管理、卫生健康等部门", "药品监督管理、卫生健康等部门", "", "加强监督检查，及时发现和处置异常情形，依法查处违法行为", .duty⟩
theorem rule_65323869b786_21 (e : Evidence) :
    review check_65323869b786_21 e = outcome check_65323869b786_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_65323869b786_21.context = .yes ∧ e.party check_65323869b786_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65323869b786_21.action = .yes ∧ qualification check_65323869b786_21 e = .yes :=
  review_iff check_65323869b786_21 e
example : tests check_65323869b786_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第四十七条（节选）　各级人民政府和公安等部门应当对举报人的个人信息予以保密，保护其人身安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65323869b786_47 : Rule :=
  ⟨"各级人民政府和公安等部门", "各级人民政府和公安等部门", "", "对举报人的个人信息予以保密，保护其人身安全", .duty⟩
theorem rule_65323869b786_47 (e : Evidence) :
    review check_65323869b786_47 e = outcome check_65323869b786_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_65323869b786_47.context = .yes ∧ e.party check_65323869b786_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65323869b786_47.action = .yes ∧ qualification check_65323869b786_47 e = .yes :=
  review_iff check_65323869b786_47 e
example : tests check_65323869b786_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第二十九条（节选）　引种其他省、自治区、直辖市属于本市同一适宜生态区的地域农作物品种、林木良种的，引种者应当将引种的品种和区域报市农业农村或者林业部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e25e61ea8fc_29 : Rule :=
  ⟨"引种其他省、自治区、直辖市属于本市同一适宜生态区的地域农作物品种、林木良种的，引种者", "本分句依上下文确定的适用主体", "", "将引种的品种和区域报市农业农村或者林业部门备案", .duty⟩
theorem rule_9e25e61ea8fc_29 (e : Evidence) :
    review check_9e25e61ea8fc_29 e = outcome check_9e25e61ea8fc_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e25e61ea8fc_29.context = .yes ∧ e.party check_9e25e61ea8fc_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e25e61ea8fc_29.action = .yes ∧ qualification check_9e25e61ea8fc_29 e = .yes :=
  review_iff check_9e25e61ea8fc_29 e
example : tests check_9e25e61ea8fc_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第三十四条（节选）　销售种子应当附有种子标签和使用说明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e25e61ea8fc_34 : Rule :=
  ⟨"销售种子", "本分句依上下文确定的适用主体", "", "附有种子标签和使用说明", .duty⟩
theorem rule_9e25e61ea8fc_34 (e : Evidence) :
    review check_9e25e61ea8fc_34 e = outcome check_9e25e61ea8fc_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e25e61ea8fc_34.context = .yes ∧ e.party check_9e25e61ea8fc_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e25e61ea8fc_34.action = .yes ∧ qualification check_9e25e61ea8fc_34 e = .yes :=
  review_iff check_9e25e61ea8fc_34 e
example : tests check_9e25e61ea8fc_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第四十一条（节选）　农业农村、林业部门应当运用现代信息技术，收集、整理和分析种子科技研发、生产经营、市场动态等信息，依托政务服务“一网通办”和城市运行“一网统管”等平台，提升种子生产、经营、使用等环节的数字化服务与监管能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e25e61ea8fc_41 : Rule :=
  ⟨"农业农村、林业部门", "农业农村、林业部门", "", "运用现代信息技术，收集、整理和分析种子科技研发、生产经营、市场动态等信息，依托政务服务“一网通办”和城市运行“一网统管”等平台，提升种子生产、经营、使用等环节的数字化服务与监管能力", .duty⟩
theorem rule_9e25e61ea8fc_41 (e : Evidence) :
    review check_9e25e61ea8fc_41 e = outcome check_9e25e61ea8fc_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e25e61ea8fc_41.context = .yes ∧ e.party check_9e25e61ea8fc_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e25e61ea8fc_41.action = .yes ∧ qualification check_9e25e61ea8fc_41 e = .yes :=
  review_iff check_9e25e61ea8fc_41 e
example : tests check_9e25e61ea8fc_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第十二条（节选）　学前教育机构应当把科学启蒙教育纳入学前教育内容，根据幼儿生理和心理特点，开展科学启蒙教育，启迪幼儿科学意识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0001d21d3106_12 : Rule :=
  ⟨"学前教育机构", "学前教育机构", "", "把科学启蒙教育纳入学前教育内容，根据幼儿生理和心理特点，开展科学启蒙教育，启迪幼儿科学意识", .duty⟩
theorem rule_0001d21d3106_12 (e : Evidence) :
    review check_0001d21d3106_12 e = outcome check_0001d21d3106_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0001d21d3106_12.context = .yes ∧ e.party check_0001d21d3106_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0001d21d3106_12.action = .yes ∧ qualification check_0001d21d3106_12 e = .yes :=
  review_iff check_0001d21d3106_12 e
example : tests check_0001d21d3106_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第十五条（节选）　从事精神卫生服务工作的执业医师、护士、心理治疗师、心理咨询师、康复治疗专业人员和社会工作者等人员应当按照国家和本市的有关规定以及执业规范，从事精神卫生服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa1fa3a5574d_15 : Rule :=
  ⟨"从事精神卫生服务工作的执业医师、护士、心理治疗师、心理咨询师、康复治疗专业人员和社会工作者等人员", "从事精神卫生服务工作的执业医师、护士、心理治疗师、心理咨询师、康复治疗专业人员和社会工作者等人员", "", "按照国家和本市的有关规定以及执业规范，从事精神卫生服务", .duty⟩
theorem rule_fa1fa3a5574d_15 (e : Evidence) :
    review check_fa1fa3a5574d_15 e = outcome check_fa1fa3a5574d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa1fa3a5574d_15.context = .yes ∧ e.party check_fa1fa3a5574d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa1fa3a5574d_15.action = .yes ∧ qualification check_fa1fa3a5574d_15 e = .yes :=
  review_iff check_fa1fa3a5574d_15 e
example : tests check_fa1fa3a5574d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第三十条（节选）　公安机关、精神障碍患者所在地居民委员会或者村民委员会，应当为精神障碍患者的监护人提供必要的帮助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa1fa3a5574d_30 : Rule :=
  ⟨"公安机关、精神障碍患者所在地居民委员会或者村民委员会，", "本分句依上下文确定的适用主体", "", "为精神障碍患者的监护人提供必要的帮助", .duty⟩
theorem rule_fa1fa3a5574d_30 (e : Evidence) :
    review check_fa1fa3a5574d_30 e = outcome check_fa1fa3a5574d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa1fa3a5574d_30.context = .yes ∧ e.party check_fa1fa3a5574d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa1fa3a5574d_30.action = .yes ∧ qualification check_fa1fa3a5574d_30 e = .yes :=
  review_iff check_fa1fa3a5574d_30 e
example : tests check_fa1fa3a5574d_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第四十条（节选）　精神卫生医疗机构对精神障碍患者实施心理治疗，应当由符合要求的心理治疗人员提供。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa1fa3a5574d_40 : Rule :=
  ⟨"精神卫生医疗机构对精神障碍患者实施心理治疗，", "本分句依上下文确定的适用主体", "", "由符合要求的心理治疗人员提供", .duty⟩
theorem rule_fa1fa3a5574d_40 (e : Evidence) :
    review check_fa1fa3a5574d_40 e = outcome check_fa1fa3a5574d_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa1fa3a5574d_40.context = .yes ∧ e.party check_fa1fa3a5574d_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa1fa3a5574d_40.action = .yes ∧ qualification check_fa1fa3a5574d_40 e = .yes :=
  review_iff check_fa1fa3a5574d_40 e
example : tests check_fa1fa3a5574d_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第三十五条（节选）　消防救援、公安、房屋管理等部门应当对红色资源保护责任人开展日常保养和维护活动进行指导，并加强监督检查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37432314a98e_35 : Rule :=
  ⟨"消防救援、公安、房屋管理等部门", "消防救援、公安、房屋管理等部门", "", "对红色资源保护责任人开展日常保养和维护活动进行指导，并加强监督检查", .duty⟩
theorem rule_37432314a98e_35 (e : Evidence) :
    review check_37432314a98e_35 e = outcome check_37432314a98e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_37432314a98e_35.context = .yes ∧ e.party check_37432314a98e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37432314a98e_35.action = .yes ∧ qualification check_37432314a98e_35 e = .yes :=
  review_iff check_37432314a98e_35 e
example : tests check_37432314a98e_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第三十四条（节选）　公共建筑和市政公用设施改建、扩建或者修缮完成后，被占用、拆除的立体绿化应当予以恢复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56ed3d6c96c9_34 : Rule :=
  ⟨"公共建筑和市政公用设施改建、扩建或者修缮完成后，被占用、拆除的立体绿化", "本分句依上下文确定的适用主体", "", "予以恢复", .duty⟩
theorem rule_56ed3d6c96c9_34 (e : Evidence) :
    review check_56ed3d6c96c9_34 e = outcome check_56ed3d6c96c9_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_56ed3d6c96c9_34.context = .yes ∧ e.party check_56ed3d6c96c9_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56ed3d6c96c9_34.action = .yes ∧ qualification check_56ed3d6c96c9_34 e = .yes :=
  review_iff check_56ed3d6c96c9_34 e
example : tests check_56ed3d6c96c9_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第二十一条（节选）　补选区和乡镇人民代表大会代表的时候，原选区应当重新核对选民名单，对选民变动情况进行补正，在选举日的十五日以前予以公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0cea540447a_21 : Rule :=
  ⟨"补选区和乡镇人民代表大会代表的时候，原选区", "本分句依上下文确定的适用主体", "", "重新核对选民名单，对选民变动情况进行补正，在选举日的十五日以前予以公布", .duty⟩
theorem rule_a0cea540447a_21 (e : Evidence) :
    review check_a0cea540447a_21 e = outcome check_a0cea540447a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0cea540447a_21.context = .yes ∧ e.party check_a0cea540447a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0cea540447a_21.action = .yes ∧ qualification check_a0cea540447a_21 e = .yes :=
  review_iff check_a0cea540447a_21 e
example : tests check_a0cea540447a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第六十一条（节选）　中等职业学校教师的平均收入水平应当与普通高中教师的平均收入水平相当。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2b9ecad8a81_61 : Rule :=
  ⟨"中等职业学校教师的平均收入水平", "本分句依上下文确定的适用主体", "", "与普通高中教师的平均收入水平相当", .duty⟩
theorem rule_e2b9ecad8a81_61 (e : Evidence) :
    review check_e2b9ecad8a81_61 e = outcome check_e2b9ecad8a81_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2b9ecad8a81_61.context = .yes ∧ e.party check_e2b9ecad8a81_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2b9ecad8a81_61.action = .yes ∧ qualification check_e2b9ecad8a81_61 e = .yes :=
  review_iff check_e2b9ecad8a81_61 e
example : tests check_e2b9ecad8a81_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第二十八条（节选）　从事职业性健康检查的医疗卫生机构，必须经市卫生行政管理部门审核批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7e65e32e17f3_28 : Rule :=
  ⟨"从事职业性健康检查的医疗卫生机构，", "本分句依上下文确定的适用主体", "", "经市卫生行政管理部门审核批准", .duty⟩
theorem rule_7e65e32e17f3_28 (e : Evidence) :
    review check_7e65e32e17f3_28 e = outcome check_7e65e32e17f3_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e65e32e17f3_28.context = .yes ∧ e.party check_7e65e32e17f3_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e65e32e17f3_28.action = .yes ∧ qualification check_7e65e32e17f3_28 e = .yes :=
  review_iff check_7e65e32e17f3_28 e
example : tests check_7e65e32e17f3_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第四十七条（节选）　企事业单位与工会因实施职工代表大会制度的事项发生争议，双方应当协商解决；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e3e8cbd58a1_47 : Rule :=
  ⟨"企事业单位与工会因实施职工代表大会制度的事项发生争议，双方", "本分句依上下文确定的适用主体", "", "协商解决", .duty⟩
theorem rule_2e3e8cbd58a1_47 (e : Evidence) :
    review check_2e3e8cbd58a1_47 e = outcome check_2e3e8cbd58a1_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e3e8cbd58a1_47.context = .yes ∧ e.party check_2e3e8cbd58a1_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e3e8cbd58a1_47.action = .yes ∧ qualification check_2e3e8cbd58a1_47 e = .yes :=
  review_iff check_2e3e8cbd58a1_47 e
example : tests check_2e3e8cbd58a1_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第十条（节选）　本市航道规划应当符合全国航道规划、长江流域航道规划、长江三角洲区域航道规划和相关流域、区域综合规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3b2b686147cd_10 : Rule :=
  ⟨"本市航道规划", "本市航道规划", "", "符合全国航道规划、长江流域航道规划、长江三角洲区域航道规划和相关流域、区域综合规划", .duty⟩
theorem rule_3b2b686147cd_10 (e : Evidence) :
    review check_3b2b686147cd_10 e = outcome check_3b2b686147cd_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b2b686147cd_10.context = .yes ∧ e.party check_3b2b686147cd_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b2b686147cd_10.action = .yes ∧ qualification check_3b2b686147cd_10 e = .yes :=
  review_iff check_3b2b686147cd_10 e
example : tests check_3b2b686147cd_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第三十条（节选）　作业活动开始前，作业单位应当按照规定，向船舶污染防治主管部门报告作业时间、作业内容等信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a97b3fe4cc8_30 : Rule :=
  ⟨"作业活动开始前", "作业单位", "", "按照规定，向船舶污染防治主管部门报告作业时间、作业内容等信息", .duty⟩
theorem rule_9a97b3fe4cc8_30 (e : Evidence) :
    review check_9a97b3fe4cc8_30 e = outcome check_9a97b3fe4cc8_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a97b3fe4cc8_30.context = .yes ∧ e.party check_9a97b3fe4cc8_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a97b3fe4cc8_30.action = .yes ∧ qualification check_9a97b3fe4cc8_30 e = .yes :=
  review_iff check_9a97b3fe4cc8_30 e
example : tests check_9a97b3fe4cc8_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第三十七条（节选）　发生自然灾害、事故灾难或者公共卫生事件等突发事件期间，船舶和港口、码头、装卸站、水上服务区等应当执行市、区人民政府依法实施的船舶污染物送交、接收、转运、处置应急措施和其他管理措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a97b3fe4cc8_37 : Rule :=
  ⟨"发生自然灾害、事故灾难或者公共卫生事件等突发事件期间，船舶和港口、码头、装卸站、水上服务区等", "本分句依上下文确定的适用主体", "", "执行市、区人民政府依法实施的船舶污染物送交、接收、转运、处置应急措施和其他管理措施", .duty⟩
theorem rule_9a97b3fe4cc8_37 (e : Evidence) :
    review check_9a97b3fe4cc8_37 e = outcome check_9a97b3fe4cc8_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a97b3fe4cc8_37.context = .yes ∧ e.party check_9a97b3fe4cc8_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a97b3fe4cc8_37.action = .yes ∧ qualification check_9a97b3fe4cc8_37 e = .yes :=
  review_iff check_9a97b3fe4cc8_37 e
example : tests check_9a97b3fe4cc8_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第三条（节选）　本市药品和医疗器械管理应当以人民健康为中心，坚持风险管理、全程管控、科学监管、社会共治、鼓励创新、服务发展的原则，保障药品和医疗器械的安全、有效、可及。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b9a2e7e1cb4_3 : Rule :=
  ⟨"本市药品和医疗器械管理", "本市药品和医疗器械管理", "", "以人民健康为中心，坚持风险管理、全程管控、科学监管、社会共治、鼓励创新、服务发展的原则，保障药品和医疗器械的安全、有效、可及", .duty⟩
theorem rule_0b9a2e7e1cb4_3 (e : Evidence) :
    review check_0b9a2e7e1cb4_3 e = outcome check_0b9a2e7e1cb4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b9a2e7e1cb4_3.context = .yes ∧ e.party check_0b9a2e7e1cb4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b9a2e7e1cb4_3.action = .yes ∧ qualification check_0b9a2e7e1cb4_3 e = .yes :=
  review_iff check_0b9a2e7e1cb4_3 e
example : tests check_0b9a2e7e1cb4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第八条（节选）　药品上市许可持有人、医疗器械注册人或者备案人应当建立质量管理、风险防控和安全事件处置制度，依法对药品和医疗器械的安全性、有效性和质量可控性负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b9a2e7e1cb4_8 : Rule :=
  ⟨"药品上市许可持有人、医疗器械注册人或者备案人", "本分句依上下文确定的适用主体", "", "建立质量管理、风险防控和安全事件处置制度，依法对药品和医疗器械的安全性、有效性和质量可控性负责", .duty⟩
theorem rule_0b9a2e7e1cb4_8 (e : Evidence) :
    review check_0b9a2e7e1cb4_8 e = outcome check_0b9a2e7e1cb4_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b9a2e7e1cb4_8.context = .yes ∧ e.party check_0b9a2e7e1cb4_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b9a2e7e1cb4_8.action = .yes ∧ qualification check_0b9a2e7e1cb4_8 e = .yes :=
  review_iff check_0b9a2e7e1cb4_8 e
example : tests check_0b9a2e7e1cb4_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第十六条（节选）　药品和医疗器械应当按照法律、行政法规规定的程序和要求进行注册、备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b9a2e7e1cb4_16 : Rule :=
  ⟨"药品和医疗器械", "本分句依上下文确定的适用主体", "", "按照法律、行政法规规定的程序和要求进行注册、备案", .duty⟩
theorem rule_0b9a2e7e1cb4_16 (e : Evidence) :
    review check_0b9a2e7e1cb4_16 e = outcome check_0b9a2e7e1cb4_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b9a2e7e1cb4_16.context = .yes ∧ e.party check_0b9a2e7e1cb4_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b9a2e7e1cb4_16.action = .yes ∧ qualification check_0b9a2e7e1cb4_16 e = .yes :=
  review_iff check_0b9a2e7e1cb4_16 e
example : tests check_0b9a2e7e1cb4_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第二十八条（节选）　符合条件的医疗器械生产企业之间共用检验检测、工艺用水用气等设施设备的，应当建立统一的生产质量管理体系并保持有效运行，加强日常管理和质量控制，确保生产、检测过程符合法定要求和标准要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b9a2e7e1cb4_28 : Rule :=
  ⟨"符合条件的医疗器械生产企业之间共用检验检测、工艺用水用气等设施设备的，", "本分句依上下文确定的适用主体", "", "建立统一的生产质量管理体系并保持有效运行，加强日常管理和质量控制，确保生产、检测过程符合法定要求和标准要求", .duty⟩
theorem rule_0b9a2e7e1cb4_28 (e : Evidence) :
    review check_0b9a2e7e1cb4_28 e = outcome check_0b9a2e7e1cb4_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b9a2e7e1cb4_28.context = .yes ∧ e.party check_0b9a2e7e1cb4_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b9a2e7e1cb4_28.action = .yes ∧ qualification check_0b9a2e7e1cb4_28 e = .yes :=
  review_iff check_0b9a2e7e1cb4_28 e
example : tests check_0b9a2e7e1cb4_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第三十条（节选）　中药饮片生产企业可以按照国家规定，采购产地趁鲜切制的中药材用于中药饮片生产。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b9a2e7e1cb4_30 : Rule :=
  ⟨"中药饮片生产企业", "中药饮片生产企业", "", "按照国家规定，采购产地趁鲜切制的中药材用于中药饮片生产", .choice⟩
theorem rule_0b9a2e7e1cb4_30 (e : Evidence) :
    review check_0b9a2e7e1cb4_30 e = outcome check_0b9a2e7e1cb4_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b9a2e7e1cb4_30.context = .yes ∧ e.party check_0b9a2e7e1cb4_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b9a2e7e1cb4_30.action = .yes ∧ qualification check_0b9a2e7e1cb4_30 e = .yes :=
  review_iff check_0b9a2e7e1cb4_30 e
example : tests check_0b9a2e7e1cb4_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第三十一条（节选）　市药品监管部门应当与相关部门加强配合，共享信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b9a2e7e1cb4_31 : Rule :=
  ⟨"市药品监管部门", "市药品监管部门", "", "与相关部门加强配合，共享信息", .duty⟩
theorem rule_0b9a2e7e1cb4_31 (e : Evidence) :
    review check_0b9a2e7e1cb4_31 e = outcome check_0b9a2e7e1cb4_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b9a2e7e1cb4_31.context = .yes ∧ e.party check_0b9a2e7e1cb4_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b9a2e7e1cb4_31.action = .yes ∧ qualification check_0b9a2e7e1cb4_31 e = .yes :=
  review_iff check_0b9a2e7e1cb4_31 e
example : tests check_0b9a2e7e1cb4_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第三十五条（节选）　药品上市许可持有人、医疗器械注册人或者备案人和药品或者医疗器械生产企业、经营企业应当对相关关键岗位人员进行药品和医疗器械质量安全及相关法律法规培训考核。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b9a2e7e1cb4_35 : Rule :=
  ⟨"药品上市许可持有人、医疗器械注册人或者备案人和药品或者医疗器械生产企业、经营企业", "药品上市许可持有人、医疗器械注册人或者备案人和药品或者医疗器械生产企业、经营企业", "", "对相关关键岗位人员进行药品和医疗器械质量安全及相关法律法规培训考核", .duty⟩
theorem rule_0b9a2e7e1cb4_35 (e : Evidence) :
    review check_0b9a2e7e1cb4_35 e = outcome check_0b9a2e7e1cb4_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b9a2e7e1cb4_35.context = .yes ∧ e.party check_0b9a2e7e1cb4_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b9a2e7e1cb4_35.action = .yes ∧ qualification check_0b9a2e7e1cb4_35 e = .yes :=
  review_iff check_0b9a2e7e1cb4_35 e
example : tests check_0b9a2e7e1cb4_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第三十八条（节选）　本市医疗器械境内代理人应当建立进口医疗器械产品台账、留档备查，并于每年第一季度将境外医疗器械注册人或者备案人的上一年度质量管理体系运行情况的自查报告提交市药品监管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b9a2e7e1cb4_38 : Rule :=
  ⟨"本市医疗器械境内代理人", "本分句依上下文确定的适用主体", "", "建立进口医疗器械产品台账、留档备查，并于每年第一季度将境外医疗器械注册人或者备案人的上一年度质量管理体系运行情况的自查报告提交市药品监管部门", .duty⟩
theorem rule_0b9a2e7e1cb4_38 (e : Evidence) :
    review check_0b9a2e7e1cb4_38 e = outcome check_0b9a2e7e1cb4_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b9a2e7e1cb4_38.context = .yes ∧ e.party check_0b9a2e7e1cb4_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b9a2e7e1cb4_38.action = .yes ∧ qualification check_0b9a2e7e1cb4_38 e = .yes :=
  review_iff check_0b9a2e7e1cb4_38 e
example : tests check_0b9a2e7e1cb4_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第四十四条（节选）　药品监管部门在开展监督管理时，应当综合考虑产品风险、企业质量管理体系运行情况和信用状况等，优化监管方式，提高监管效率。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b9a2e7e1cb4_44 : Rule :=
  ⟨"药品监管部门在开展监督管理时，", "本分句依上下文确定的适用主体", "", "综合考虑产品风险、企业质量管理体系运行情况和信用状况等，优化监管方式，提高监管效率", .duty⟩
theorem rule_0b9a2e7e1cb4_44 (e : Evidence) :
    review check_0b9a2e7e1cb4_44 e = outcome check_0b9a2e7e1cb4_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b9a2e7e1cb4_44.context = .yes ∧ e.party check_0b9a2e7e1cb4_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b9a2e7e1cb4_44.action = .yes ∧ qualification check_0b9a2e7e1cb4_44 e = .yes :=
  review_iff check_0b9a2e7e1cb4_44 e
example : tests check_0b9a2e7e1cb4_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第四十九条（节选）　药品监管部门可以自行或者委托专业技术机构对特定品类以及创新药品和医疗器械开展质量状况评价抽检、生产质量管理体系评估，根据抽检、评估结果进行综合研判，采取相应管理措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b9a2e7e1cb4_49 : Rule :=
  ⟨"药品监管部门", "药品监管部门", "", "自行或者委托专业技术机构对特定品类以及创新药品和医疗器械开展质量状况评价抽检、生产质量管理体系评估，根据抽检、评估结果进行综合研判，采取相应管理措施", .choice⟩
theorem rule_0b9a2e7e1cb4_49 (e : Evidence) :
    review check_0b9a2e7e1cb4_49 e = outcome check_0b9a2e7e1cb4_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b9a2e7e1cb4_49.context = .yes ∧ e.party check_0b9a2e7e1cb4_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b9a2e7e1cb4_49.action = .yes ∧ qualification check_0b9a2e7e1cb4_49 e = .yes :=
  review_iff check_0b9a2e7e1cb4_49 e
example : tests check_0b9a2e7e1cb4_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第九条（节选）　街道办事处根据履行职能的需要，可以设置或者依托相关服务管理机构和平台，为社区居民提供社区事务受理、公共文化、公共卫生等公共服务，开展城市网格化管理和社会治安综合治理等工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc3d8a37042e_9 : Rule :=
  ⟨"街道办事处根据履行职能的需要，", "本分句依上下文确定的适用主体", "", "设置或者依托相关服务管理机构和平台，为社区居民提供社区事务受理、公共文化、公共卫生等公共服务，开展城市网格化管理和社会治安综合治理等工作", .choice⟩
theorem rule_bc3d8a37042e_9 (e : Evidence) :
    review check_bc3d8a37042e_9 e = outcome check_bc3d8a37042e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc3d8a37042e_9.context = .yes ∧ e.party check_bc3d8a37042e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc3d8a37042e_9.action = .yes ∧ qualification check_bc3d8a37042e_9 e = .yes :=
  review_iff check_bc3d8a37042e_9 e
example : tests check_bc3d8a37042e_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第三十八条（节选）　市交通行政管理部门应当会同轨道交通企业制定安全保护区作业方案技术审查规定，根据作业区域与作业类别的不同明确技术审查期限。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0188ff8101d_38 : Rule :=
  ⟨"市交通行政管理部门", "市交通行政管理部门", "", "会同轨道交通企业制定安全保护区作业方案技术审查规定，根据作业区域与作业类别的不同明确技术审查期限", .duty⟩
theorem rule_a0188ff8101d_38 (e : Evidence) :
    review check_a0188ff8101d_38 e = outcome check_a0188ff8101d_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0188ff8101d_38.context = .yes ∧ e.party check_a0188ff8101d_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0188ff8101d_38.action = .yes ∧ qualification check_a0188ff8101d_38 e = .yes :=
  review_iff check_a0188ff8101d_38 e
example : tests check_a0188ff8101d_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第三条（节选）　本市道路交通管理应当坚持适应超大型城市特点，与城市规划、建设相协调；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6554fedcb342_3 : Rule :=
  ⟨"本市道路交通管理", "本市道路交通管理", "", "坚持适应超大型城市特点，与城市规划、建设相协调", .duty⟩
theorem rule_6554fedcb342_3 (e : Evidence) :
    review check_6554fedcb342_3 e = outcome check_6554fedcb342_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6554fedcb342_3.context = .yes ∧ e.party check_6554fedcb342_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6554fedcb342_3.action = .yes ∧ qualification check_6554fedcb342_3 e = .yes :=
  review_iff check_6554fedcb342_3 e
example : tests check_6554fedcb342_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第七十条（节选）　公安机关、交通行政管理部门等应当加强执法指导和监督，实施执法质量考评、执法责任制和执法过错追究制度，并接受社会和公众的监督，防止和纠正道路交通执法中的违法或者不当行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6554fedcb342_70 : Rule :=
  ⟨"公安机关、交通行政管理部门等", "本分句依上下文确定的适用主体", "", "加强执法指导和监督，实施执法质量考评、执法责任制和执法过错追究制度，并接受社会和公众的监督，防止和纠正道路交通执法中的违法或者不当行为", .duty⟩
theorem rule_6554fedcb342_70 (e : Evidence) :
    review check_6554fedcb342_70 e = outcome check_6554fedcb342_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_6554fedcb342_70.context = .yes ∧ e.party check_6554fedcb342_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6554fedcb342_70.action = .yes ∧ qualification check_6554fedcb342_70 e = .yes :=
  review_iff check_6554fedcb342_70 e
example : tests check_6554fedcb342_70 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第二十二条（节选）　从事遗体捐献登记、接受工作的人员应当接受有关法律和专业知识的培训，取得相应的证书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab8a3b0368e8_22 : Rule :=
  ⟨"从事遗体捐献登记、接受工作的人员", "从事遗体捐献登记、接受工作的人员", "", "接受有关法律和专业知识的培训，取得相应的证书", .duty⟩
theorem rule_ab8a3b0368e8_22 (e : Evidence) :
    review check_ab8a3b0368e8_22 e = outcome check_ab8a3b0368e8_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab8a3b0368e8_22.context = .yes ∧ e.party check_ab8a3b0368e8_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab8a3b0368e8_22.action = .yes ∧ qualification check_ab8a3b0368e8_22 e = .yes :=
  review_iff check_ab8a3b0368e8_22 e
example : tests check_ab8a3b0368e8_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第十八条（节选）　铁路线路安全保护区内违法建设的建筑物、构筑物，当事人应当拆除；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e5067337c17_18 : Rule :=
  ⟨"铁路线路安全保护区内违法建设的建筑物、构筑物", "当事人", "", "拆除", .duty⟩
theorem rule_3e5067337c17_18 (e : Evidence) :
    review check_3e5067337c17_18 e = outcome check_3e5067337c17_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e5067337c17_18.context = .yes ∧ e.party check_3e5067337c17_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e5067337c17_18.action = .yes ∧ qualification check_3e5067337c17_18 e = .yes :=
  review_iff check_3e5067337c17_18 e
example : tests check_3e5067337c17_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第二十五条（节选）　铁路运输企业应当建立健全铁路设施设备的检查防护制度，加强对铁路设施设备的日常维护检修，确保铁路设施设备性能完好和安全运行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e5067337c17_25 : Rule :=
  ⟨"铁路运输企业", "铁路运输企业", "", "建立健全铁路设施设备的检查防护制度，加强对铁路设施设备的日常维护检修，确保铁路设施设备性能完好和安全运行", .duty⟩
theorem rule_3e5067337c17_25 (e : Evidence) :
    review check_3e5067337c17_25 e = outcome check_3e5067337c17_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e5067337c17_25.context = .yes ∧ e.party check_3e5067337c17_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e5067337c17_25.action = .yes ∧ qualification check_3e5067337c17_25 e = .yes :=
  review_iff check_3e5067337c17_25 e
example : tests check_3e5067337c17_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第三十五条（节选）　在铁路运输高峰期或者恶劣气象条件下，铁路沿线区人民政府应当加强与铁路运输企业的协调，组织公安、交通、应急等部门以及轨道交通、公共汽（电）车等公共交通运营企业，做好交通疏解工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e5067337c17_35 : Rule :=
  ⟨"在铁路运输高峰期或者恶劣气象条件下", "铁路沿线区人民政府", "", "加强与铁路运输企业的协调，组织公安、交通、应急等部门以及轨道交通、公共汽（电）车等公共交通运营企业，做好交通疏解工作", .duty⟩
theorem rule_3e5067337c17_35 (e : Evidence) :
    review check_3e5067337c17_35 e = outcome check_3e5067337c17_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e5067337c17_35.context = .yes ∧ e.party check_3e5067337c17_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e5067337c17_35.action = .yes ∧ qualification check_3e5067337c17_35 e = .yes :=
  review_iff check_3e5067337c17_35 e
example : tests check_3e5067337c17_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第四十四条（节选）　有关部门应当将毁损防汛工程设施的修复优先列入年度建设计划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80cb2a349fed_44 : Rule :=
  ⟨"有关部门", "有关部门", "", "将毁损防汛工程设施的修复优先列入年度建设计划", .duty⟩
theorem rule_80cb2a349fed_44 (e : Evidence) :
    review check_80cb2a349fed_44 e = outcome check_80cb2a349fed_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_80cb2a349fed_44.context = .yes ∧ e.party check_80cb2a349fed_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80cb2a349fed_44.action = .yes ∧ qualification check_80cb2a349fed_44 e = .yes :=
  review_iff check_80cb2a349fed_44 e
example : tests check_80cb2a349fed_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第十三条（节选）　自行车、残疾人手摇轮椅车实行自愿登记，其所有人申请登记上牌的，公安机关应当予以办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ce655c35f24_13 : Rule :=
  ⟨"自行车、残疾人手摇轮椅车实行自愿登记，其所有人申请登记上牌的", "公安机关", "", "予以办理", .duty⟩
theorem rule_6ce655c35f24_13 (e : Evidence) :
    review check_6ce655c35f24_13 e = outcome check_6ce655c35f24_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ce655c35f24_13.context = .yes ∧ e.party check_6ce655c35f24_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ce655c35f24_13.action = .yes ∧ qualification check_6ce655c35f24_13 e = .yes :=
  review_iff check_6ce655c35f24_13 e
example : tests check_6ce655c35f24_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第四十九条（节选）　本条例施行前已经登记上牌的电动自行车用于快递、外卖等网约配送活动的，其所有人应当在本条例施行之日起六个月内向公安机关申请换领专用号牌。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ce655c35f24_49 : Rule :=
  ⟨"本条例施行前已经登记上牌的电动自行车用于快递、外卖等网约配送活动的", "其所有人", "", "在本条例施行之日起六个月内向公安机关申请换领专用号牌", .duty⟩
theorem rule_6ce655c35f24_49 (e : Evidence) :
    review check_6ce655c35f24_49 e = outcome check_6ce655c35f24_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ce655c35f24_49.context = .yes ∧ e.party check_6ce655c35f24_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ce655c35f24_49.action = .yes ∧ qualification check_6ce655c35f24_49 e = .yes :=
  review_iff check_6ce655c35f24_49 e
example : tests check_6ce655c35f24_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第三十条（节选）　在中小学、幼儿园、托儿所、医院以及本市规定的其他场所内不得进行音像制品的营业性放映活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b77d9107148_30 : Rule :=
  ⟨"在中小学、幼儿园、托儿所、医院以及本市规定的其他场所内", "本分句依上下文确定的适用主体", "", "进行音像制品的营业性放映活动", .ban⟩
theorem rule_1b77d9107148_30 (e : Evidence) :
    review check_1b77d9107148_30 e = outcome check_1b77d9107148_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b77d9107148_30.context = .yes ∧ e.party check_1b77d9107148_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b77d9107148_30.action = .yes ∧ qualification check_1b77d9107148_30 e = .yes :=
  review_iff check_1b77d9107148_30 e
example : tests check_1b77d9107148_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第四十三条（节选）　各级政府未经法定程序作出的预算调整决定，本级人民代表大会、本级人大常委会或者上级政府应当责令其改变或者撤销。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b22b1f1488f_43 : Rule :=
  ⟨"各级政府未经法定程序作出的预算调整决定", "本级人民代表大会、本级人大常委会或者上级政府", "", "责令其改变或者撤销", .duty⟩
theorem rule_9b22b1f1488f_43 (e : Evidence) :
    review check_9b22b1f1488f_43 e = outcome check_9b22b1f1488f_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b22b1f1488f_43.context = .yes ∧ e.party check_9b22b1f1488f_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b22b1f1488f_43.action = .yes ∧ qualification check_9b22b1f1488f_43 e = .yes :=
  review_iff check_9b22b1f1488f_43 e
example : tests check_9b22b1f1488f_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第二十五条（节选）　网信、公安、新闻出版等有关部门应当依据各自职责开展预防未成年人网络犯罪工作，及时发现和查处相关违法犯罪行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_861079669184_25 : Rule :=
  ⟨"网信、公安、新闻出版等有关部门", "网信、公安、新闻出版等有关部门", "", "依据各自职责开展预防未成年人网络犯罪工作，及时发现和查处相关违法犯罪行为", .duty⟩
theorem rule_861079669184_25 (e : Evidence) :
    review check_861079669184_25 e = outcome check_861079669184_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_861079669184_25.context = .yes ∧ e.party check_861079669184_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_861079669184_25.action = .yes ∧ qualification check_861079669184_25 e = .yes :=
  review_iff check_861079669184_25 e
example : tests check_861079669184_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第十四条（节选）　市生态环境部门应当根据本市饮用水水源保护的需要，制定本市饮用水水源准保护区污染物排放标准和总量要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7cffcf441d6c_14 : Rule :=
  ⟨"市生态环境部门", "市生态环境部门", "", "根据本市饮用水水源保护的需要，制定本市饮用水水源准保护区污染物排放标准和总量要求", .duty⟩
theorem rule_7cffcf441d6c_14 (e : Evidence) :
    review check_7cffcf441d6c_14 e = outcome check_7cffcf441d6c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cffcf441d6c_14.context = .yes ∧ e.party check_7cffcf441d6c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cffcf441d6c_14.action = .yes ∧ qualification check_7cffcf441d6c_14 e = .yes :=
  review_iff check_7cffcf441d6c_14 e
example : tests check_7cffcf441d6c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第十七条（节选）　在饮用水水源二级保护区和准保护区内从事农业种植的，应当开展测土配方施肥，使用有机肥料和生物农药，减少使用化肥和化学农药，防止污染饮用水水源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7cffcf441d6c_17 : Rule :=
  ⟨"在饮用水水源二级保护区和准保护区内从事农业种植的，", "本分句依上下文确定的适用主体", "", "开展测土配方施肥，使用有机肥料和生物农药，减少使用化肥和化学农药，防止污染饮用水水源", .duty⟩
theorem rule_7cffcf441d6c_17 (e : Evidence) :
    review check_7cffcf441d6c_17 e = outcome check_7cffcf441d6c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cffcf441d6c_17.context = .yes ∧ e.party check_7cffcf441d6c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cffcf441d6c_17.action = .yes ∧ qualification check_7cffcf441d6c_17 e = .yes :=
  review_iff check_7cffcf441d6c_17 e
example : tests check_7cffcf441d6c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第三十六条（节选）　因工程建设等确需进行的，必须采取相应的安全保护措施，并报市或者区、县港口行政管理部门批准；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3a39d0f87f2_36 : Rule :=
  ⟨"因工程建设等确需进行的，", "本分句依上下文确定的适用主体", "", "采取相应的安全保护措施，并报市或者区、县港口行政管理部门批准", .duty⟩
theorem rule_f3a39d0f87f2_36 (e : Evidence) :
    review check_f3a39d0f87f2_36 e = outcome check_f3a39d0f87f2_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3a39d0f87f2_36.context = .yes ∧ e.party check_f3a39d0f87f2_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3a39d0f87f2_36.action = .yes ∧ qualification check_f3a39d0f87f2_36 e = .yes :=
  review_iff check_f3a39d0f87f2_36 e
example : tests check_f3a39d0f87f2_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第五十四条（节选）　本市制定的浦东新区法规和管理措施，在临港新片区的浦东新区范围内可以适用。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cfdad18b2283_54 : Rule :=
  ⟨"本市制定的浦东新区法规和管理措施，在临港新片区的浦东新区范围内", "本分句依上下文确定的适用主体", "", "适用", .choice⟩
theorem rule_cfdad18b2283_54 (e : Evidence) :
    review check_cfdad18b2283_54 e = outcome check_cfdad18b2283_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfdad18b2283_54.context = .yes ∧ e.party check_cfdad18b2283_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfdad18b2283_54.action = .yes ∧ qualification check_cfdad18b2283_54 e = .yes :=
  review_iff check_cfdad18b2283_54 e
example : tests check_cfdad18b2283_54 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
