import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第四十条（节选）　市、县（市、区）人民政府民政部门应当会同卫生健康等部门建设养老服务综合信息平台，优化养老机构、医疗机构、社区服务机构等健康养老资源配置，提升养老服务数字化水平。
明示主体的整句履行义务
-/
def check_fc1a52ed38b8_40 : Rule :=
  ⟨"市、县（市、区）人民政府民政部门", "市、县（市、区）人民政府民政部门", "", "会同卫生健康等部门建设养老服务综合信息平台，优化养老机构、医疗机构、社区服务机构等健康养老资源配置，提升养老服务数字化水平", .duty⟩
theorem rule_fc1a52ed38b8_40 (e : Evidence) :
    review check_fc1a52ed38b8_40 e = outcome check_fc1a52ed38b8_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc1a52ed38b8_40.context = .yes ∧ e.party check_fc1a52ed38b8_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc1a52ed38b8_40.action = .yes ∧ qualification check_fc1a52ed38b8_40 e = .yes :=
  review_iff check_fc1a52ed38b8_40 e
example : tests check_fc1a52ed38b8_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第二十三条（节选）　市、县(市、区)人民政府应当按照国家有关规定,有序推进健康村镇、健康社区、健康单位(企业)、健康学校、健康家庭等健康细胞建设。
明示主体的整句履行义务
-/
def check_b79d3df4ead1_23 : Rule :=
  ⟨"市、县(市、区)人民政府", "市、县(市、区)人民政府", "", "按照国家有关规定,有序推进健康村镇、健康社区、健康单位(企业)、健康学校、健康家庭等健康细胞建设", .duty⟩
theorem rule_b79d3df4ead1_23 (e : Evidence) :
    review check_b79d3df4ead1_23 e = outcome check_b79d3df4ead1_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b79d3df4ead1_23.context = .yes ∧ e.party check_b79d3df4ead1_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b79d3df4ead1_23.action = .yes ∧ qualification check_b79d3df4ead1_23 e = .yes :=
  review_iff check_b79d3df4ead1_23 e
example : tests check_b79d3df4ead1_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
