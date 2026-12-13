import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第三十二条（节选）　卫生健康部门和医保部门应当支持养老服务机构设立老年病医院、康复医疗中心、护理中心等医疗机构或者在其内部按相关规定设置诊所、卫生所（室）、医务室、护理站等医疗卫生服务场所，为入住老年人提供医疗卫生服务。
明示主体的整句履行义务
-/
def check_c051385cd0d4_32 : Rule :=
  ⟨"卫生健康部门和医保部门", "卫生健康部门和医保部门", "", "支持养老服务机构设立老年病医院、康复医疗中心、护理中心等医疗机构或者在其内部按相关规定设置诊所、卫生所（室）、医务室、护理站等医疗卫生服务场所，为入住老年人提供医疗卫生服务", .duty⟩
theorem rule_c051385cd0d4_32 (e : Evidence) :
    review check_c051385cd0d4_32 e = outcome check_c051385cd0d4_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_c051385cd0d4_32.context = .yes ∧ e.party check_c051385cd0d4_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c051385cd0d4_32.action = .yes ∧ qualification check_c051385cd0d4_32 e = .yes :=
  review_iff check_c051385cd0d4_32 e
example : tests check_c051385cd0d4_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
