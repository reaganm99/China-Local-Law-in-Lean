import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第八条（节选）　共产主义青年团、妇女联合会等单位应当发挥青少年服务热线、妇女维权公益服务热线等作用，提供与预防未成年人犯罪相关的法律法规、家庭教育、心理健康等方面的咨询、帮助，受理或者转介涉及未成年人犯罪的投诉、举报。
适用语境与履行义务
-/
def check_fc1e13203ac4_8 : Rule :=
  ⟨"共产主义青年团、妇女联合会等单位", "共产主义青年团、妇女联合会等单位", "", "发挥青少年服务热线、妇女维权公益服务热线等作用，提供与预防未成年人犯罪相关的法律法规、家庭教育、心理健康等方面的咨询、帮助，受理或者转介涉及未成年人犯罪的投诉、举报", .duty⟩
theorem rule_fc1e13203ac4_8 (e : Evidence) :
    review check_fc1e13203ac4_8 e = outcome check_fc1e13203ac4_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc1e13203ac4_8.context = .yes ∧ e.party check_fc1e13203ac4_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc1e13203ac4_8.action = .yes ∧ qualification check_fc1e13203ac4_8 e = .yes :=
  review_iff check_fc1e13203ac4_8 e
example : tests check_fc1e13203ac4_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
