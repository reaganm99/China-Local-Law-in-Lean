import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第四十九条（节选）　公民、法人和其他组织都有义务保护生态环境和自然资源，有权对污染环境、破坏生态、损害自然资源的行为进行制止和举报。
分句前提与独立行权核查
-/
def check_289c28b8adbc_49 : Rule :=
  ⟨"公民、法人和其他组织都有义务保护生态环境和自然资源，", "本分句依上下文确定的适用主体", "", "对污染环境、破坏生态、损害自然资源的行为进行制止和举报", .right⟩
theorem rule_289c28b8adbc_49 (e : Evidence) :
    review check_289c28b8adbc_49 e = outcome check_289c28b8adbc_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_289c28b8adbc_49.context = .yes ∧ e.party check_289c28b8adbc_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_289c28b8adbc_49.action = .yes ∧ qualification check_289c28b8adbc_49 e = .yes :=
  review_iff check_289c28b8adbc_49 e
example : tests check_289c28b8adbc_49 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第三十六条（节选）　医疗纠纷发生后，医患双方可以自行协商解决，可以申请医疗纠纷人民调解委员会调解，可以向县级卫生行政部门申请处理，也可以直接向人民法院提起诉讼。
分句前提与独立选择许可核查
-/
def check_eb51bd8a8dac_36 : Rule :=
  ⟨"医疗纠纷发生后，医患双方", "本分句依上下文确定的适用主体", "自行", "协商解决", .choice⟩
theorem rule_eb51bd8a8dac_36 (e : Evidence) :
    review check_eb51bd8a8dac_36 e = outcome check_eb51bd8a8dac_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb51bd8a8dac_36.context = .yes ∧ e.party check_eb51bd8a8dac_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb51bd8a8dac_36.action = .yes ∧ qualification check_eb51bd8a8dac_36 e = .yes :=
  review_iff check_eb51bd8a8dac_36 e
example : tests check_eb51bd8a8dac_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第四十一条（节选）　没有法律依据，未经法定程序，任何单位和个人不得责令银行划转或者冻结外来投资企业及投资者的资产。
分句前提与独立禁止事项核查
-/
def check_29ddc9b31494_41 : Rule :=
  ⟨"没有法律依据，未经法定程序", "任何单位和个人", "", "责令银行划转或者冻结外来投资企业及投资者的资产", .ban⟩
theorem rule_29ddc9b31494_41 (e : Evidence) :
    review check_29ddc9b31494_41 e = outcome check_29ddc9b31494_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_29ddc9b31494_41.context = .yes ∧ e.party check_29ddc9b31494_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29ddc9b31494_41.action = .yes ∧ qualification check_29ddc9b31494_41 e = .yes :=
  review_iff check_29ddc9b31494_41 e
example : tests check_29ddc9b31494_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第三十七条（节选）　发生下列森林火灾，火灾发生地县级人民政府和森林防火指挥机构负责人应当立即赶赴现场组织指挥扑救。
分句前提与独立义务核查
-/
def check_329dec0875f5_37 : Rule :=
  ⟨"发生下列森林火灾", "火灾发生地县级人民政府和森林防火指挥机构负责人", "立即", "赶赴现场组织指挥扑救", .duty⟩
theorem rule_329dec0875f5_37 (e : Evidence) :
    review check_329dec0875f5_37 e = outcome check_329dec0875f5_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_329dec0875f5_37.context = .yes ∧ e.party check_329dec0875f5_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_329dec0875f5_37.action = .yes ∧ qualification check_329dec0875f5_37 e = .yes :=
  review_iff check_329dec0875f5_37 e
example : tests check_329dec0875f5_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第三十八条（节选）　发生下列森林火灾，火灾发生地州（市）人民政府和森林防火指挥机构负责人应当立即赶赴现场，督促、指导或者指挥扑救。
分句前提与独立义务核查
-/
def check_329dec0875f5_38 : Rule :=
  ⟨"发生下列森林火灾", "火灾发生地州（市）人民政府和森林防火指挥机构负责人", "立即", "赶赴现场", .duty⟩
theorem rule_329dec0875f5_38 (e : Evidence) :
    review check_329dec0875f5_38 e = outcome check_329dec0875f5_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_329dec0875f5_38.context = .yes ∧ e.party check_329dec0875f5_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_329dec0875f5_38.action = .yes ∧ qualification check_329dec0875f5_38 e = .yes :=
  review_iff check_329dec0875f5_38 e
example : tests check_329dec0875f5_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第十八条（节选）　在出售苗种前应当对苗种进行检验，未经检验或者检验不合格的苗种不得出售。
分句前提与独立义务核查
-/
def check_2d2efe5c1d31_18 : Rule :=
  ⟨"在出售苗种前", "本分句依上下文确定的适用主体", "", "对苗种进行检验", .duty⟩
theorem rule_2d2efe5c1d31_18 (e : Evidence) :
    review check_2d2efe5c1d31_18 e = outcome check_2d2efe5c1d31_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d2efe5c1d31_18.context = .yes ∧ e.party check_2d2efe5c1d31_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d2efe5c1d31_18.action = .yes ∧ qualification check_2d2efe5c1d31_18 e = .yes :=
  review_iff check_2d2efe5c1d31_18 e
example : tests check_2d2efe5c1d31_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第四十九条（节选）　广播影视、网络视听、文艺团体及有关单位依照国家有关规定，对因涉毒行为被公安机关查处未满3年或者尚未戒除毒瘾的人员，不得邀请其作为主创人员参与制作广播影视节目或者举办、参与文艺演出；
分句前提与独立禁止事项核查
-/
def check_0b7bf317dc4a_49 : Rule :=
  ⟨"广播影视、网络视听、文艺团体及有关单位依照国家有关规定，对因涉毒行为被公安机关查处未满3年或者尚未戒除毒瘾的人员，", "本分句依上下文确定的适用主体", "", "邀请其作为主创人员参与制作广播影视节目或者举办、参与文艺演出", .ban⟩
theorem rule_0b7bf317dc4a_49 (e : Evidence) :
    review check_0b7bf317dc4a_49 e = outcome check_0b7bf317dc4a_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7bf317dc4a_49.context = .yes ∧ e.party check_0b7bf317dc4a_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7bf317dc4a_49.action = .yes ∧ qualification check_0b7bf317dc4a_49 e = .yes :=
  review_iff check_0b7bf317dc4a_49 e
example : tests check_0b7bf317dc4a_49 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第三十一条（节选）　医疗卫生机构、海关、监管场所应当具备相应的艾滋病检测条件，实行备案，分级管理。
分句前提与独立义务核查
-/
def check_e18947a3f914_31 : Rule :=
  ⟨"本条适用范围与共同条件", "医疗卫生机构、海关、监管场所", "", "具备相应的艾滋病检测条件", .duty⟩
theorem rule_e18947a3f914_31 (e : Evidence) :
    review check_e18947a3f914_31 e = outcome check_e18947a3f914_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e18947a3f914_31.context = .yes ∧ e.party check_e18947a3f914_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e18947a3f914_31.action = .yes ∧ qualification check_e18947a3f914_31 e = .yes :=
  review_iff check_e18947a3f914_31 e
example : tests check_e18947a3f914_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第二十四条（节选）　禁止使用罐式专用车辆以外的移动罐体从事危险货物运输。
分句前提与独立禁止事项核查
-/
def check_6110da471c08_24 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "使用罐式专用车辆以外的移动罐体从事危险货物运输", .ban⟩
theorem rule_6110da471c08_24 (e : Evidence) :
    review check_6110da471c08_24 e = outcome check_6110da471c08_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_6110da471c08_24.context = .yes ∧ e.party check_6110da471c08_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6110da471c08_24.action = .yes ∧ qualification check_6110da471c08_24 e = .yes :=
  review_iff check_6110da471c08_24 e
example : tests check_6110da471c08_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
