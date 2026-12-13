import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第十条（节选）　农业农村部门应当按照合理布局、方便接种的原则指定免疫点。
同一主体整组行为的履行义务
-/
def check_50f446337642_10 : Rule :=
  ⟨"本条适用范围与共同条件", "农业农村部门", "", "按照合理布局、方便接种的原则指定免疫点", .duty⟩
theorem rule_50f446337642_10 (e : Evidence) :
    review check_50f446337642_10 e = outcome check_50f446337642_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_50f446337642_10.context = .yes ∧ e.party check_50f446337642_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50f446337642_10.action = .yes ∧ qualification check_50f446337642_10 e = .yes :=
  review_iff check_50f446337642_10 e
example : tests check_50f446337642_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第二十五条（节选）　县、区人民政府应当通过建设、委托、购买服务等方式设立犬只收容场所，对走失犬、无主犬、没收犬只等实施收容、留检、免疫、救助、处置。
同一主体整组行为的履行义务
-/
def check_50f446337642_25 : Rule :=
  ⟨"本条适用范围与共同条件", "县、区人民政府", "", "通过建设、委托、购买服务等方式设立犬只收容场所，对走失犬、无主犬、没收犬只等实施收容、留检、免疫、救助、处置", .duty⟩
theorem rule_50f446337642_25 (e : Evidence) :
    review check_50f446337642_25 e = outcome check_50f446337642_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_50f446337642_25.context = .yes ∧ e.party check_50f446337642_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50f446337642_25.action = .yes ∧ qualification check_50f446337642_25 e = .yes :=
  review_iff check_50f446337642_25 e
example : tests check_50f446337642_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
