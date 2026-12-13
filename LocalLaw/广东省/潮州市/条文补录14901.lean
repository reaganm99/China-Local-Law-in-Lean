import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第二十八条（节选）　市、县（区）公安机关应当加强文化旅游核心区及周边的交通管理，必要时实施交通管制，优化景区与周边高速公路的衔接，在节假日和旅游高峰期加强高速公路和景区道路交通管理、及时发布景区拥堵预警信息。
明示主体的整句履行义务
-/
def check_2b4f352f131a_28 : Rule :=
  ⟨"市、县（区）公安机关", "市、县（区）公安机关", "", "加强文化旅游核心区及周边的交通管理，必要时实施交通管制，优化景区与周边高速公路的衔接，在节假日和旅游高峰期加强高速公路和景区道路交通管理、及时发布景区拥堵预警信息", .duty⟩
theorem rule_2b4f352f131a_28 (e : Evidence) :
    review check_2b4f352f131a_28 e = outcome check_2b4f352f131a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b4f352f131a_28.context = .yes ∧ e.party check_2b4f352f131a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b4f352f131a_28.action = .yes ∧ qualification check_2b4f352f131a_28 e = .yes :=
  review_iff check_2b4f352f131a_28 e
example : tests check_2b4f352f131a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第三十一条（节选）　政务服务、医疗机构、金融机构、景区管理机构、公共服务企业等窗口单位应当发挥文明服务示范作用，合理设置服务网点和服务窗口，优化办事流程，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务。
明示主体的整句履行义务
-/
def check_16a035487d98_31 : Rule :=
  ⟨"政务服务、医疗机构、金融机构、景区管理机构、公共服务企业等窗口单位", "政务服务、医疗机构、金融机构、景区管理机构、公共服务企业等窗口单位", "", "发挥文明服务示范作用，合理设置服务网点和服务窗口，优化办事流程，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务", .duty⟩
theorem rule_16a035487d98_31 (e : Evidence) :
    review check_16a035487d98_31 e = outcome check_16a035487d98_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a035487d98_31.context = .yes ∧ e.party check_16a035487d98_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a035487d98_31.action = .yes ∧ qualification check_16a035487d98_31 e = .yes :=
  review_iff check_16a035487d98_31 e
example : tests check_16a035487d98_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
