import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第三十五条（节选）　县（市、区）人民政府应当因地制宜推进厕所粪污分散处理、集中处理或者接入污水管网统一处理，实行“分户改造、集中处理”与单户分散处理相结合，鼓励联户、联村或者村镇一体化治理，推动厕所粪污资源化利用。
适用语境与履行义务
-/
def check_2049b3595901_35 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "因地制宜推进厕所粪污分散处理、集中处理或者接入污水管网统一处理，实行“分户改造、集中处理”与单户分散处理相结合，鼓励联户、联村或者村镇一体化治理，推动厕所粪污资源化利用", .duty⟩
theorem rule_2049b3595901_35 (e : Evidence) :
    review check_2049b3595901_35 e = outcome check_2049b3595901_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_2049b3595901_35.context = .yes ∧ e.party check_2049b3595901_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2049b3595901_35.action = .yes ∧ qualification check_2049b3595901_35 e = .yes :=
  review_iff check_2049b3595901_35 e
example : tests check_2049b3595901_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第二十一条（节选）　未经允许，不得占用他人车位。
适用语境与禁止行为
-/
def check_72aa8655c830_21 : Rule :=
  ⟨"未经允许", "未经允许", "", "占用他人车位", .ban⟩
theorem rule_72aa8655c830_21 (e : Evidence) :
    review check_72aa8655c830_21 e = outcome check_72aa8655c830_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_72aa8655c830_21.context = .yes ∧ e.party check_72aa8655c830_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72aa8655c830_21.action = .yes ∧ qualification check_72aa8655c830_21 e = .yes :=
  review_iff check_72aa8655c830_21 e
example : tests check_72aa8655c830_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
