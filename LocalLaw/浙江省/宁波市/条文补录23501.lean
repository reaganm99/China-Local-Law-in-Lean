import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文节选
第六条（节选）　（八）依法必须由公安机关人民警察从事的工作。
同一事项的主体范围与履行义务
-/
def check_8a100655474b_6 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（八）依法", "", "由公安机关人民警察从事的工作", .duty⟩
theorem rule_8a100655474b_6 (e : Evidence) :
    review check_8a100655474b_6 e = outcome check_8a100655474b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a100655474b_6.context = .yes ∧ e.party check_8a100655474b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a100655474b_6.action = .yes ∧ qualification check_8a100655474b_6 e = .yes :=
  review_iff check_8a100655474b_6 e
example : tests check_8a100655474b_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第二十七条（节选）　市和区（县、市）卫生健康主管部门应当会同民政部门，支持、鼓励基层医疗卫生机构通过签订合作共建协议等途径，对辖区内未设立健康医疗服务点的养老机构、残疾人服务机构、儿童福利机构、未成年人救助保护机构，提供日常诊疗、康复护理等健康服务保障，对已经设立健康医疗服务点的，加强业务指导。
同一事项的主体范围与履行义务
-/
def check_13ec7d6d111d_27 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "市和区（县、市）卫生健康主管部门", "", "会同民政部门，支持、鼓励基层医疗卫生机构通过签订合作共建协议等途径，对辖区内未设立健康医疗服务点的养老机构、残疾人服务机构、儿童福利机构、未成年人救助保护机构，提供日常诊疗、康复护理等健康服务保障，对已经设立健康医疗服务点的，加强业务指导", .duty⟩
theorem rule_13ec7d6d111d_27 (e : Evidence) :
    review check_13ec7d6d111d_27 e = outcome check_13ec7d6d111d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_13ec7d6d111d_27.context = .yes ∧ e.party check_13ec7d6d111d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13ec7d6d111d_27.action = .yes ∧ qualification check_13ec7d6d111d_27 e = .yes :=
  review_iff check_13ec7d6d111d_27 e
example : tests check_13ec7d6d111d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
