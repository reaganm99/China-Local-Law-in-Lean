import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江门市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4920e5f2fb1
原文节选
第六条（节选）　市发展改革、教育、科技、工业和信息化、公安、自然资源、住房城乡建设、交通运输、水利、农业农村、商务、卫生健康、应急管理、市场监管、城市管理综合执法等主管部门以及海事管理机构，在各自职责范围内做好固体废物污染防治的有关工作，加强与珠海市、中山市对口部门的工作协同，遇有第五条第一款规定需工作协调会议协商研究事项的，应当及时向市生态环境主管部门报送。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2f44e37ceb2_6 : Rule :=
  ⟨"市发展改革、教育、科技、工业和信息化、公安、自然资源、住房城乡建设、交通运输、水利、农业农村、商务、卫生健康、应急管理、市场监管、城市管理综合执法等主管部门以及海事管理机构，在各自职责范围内做好固体废物污染防治的有关工作，加强与珠海市、中山市对口部门的工作协同，遇有第五条第一款规定需工作协调会议协商研究事项的，", "本分句依上下文确定的适用主体", "及时", "向市生态环境主管部门报送", .duty⟩
theorem rule_f2f44e37ceb2_6 (e : Evidence) :
    review check_f2f44e37ceb2_6 e = outcome check_f2f44e37ceb2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2f44e37ceb2_6.context = .yes ∧ e.party check_f2f44e37ceb2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2f44e37ceb2_6.action = .yes ∧ qualification check_f2f44e37ceb2_6 e = .yes :=
  review_iff check_f2f44e37ceb2_6 e
example : tests check_f2f44e37ceb2_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第三十一条（节选）　本市城市化管理区域外的建筑外立面的规划、设计、施工、改造及维护活动，参照本条例执行，市人民政府可以制定具体实施办法。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46c3ea00d35f_31 : Rule :=
  ⟨"本市城市化管理区域外的建筑外立面的规划、设计、施工、改造及维护活动，参照本条例执行", "市人民政府", "", "制定具体实施办法", .choice⟩
theorem rule_46c3ea00d35f_31 (e : Evidence) :
    review check_46c3ea00d35f_31 e = outcome check_46c3ea00d35f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_46c3ea00d35f_31.context = .yes ∧ e.party check_46c3ea00d35f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46c3ea00d35f_31.action = .yes ∧ qualification check_46c3ea00d35f_31 e = .yes :=
  review_iff check_46c3ea00d35f_31 e
example : tests check_46c3ea00d35f_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第三十条（节选）　医疗机构应当设置预约挂号、就诊、转诊、缴费、取药等绿色通道，根据实际情况设置志愿服务岗，为老年人就医提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84d14424f208_30 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "设置预约挂号、就诊、转诊、缴费、取药等绿色通道，根据实际情况设置志愿服务岗，为老年人就医提供便利", .duty⟩
theorem rule_84d14424f208_30 (e : Evidence) :
    review check_84d14424f208_30 e = outcome check_84d14424f208_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_84d14424f208_30.context = .yes ∧ e.party check_84d14424f208_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84d14424f208_30.action = .yes ∧ qualification check_84d14424f208_30 e = .yes :=
  review_iff check_84d14424f208_30 e
example : tests check_84d14424f208_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第十六条（节选）　任何单位或者个人不得刻划、涂污或者损毁海丝史迹保护标志、说明牌等设施。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a943fb54a33d_16 : Rule :=
  ⟨"任何单位或者个人", "任何单位或者个人", "", "刻划、涂污或者损毁海丝史迹保护标志、说明牌等设施", .ban⟩
theorem rule_a943fb54a33d_16 (e : Evidence) :
    review check_a943fb54a33d_16 e = outcome check_a943fb54a33d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a943fb54a33d_16.context = .yes ∧ e.party check_a943fb54a33d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a943fb54a33d_16.action = .yes ∧ qualification check_a943fb54a33d_16 e = .yes :=
  review_iff check_a943fb54a33d_16 e
example : tests check_a943fb54a33d_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
