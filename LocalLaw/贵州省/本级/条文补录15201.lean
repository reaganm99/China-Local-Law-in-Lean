import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第三十五条（节选）　对可能造成严重水土流失的大中型生产建设项目，生产建设单位应当自行或者委托具备水土保持监测资质的机构，对生产建设活动造成的水土流失进行监测，并将监测情况按季度上报当地水行政主管部门。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_3fbbf88a4ed3_35 : Rule :=
  ⟨"对可能造成严重水土流失的大中型生产建设项目", "生产建设单位", "", "自行或者委托具备水土保持监测资质的机构，对生产建设活动造成的水土流失进行监测，并将监测情况按季度上报当地水行政主管部门", .duty⟩
theorem rule_3fbbf88a4ed3_35 (e : Evidence) :
    review check_3fbbf88a4ed3_35 e = outcome check_3fbbf88a4ed3_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fbbf88a4ed3_35.context = .yes ∧ e.party check_3fbbf88a4ed3_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fbbf88a4ed3_35.action = .yes ∧ qualification check_3fbbf88a4ed3_35 e = .yes :=
  review_iff check_3fbbf88a4ed3_35 e
example : tests check_3fbbf88a4ed3_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
