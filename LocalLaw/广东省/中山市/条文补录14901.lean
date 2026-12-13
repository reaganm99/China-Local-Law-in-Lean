import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第三十六条（节选）　市自然资源、公安机关交通管理等有关部门应当与人民法院建立破产案件财产处置协调机制，统一破产企业土地、房产、车辆等处置规则，简化破产程序，降低破产企业处置成本，提高破产财产变价率和债权回收率。
明示主体的整句履行义务
-/
def check_29b4573f3cc0_36 : Rule :=
  ⟨"市自然资源、公安机关交通管理等有关部门", "市自然资源、公安机关交通管理等有关部门", "", "与人民法院建立破产案件财产处置协调机制，统一破产企业土地、房产、车辆等处置规则，简化破产程序，降低破产企业处置成本，提高破产财产变价率和债权回收率", .duty⟩
theorem rule_29b4573f3cc0_36 (e : Evidence) :
    review check_29b4573f3cc0_36 e = outcome check_29b4573f3cc0_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_29b4573f3cc0_36.context = .yes ∧ e.party check_29b4573f3cc0_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29b4573f3cc0_36.action = .yes ∧ qualification check_29b4573f3cc0_36 e = .yes :=
  review_iff check_29b4573f3cc0_36 e
example : tests check_29b4573f3cc0_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第二十一条（节选）　市公安机关交通管理部门应当在交通客运换乘场站、中小学校、幼儿园、医院及其他客流集中的公共场所周边道路设置合理数量、短时免费的临停快走区域，用于机动车临时停靠上下乘客。
明示主体的整句履行义务
-/
def check_f0c272dc9683_21 : Rule :=
  ⟨"市公安机关交通管理部门", "市公安机关交通管理部门", "", "在交通客运换乘场站、中小学校、幼儿园、医院及其他客流集中的公共场所周边道路设置合理数量、短时免费的临停快走区域，用于机动车临时停靠上下乘客", .duty⟩
theorem rule_f0c272dc9683_21 (e : Evidence) :
    review check_f0c272dc9683_21 e = outcome check_f0c272dc9683_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0c272dc9683_21.context = .yes ∧ e.party check_f0c272dc9683_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0c272dc9683_21.action = .yes ∧ qualification check_f0c272dc9683_21 e = .yes :=
  review_iff check_f0c272dc9683_21 e
example : tests check_f0c272dc9683_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
