import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第五十八条（节选）　市场主体应当遵守法律法规，恪守社会公德、商业道德，诚实守信，公平竞争，严格履行法定义务和合同义务，积极承担社会责任，共同推进营商环境优化提升。
明示主体的整句履行义务
-/
def check_e58a39aaac9d_58 : Rule :=
  ⟨"市场主体", "市场主体", "", "遵守法律法规，恪守社会公德、商业道德，诚实守信，公平竞争，严格履行法定义务和合同义务，积极承担社会责任，共同推进营商环境优化提升", .duty⟩
theorem rule_e58a39aaac9d_58 (e : Evidence) :
    review check_e58a39aaac9d_58 e = outcome check_e58a39aaac9d_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_e58a39aaac9d_58.context = .yes ∧ e.party check_e58a39aaac9d_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e58a39aaac9d_58.action = .yes ∧ qualification check_e58a39aaac9d_58 e = .yes :=
  review_iff check_e58a39aaac9d_58 e
example : tests check_e58a39aaac9d_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第二十条（节选）　公安机关交通管理部门可以根据扬州古城区、旅游景区（点）所在地人民政府提供场地情况，会同有关部门设置机动车临时停放区域。
明示主体的整句选择办理
-/
def check_0512061ac914_20 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "根据扬州古城区、旅游景区（点）所在地人民政府提供场地情况，会同有关部门设置机动车临时停放区域", .choice⟩
theorem rule_0512061ac914_20 (e : Evidence) :
    review check_0512061ac914_20 e = outcome check_0512061ac914_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0512061ac914_20.context = .yes ∧ e.party check_0512061ac914_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0512061ac914_20.action = .yes ∧ qualification check_0512061ac914_20 e = .yes :=
  review_iff check_0512061ac914_20 e
example : tests check_0512061ac914_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
