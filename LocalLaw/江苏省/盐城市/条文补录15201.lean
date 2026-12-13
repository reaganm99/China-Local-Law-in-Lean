import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第四条（节选）　淮剧保护应当坚持以社会主义核心价值观为引领，坚守中华文化立场，传承中华文化基因，贯彻科学保护、合理利用、守正创新、传承发展的方针，坚持政府负责、部门协同、社会参与的原则，服务当代、造福人民，增强群众的参与感、获得感、认同感。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_d3e36e1a80fc_4 : Rule :=
  ⟨"淮剧保护", "淮剧保护", "", "坚持以社会主义核心价值观为引领，坚守中华文化立场，传承中华文化基因，贯彻科学保护、合理利用、守正创新、传承发展的方针，坚持政府负责、部门协同、社会参与的原则，服务当代、造福人民，增强群众的参与感、获得感、认同感", .duty⟩
theorem rule_d3e36e1a80fc_4 (e : Evidence) :
    review check_d3e36e1a80fc_4 e = outcome check_d3e36e1a80fc_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3e36e1a80fc_4.context = .yes ∧ e.party check_d3e36e1a80fc_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3e36e1a80fc_4.action = .yes ∧ qualification check_d3e36e1a80fc_4 e = .yes :=
  review_iff check_d3e36e1a80fc_4 e
example : tests check_d3e36e1a80fc_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
