import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第七条（节选）　供水、供电、供气、邮政、通信和公共交通等单位，应当在各自经营服务范围内提供公共服务，承担设施维修养护责任，配合做好城市综合管理工作。
适用语境与履行义务
-/
def check_b51ae05c5074_7 : Rule :=
  ⟨"供水、供电、供气、邮政、通信和公共交通等单位", "供水、供电、供气、邮政、通信和公共交通等单位", "", "在各自经营服务范围内提供公共服务，承担设施维修养护责任，配合做好城市综合管理工作", .duty⟩
theorem rule_b51ae05c5074_7 (e : Evidence) :
    review check_b51ae05c5074_7 e = outcome check_b51ae05c5074_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b51ae05c5074_7.context = .yes ∧ e.party check_b51ae05c5074_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b51ae05c5074_7.action = .yes ∧ qualification check_b51ae05c5074_7 e = .yes :=
  review_iff check_b51ae05c5074_7 e
example : tests check_b51ae05c5074_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第三十一条（节选）　市、县(区)人民政府应当合理规划布局各类市场，完善配套设施，引导农副产品、日用小商品等经营者进入集贸市场和各类专业市场从事经营活动。
适用语境与履行义务
-/
def check_b51ae05c5074_31 : Rule :=
  ⟨"市、县(区)人民政府", "市、县(区)人民政府", "", "合理规划布局各类市场，完善配套设施，引导农副产品、日用小商品等经营者进入集贸市场和各类专业市场从事经营活动", .duty⟩
theorem rule_b51ae05c5074_31 (e : Evidence) :
    review check_b51ae05c5074_31 e = outcome check_b51ae05c5074_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b51ae05c5074_31.context = .yes ∧ e.party check_b51ae05c5074_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b51ae05c5074_31.action = .yes ∧ qualification check_b51ae05c5074_31 e = .yes :=
  review_iff check_b51ae05c5074_31 e
example : tests check_b51ae05c5074_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第二十四条（节选）　分期承接查验的物业，建设单位应当列出未移交资料的详细清单。
适用语境与履行义务
-/
def check_a18a1f7e6601_24 : Rule :=
  ⟨"分期承接查验的物业", "建设单位", "", "列出未移交资料的详细清单", .duty⟩
theorem rule_a18a1f7e6601_24 (e : Evidence) :
    review check_a18a1f7e6601_24 e = outcome check_a18a1f7e6601_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a18a1f7e6601_24.context = .yes ∧ e.party check_a18a1f7e6601_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a18a1f7e6601_24.action = .yes ∧ qualification check_a18a1f7e6601_24 e = .yes :=
  review_iff check_a18a1f7e6601_24 e
example : tests check_a18a1f7e6601_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
