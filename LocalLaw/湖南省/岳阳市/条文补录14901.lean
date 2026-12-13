import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第二十三条（节选）　市、县（市、区）城市管理、自然资源和规划、公安机关交通管理等主管部门应当通过信息共享、案情通报、案件移送和执法联动协作等方式加强停车管理工作。
明示主体的整句履行义务
-/
def check_32942594e3c1_23 : Rule :=
  ⟨"市、县（市、区）城市管理、自然资源和规划、公安机关交通管理等主管部门", "市、县（市、区）城市管理、自然资源和规划、公安机关交通管理等主管部门", "", "通过信息共享、案情通报、案件移送和执法联动协作等方式加强停车管理工作", .duty⟩
theorem rule_32942594e3c1_23 (e : Evidence) :
    review check_32942594e3c1_23 e = outcome check_32942594e3c1_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_32942594e3c1_23.context = .yes ∧ e.party check_32942594e3c1_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32942594e3c1_23.action = .yes ∧ qualification check_32942594e3c1_23 e = .yes :=
  review_iff check_32942594e3c1_23 e
example : tests check_32942594e3c1_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第二十五条（节选）　市、县（市、区）城市管理主管部门应当会同公安机关交通管理部门制定道路临时停车泊位编码规则，进行统一编码管理，并定期组织开展停车资源普查，将普查结果纳入停车综合管理服务系统。
明示主体的整句履行义务
-/
def check_32942594e3c1_25 : Rule :=
  ⟨"市、县（市、区）城市管理主管部门", "市、县（市、区）城市管理主管部门", "", "会同公安机关交通管理部门制定道路临时停车泊位编码规则，进行统一编码管理，并定期组织开展停车资源普查，将普查结果纳入停车综合管理服务系统", .duty⟩
theorem rule_32942594e3c1_25 (e : Evidence) :
    review check_32942594e3c1_25 e = outcome check_32942594e3c1_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_32942594e3c1_25.context = .yes ∧ e.party check_32942594e3c1_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32942594e3c1_25.action = .yes ∧ qualification check_32942594e3c1_25 e = .yes :=
  review_iff check_32942594e3c1_25 e
example : tests check_32942594e3c1_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
