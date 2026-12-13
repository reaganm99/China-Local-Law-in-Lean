import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第十二条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ff67212623f_12 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_3ff67212623f_12 (e : Evidence) :
    review check_3ff67212623f_12 e = outcome check_3ff67212623f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ff67212623f_12.context = .yes ∧ e.party check_3ff67212623f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ff67212623f_12.action = .yes ∧ qualification check_3ff67212623f_12 e = .yes :=
  review_iff check_3ff67212623f_12 e
example : tests check_3ff67212623f_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第五条（节选）　传统村落规划范围内的传统建（构）筑物所有权人应当按照本条例规定承担传统建（构）筑物的保护责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2db3588535e_5 : Rule :=
  ⟨"传统村落规划范围内的传统建（构）筑物所有权人", "传统村落规划范围内的传统建（构）筑物所有权人", "", "按照本条例规定承担传统建（构）筑物的保护责任", .duty⟩
theorem rule_d2db3588535e_5 (e : Evidence) :
    review check_d2db3588535e_5 e = outcome check_d2db3588535e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2db3588535e_5.context = .yes ∧ e.party check_d2db3588535e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2db3588535e_5.action = .yes ∧ qualification check_d2db3588535e_5 e = .yes :=
  review_iff check_d2db3588535e_5 e
example : tests check_d2db3588535e_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第二十五条（节选）　新建、改建、扩建、翻建、移建、拆除建（构）筑物，对建（构）筑物外部进行修缮、装饰，设置标识、大型广告等活动应当按照相关规定报送县级人民政府有关主管部门批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2db3588535e_25 : Rule :=
  ⟨"新建、改建、扩建、翻建、移建、拆除建（构）筑物，对建（构）筑物外部进行修缮、装饰", "设置标识、大型广告等活动", "", "按照相关规定报送县级人民政府有关主管部门批准", .duty⟩
theorem rule_d2db3588535e_25 (e : Evidence) :
    review check_d2db3588535e_25 e = outcome check_d2db3588535e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2db3588535e_25.context = .yes ∧ e.party check_d2db3588535e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2db3588535e_25.action = .yes ∧ qualification check_d2db3588535e_25 e = .yes :=
  review_iff check_d2db3588535e_25 e
example : tests check_d2db3588535e_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第十条（节选）　新建的规模居住区、机场、火车站、港口码头、汽车客运站、商业中心、学校、医院、大型公共活动场所等建设项目，应当按照城市规划和土地利用总体规划配套规划建设城市公共汽车客运设施，并与建设项目主体工程同步交付使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a1349aab887a_10 : Rule :=
  ⟨"新建的规模居住区、机场、火车站、港口码头、汽车客运站、商业中心、学校、医院、大型公共活动场所等建设项目，", "本分句依上下文确定的适用主体", "", "按照城市规划和土地利用总体规划配套规划建设城市公共汽车客运设施，并与建设项目主体工程同步交付使用", .duty⟩
theorem rule_a1349aab887a_10 (e : Evidence) :
    review check_a1349aab887a_10 e = outcome check_a1349aab887a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1349aab887a_10.context = .yes ∧ e.party check_a1349aab887a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1349aab887a_10.action = .yes ∧ qualification check_a1349aab887a_10 e = .yes :=
  review_iff check_a1349aab887a_10 e
example : tests check_a1349aab887a_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第二十六条（节选）　城市公共汽车客运发生突发事件，市、县级人民政府应当启动城市公共汽车客运突发事件应急预案，及时处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a1349aab887a_26 : Rule :=
  ⟨"城市公共汽车客运发生突发事件", "市、县级人民政府", "", "启动城市公共汽车客运突发事件应急预案，及时处置", .duty⟩
theorem rule_a1349aab887a_26 (e : Evidence) :
    review check_a1349aab887a_26 e = outcome check_a1349aab887a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1349aab887a_26.context = .yes ∧ e.party check_a1349aab887a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1349aab887a_26.action = .yes ∧ qualification check_a1349aab887a_26 e = .yes :=
  review_iff check_a1349aab887a_26 e
example : tests check_a1349aab887a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第二十七条（节选）　城市公共汽车客运发生安全事故，市、县级人民政府及交通运输、公安、安全监管等部门应当及时处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a1349aab887a_27 : Rule :=
  ⟨"城市公共汽车客运发生安全事故", "市、县级人民政府及交通运输、公安、安全监管等部门", "", "及时处置", .duty⟩
theorem rule_a1349aab887a_27 (e : Evidence) :
    review check_a1349aab887a_27 e = outcome check_a1349aab887a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1349aab887a_27.context = .yes ∧ e.party check_a1349aab887a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1349aab887a_27.action = .yes ∧ qualification check_a1349aab887a_27 e = .yes :=
  review_iff check_a1349aab887a_27 e
example : tests check_a1349aab887a_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第三十一条（节选）　单位或者个人以违法建（构）筑物作为生产、经营场所，申请办理相关证照、登记或者备案手续的，公安、文体旅游、应急管理、市场监督管理、税务等部门（单位）不得为其办理。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ac9d1651f08_31 : Rule :=
  ⟨"单位或者个人以违法建（构）筑物作为生产、经营场所，申请办理相关证照、登记或者备案手续的，公安、文体旅游、应急管理、市场监督管理、税务等部门（单位）", "本分句依上下文确定的适用主体", "", "为其办理", .ban⟩
theorem rule_6ac9d1651f08_31 (e : Evidence) :
    review check_6ac9d1651f08_31 e = outcome check_6ac9d1651f08_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ac9d1651f08_31.context = .yes ∧ e.party check_6ac9d1651f08_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ac9d1651f08_31.action = .yes ∧ qualification check_6ac9d1651f08_31 e = .yes :=
  review_iff check_6ac9d1651f08_31 e
example : tests check_6ac9d1651f08_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第十三条（节选）　新设或者调整集中式饮用水水源取水口，应当同步开展保护区的划定或者调整工作，并按照规定的程序和权限报批，批准后方能供水。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2e4ec1da35e5_13 : Rule :=
  ⟨"新设或者调整集中式饮用水水源取水口，", "本分句依上下文确定的适用主体", "同步", "开展保护区的划定或者调整工作，并按照规定的程序和权限报批，批准后方能供水", .duty⟩
theorem rule_2e4ec1da35e5_13 (e : Evidence) :
    review check_2e4ec1da35e5_13 e = outcome check_2e4ec1da35e5_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e4ec1da35e5_13.context = .yes ∧ e.party check_2e4ec1da35e5_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e4ec1da35e5_13.action = .yes ∧ qualification check_2e4ec1da35e5_13 e = .yes :=
  review_iff check_2e4ec1da35e5_13 e
example : tests check_2e4ec1da35e5_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
