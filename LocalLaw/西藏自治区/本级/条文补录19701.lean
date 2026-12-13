import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第十四条（节选）　落实天然林、公益林保护制度，禁止滥砍滥伐树木，因地制宜推进国土绿化；
分句前提与独立禁止事项核查
-/
def check_a6481f2fc140_14 : Rule :=
  ⟨"落实天然林、公益林保护制度，", "本分句依上下文确定的适用主体", "", "滥砍滥伐树木", .ban⟩
theorem rule_a6481f2fc140_14 (e : Evidence) :
    review check_a6481f2fc140_14 e = outcome check_a6481f2fc140_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6481f2fc140_14.context = .yes ∧ e.party check_a6481f2fc140_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6481f2fc140_14.action = .yes ∧ qualification check_a6481f2fc140_14 e = .yes :=
  review_iff check_a6481f2fc140_14 e
example : tests check_a6481f2fc140_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第三十五条（节选）　由选民直接选举的人民代表大会代表候选人，一般是本选区的选民，也可以不限于本选区的选民。
分句前提与独立选择许可核查
-/
def check_758e72528b0c_35 : Rule :=
  ⟨"由选民直接选举的人民代表大会代表候选人，一般是本选区的选民，也", "本分句依上下文确定的适用主体", "", "不限于本选区的选民", .choice⟩
theorem rule_758e72528b0c_35 (e : Evidence) :
    review check_758e72528b0c_35 e = outcome check_758e72528b0c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_758e72528b0c_35.context = .yes ∧ e.party check_758e72528b0c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_758e72528b0c_35.action = .yes ∧ qualification check_758e72528b0c_35 e = .yes :=
  review_iff check_758e72528b0c_35 e
example : tests check_758e72528b0c_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第二十六条（节选）　互联网上网服务营业场所营业面积不得低于20平方米，计算机单机占地面积不得低于2平方米。
分句前提与独立禁止事项核查
-/
def check_b62d991f8e76_26 : Rule :=
  ⟨"互联网上网服务营业场所营业面积", "本分句依上下文确定的适用主体", "", "低于20平方米", .ban⟩
theorem rule_b62d991f8e76_26 (e : Evidence) :
    review check_b62d991f8e76_26 e = outcome check_b62d991f8e76_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_b62d991f8e76_26.context = .yes ∧ e.party check_b62d991f8e76_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b62d991f8e76_26.action = .yes ∧ qualification check_b62d991f8e76_26 e = .yes :=
  review_iff check_b62d991f8e76_26 e
example : tests check_b62d991f8e76_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第四十四条（节选）　出版、发行的图书、报刊应当是由国家批准的出版单位的出版物，未经批准的出版物，不得出版、发行。
分句前提与独立义务核查
-/
def check_b62d991f8e76_44 : Rule :=
  ⟨"出版、发行的图书、报刊", "本分句依上下文确定的适用主体", "", "是由国家批准的出版单位的出版物", .duty⟩
theorem rule_b62d991f8e76_44 (e : Evidence) :
    review check_b62d991f8e76_44 e = outcome check_b62d991f8e76_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_b62d991f8e76_44.context = .yes ∧ e.party check_b62d991f8e76_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b62d991f8e76_44.action = .yes ∧ qualification check_b62d991f8e76_44 e = .yes :=
  review_iff check_b62d991f8e76_44 e
example : tests check_b62d991f8e76_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
