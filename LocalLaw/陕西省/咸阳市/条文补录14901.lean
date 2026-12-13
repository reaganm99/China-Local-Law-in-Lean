import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第十五条（节选）　市、县（市、区）人民政府应当适时组织农业农村、生态环境、公安、交通运输等部门以及镇人民政府、街道办事处，对秸秆露天焚烧管理和综合利用工作开展联合检查。
明示主体的整句履行义务
-/
def check_c3614a2155ae_15 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "适时组织农业农村、生态环境、公安、交通运输等部门以及镇人民政府、街道办事处，对秸秆露天焚烧管理和综合利用工作开展联合检查", .duty⟩
theorem rule_c3614a2155ae_15 (e : Evidence) :
    review check_c3614a2155ae_15 e = outcome check_c3614a2155ae_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3614a2155ae_15.context = .yes ∧ e.party check_c3614a2155ae_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3614a2155ae_15.action = .yes ∧ qualification check_c3614a2155ae_15 e = .yes :=
  review_iff check_c3614a2155ae_15 e
example : tests check_c3614a2155ae_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
