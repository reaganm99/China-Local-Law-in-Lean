import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第二十条（节选）　对鱼类等水生生物洄游产生阻隔的涉水工程，建设单位应当采取建设过鱼设施、增殖放流、人工繁育等多种措施，保障水生生物的生态需求。
同一主体整组行为的履行义务
-/
def check_c45053ce1cc2_20 : Rule :=
  ⟨"对鱼类等水生生物洄游产生阻隔的涉水工程", "建设单位", "", "采取建设过鱼设施、增殖放流、人工繁育等多种措施，保障水生生物的生态需求", .duty⟩
theorem rule_c45053ce1cc2_20 (e : Evidence) :
    review check_c45053ce1cc2_20 e = outcome check_c45053ce1cc2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c45053ce1cc2_20.context = .yes ∧ e.party check_c45053ce1cc2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c45053ce1cc2_20.action = .yes ∧ qualification check_c45053ce1cc2_20 e = .yes :=
  review_iff check_c45053ce1cc2_20 e
example : tests check_c45053ce1cc2_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第二十八条（节选）　雅鲁藏布江流域化学品生产企业以及工业集聚区、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等运营、管理单位，应当采取防渗漏、防垮塌等措施，按照国家相关标准建设地下水水质监测井进行监测，防止地下水污染。
同一主体整组行为的履行义务
-/
def check_c45053ce1cc2_28 : Rule :=
  ⟨"本条适用范围与共同条件", "雅鲁藏布江流域化学品生产企业以及工业集聚区、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等运营、管理单位", "", "采取防渗漏、防垮塌等措施，按照国家相关标准建设地下水水质监测井进行监测，防止地下水污染", .duty⟩
theorem rule_c45053ce1cc2_28 (e : Evidence) :
    review check_c45053ce1cc2_28 e = outcome check_c45053ce1cc2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c45053ce1cc2_28.context = .yes ∧ e.party check_c45053ce1cc2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c45053ce1cc2_28.action = .yes ∧ qualification check_c45053ce1cc2_28 e = .yes :=
  review_iff check_c45053ce1cc2_28 e
example : tests check_c45053ce1cc2_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
