import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第八条（节选）　市、县（市、区）人民政府各有关部门应当建立健全消防安全制度，在各自的职责范围内做好消防工作。
明示主体的整句履行义务
-/
def check_30b2145e9465_8 : Rule :=
  ⟨"市、县（市、区）人民政府各有关部门", "市、县（市、区）人民政府各有关部门", "", "建立健全消防安全制度，在各自的职责范围内做好消防工作", .duty⟩
theorem rule_30b2145e9465_8 (e : Evidence) :
    review check_30b2145e9465_8 e = outcome check_30b2145e9465_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_30b2145e9465_8.context = .yes ∧ e.party check_30b2145e9465_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30b2145e9465_8.action = .yes ∧ qualification check_30b2145e9465_8 e = .yes :=
  review_iff check_30b2145e9465_8 e
example : tests check_30b2145e9465_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第九条（节选）　个人应当缴纳的基本医疗保险费按照规定由其自行在集中参保缴费期内向税务部门申报缴纳，政府补助部分按照有关规定执行。
明示主体的整句履行义务
-/
def check_b32455d340b4_9 : Rule :=
  ⟨"个人", "个人", "", "缴纳的基本医疗保险费按照规定由其自行在集中参保缴费期内向税务部门申报缴纳，政府补助部分按照有关规定执行", .duty⟩
theorem rule_b32455d340b4_9 (e : Evidence) :
    review check_b32455d340b4_9 e = outcome check_b32455d340b4_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b32455d340b4_9.context = .yes ∧ e.party check_b32455d340b4_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b32455d340b4_9.action = .yes ∧ qualification check_b32455d340b4_9 e = .yes :=
  review_iff check_b32455d340b4_9 e
example : tests check_b32455d340b4_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第三十七条（节选）　医疗保障、卫生健康、市场监管、财政、税务、公安、审计等部门应当按照各自职责、相互配合，建立沟通协调、案件移送等机制，共同做好社会医疗保险基金使用监督管理工作，根据工作需要开展联合检查。
明示主体的整句履行义务
-/
def check_b32455d340b4_37 : Rule :=
  ⟨"医疗保障、卫生健康、市场监管、财政、税务、公安、审计等部门", "医疗保障、卫生健康、市场监管、财政、税务、公安、审计等部门", "", "按照各自职责、相互配合，建立沟通协调、案件移送等机制，共同做好社会医疗保险基金使用监督管理工作，根据工作需要开展联合检查", .duty⟩
theorem rule_b32455d340b4_37 (e : Evidence) :
    review check_b32455d340b4_37 e = outcome check_b32455d340b4_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b32455d340b4_37.context = .yes ∧ e.party check_b32455d340b4_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b32455d340b4_37.action = .yes ∧ qualification check_b32455d340b4_37 e = .yes :=
  review_iff check_b32455d340b4_37 e
example : tests check_b32455d340b4_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
