import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第十四条（节选）　在重大节假日、旅游旺季或者举办大型群众性活动时，旅游景区经营者、活动举办者应当制定与承载量相匹配的停车保障方案，协调周边的停车场提供停车服务，配合相关部门维护道路交通秩序，公示活动周边的公共交通线路、行车路线和停车场的位置，并提示活动参加者选择公共交通前往活动地点。
适用语境与履行义务
-/
def check_222aa06450e5_14 : Rule :=
  ⟨"在重大节假日、旅游旺季或者举办大型群众性活动时", "旅游景区经营者、活动举办者", "", "制定与承载量相匹配的停车保障方案，协调周边的停车场提供停车服务，配合相关部门维护道路交通秩序，公示活动周边的公共交通线路、行车路线和停车场的位置，并提示活动参加者选择公共交通前往活动地点", .duty⟩
theorem rule_222aa06450e5_14 (e : Evidence) :
    review check_222aa06450e5_14 e = outcome check_222aa06450e5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_222aa06450e5_14.context = .yes ∧ e.party check_222aa06450e5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_222aa06450e5_14.action = .yes ∧ qualification check_222aa06450e5_14 e = .yes :=
  review_iff check_222aa06450e5_14 e
example : tests check_222aa06450e5_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
