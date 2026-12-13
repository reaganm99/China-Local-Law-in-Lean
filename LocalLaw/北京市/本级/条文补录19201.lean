import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第十四条（节选）　经营集体资产的集体或者个人，享有合同规定的经营权和收益权，有管理、保护和按照合同规定的用途合理利用集体资产的权利和义务。
明文权利的行使记录
-/
def check_e89f1cef2b5d_14 : Rule :=
  ⟨"经营集体资产的集体或者个人，享有合同规定的经营权和收益权，", "本分句依上下文确定的适用主体", "", "管理、保护和按照合同规定的用途合理利用集体资产", .right⟩
theorem rule_e89f1cef2b5d_14 (e : Evidence) :
    review check_e89f1cef2b5d_14 e = outcome check_e89f1cef2b5d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e89f1cef2b5d_14.context = .yes ∧ e.party check_e89f1cef2b5d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e89f1cef2b5d_14.action = .yes ∧ qualification check_e89f1cef2b5d_14 e = .yes :=
  review_iff check_e89f1cef2b5d_14 e
example : tests check_e89f1cef2b5d_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第七条（节选）　任何单位和个人都有享受整洁优美市容环境的权利，
明文权利的行使记录
-/
def check_eece1816ecf7_7 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "享受整洁优美市容环境", .right⟩
theorem rule_eece1816ecf7_7 (e : Evidence) :
    review check_eece1816ecf7_7 e = outcome check_eece1816ecf7_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_eece1816ecf7_7.context = .yes ∧ e.party check_eece1816ecf7_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eece1816ecf7_7.action = .yes ∧ qualification check_eece1816ecf7_7 e = .yes :=
  review_iff check_eece1816ecf7_7 e
example : tests check_eece1816ecf7_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第十七条（节选）　老年人有依法继承配偶、父母、子女及其他亲属的遗产和接受遗赠的权利。
明文权利的行使记录
-/
def check_e5aafec255f5_17 : Rule :=
  ⟨"老年人", "本分句依上下文确定的适用主体", "", "依法继承配偶、父母、子女及其他亲属的遗产和接受遗赠", .right⟩
theorem rule_e5aafec255f5_17 (e : Evidence) :
    review check_e5aafec255f5_17 e = outcome check_e5aafec255f5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5aafec255f5_17.context = .yes ∧ e.party check_e5aafec255f5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5aafec255f5_17.action = .yes ∧ qualification check_e5aafec255f5_17 e = .yes :=
  review_iff check_e5aafec255f5_17 e
example : tests check_e5aafec255f5_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
