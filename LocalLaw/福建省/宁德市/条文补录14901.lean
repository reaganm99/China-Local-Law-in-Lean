import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立由本级人民政府分管负责人牵头，生态环境、城市管理、住房和城乡建设、交通运输、公安、市场监督管理等部门参与的噪声污染防治工作协调联动机制，加强部门协同配合、信息共享和联合执法，共同推进本行政区域噪声污染防治工作。
明示主体的整句履行义务
-/
def check_b1ed619d3fc4_9 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "建立由本级人民政府分管负责人牵头，生态环境、城市管理、住房和城乡建设、交通运输、公安、市场监督管理等部门参与的噪声污染防治工作协调联动机制，加强部门协同配合、信息共享和联合执法，共同推进本行政区域噪声污染防治工作", .duty⟩
theorem rule_b1ed619d3fc4_9 (e : Evidence) :
    review check_b1ed619d3fc4_9 e = outcome check_b1ed619d3fc4_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1ed619d3fc4_9.context = .yes ∧ e.party check_b1ed619d3fc4_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1ed619d3fc4_9.action = .yes ∧ qualification check_b1ed619d3fc4_9 e = .yes :=
  review_iff check_b1ed619d3fc4_9 e
example : tests check_b1ed619d3fc4_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第二十二条（节选）　公安、住房和城乡建设、交通部门应当依照国家、省、市有关规定，在幼儿园周边道路设置规范的交通警示标志，施划人行横道或者设置过街天桥、地下通道，根据需要设置交通信号、减速带等设施。
明示主体的整句履行义务
-/
def check_aa29410bbfca_22 : Rule :=
  ⟨"公安、住房和城乡建设、交通部门", "公安、住房和城乡建设、交通部门", "", "依照国家、省、市有关规定，在幼儿园周边道路设置规范的交通警示标志，施划人行横道或者设置过街天桥、地下通道，根据需要设置交通信号、减速带等设施", .duty⟩
theorem rule_aa29410bbfca_22 (e : Evidence) :
    review check_aa29410bbfca_22 e = outcome check_aa29410bbfca_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa29410bbfca_22.context = .yes ∧ e.party check_aa29410bbfca_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa29410bbfca_22.action = .yes ∧ qualification check_aa29410bbfca_22 e = .yes :=
  review_iff check_aa29410bbfca_22 e
example : tests check_aa29410bbfca_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第十二条（节选）　市、相关县（区）生态环境主管部门应当会同水行政主管部门，统一规划流域水环境质量监测站（点）位置，在流域内乡（镇）交接断面设置水环境质量监测点，组织开展水环境质量监测，并定期向同级人民政府报告监测结果，监测结果适时向社会公布。
明示主体的整句履行义务
-/
def check_7d4f54d272e5_12 : Rule :=
  ⟨"市、相关县（区）生态环境主管部门", "市、相关县（区）生态环境主管部门", "", "会同水行政主管部门，统一规划流域水环境质量监测站（点）位置，在流域内乡（镇）交接断面设置水环境质量监测点，组织开展水环境质量监测，并定期向同级人民政府报告监测结果，监测结果适时向社会公布", .duty⟩
theorem rule_7d4f54d272e5_12 (e : Evidence) :
    review check_7d4f54d272e5_12 e = outcome check_7d4f54d272e5_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d4f54d272e5_12.context = .yes ∧ e.party check_7d4f54d272e5_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d4f54d272e5_12.action = .yes ∧ qualification check_7d4f54d272e5_12 e = .yes :=
  review_iff check_7d4f54d272e5_12 e
example : tests check_7d4f54d272e5_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
