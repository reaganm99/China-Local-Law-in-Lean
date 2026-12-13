import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
原文节选
第十二条（节选）　从事餐饮、住宿服务、车辆清洗等业务的经营者应当将餐厨废水、粪污和清洗废水等污水预处理后循环使用或者接入污水管网进行处理。
适用语境与履行义务
-/
def check_7eb5eaa6fd6e_12 : Rule :=
  ⟨"从事餐饮、住宿服务、车辆清洗等业务的经营者", "从事餐饮、住宿服务、车辆清洗等业务的经营者", "", "将餐厨废水、粪污和清洗废水等污水预处理后循环使用或者接入污水管网进行处理", .duty⟩
theorem rule_7eb5eaa6fd6e_12 (e : Evidence) :
    review check_7eb5eaa6fd6e_12 e = outcome check_7eb5eaa6fd6e_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7eb5eaa6fd6e_12.context = .yes ∧ e.party check_7eb5eaa6fd6e_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7eb5eaa6fd6e_12.action = .yes ∧ qualification check_7eb5eaa6fd6e_12 e = .yes :=
  review_iff check_7eb5eaa6fd6e_12 e
example : tests check_7eb5eaa6fd6e_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第二十二条（节选）　对一级保护区内的原住居民，应当逐步迁出，并予以妥善安置。
适用语境与履行义务
-/
def check_d30f74bd1776_22 : Rule :=
  ⟨"对一级保护区内的原住居民", "对一级保护区内的原住居民", "", "逐步迁出，并予以妥善安置", .duty⟩
theorem rule_d30f74bd1776_22 (e : Evidence) :
    review check_d30f74bd1776_22 e = outcome check_d30f74bd1776_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d30f74bd1776_22.context = .yes ∧ e.party check_d30f74bd1776_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d30f74bd1776_22.action = .yes ∧ qualification check_d30f74bd1776_22 e = .yes :=
  review_iff check_d30f74bd1776_22 e
example : tests check_d30f74bd1776_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
