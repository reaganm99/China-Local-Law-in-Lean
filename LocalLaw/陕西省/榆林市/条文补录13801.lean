import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第十条（节选）　公共停车场专项规划应当确定城市停车总体发展战略，统筹地上地下资源，合理布局停车设施，明确控制目标和建设时序，并将停车场与城市公共交通枢纽紧密衔接。
适用语境与履行义务
-/
def check_1e93dbdc540a_10 : Rule :=
  ⟨"公共停车场专项规划", "公共停车场专项规划", "", "确定城市停车总体发展战略，统筹地上地下资源，合理布局停车设施，明确控制目标和建设时序，并将停车场与城市公共交通枢纽紧密衔接", .duty⟩
theorem rule_1e93dbdc540a_10 (e : Evidence) :
    review check_1e93dbdc540a_10 e = outcome check_1e93dbdc540a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e93dbdc540a_10.context = .yes ∧ e.party check_1e93dbdc540a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e93dbdc540a_10.action = .yes ∧ qualification check_1e93dbdc540a_10 e = .yes :=
  review_iff check_1e93dbdc540a_10 e
example : tests check_1e93dbdc540a_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第二十五条（节选）　市、县(市、区)人民政府应当推广合同节水管理模式，鼓励节约用水服务企业与用水单位或者个人签订合同，为其提供节约用水融资、诊断、改造、管理等市场服务，并以节约用水效益分享、节水效果保证、用水费用托管等方式回收投资和获得利润。
适用语境与履行义务
-/
def check_749cf656eb43_25 : Rule :=
  ⟨"市、县(市、区)人民政府", "市、县(市、区)人民政府", "", "推广合同节水管理模式，鼓励节约用水服务企业与用水单位或者个人签订合同，为其提供节约用水融资、诊断、改造、管理等市场服务，并以节约用水效益分享、节水效果保证、用水费用托管等方式回收投资和获得利润", .duty⟩
theorem rule_749cf656eb43_25 (e : Evidence) :
    review check_749cf656eb43_25 e = outcome check_749cf656eb43_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_749cf656eb43_25.context = .yes ∧ e.party check_749cf656eb43_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_749cf656eb43_25.action = .yes ∧ qualification check_749cf656eb43_25 e = .yes :=
  review_iff check_749cf656eb43_25 e
example : tests check_749cf656eb43_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
