import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第三十条（节选）　民政部门、公安机关应当加强对生活无着的流浪乞讨人员的管理，并提供必要救助，依法治理强迫推销、强行索要行为或者假借各种名义收取财物等行为。
明示主体的整句履行义务
-/
def check_04fb399c6b68_30 : Rule :=
  ⟨"民政部门、公安机关", "民政部门、公安机关", "", "加强对生活无着的流浪乞讨人员的管理，并提供必要救助，依法治理强迫推销、强行索要行为或者假借各种名义收取财物等行为", .duty⟩
theorem rule_04fb399c6b68_30 (e : Evidence) :
    review check_04fb399c6b68_30 e = outcome check_04fb399c6b68_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_04fb399c6b68_30.context = .yes ∧ e.party check_04fb399c6b68_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04fb399c6b68_30.action = .yes ∧ qualification check_04fb399c6b68_30 e = .yes :=
  review_iff check_04fb399c6b68_30 e
example : tests check_04fb399c6b68_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第二十条（节选）　市、清水河流域县（区）人民政府应当与固原市、中卫市同级人民政府建立清水河流域水环境突发事件预警和处置协同机制，发生暴雨、洪水、严重持续干旱等自然灾害和水污染事件等突发情况时，及时对重大险情进行联动监测、会商、研判，强化应急调度和精准响应，协同上下游、左右岸做好应急处置工作。
明示主体的整句履行义务
-/
def check_53c37b4b4f46_20 : Rule :=
  ⟨"市、清水河流域县（区）人民政府", "市、清水河流域县（区）人民政府", "", "与固原市、中卫市同级人民政府建立清水河流域水环境突发事件预警和处置协同机制，发生暴雨、洪水、严重持续干旱等自然灾害和水污染事件等突发情况时，及时对重大险情进行联动监测、会商、研判，强化应急调度和精准响应，协同上下游、左右岸做好应急处置工作", .duty⟩
theorem rule_53c37b4b4f46_20 (e : Evidence) :
    review check_53c37b4b4f46_20 e = outcome check_53c37b4b4f46_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_53c37b4b4f46_20.context = .yes ∧ e.party check_53c37b4b4f46_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53c37b4b4f46_20.action = .yes ∧ qualification check_53c37b4b4f46_20 e = .yes :=
  review_iff check_53c37b4b4f46_20 e
example : tests check_53c37b4b4f46_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
