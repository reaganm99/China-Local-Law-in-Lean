import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第四十一条（节选）　人民法院、人民检察院和公安机关应当依法办理涉企案件，及时依法处置侵害市场主体人身安全、财产安全的违法行为，依法平等保护市场主体合法权益。
明示主体的整句履行义务
-/
def check_23826127f011_41 : Rule :=
  ⟨"人民法院、人民检察院和公安机关", "人民法院、人民检察院和公安机关", "", "依法办理涉企案件，及时依法处置侵害市场主体人身安全、财产安全的违法行为，依法平等保护市场主体合法权益", .duty⟩
theorem rule_23826127f011_41 (e : Evidence) :
    review check_23826127f011_41 e = outcome check_23826127f011_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_23826127f011_41.context = .yes ∧ e.party check_23826127f011_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23826127f011_41.action = .yes ∧ qualification check_23826127f011_41 e = .yes :=
  review_iff check_23826127f011_41 e
example : tests check_23826127f011_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第五十一条（节选）　体育主管部门应当会同有关部门，对游泳、滑雪、潜水、攀岩等高危险性体育项目经营活动加强监督管理。
明示主体的整句履行义务
-/
def check_0bd4a23a317b_51 : Rule :=
  ⟨"体育主管部门", "体育主管部门", "", "会同有关部门，对游泳、滑雪、潜水、攀岩等高危险性体育项目经营活动加强监督管理", .duty⟩
theorem rule_0bd4a23a317b_51 (e : Evidence) :
    review check_0bd4a23a317b_51 e = outcome check_0bd4a23a317b_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bd4a23a317b_51.context = .yes ∧ e.party check_0bd4a23a317b_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bd4a23a317b_51.action = .yes ∧ qualification check_0bd4a23a317b_51 e = .yes :=
  review_iff check_0bd4a23a317b_51 e
example : tests check_0bd4a23a317b_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第二十二条（节选）　城市供水专业经营单位应当保障灭火救援用水，灭火救援用水费用由当地人民政府给予补偿。
明示主体的整句履行义务
-/
def check_b2664fadfd5f_22 : Rule :=
  ⟨"城市供水专业经营单位", "城市供水专业经营单位", "", "保障灭火救援用水，灭火救援用水费用由当地人民政府给予补偿", .duty⟩
theorem rule_b2664fadfd5f_22 (e : Evidence) :
    review check_b2664fadfd5f_22 e = outcome check_b2664fadfd5f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2664fadfd5f_22.context = .yes ∧ e.party check_b2664fadfd5f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2664fadfd5f_22.action = .yes ∧ qualification check_b2664fadfd5f_22 e = .yes :=
  review_iff check_b2664fadfd5f_22 e
example : tests check_b2664fadfd5f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第三十三条（节选）　卫生健康主管部门、医疗卫生机构应当将文明行医纳入医疗管理工作规范，加强医护人员职业道德建设，进一步优化服务流程，改善医疗服务，引导文明就医，维护公平有序就医环境。
明示主体的整句履行义务
-/
def check_e77ecc27275b_33 : Rule :=
  ⟨"卫生健康主管部门、医疗卫生机构", "卫生健康主管部门、医疗卫生机构", "", "将文明行医纳入医疗管理工作规范，加强医护人员职业道德建设，进一步优化服务流程，改善医疗服务，引导文明就医，维护公平有序就医环境", .duty⟩
theorem rule_e77ecc27275b_33 (e : Evidence) :
    review check_e77ecc27275b_33 e = outcome check_e77ecc27275b_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_e77ecc27275b_33.context = .yes ∧ e.party check_e77ecc27275b_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e77ecc27275b_33.action = .yes ∧ qualification check_e77ecc27275b_33 e = .yes :=
  review_iff check_e77ecc27275b_33 e
example : tests check_e77ecc27275b_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
