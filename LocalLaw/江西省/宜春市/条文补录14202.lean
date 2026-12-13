import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第四十二条（节选）　市、县（市、区）人民政府住房和城乡建设、市场监管主管部门应当加强对物业服务企业的服务内容、服务质量、收费项目、收费标准的监督检查。
适用语境与履行义务
-/
def check_a7d2d527fada_42 : Rule :=
  ⟨"市、县（市、区）人民政府住房和城乡建设、市场监管主管部门", "市、县（市、区）人民政府住房和城乡建设、市场监管主管部门", "", "加强对物业服务企业的服务内容、服务质量、收费项目、收费标准的监督检查", .duty⟩
theorem rule_a7d2d527fada_42 (e : Evidence) :
    review check_a7d2d527fada_42 e = outcome check_a7d2d527fada_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7d2d527fada_42.context = .yes ∧ e.party check_a7d2d527fada_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7d2d527fada_42.action = .yes ∧ qualification check_a7d2d527fada_42 e = .yes :=
  review_iff check_a7d2d527fada_42 e
example : tests check_a7d2d527fada_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第二十条（节选）　市、县（市、区）人民政府及其有关部门应当依法做好饮用水水源保护工作，加强饮用水质量监督以及饮用水卫生设施的建设和管理，推进城乡供水一体化。
适用语境与履行义务
-/
def check_1657d9fc1d42_20 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "市、县（市、区）人民政府及其有关部门", "", "依法做好饮用水水源保护工作，加强饮用水质量监督以及饮用水卫生设施的建设和管理，推进城乡供水一体化", .duty⟩
theorem rule_1657d9fc1d42_20 (e : Evidence) :
    review check_1657d9fc1d42_20 e = outcome check_1657d9fc1d42_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1657d9fc1d42_20.context = .yes ∧ e.party check_1657d9fc1d42_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1657d9fc1d42_20.action = .yes ∧ qualification check_1657d9fc1d42_20 e = .yes :=
  review_iff check_1657d9fc1d42_20 e
example : tests check_1657d9fc1d42_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第二十条（节选）　宜春明月山管委会应当对云谷飞瀑、太平山、黄山松群落、青云栈道、月亮文化景观等实行重点保护，并按照有关程序制定相应的保护措施。
适用语境与履行义务
-/
def check_18a097ee3813_20 : Rule :=
  ⟨"宜春明月山管委会", "宜春明月山管委会", "", "对云谷飞瀑、太平山、黄山松群落、青云栈道、月亮文化景观等实行重点保护，并按照有关程序制定相应的保护措施", .duty⟩
theorem rule_18a097ee3813_20 (e : Evidence) :
    review check_18a097ee3813_20 e = outcome check_18a097ee3813_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_18a097ee3813_20.context = .yes ∧ e.party check_18a097ee3813_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18a097ee3813_20.action = .yes ∧ qualification check_18a097ee3813_20 e = .yes :=
  review_iff check_18a097ee3813_20 e
example : tests check_18a097ee3813_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
