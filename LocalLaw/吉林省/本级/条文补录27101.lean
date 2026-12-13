import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第二十二条（节选）　居（村）民委员会、公安机关应当及时对收到告诫书的加害人、受害人进行查访，监督加害人不再实施家庭暴力。
整句前提与履行义务
-/
def check_11c9488d5318_22 : Rule :=
  ⟨"居（村）民委员会、公安机关", "居（村）民委员会、公安机关", "及时", "对收到告诫书的加害人、受害人进行查访，监督加害人不再实施家庭暴力", .duty⟩
theorem rule_11c9488d5318_22 (e : Evidence) :
    review check_11c9488d5318_22 e = outcome check_11c9488d5318_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_11c9488d5318_22.context = .yes ∧ e.party check_11c9488d5318_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11c9488d5318_22.action = .yes ∧ qualification check_11c9488d5318_22 e = .yes :=
  review_iff check_11c9488d5318_22 e
example : tests check_11c9488d5318_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第二十二条（节选）　在野生动物繁殖、迁徙期等特殊时期，保护区管理机构应当协调有关部门采取必要的保护和保障措施，减少对野生动物繁殖、迁徙等活动的不利影响。
整句前提与履行义务
-/
def check_9c86af92abd7_22 : Rule :=
  ⟨"在野生动物繁殖、迁徙期等特殊时期", "保护区管理机构", "", "协调有关部门采取必要的保护和保障措施，减少对野生动物繁殖、迁徙等活动的不利影响", .duty⟩
theorem rule_9c86af92abd7_22 (e : Evidence) :
    review check_9c86af92abd7_22 e = outcome check_9c86af92abd7_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c86af92abd7_22.context = .yes ∧ e.party check_9c86af92abd7_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c86af92abd7_22.action = .yes ∧ qualification check_9c86af92abd7_22 e = .yes :=
  review_iff check_9c86af92abd7_22 e
example : tests check_9c86af92abd7_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
