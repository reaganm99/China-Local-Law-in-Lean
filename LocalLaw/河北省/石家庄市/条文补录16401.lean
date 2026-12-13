import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第四十条（节选）　禁止在重点管理区内从事犬只经营性养殖和销售活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f99258281e6d_40 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在重点管理区内从事犬只经营性养殖和销售活动", .ban⟩
theorem rule_f99258281e6d_40 (e : Evidence) :
    review check_f99258281e6d_40 e = outcome check_f99258281e6d_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_f99258281e6d_40.context = .yes ∧ e.party check_f99258281e6d_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f99258281e6d_40.action = .yes ∧ qualification check_f99258281e6d_40 e = .yes :=
  review_iff check_f99258281e6d_40 e
example : tests check_f99258281e6d_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第二十一条（节选）　城市更新活动应当坚持还空间于城市、还绿地于人民、还公共配套服务于社会的理念，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f15c3b689913_21 : Rule :=
  ⟨"本条适用范围与共同条件", "城市更新活动", "", "坚持还空间于城市、还绿地于人民、还公共配套服务于社会的理念", .duty⟩
theorem rule_f15c3b689913_21 (e : Evidence) :
    review check_f15c3b689913_21 e = outcome check_f15c3b689913_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f15c3b689913_21.context = .yes ∧ e.party check_f15c3b689913_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f15c3b689913_21.action = .yes ∧ qualification check_f15c3b689913_21 e = .yes :=
  review_iff check_f15c3b689913_21 e
example : tests check_f15c3b689913_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第二十三条（节选）　城市管理综合行政执法部门在集中行使行政处罚权时，应当全面、客观、公正地进行调查、取证，遵照法定程序开展执法活动。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9a37abb5fb9a_23 : Rule :=
  ⟨"城市管理综合行政执法部门在集中行使行政处罚权时，", "本分句依上下文确定的适用主体", "", "全面、客观、公正地进行调查、取证，遵照法定程序开展执法活动", .duty⟩
theorem rule_9a37abb5fb9a_23 (e : Evidence) :
    review check_9a37abb5fb9a_23 e = outcome check_9a37abb5fb9a_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a37abb5fb9a_23.context = .yes ∧ e.party check_9a37abb5fb9a_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a37abb5fb9a_23.action = .yes ∧ qualification check_9a37abb5fb9a_23 e = .yes :=
  review_iff check_9a37abb5fb9a_23 e
example : tests check_9a37abb5fb9a_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第十九条（节选）　对不符合历史文化名城保护规划、影响古城风貌的建（构）筑物，应当依法逐步改造或者拆除。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_705e708effef_19 : Rule :=
  ⟨"对不符合历史文化名城保护规划、影响古城风貌的建（构）筑物，", "本分句依上下文确定的适用主体", "", "依法逐步改造或者拆除", .duty⟩
theorem rule_705e708effef_19 (e : Evidence) :
    review check_705e708effef_19 e = outcome check_705e708effef_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_705e708effef_19.context = .yes ∧ e.party check_705e708effef_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_705e708effef_19.action = .yes ∧ qualification check_705e708effef_19 e = .yes :=
  review_iff check_705e708effef_19 e
example : tests check_705e708effef_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第二十九条（节选）　严禁任何人在文物、名胜古迹、历史建筑、传统民居上进行刻划、污损或者擅自张贴悬挂等行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_705e708effef_29 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何人在文物、名胜古迹、历史建筑、传统民居上进行刻划、污损或者擅自张贴悬挂等行为", .ban⟩
theorem rule_705e708effef_29 (e : Evidence) :
    review check_705e708effef_29 e = outcome check_705e708effef_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_705e708effef_29.context = .yes ∧ e.party check_705e708effef_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_705e708effef_29.action = .yes ∧ qualification check_705e708effef_29 e = .yes :=
  review_iff check_705e708effef_29 e
example : tests check_705e708effef_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第十八条（节选）　禁止在耕地、林地，名胜古迹区、文物保护区、风景区、水源和水库保护区，河流堤坝和铁路、公路两侧设置墓地。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dca72305f2b7_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在耕地、林地，名胜古迹区、文物保护区、风景区、水源和水库保护区，河流堤坝和铁路、公路两侧设置墓地", .ban⟩
theorem rule_dca72305f2b7_18 (e : Evidence) :
    review check_dca72305f2b7_18 e = outcome check_dca72305f2b7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_dca72305f2b7_18.context = .yes ∧ e.party check_dca72305f2b7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dca72305f2b7_18.action = .yes ∧ qualification check_dca72305f2b7_18 e = .yes :=
  review_iff check_dca72305f2b7_18 e
example : tests check_dca72305f2b7_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第三十四条（节选）　市、县(市、区)人民政府或者其爱卫会应当对达到卫生标准的村镇和单位授予相应的卫生村镇、卫生先进单位称号;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b79d3df4ead1_34 : Rule :=
  ⟨"市、县(市、区)人民政府或者其爱卫会", "本分句依上下文确定的适用主体", "", "对达到卫生标准的村镇和单位授予相应的卫生村镇、卫生先进单位称号", .duty⟩
theorem rule_b79d3df4ead1_34 (e : Evidence) :
    review check_b79d3df4ead1_34 e = outcome check_b79d3df4ead1_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_b79d3df4ead1_34.context = .yes ∧ e.party check_b79d3df4ead1_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b79d3df4ead1_34.action = .yes ∧ qualification check_b79d3df4ead1_34 e = .yes :=
  review_iff check_b79d3df4ead1_34 e
example : tests check_b79d3df4ead1_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第三十八条（节选）　情节严重的,市、县(市、区)爱卫会应当建议有权机关或者报告同级人民政府对该单位或者单位负责人和直接责任人追究行政责任。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b79d3df4ead1_38 : Rule :=
  ⟨"情节严重的,市、县(市、区)爱卫会", "本分句依上下文确定的适用主体", "", "建议有权机关或者报告同级人民政府对该单位或者单位负责人和直接责任人追究行政责任", .duty⟩
theorem rule_b79d3df4ead1_38 (e : Evidence) :
    review check_b79d3df4ead1_38 e = outcome check_b79d3df4ead1_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_b79d3df4ead1_38.context = .yes ∧ e.party check_b79d3df4ead1_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b79d3df4ead1_38.action = .yes ∧ qualification check_b79d3df4ead1_38 e = .yes :=
  review_iff check_b79d3df4ead1_38 e
example : tests check_b79d3df4ead1_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
