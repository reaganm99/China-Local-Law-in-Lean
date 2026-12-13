import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其相关部门、台州湾新区管委会应当运用大数据、人工智能等技术和手段，实现养犬管理规范化、协同化、数字化。
适用语境与履行义务
-/
def check_de02767fde9a_25 : Rule :=
  ⟨"市、县（市、区）人民政府及其相关部门、台州湾新区管委会", "市、县（市、区）人民政府及其相关部门、台州湾新区管委会", "", "运用大数据、人工智能等技术和手段，实现养犬管理规范化、协同化、数字化", .duty⟩
theorem rule_de02767fde9a_25 (e : Evidence) :
    review check_de02767fde9a_25 e = outcome check_de02767fde9a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_de02767fde9a_25.context = .yes ∧ e.party check_de02767fde9a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de02767fde9a_25.action = .yes ∧ qualification check_de02767fde9a_25 e = .yes :=
  review_iff check_de02767fde9a_25 e
example : tests check_de02767fde9a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第三条（节选）　城市更新应当坚持以人民为中心，遵循民生优先、规划统筹、绿色低碳、节约集约、科技赋能、文脉传承的原则，实行政府推动、市场运作、公众参与，以保留利用提升为主，注重“留改拆”并举。
适用语境与履行义务
-/
def check_4464008d9449_3 : Rule :=
  ⟨"城市更新", "城市更新", "", "坚持以人民为中心，遵循民生优先、规划统筹、绿色低碳、节约集约、科技赋能、文脉传承的原则，实行政府推动、市场运作、公众参与，以保留利用提升为主，注重“留改拆”并举", .duty⟩
theorem rule_4464008d9449_3 (e : Evidence) :
    review check_4464008d9449_3 e = outcome check_4464008d9449_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4464008d9449_3.context = .yes ∧ e.party check_4464008d9449_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4464008d9449_3.action = .yes ∧ qualification check_4464008d9449_3 e = .yes :=
  review_iff check_4464008d9449_3 e
example : tests check_4464008d9449_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第二十九条（节选）　建设单位、电梯所有权人和电信业务经营者应当保障电梯井道的通讯信号覆盖。
适用语境与履行义务
-/
def check_8fe19cdc3d45_29 : Rule :=
  ⟨"建设单位、电梯所有权人和电信业务经营者", "建设单位、电梯所有权人和电信业务经营者", "", "保障电梯井道的通讯信号覆盖", .duty⟩
theorem rule_8fe19cdc3d45_29 (e : Evidence) :
    review check_8fe19cdc3d45_29 e = outcome check_8fe19cdc3d45_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fe19cdc3d45_29.context = .yes ∧ e.party check_8fe19cdc3d45_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fe19cdc3d45_29.action = .yes ∧ qualification check_8fe19cdc3d45_29 e = .yes :=
  review_iff check_8fe19cdc3d45_29 e
example : tests check_8fe19cdc3d45_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
