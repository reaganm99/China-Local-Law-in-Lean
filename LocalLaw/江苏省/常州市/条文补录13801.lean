import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第三十九条（节选）　市、县级市（区）人民政府及其有关部门应当将碳达峰碳中和纳入经济社会发展全局，建立健全绿色低碳发展机制，结合碳排放预算编制各类产业规划，推动产业结构绿色低碳转型。
适用语境与履行义务
-/
def check_1b1079f1390b_39 : Rule :=
  ⟨"市、县级市（区）人民政府及其有关部门", "市、县级市（区）人民政府及其有关部门", "", "将碳达峰碳中和纳入经济社会发展全局，建立健全绿色低碳发展机制，结合碳排放预算编制各类产业规划，推动产业结构绿色低碳转型", .duty⟩
theorem rule_1b1079f1390b_39 (e : Evidence) :
    review check_1b1079f1390b_39 e = outcome check_1b1079f1390b_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b1079f1390b_39.context = .yes ∧ e.party check_1b1079f1390b_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b1079f1390b_39.action = .yes ∧ qualification check_1b1079f1390b_39 e = .yes :=
  review_iff check_1b1079f1390b_39 e
example : tests check_1b1079f1390b_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第三十条（节选）　企业应当依法落实网络和数据安全主体责任。
适用语境与履行义务
-/
def check_d736eb92c986_30 : Rule :=
  ⟨"企业", "企业", "", "依法落实网络和数据安全主体责任", .duty⟩
theorem rule_d736eb92c986_30 (e : Evidence) :
    review check_d736eb92c986_30 e = outcome check_d736eb92c986_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d736eb92c986_30.context = .yes ∧ e.party check_d736eb92c986_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d736eb92c986_30.action = .yes ∧ qualification check_d736eb92c986_30 e = .yes :=
  review_iff check_d736eb92c986_30 e
example : tests check_d736eb92c986_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第五条（节选）　发展改革部门应当统筹推进儿童友好城市建设，推动将儿童友好城市建设纳入相关发展规划和计划，将儿童优先理念融入相关政策制定、项目审批与核准。
适用语境与履行义务
-/
def check_d3c245e3de8e_5 : Rule :=
  ⟨"发展改革部门", "发展改革部门", "", "统筹推进儿童友好城市建设，推动将儿童友好城市建设纳入相关发展规划和计划，将儿童优先理念融入相关政策制定、项目审批与核准", .duty⟩
theorem rule_d3c245e3de8e_5 (e : Evidence) :
    review check_d3c245e3de8e_5 e = outcome check_d3c245e3de8e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3c245e3de8e_5.context = .yes ∧ e.party check_d3c245e3de8e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3c245e3de8e_5.action = .yes ∧ qualification check_d3c245e3de8e_5 e = .yes :=
  review_iff check_d3c245e3de8e_5 e
example : tests check_d3c245e3de8e_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第十七条（节选）　电梯所有权人应当依法承担电梯安全运行的相应义务，并按照本条例的规定，明确电梯使用单位。
适用语境与履行义务
-/
def check_31a59af7b458_17 : Rule :=
  ⟨"电梯所有权人", "电梯所有权人", "", "依法承担电梯安全运行的相应义务，并按照本条例的规定，明确电梯使用单位", .duty⟩
theorem rule_31a59af7b458_17 (e : Evidence) :
    review check_31a59af7b458_17 e = outcome check_31a59af7b458_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_31a59af7b458_17.context = .yes ∧ e.party check_31a59af7b458_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31a59af7b458_17.action = .yes ∧ qualification check_31a59af7b458_17 e = .yes :=
  review_iff check_31a59af7b458_17 e
example : tests check_31a59af7b458_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第四十一条（节选）　广播、电视、报刊、网络等媒体单位应当配合有关部门、轨道交通经营单位开展轨道交通安全教育和宣传。
适用语境与履行义务
-/
def check_29712bb6cde3_41 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体单位", "广播、电视、报刊、网络等媒体单位", "", "配合有关部门、轨道交通经营单位开展轨道交通安全教育和宣传", .duty⟩
theorem rule_29712bb6cde3_41 (e : Evidence) :
    review check_29712bb6cde3_41 e = outcome check_29712bb6cde3_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_29712bb6cde3_41.context = .yes ∧ e.party check_29712bb6cde3_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29712bb6cde3_41.action = .yes ∧ qualification check_29712bb6cde3_41 e = .yes :=
  review_iff check_29712bb6cde3_41 e
example : tests check_29712bb6cde3_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第五十一条（节选）　乘客冒用他人优惠乘车凭证，持伪造、变造的乘车凭证乘车或者有其他故意逃票行为三次以上的，轨道交通经营单位应当将有关信息依法报送市公共信用信息系统。
适用语境与履行义务
-/
def check_29712bb6cde3_51 : Rule :=
  ⟨"乘客冒用他人优惠乘车凭证，持伪造、变造的乘车凭证乘车或者有其他故意逃票行为三次以上的", "轨道交通经营单位", "", "将有关信息依法报送市公共信用信息系统", .duty⟩
theorem rule_29712bb6cde3_51 (e : Evidence) :
    review check_29712bb6cde3_51 e = outcome check_29712bb6cde3_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_29712bb6cde3_51.context = .yes ∧ e.party check_29712bb6cde3_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29712bb6cde3_51.action = .yes ∧ qualification check_29712bb6cde3_51 e = .yes :=
  review_iff check_29712bb6cde3_51 e
example : tests check_29712bb6cde3_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第九条（节选）　在城市道路沿线建设大型建筑以及其他重大建设项目，在地块划拨或者出让时，政府有关部门应当在拟定选址意见书或者拟定规划条件之前编制交通影响评价报告。
适用语境与履行义务
-/
def check_924585373bff_9 : Rule :=
  ⟨"在城市道路沿线建设大型建筑以及其他重大建设项目，在地块划拨或者出让时", "政府有关部门", "", "在拟定选址意见书或者拟定规划条件之前编制交通影响评价报告", .duty⟩
theorem rule_924585373bff_9 (e : Evidence) :
    review check_924585373bff_9 e = outcome check_924585373bff_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_924585373bff_9.context = .yes ∧ e.party check_924585373bff_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_924585373bff_9.action = .yes ∧ qualification check_924585373bff_9 e = .yes :=
  review_iff check_924585373bff_9 e
example : tests check_924585373bff_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
