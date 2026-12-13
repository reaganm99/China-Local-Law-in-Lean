import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第三十三条（节选）　市、县级人民政府应当在政策体系、设施布局、人才培养、合作机制等方面全面推进医养康养融合发展，逐步形成覆盖城乡、规模适宜、功能合理、综合连续的医养结合服务网络，为老年人提供多样化、多层次的医疗和康复服务，满足老年人健康养老服务需求。
明示主体的整句履行义务
-/
def check_0b0128ef2a8e_33 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "在政策体系、设施布局、人才培养、合作机制等方面全面推进医养康养融合发展，逐步形成覆盖城乡、规模适宜、功能合理、综合连续的医养结合服务网络，为老年人提供多样化、多层次的医疗和康复服务，满足老年人健康养老服务需求", .duty⟩
theorem rule_0b0128ef2a8e_33 (e : Evidence) :
    review check_0b0128ef2a8e_33 e = outcome check_0b0128ef2a8e_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b0128ef2a8e_33.context = .yes ∧ e.party check_0b0128ef2a8e_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b0128ef2a8e_33.action = .yes ∧ qualification check_0b0128ef2a8e_33 e = .yes :=
  review_iff check_0b0128ef2a8e_33 e
example : tests check_0b0128ef2a8e_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第三十五条（节选）　互联网信息管理部门、精神文明建设指导委员会工作机构应当会同公安、教育等主管部门和有关单位，推动网络文明建设，制定互联网文明行为规范，完善互联网信息监测管理等机制，广泛汇聚向上向善力量，加强网络空间思想引领、文化培育、道德建设、行为规范、生态治理和文明创建，推进文明办网、文明用网、文明上网。
明示主体的整句履行义务
-/
def check_1aff33edb91e_35 : Rule :=
  ⟨"互联网信息管理部门、精神文明建设指导委员会工作机构", "互联网信息管理部门、精神文明建设指导委员会工作机构", "", "会同公安、教育等主管部门和有关单位，推动网络文明建设，制定互联网文明行为规范，完善互联网信息监测管理等机制，广泛汇聚向上向善力量，加强网络空间思想引领、文化培育、道德建设、行为规范、生态治理和文明创建，推进文明办网、文明用网、文明上网", .duty⟩
theorem rule_1aff33edb91e_35 (e : Evidence) :
    review check_1aff33edb91e_35 e = outcome check_1aff33edb91e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_1aff33edb91e_35.context = .yes ∧ e.party check_1aff33edb91e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1aff33edb91e_35.action = .yes ∧ qualification check_1aff33edb91e_35 e = .yes :=
  review_iff check_1aff33edb91e_35 e
example : tests check_1aff33edb91e_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第三十条（节选）　市、县（市、区）公安机关交通管理部门应当会同市政园林、城市管理部门，根据区域交通状况、停车泊位使用率、周边车辆停放需求、停车场增设等情况，每年至少对道路临时停车泊位评估一次，并根据评估结果及时调整或者撤除。
明示主体的整句履行义务
-/
def check_ce0b4a0c23b1_30 : Rule :=
  ⟨"市、县（市、区）公安机关交通管理部门", "市、县（市、区）公安机关交通管理部门", "", "会同市政园林、城市管理部门，根据区域交通状况、停车泊位使用率、周边车辆停放需求、停车场增设等情况，每年至少对道路临时停车泊位评估一次，并根据评估结果及时调整或者撤除", .duty⟩
theorem rule_ce0b4a0c23b1_30 (e : Evidence) :
    review check_ce0b4a0c23b1_30 e = outcome check_ce0b4a0c23b1_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce0b4a0c23b1_30.context = .yes ∧ e.party check_ce0b4a0c23b1_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce0b4a0c23b1_30.action = .yes ∧ qualification check_ce0b4a0c23b1_30 e = .yes :=
  review_iff check_ce0b4a0c23b1_30 e
example : tests check_ce0b4a0c23b1_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
