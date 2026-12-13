import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，以市场主体需求为导向，以深刻转变政府职能为核心，以市场主体获得感和社会公众满意度为评价标准，全面深化“放管服”改革，践行有事必应、无事不扰的服务理念，营造稳定、公平、透明、可预期的营商环境。
适用语境与履行义务
-/
def check_cc0a9c3d7703_3 : Rule :=
  ⟨"优化营商环境", "优化营商环境", "", "坚持市场化、法治化、国际化原则，以市场主体需求为导向，以深刻转变政府职能为核心，以市场主体获得感和社会公众满意度为评价标准，全面深化“放管服”改革，践行有事必应、无事不扰的服务理念，营造稳定、公平、透明、可预期的营商环境", .duty⟩
theorem rule_cc0a9c3d7703_3 (e : Evidence) :
    review check_cc0a9c3d7703_3 e = outcome check_cc0a9c3d7703_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc0a9c3d7703_3.context = .yes ∧ e.party check_cc0a9c3d7703_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc0a9c3d7703_3.action = .yes ∧ qualification check_cc0a9c3d7703_3 e = .yes :=
  review_iff check_cc0a9c3d7703_3 e
example : tests check_cc0a9c3d7703_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第二十五条（节选）　在重点管理区饲养犬只的，养犬人应当缴纳养犬管理服务费。
适用语境与履行义务
-/
def check_f99258281e6d_25 : Rule :=
  ⟨"在重点管理区饲养犬只的", "养犬人", "", "缴纳养犬管理服务费", .duty⟩
theorem rule_f99258281e6d_25 (e : Evidence) :
    review check_f99258281e6d_25 e = outcome check_f99258281e6d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f99258281e6d_25.context = .yes ∧ e.party check_f99258281e6d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f99258281e6d_25.action = .yes ∧ qualification check_f99258281e6d_25 e = .yes :=
  review_iff check_f99258281e6d_25 e
example : tests check_f99258281e6d_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第二十六条（节选）　一般管理区内个人养犬的，每户不得超过两只。
适用语境与禁止行为
-/
def check_f99258281e6d_26 : Rule :=
  ⟨"一般管理区内个人养犬的", "每户", "", "超过两只", .ban⟩
theorem rule_f99258281e6d_26 (e : Evidence) :
    review check_f99258281e6d_26 e = outcome check_f99258281e6d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_f99258281e6d_26.context = .yes ∧ e.party check_f99258281e6d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f99258281e6d_26.action = .yes ∧ qualification check_f99258281e6d_26 e = .yes :=
  review_iff check_f99258281e6d_26 e
example : tests check_f99258281e6d_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第十九条（节选）　由市人民政府提请审议的法规案，有关专门委员会、常务委员会法制工作机构可以提前介入，参与调研和论证，提出意见和建议，听取有关情况汇报，督促起草工作按期完成。
适用语境与选择办理
-/
def check_9c707c404940_19 : Rule :=
  ⟨"由市人民政府提请审议的法规案", "有关专门委员会、常务委员会法制工作机构", "", "提前介入，参与调研和论证，提出意见和建议，听取有关情况汇报，督促起草工作按期完成", .choice⟩
theorem rule_9c707c404940_19 (e : Evidence) :
    review check_9c707c404940_19 e = outcome check_9c707c404940_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c707c404940_19.context = .yes ∧ e.party check_9c707c404940_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c707c404940_19.action = .yes ∧ qualification check_9c707c404940_19 e = .yes :=
  review_iff check_9c707c404940_19 e
example : tests check_9c707c404940_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第三十四条（节选）　因节约土地和功能需要等原因，经市、县（市）人民政府批准，可以结合规划道路、河道、绿地等用地，安排小型市政和公共配套设施建设。
适用语境与选择办理
-/
def check_c9f8eb2faa87_34 : Rule :=
  ⟨"因节约土地和功能需要等原因，经市、县（市）人民政府批准", "因节约土地和功能需要等原因，经市、县（市）人民政府批准", "", "结合规划道路、河道、绿地等用地，安排小型市政和公共配套设施建设", .choice⟩
theorem rule_c9f8eb2faa87_34 (e : Evidence) :
    review check_c9f8eb2faa87_34 e = outcome check_c9f8eb2faa87_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9f8eb2faa87_34.context = .yes ∧ e.party check_c9f8eb2faa87_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9f8eb2faa87_34.action = .yes ∧ qualification check_c9f8eb2faa87_34 e = .yes :=
  review_iff check_c9f8eb2faa87_34 e
example : tests check_c9f8eb2faa87_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第三十条（节选）　已建设地下综合管廊的区域，该区域内的所有管线应当入廊。
适用语境与履行义务
-/
def check_8483990dde02_30 : Rule :=
  ⟨"已建设地下综合管廊的区域", "该区域内的所有管线", "", "入廊", .duty⟩
theorem rule_8483990dde02_30 (e : Evidence) :
    review check_8483990dde02_30 e = outcome check_8483990dde02_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_8483990dde02_30.context = .yes ∧ e.party check_8483990dde02_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8483990dde02_30.action = .yes ∧ qualification check_8483990dde02_30 e = .yes :=
  review_iff check_8483990dde02_30 e
example : tests check_8483990dde02_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第二十四条（节选）　正定古城保护范围内的建设项目，建设单位应当事先报请文物行政主管部门组织专业机构进行考古调查、勘探、发掘。
适用语境与履行义务
-/
def check_705e708effef_24 : Rule :=
  ⟨"正定古城保护范围内的建设项目", "建设单位", "", "事先报请文物行政主管部门组织专业机构进行考古调查、勘探、发掘", .duty⟩
theorem rule_705e708effef_24 (e : Evidence) :
    review check_705e708effef_24 e = outcome check_705e708effef_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_705e708effef_24.context = .yes ∧ e.party check_705e708effef_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_705e708effef_24.action = .yes ∧ qualification check_705e708effef_24 e = .yes :=
  review_iff check_705e708effef_24 e
example : tests check_705e708effef_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第十七条（节选）　市、县级人民政府及其市场监督管理等部门应当鼓励和支持自然人、法人或者非法人组织进行集成电路布图设计研发，申请集成电路布图设计专有权登记。
适用语境与履行义务
-/
def check_5e48f562cb68_17 : Rule :=
  ⟨"市、县级人民政府及其市场监督管理等部门", "市、县级人民政府及其市场监督管理等部门", "", "鼓励和支持自然人、法人或者非法人组织进行集成电路布图设计研发，申请集成电路布图设计专有权登记", .duty⟩
theorem rule_5e48f562cb68_17 (e : Evidence) :
    review check_5e48f562cb68_17 e = outcome check_5e48f562cb68_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e48f562cb68_17.context = .yes ∧ e.party check_5e48f562cb68_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e48f562cb68_17.action = .yes ∧ qualification check_5e48f562cb68_17 e = .yes :=
  review_iff check_5e48f562cb68_17 e
example : tests check_5e48f562cb68_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第二十二条（节选）　建筑所有权人或者受托管理人不得损坏或者擅自拆改与建筑绿色性能相关的设施设备，确保绿色建筑运营良好。
适用语境与禁止行为
-/
def check_28825b784aff_22 : Rule :=
  ⟨"建筑所有权人或者受托管理人", "建筑所有权人或者受托管理人", "", "损坏或者擅自拆改与建筑绿色性能相关的设施设备，确保绿色建筑运营良好", .ban⟩
theorem rule_28825b784aff_22 (e : Evidence) :
    review check_28825b784aff_22 e = outcome check_28825b784aff_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_28825b784aff_22.context = .yes ∧ e.party check_28825b784aff_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28825b784aff_22.action = .yes ∧ qualification check_28825b784aff_22 e = .yes :=
  review_iff check_28825b784aff_22 e
example : tests check_28825b784aff_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
