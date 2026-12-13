import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第三十条（节选）　宗教事务、公安等部门和乡镇人民政府、街道办事处应当深入村（居）民委员会和宗教场所，了解宗教场所、宗教教职人员的服务和管理情况以及教职人员的思想状况，及时处理开展正常宗教活动存在的问题。
明示主体的整句履行义务
-/
def check_f044ec505346_30 : Rule :=
  ⟨"宗教事务、公安等部门和乡镇人民政府、街道办事处", "宗教事务、公安等部门和乡镇人民政府、街道办事处", "", "深入村（居）民委员会和宗教场所，了解宗教场所、宗教教职人员的服务和管理情况以及教职人员的思想状况，及时处理开展正常宗教活动存在的问题", .duty⟩
theorem rule_f044ec505346_30 (e : Evidence) :
    review check_f044ec505346_30 e = outcome check_f044ec505346_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f044ec505346_30.context = .yes ∧ e.party check_f044ec505346_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f044ec505346_30.action = .yes ∧ qualification check_f044ec505346_30 e = .yes :=
  review_iff check_f044ec505346_30 e
example : tests check_f044ec505346_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第十一条（节选）　市、县（区）人民政府农业农村主管部门应当对收集的农作物种质资源送交有鉴定资质的部门进行植物学类别和主要农艺性状鉴定，加强小麦、马铃薯、油菜、青稞、蚕豆、蔬菜等重点物种的鉴定评价，挖掘优异物种和优异基因。
明示主体的整句履行义务
-/
def check_edde271e7cee_11 : Rule :=
  ⟨"市、县（区）人民政府农业农村主管部门", "市、县（区）人民政府农业农村主管部门", "", "对收集的农作物种质资源送交有鉴定资质的部门进行植物学类别和主要农艺性状鉴定，加强小麦、马铃薯、油菜、青稞、蚕豆、蔬菜等重点物种的鉴定评价，挖掘优异物种和优异基因", .duty⟩
theorem rule_edde271e7cee_11 (e : Evidence) :
    review check_edde271e7cee_11 e = outcome check_edde271e7cee_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_edde271e7cee_11.context = .yes ∧ e.party check_edde271e7cee_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edde271e7cee_11.action = .yes ∧ qualification check_edde271e7cee_11 e = .yes :=
  review_iff check_edde271e7cee_11 e
example : tests check_edde271e7cee_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第十八条（节选）　市、县（区）人民政府农业农村主管部门可以通过给予政府补贴或者项目扶持等方式，将适宜当地种植的新型优良农作物品种，及时提供给当地种植户，促进特色产业发展和农民增产增收。
明示主体的整句选择办理
-/
def check_edde271e7cee_18 : Rule :=
  ⟨"市、县（区）人民政府农业农村主管部门", "市、县（区）人民政府农业农村主管部门", "", "通过给予政府补贴或者项目扶持等方式，将适宜当地种植的新型优良农作物品种，及时提供给当地种植户，促进特色产业发展和农民增产增收", .choice⟩
theorem rule_edde271e7cee_18 (e : Evidence) :
    review check_edde271e7cee_18 e = outcome check_edde271e7cee_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_edde271e7cee_18.context = .yes ∧ e.party check_edde271e7cee_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edde271e7cee_18.action = .yes ∧ qualification check_edde271e7cee_18 e = .yes :=
  review_iff check_edde271e7cee_18 e
example : tests check_edde271e7cee_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第二十三条（节选）　市、县（区）人民政府有关部门应当做好自然灾害预报预警、灾害治理等工作，避免或者减少自然灾害对农作物种质资源保护区、保护地、种质库、种质圃以及试管苗库等的损害。
明示主体的整句履行义务
-/
def check_edde271e7cee_23 : Rule :=
  ⟨"市、县（区）人民政府有关部门", "市、县（区）人民政府有关部门", "", "做好自然灾害预报预警、灾害治理等工作，避免或者减少自然灾害对农作物种质资源保护区、保护地、种质库、种质圃以及试管苗库等的损害", .duty⟩
theorem rule_edde271e7cee_23 (e : Evidence) :
    review check_edde271e7cee_23 e = outcome check_edde271e7cee_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_edde271e7cee_23.context = .yes ∧ e.party check_edde271e7cee_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edde271e7cee_23.action = .yes ∧ qualification check_edde271e7cee_23 e = .yes :=
  review_iff check_edde271e7cee_23 e
example : tests check_edde271e7cee_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
