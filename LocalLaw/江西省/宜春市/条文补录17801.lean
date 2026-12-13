import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第三十条（节选）　宜春明月山管委会应当与萍乡武功山管委会、安福武功山管委会逐步建立统一的信息发布平台,互联互通规划实施、景观资源、游览线路、交通流量、服务设施、应急救援、气象预报、游客量、灾害性天气警报、行政许可和行政处罚等数据,实行动态化监管;
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_18a097ee3813_30 : Rule :=
  ⟨"宜春明月山管委会", "本分句依上下文确定的适用主体", "", "与萍乡武功山管委会、安福武功山管委会逐步建立统一的信息发布平台,互联互通规划实施、景观资源、游览线路、交通流量、服务设施、应急救援、气象预报、游客量、灾害性天气警报、行政许可和行政处罚等数据,实行动态化监管", .duty⟩
theorem rule_18a097ee3813_30 (e : Evidence) :
    review check_18a097ee3813_30 e = outcome check_18a097ee3813_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_18a097ee3813_30.context = .yes ∧ e.party check_18a097ee3813_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18a097ee3813_30.action = .yes ∧ qualification check_18a097ee3813_30 e = .yes :=
  review_iff check_18a097ee3813_30 e
example : tests check_18a097ee3813_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
