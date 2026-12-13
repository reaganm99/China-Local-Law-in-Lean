import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第三十七条（节选）　城市轨道交通经营单位的列车驾驶员、调度员、行车值班员应当经培训合格后方可上岗作业。
分句前提与独立义务核查
-/
def check_8b2372de0ece_37 : Rule :=
  ⟨"城市轨道交通经营单位的列车驾驶员、调度员、行车值班员", "本分句依上下文确定的适用主体", "", "经培训合格后方可上岗作业", .duty⟩
theorem rule_8b2372de0ece_37 (e : Evidence) :
    review check_8b2372de0ece_37 e = outcome check_8b2372de0ece_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b2372de0ece_37.context = .yes ∧ e.party check_8b2372de0ece_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b2372de0ece_37.action = .yes ∧ qualification check_8b2372de0ece_37 e = .yes :=
  review_iff check_8b2372de0ece_37 e
example : tests check_8b2372de0ece_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第二十四条（节选）　城市供水单位应当定时观测水质状况，发现污染必须立即采取应急措施，并及时向生态环境行政主管部门报告。
分句前提与独立义务核查
-/
def check_db0e6432d667_24 : Rule :=
  ⟨"本条适用范围与共同条件", "城市供水单位", "", "定时观测水质状况", .duty⟩
theorem rule_db0e6432d667_24 (e : Evidence) :
    review check_db0e6432d667_24 e = outcome check_db0e6432d667_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_db0e6432d667_24.context = .yes ∧ e.party check_db0e6432d667_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db0e6432d667_24.action = .yes ∧ qualification check_db0e6432d667_24 e = .yes :=
  review_iff check_db0e6432d667_24 e
example : tests check_db0e6432d667_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第五十八条（节选）　禁止任何单位和个人在区县人民政府和开发区管理委员会划定的禁止区域露天烧烤食品、骑墙烧烤食品或者为露天烧烤食品、骑墙烧烤食品提供场地。
分句前提与独立禁止事项核查
-/
def check_cb6296618fdc_58 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人在区县人民政府和开发区管理委员会划定的禁止区域露天烧烤食品、骑墙烧烤食品或者为露天烧烤食品、骑墙烧烤食品提供场地", .ban⟩
theorem rule_cb6296618fdc_58 (e : Evidence) :
    review check_cb6296618fdc_58 e = outcome check_cb6296618fdc_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb6296618fdc_58.context = .yes ∧ e.party check_cb6296618fdc_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb6296618fdc_58.action = .yes ∧ qualification check_cb6296618fdc_58 e = .yes :=
  review_iff check_cb6296618fdc_58 e
example : tests check_cb6296618fdc_58 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第十二条（节选）　灞河重点区域内高层建筑应当错落设计，相邻等高的高层建筑不得超过三栋。
分句前提与独立义务核查
-/
def check_fb8aa0af7602_12 : Rule :=
  ⟨"灞河重点区域内高层建筑", "本分句依上下文确定的适用主体", "", "错落设计", .duty⟩
theorem rule_fb8aa0af7602_12 (e : Evidence) :
    review check_fb8aa0af7602_12 e = outcome check_fb8aa0af7602_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb8aa0af7602_12.context = .yes ∧ e.party check_fb8aa0af7602_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb8aa0af7602_12.action = .yes ∧ qualification check_fb8aa0af7602_12 e = .yes :=
  review_iff check_fb8aa0af7602_12 e
example : tests check_fb8aa0af7602_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第二十六条（节选）　依据本条例有关规定所处罚款和没收的非法所得，应当全额上缴同级财政。
分句前提与独立义务核查
-/
def check_3b62a3db8c7f_26 : Rule :=
  ⟨"依据本条例有关规定所处罚款和没收的非法所得，", "本分句依上下文确定的适用主体", "", "全额上缴同级财政", .duty⟩
theorem rule_3b62a3db8c7f_26 (e : Evidence) :
    review check_3b62a3db8c7f_26 e = outcome check_3b62a3db8c7f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b62a3db8c7f_26.context = .yes ∧ e.party check_3b62a3db8c7f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b62a3db8c7f_26.action = .yes ∧ qualification check_3b62a3db8c7f_26 e = .yes :=
  review_iff check_3b62a3db8c7f_26 e
example : tests check_3b62a3db8c7f_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
