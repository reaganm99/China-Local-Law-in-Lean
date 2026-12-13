import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海西蒙古族藏族自治州木里矿区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde
原文节选
第七条（节选）　天峻县人民政府及其有关部门应当按照相关突发环境事件处置应急预案，定期组织开展应急演练。
明示主体的整句履行义务
-/
def check_7316a843c8e0_7 : Rule :=
  ⟨"天峻县人民政府及其有关部门", "天峻县人民政府及其有关部门", "", "按照相关突发环境事件处置应急预案，定期组织开展应急演练", .duty⟩
theorem rule_7316a843c8e0_7 (e : Evidence) :
    review check_7316a843c8e0_7 e = outcome check_7316a843c8e0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7316a843c8e0_7.context = .yes ∧ e.party check_7316a843c8e0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7316a843c8e0_7.action = .yes ∧ qualification check_7316a843c8e0_7 e = .yes :=
  review_iff check_7316a843c8e0_7 e
example : tests check_7316a843c8e0_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第二十一条（节选）　县级以上人民政府餐厨垃圾管理主管部门应当会同相关部门制定餐厨垃圾收集、运输、处置应急预案，确保在紧急情况下或者相关单位在停业、歇业时餐厨垃圾能够正常收集、运输、处置。
明示主体的整句履行义务
-/
def check_bbb4d94bbf9f_21 : Rule :=
  ⟨"县级以上人民政府餐厨垃圾管理主管部门", "县级以上人民政府餐厨垃圾管理主管部门", "", "会同相关部门制定餐厨垃圾收集、运输、处置应急预案，确保在紧急情况下或者相关单位在停业、歇业时餐厨垃圾能够正常收集、运输、处置", .duty⟩
theorem rule_bbb4d94bbf9f_21 (e : Evidence) :
    review check_bbb4d94bbf9f_21 e = outcome check_bbb4d94bbf9f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbb4d94bbf9f_21.context = .yes ∧ e.party check_bbb4d94bbf9f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbb4d94bbf9f_21.action = .yes ∧ qualification check_bbb4d94bbf9f_21 e = .yes :=
  review_iff check_bbb4d94bbf9f_21 e
example : tests check_bbb4d94bbf9f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
