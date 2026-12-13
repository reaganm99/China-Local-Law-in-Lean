import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第十九条（节选）　各类科学技术研究开发机构、服务机构等，在承担各级科学技术计划项目、获取补贴等政策优惠方面享有平等竞争的权利。
明文权利的行使记录
-/
def check_dc9e860d555c_19 : Rule :=
  ⟨"各类科学技术研究开发机构、服务机构等，在承担各级科学技术计划项目、获取补贴等政策优惠方面", "本分句依上下文确定的适用主体", "", "平等竞争", .right⟩
theorem rule_dc9e860d555c_19 (e : Evidence) :
    review check_dc9e860d555c_19 e = outcome check_dc9e860d555c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc9e860d555c_19.context = .yes ∧ e.party check_dc9e860d555c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc9e860d555c_19.action = .yes ∧ qualification check_dc9e860d555c_19 e = .yes :=
  review_iff check_dc9e860d555c_19 e
example : tests check_dc9e860d555c_19 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
