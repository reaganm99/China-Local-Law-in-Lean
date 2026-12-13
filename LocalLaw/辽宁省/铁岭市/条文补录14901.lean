import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第二十一条（节选）　电动车销售、维修企业应当提供电动车废旧电池更换、回收服务，建立更换、回收台账，并将收集的废旧电池交由生产企业回收利用或者具有危险废物经营资质的单位统一处理。
明示主体的整句履行义务
-/
def check_9eb4f95aee79_21 : Rule :=
  ⟨"电动车销售、维修企业", "电动车销售、维修企业", "", "提供电动车废旧电池更换、回收服务，建立更换、回收台账，并将收集的废旧电池交由生产企业回收利用或者具有危险废物经营资质的单位统一处理", .duty⟩
theorem rule_9eb4f95aee79_21 (e : Evidence) :
    review check_9eb4f95aee79_21 e = outcome check_9eb4f95aee79_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eb4f95aee79_21.context = .yes ∧ e.party check_9eb4f95aee79_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eb4f95aee79_21.action = .yes ∧ qualification check_9eb4f95aee79_21 e = .yes :=
  review_iff check_9eb4f95aee79_21 e
example : tests check_9eb4f95aee79_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
