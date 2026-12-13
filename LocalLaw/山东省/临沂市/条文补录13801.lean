import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第五十五条（节选）　人民法院、人民检察院应当坚持各类市场主体法律地位平等、权利保护平等和发展机会平等的原则，严格依法公开公正高效做好审判、检察和执行工作，保护市场主体合法权益。
适用语境与履行义务
-/
def check_4042fff46363_55 : Rule :=
  ⟨"人民法院、人民检察院", "人民法院、人民检察院", "", "坚持各类市场主体法律地位平等、权利保护平等和发展机会平等的原则，严格依法公开公正高效做好审判、检察和执行工作，保护市场主体合法权益", .duty⟩
theorem rule_4042fff46363_55 (e : Evidence) :
    review check_4042fff46363_55 e = outcome check_4042fff46363_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_4042fff46363_55.context = .yes ∧ e.party check_4042fff46363_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4042fff46363_55.action = .yes ∧ qualification check_4042fff46363_55 e = .yes :=
  review_iff check_4042fff46363_55 e
example : tests check_4042fff46363_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第五条（节选）　共产主义青年团、妇女联合会、残疾人联合会、红十字会、计划生育协会等群团组织应当积极参与健康乡村有关工作。
适用语境与履行义务
-/
def check_a2182ab675fe_5 : Rule :=
  ⟨"共产主义青年团、妇女联合会、残疾人联合会、红十字会、计划生育协会等群团组织", "共产主义青年团、妇女联合会、残疾人联合会、红十字会、计划生育协会等群团组织", "", "积极参与健康乡村有关工作", .duty⟩
theorem rule_a2182ab675fe_5 (e : Evidence) :
    review check_a2182ab675fe_5 e = outcome check_a2182ab675fe_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2182ab675fe_5.context = .yes ∧ e.party check_a2182ab675fe_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2182ab675fe_5.action = .yes ∧ qualification check_a2182ab675fe_5 e = .yes :=
  review_iff check_a2182ab675fe_5 e
example : tests check_a2182ab675fe_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沂市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195132367fe1e5b
原文节选
第十二条（节选）　人民法院应当采取措施，方便预付卡消费者提起诉讼，依法受理符合起诉条件的消费者权益争议，并及时审理。
适用语境与履行义务
-/
def check_dc396c7c52fb_12 : Rule :=
  ⟨"人民法院", "人民法院", "", "采取措施，方便预付卡消费者提起诉讼，依法受理符合起诉条件的消费者权益争议，并及时审理", .duty⟩
theorem rule_dc396c7c52fb_12 (e : Evidence) :
    review check_dc396c7c52fb_12 e = outcome check_dc396c7c52fb_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc396c7c52fb_12.context = .yes ∧ e.party check_dc396c7c52fb_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc396c7c52fb_12.action = .yes ∧ qualification check_dc396c7c52fb_12 e = .yes :=
  review_iff check_dc396c7c52fb_12 e
example : tests check_dc396c7c52fb_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第四十八条（节选）　建筑物、构筑物的所有权人或者使用权人不得擅自改变建设工程规划许可证规定的使用性质。
限定方式与禁止行为
-/
def check_d85671a16a8c_48 : Rule :=
  ⟨"建筑物、构筑物的所有权人或者使用权人", "建筑物、构筑物的所有权人或者使用权人", "擅自", "改变建设工程规划许可证规定的使用性质", .ban⟩
theorem rule_d85671a16a8c_48 (e : Evidence) :
    review check_d85671a16a8c_48 e = outcome check_d85671a16a8c_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_d85671a16a8c_48.context = .yes ∧ e.party check_d85671a16a8c_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d85671a16a8c_48.action = .yes ∧ qualification check_d85671a16a8c_48 e = .yes :=
  review_iff check_d85671a16a8c_48 e
example : tests check_d85671a16a8c_48 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第二十一条（节选）　非机动车应当在划定的停放区域内有序停放。
适用语境与履行义务
-/
def check_0321c164980a_21 : Rule :=
  ⟨"非机动车", "非机动车", "", "在划定的停放区域内有序停放", .duty⟩
theorem rule_0321c164980a_21 (e : Evidence) :
    review check_0321c164980a_21 e = outcome check_0321c164980a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0321c164980a_21.context = .yes ∧ e.party check_0321c164980a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0321c164980a_21.action = .yes ∧ qualification check_0321c164980a_21 e = .yes :=
  review_iff check_0321c164980a_21 e
example : tests check_0321c164980a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第十八条（节选）　市、县（区）人民政府农业农村、林业、自然资源和规划等部门应当深化农村产权制度改革，完善确权登记颁证、价值评估、流转交易、资产处置等配套机制，畅通涉农资产融资渠道。
适用语境与履行义务
-/
def check_3fefb085defd_18 : Rule :=
  ⟨"市、县（区）人民政府农业农村、林业、自然资源和规划等部门", "市、县（区）人民政府农业农村、林业、自然资源和规划等部门", "", "深化农村产权制度改革，完善确权登记颁证、价值评估、流转交易、资产处置等配套机制，畅通涉农资产融资渠道", .duty⟩
theorem rule_3fefb085defd_18 (e : Evidence) :
    review check_3fefb085defd_18 e = outcome check_3fefb085defd_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fefb085defd_18.context = .yes ∧ e.party check_3fefb085defd_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fefb085defd_18.action = .yes ∧ qualification check_3fefb085defd_18 e = .yes :=
  review_iff check_3fefb085defd_18 e
example : tests check_3fefb085defd_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第十六条（节选）　电梯使用单位不明确的，由电梯所在地乡镇人民政府、街道办事处协调电梯所有权人确定，市场监督管理部门应当给予指导。
适用语境与履行义务
-/
def check_43edd8188fe4_16 : Rule :=
  ⟨"电梯使用单位不明确的，由电梯所在地乡镇人民政府、街道办事处协调电梯所有权人确定", "市场监督管理部门", "", "给予指导", .duty⟩
theorem rule_43edd8188fe4_16 (e : Evidence) :
    review check_43edd8188fe4_16 e = outcome check_43edd8188fe4_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_43edd8188fe4_16.context = .yes ∧ e.party check_43edd8188fe4_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43edd8188fe4_16.action = .yes ∧ qualification check_43edd8188fe4_16 e = .yes :=
  review_iff check_43edd8188fe4_16 e
example : tests check_43edd8188fe4_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
