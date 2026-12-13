import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第二十条（节选）　养护管理责任人应当按照绿化养护技术规范，做好绿化设施维护和树木花草养护工作，并采取相应措施保障安全和清洁。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf94f0279985_20 : Rule :=
  ⟨"养护管理责任人", "养护管理责任人", "", "按照绿化养护技术规范，做好绿化设施维护和树木花草养护工作，并采取相应措施保障安全和清洁", .duty⟩
theorem rule_cf94f0279985_20 (e : Evidence) :
    review check_cf94f0279985_20 e = outcome check_cf94f0279985_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf94f0279985_20.context = .yes ∧ e.party check_cf94f0279985_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf94f0279985_20.action = .yes ∧ qualification check_cf94f0279985_20 e = .yes :=
  review_iff check_cf94f0279985_20 e
example : tests check_cf94f0279985_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第十三条（节选）　洒水车、抑尘车等车辆在城市道路上作业，应当根据季节、天气的变化以及道路状况等因素，合理调整作业时间和频次，保障非机动车和行人安全顺畅通行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cec91aac5cfd_13 : Rule :=
  ⟨"洒水车、抑尘车等车辆在城市道路上作业，", "本分句依上下文确定的适用主体", "", "根据季节、天气的变化以及道路状况等因素，合理调整作业时间和频次，保障非机动车和行人安全顺畅通行", .duty⟩
theorem rule_cec91aac5cfd_13 (e : Evidence) :
    review check_cec91aac5cfd_13 e = outcome check_cec91aac5cfd_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_cec91aac5cfd_13.context = .yes ∧ e.party check_cec91aac5cfd_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cec91aac5cfd_13.action = .yes ∧ qualification check_cec91aac5cfd_13 e = .yes :=
  review_iff check_cec91aac5cfd_13 e
example : tests check_cec91aac5cfd_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
