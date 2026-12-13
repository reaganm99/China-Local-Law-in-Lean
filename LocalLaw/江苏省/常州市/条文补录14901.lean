import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第十二条（节选）　市、县级市（区）人民政府应当合理布局饮用水水源取水口，规划、建设饮用水备用应急水源，形成空间分布合理、多源供水、安全可靠的饮用水水源保障体系。
明示主体的整句履行义务
-/
def check_16696d088346_12 : Rule :=
  ⟨"市、县级市（区）人民政府", "市、县级市（区）人民政府", "", "合理布局饮用水水源取水口，规划、建设饮用水备用应急水源，形成空间分布合理、多源供水、安全可靠的饮用水水源保障体系", .duty⟩
theorem rule_16696d088346_12 (e : Evidence) :
    review check_16696d088346_12 e = outcome check_16696d088346_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_16696d088346_12.context = .yes ∧ e.party check_16696d088346_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16696d088346_12.action = .yes ∧ qualification check_16696d088346_12 e = .yes :=
  review_iff check_16696d088346_12 e
example : tests check_16696d088346_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第二十四条（节选）　农业农村主管部门应当会同公安等部门，根据国家和省有关规定，推动其他水域实施禁捕、限捕。
明示主体的整句履行义务
-/
def check_16696d088346_24 : Rule :=
  ⟨"农业农村主管部门", "农业农村主管部门", "", "会同公安等部门，根据国家和省有关规定，推动其他水域实施禁捕、限捕", .duty⟩
theorem rule_16696d088346_24 (e : Evidence) :
    review check_16696d088346_24 e = outcome check_16696d088346_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_16696d088346_24.context = .yes ∧ e.party check_16696d088346_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16696d088346_24.action = .yes ∧ qualification check_16696d088346_24 e = .yes :=
  review_iff check_16696d088346_24 e
example : tests check_16696d088346_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第十四条（节选）　建设、交通运输、城市管理、公安机关交通管理、应急管理等主管部门应当按照各自职责，建立完善城市快速路管理养护、智慧管控、合理限速、快速反应等管理机制，保障城市快速路设施完好、快速畅通。
明示主体的整句履行义务
-/
def check_924585373bff_14 : Rule :=
  ⟨"建设、交通运输、城市管理、公安机关交通管理、应急管理等主管部门", "建设、交通运输、城市管理、公安机关交通管理、应急管理等主管部门", "", "按照各自职责，建立完善城市快速路管理养护、智慧管控、合理限速、快速反应等管理机制，保障城市快速路设施完好、快速畅通", .duty⟩
theorem rule_924585373bff_14 (e : Evidence) :
    review check_924585373bff_14 e = outcome check_924585373bff_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_924585373bff_14.context = .yes ∧ e.party check_924585373bff_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_924585373bff_14.action = .yes ∧ qualification check_924585373bff_14 e = .yes :=
  review_iff check_924585373bff_14 e
example : tests check_924585373bff_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
