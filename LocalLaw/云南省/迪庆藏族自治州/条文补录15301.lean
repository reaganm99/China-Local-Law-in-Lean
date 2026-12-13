import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第十七条（节选）　农药、化肥等农用化学物品的包装物以及农用薄膜、育苗器具等农业废弃物应当安全及时处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9c91266d1792_17 : Rule :=
  ⟨"农药、化肥等农用化学物品的包装物以及农用薄膜、育苗器具等农业废弃物", "本分句依上下文确定的适用主体", "", "安全及时处置", .duty⟩
theorem rule_9c91266d1792_17 (e : Evidence) :
    review check_9c91266d1792_17 e = outcome check_9c91266d1792_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c91266d1792_17.context = .yes ∧ e.party check_9c91266d1792_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c91266d1792_17.action = .yes ∧ qualification check_9c91266d1792_17 e = .yes :=
  review_iff check_9c91266d1792_17 e
example : tests check_9c91266d1792_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第四条（节选）　非物质文化遗产保护应当弘扬社会主义核心价值观，贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、社会参与、长远规划、分步实施、分类保护的原则，注重其真实性、整体性和传承性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ec0b2def8e8_4 : Rule :=
  ⟨"非物质文化遗产保护", "非物质文化遗产保护", "", "弘扬社会主义核心价值观，贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、社会参与、长远规划、分步实施、分类保护的原则，注重其真实性、整体性和传承性", .duty⟩
theorem rule_5ec0b2def8e8_4 (e : Evidence) :
    review check_5ec0b2def8e8_4 e = outcome check_5ec0b2def8e8_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ec0b2def8e8_4.context = .yes ∧ e.party check_5ec0b2def8e8_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ec0b2def8e8_4.action = .yes ∧ qualification check_5ec0b2def8e8_4 e = .yes :=
  review_iff check_5ec0b2def8e8_4 e
example : tests check_5ec0b2def8e8_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第十五条（节选）　自治州、县（市）文化主管部门和非物质文化遗产保护机构的工作人员，不直接参与非物质文化遗产传承活动的人员，不得认定为代表性传承人。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ec0b2def8e8_15 : Rule :=
  ⟨"自治州、县（市）文化主管部门和非物质文化遗产保护机构的工作人员，不直接参与非物质文化遗产传承活动的人员，", "本分句依上下文确定的适用主体", "", "认定为代表性传承人", .ban⟩
theorem rule_5ec0b2def8e8_15 (e : Evidence) :
    review check_5ec0b2def8e8_15 e = outcome check_5ec0b2def8e8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ec0b2def8e8_15.context = .yes ∧ e.party check_5ec0b2def8e8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ec0b2def8e8_15.action = .yes ∧ qualification check_5ec0b2def8e8_15 e = .yes :=
  review_iff check_5ec0b2def8e8_15 e
example : tests check_5ec0b2def8e8_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第三十三条（节选）　城市园林绿化应当因地制宜，优先选用地方特色植物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1d9ccb0f1607_33 : Rule :=
  ⟨"城市园林绿化", "本分句依上下文确定的适用主体", "", "因地制宜，优先选用地方特色植物", .duty⟩
theorem rule_1d9ccb0f1607_33 (e : Evidence) :
    review check_1d9ccb0f1607_33 e = outcome check_1d9ccb0f1607_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d9ccb0f1607_33.context = .yes ∧ e.party check_1d9ccb0f1607_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d9ccb0f1607_33.action = .yes ∧ qualification check_1d9ccb0f1607_33 e = .yes :=
  review_iff check_1d9ccb0f1607_33 e
example : tests check_1d9ccb0f1607_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
