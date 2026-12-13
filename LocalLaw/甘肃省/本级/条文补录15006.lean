import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第十四条（节选）　县级人民政府兵役机关应当于每年十二月底前发布兵役登记公告，按照国家有关规定明确翌年兵役登记的对象范围、时间地点、程序方法和有关要求，组织机关、团体、企业事业组织和乡（镇）人民政府、街道办事处开展初次兵役登记工作，对参加过初次兵役登记的适龄男性公民信息进行核验更新，确保兵役登记及时和信息准确详实。
明示主体的整句履行义务
-/
def check_f9888a05829f_14 : Rule :=
  ⟨"县级人民政府兵役机关", "县级人民政府兵役机关", "", "于每年十二月底前发布兵役登记公告，按照国家有关规定明确翌年兵役登记的对象范围、时间地点、程序方法和有关要求，组织机关、团体、企业事业组织和乡（镇）人民政府、街道办事处开展初次兵役登记工作，对参加过初次兵役登记的适龄男性公民信息进行核验更新，确保兵役登记及时和信息准确详实", .duty⟩
theorem rule_f9888a05829f_14 (e : Evidence) :
    review check_f9888a05829f_14 e = outcome check_f9888a05829f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9888a05829f_14.context = .yes ∧ e.party check_f9888a05829f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9888a05829f_14.action = .yes ∧ qualification check_f9888a05829f_14 e = .yes :=
  review_iff check_f9888a05829f_14 e
example : tests check_f9888a05829f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
