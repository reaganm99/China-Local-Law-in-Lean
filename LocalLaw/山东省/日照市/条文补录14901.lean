import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第三十一条（节选）　市场监督管理、农业农村和公安等部门应当根据各自职责加强对日照绿茶品牌的保护，开展线上线下一体化执法，推动跨部门、跨区域执法协作，维护日照绿茶市场秩序。
明示主体的整句履行义务
-/
def check_c8919a5c769c_31 : Rule :=
  ⟨"市场监督管理、农业农村和公安等部门", "市场监督管理、农业农村和公安等部门", "", "根据各自职责加强对日照绿茶品牌的保护，开展线上线下一体化执法，推动跨部门、跨区域执法协作，维护日照绿茶市场秩序", .duty⟩
theorem rule_c8919a5c769c_31 (e : Evidence) :
    review check_c8919a5c769c_31 e = outcome check_c8919a5c769c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8919a5c769c_31.context = .yes ∧ e.party check_c8919a5c769c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8919a5c769c_31.action = .yes ∧ qualification check_c8919a5c769c_31 e = .yes :=
  review_iff check_c8919a5c769c_31 e
example : tests check_c8919a5c769c_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第二十一条（节选）　公安机关交通管理部门可以根据法律、法规规定和道路交通状况，在客运站点、公共交通枢纽、商业聚集区、学校、幼儿园、医疗机构、公共服务机构等人员聚集区域的道路两侧，设置即停即走区域，用于机动车临时停靠上下乘客。
明示主体的整句选择办理
-/
def check_59751a7ced43_21 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "根据法律、法规规定和道路交通状况，在客运站点、公共交通枢纽、商业聚集区、学校、幼儿园、医疗机构、公共服务机构等人员聚集区域的道路两侧，设置即停即走区域，用于机动车临时停靠上下乘客", .choice⟩
theorem rule_59751a7ced43_21 (e : Evidence) :
    review check_59751a7ced43_21 e = outcome check_59751a7ced43_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_59751a7ced43_21.context = .yes ∧ e.party check_59751a7ced43_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59751a7ced43_21.action = .yes ∧ qualification check_59751a7ced43_21 e = .yes :=
  review_iff check_59751a7ced43_21 e
example : tests check_59751a7ced43_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第二十四条（节选）　畜禽散养密集区所在地县、乡级人民政府应当组织对畜禽粪便、污水进行分户收集、集中处理利用。
明示主体的整句履行义务
-/
def check_bf14dc861168_24 : Rule :=
  ⟨"畜禽散养密集区所在地县、乡级人民政府", "畜禽散养密集区所在地县、乡级人民政府", "", "组织对畜禽粪便、污水进行分户收集、集中处理利用", .duty⟩
theorem rule_bf14dc861168_24 (e : Evidence) :
    review check_bf14dc861168_24 e = outcome check_bf14dc861168_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf14dc861168_24.context = .yes ∧ e.party check_bf14dc861168_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf14dc861168_24.action = .yes ∧ qualification check_bf14dc861168_24 e = .yes :=
  review_iff check_bf14dc861168_24 e
example : tests check_bf14dc861168_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
