import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第二十七条（节选）　智能网联汽车在道路测试、示范应用、示范运营期间发生交通事故，应当按照道路交通安全法律法规确定当事人的责任，并依照有关法律法规及司法解释确定损害赔偿责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_682d85304e29_27 : Rule :=
  ⟨"智能网联汽车在道路测试、示范应用、示范运营期间发生交通事故，", "本分句依上下文确定的适用主体", "", "按照道路交通安全法律法规确定当事人的责任，并依照有关法律法规及司法解释确定损害赔偿责任", .duty⟩
theorem rule_682d85304e29_27 (e : Evidence) :
    review check_682d85304e29_27 e = outcome check_682d85304e29_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_682d85304e29_27.context = .yes ∧ e.party check_682d85304e29_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_682d85304e29_27.action = .yes ∧ qualification check_682d85304e29_27 e = .yes :=
  review_iff check_682d85304e29_27 e
example : tests check_682d85304e29_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第二十条（节选）　饮用水水源地、集中式供水场所、医疗卫生机构、学校、宾馆、饭店、单位食堂、公园等人员聚集场所，粮库、食品生产经营场所、农贸市场、建筑物管线、废品收购站、公共厕所、市政管井、下水道系统、垃圾中转站、垃圾处理场等容易招致或者孳生病媒生物场所的管理者，应当建立健全病媒生物预防控制制度，设置病媒生物防治设施，配备专人负责病媒生物预防控制工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ae52e018cc5_20 : Rule :=
  ⟨"饮用水水源地、集中式供水场所、医疗卫生机构、学校、宾馆、饭店、单位食堂、公园等人员聚集场所，粮库、食品生产经营场所、农贸市场、建筑物管线、废品收购站、公共厕所、市政管井、下水道系统、垃圾中转站、垃圾处理场等容易招致或者孳生病媒生物场所的管理者，", "本分句依上下文确定的适用主体", "", "建立健全病媒生物预防控制制度，设置病媒生物防治设施，配备专人负责病媒生物预防控制工作", .duty⟩
theorem rule_3ae52e018cc5_20 (e : Evidence) :
    review check_3ae52e018cc5_20 e = outcome check_3ae52e018cc5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ae52e018cc5_20.context = .yes ∧ e.party check_3ae52e018cc5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ae52e018cc5_20.action = .yes ∧ qualification check_3ae52e018cc5_20 e = .yes :=
  review_iff check_3ae52e018cc5_20 e
example : tests check_3ae52e018cc5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第九条（节选）　公安机关交通管理部门可以根据重污染天气应急需要，对机动车采取限制区域、限制时间行驶的交通管理措施，具体办法由市人民政府制定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aaa2613985c0_9 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "根据重污染天气应急需要，对机动车采取限制区域、限制时间行驶的交通管理措施，具体办法由市人民政府制定", .choice⟩
theorem rule_aaa2613985c0_9 (e : Evidence) :
    review check_aaa2613985c0_9 e = outcome check_aaa2613985c0_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_aaa2613985c0_9.context = .yes ∧ e.party check_aaa2613985c0_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aaa2613985c0_9.action = .yes ∧ qualification check_aaa2613985c0_9 e = .yes :=
  review_iff check_aaa2613985c0_9 e
example : tests check_aaa2613985c0_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第十七条（节选）　厂矿、医院、学校、商场、车站等行人、车辆通行密集区域的相关单位，应当配合公安机关交通管理部门做好道路交通安全管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aaa2613985c0_17 : Rule :=
  ⟨"厂矿、医院、学校、商场、车站等行人、车辆通行密集区域的相关单位，", "本分句依上下文确定的适用主体", "", "配合公安机关交通管理部门做好道路交通安全管理工作", .duty⟩
theorem rule_aaa2613985c0_17 (e : Evidence) :
    review check_aaa2613985c0_17 e = outcome check_aaa2613985c0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_aaa2613985c0_17.context = .yes ∧ e.party check_aaa2613985c0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aaa2613985c0_17.action = .yes ∧ qualification check_aaa2613985c0_17 e = .yes :=
  review_iff check_aaa2613985c0_17 e
example : tests check_aaa2613985c0_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第十七条（节选）　供热管网及其附属设施安全保护距离内，热源企业或者供热企业应当设置明显标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_574e8e95fe28_17 : Rule :=
  ⟨"供热管网及其附属设施安全保护距离内", "热源企业或者供热企业", "", "设置明显标志", .duty⟩
theorem rule_574e8e95fe28_17 (e : Evidence) :
    review check_574e8e95fe28_17 e = outcome check_574e8e95fe28_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_574e8e95fe28_17.context = .yes ∧ e.party check_574e8e95fe28_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_574e8e95fe28_17.action = .yes ∧ qualification check_574e8e95fe28_17 e = .yes :=
  review_iff check_574e8e95fe28_17 e
example : tests check_574e8e95fe28_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
