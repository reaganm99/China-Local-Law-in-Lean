import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第四十四条（节选）　中医药专业技术人员应当按照规定参加继续教育，继续教育应当以中医药内容为主，所在机构应当为其接受继续教育创造条件。
分句前提与独立义务核查
-/
def check_d630eb2dfddc_44 : Rule :=
  ⟨"本条适用范围与共同条件", "中医药专业技术人员", "", "按照规定参加继续教育", .duty⟩
theorem rule_d630eb2dfddc_44 (e : Evidence) :
    review check_d630eb2dfddc_44 e = outcome check_d630eb2dfddc_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_d630eb2dfddc_44.context = .yes ∧ e.party check_d630eb2dfddc_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d630eb2dfddc_44.action = .yes ∧ qualification check_d630eb2dfddc_44 e = .yes :=
  review_iff check_d630eb2dfddc_44 e
example : tests check_d630eb2dfddc_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第四十七条（节选）　其中，犬牌费用应当依法核定。
分句前提与独立义务核查
-/
def check_94ba3c592b64_47 : Rule :=
  ⟨"其中", "犬牌费用", "", "依法核定", .duty⟩
theorem rule_94ba3c592b64_47 (e : Evidence) :
    review check_94ba3c592b64_47 e = outcome check_94ba3c592b64_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_94ba3c592b64_47.context = .yes ∧ e.party check_94ba3c592b64_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94ba3c592b64_47.action = .yes ∧ qualification check_94ba3c592b64_47 e = .yes :=
  review_iff check_94ba3c592b64_47 e
example : tests check_94ba3c592b64_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第七十一条（节选）　交付市人民代表大会或者市人民代表大会常务委员会全体会议表决未获得通过的法规案，提案人认为确有必要制定该法规，可以按照本条例规定的程序重新提出，由主席团或者主任会议决定是否列入会议议程。
分句前提与独立选择许可核查
-/
def check_6e1533977beb_71 : Rule :=
  ⟨"交付市人民代表大会或者市人民代表大会常务委员会全体会议表决未获得通过的法规案，提案人认为确有必要制定该法规，", "本分句依上下文确定的适用主体", "", "按照本条例规定的程序重新提出", .choice⟩
theorem rule_6e1533977beb_71 (e : Evidence) :
    review check_6e1533977beb_71 e = outcome check_6e1533977beb_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e1533977beb_71.context = .yes ∧ e.party check_6e1533977beb_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e1533977beb_71.action = .yes ∧ qualification check_6e1533977beb_71 e = .yes :=
  review_iff check_6e1533977beb_71 e
example : tests check_6e1533977beb_71 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第三十条（节选）　旅游者对旅游经营者的资质、相关旅游产品和服务及价格等享有真实、完整的知情权，有权对旅游经营者及其从业人员的违法行为或者未按约定提供产品和服务进行举报、投诉。
分句前提与独立行权核查
-/
def check_f9de6045d20c_30 : Rule :=
  ⟨"旅游者对旅游经营者的资质、相关旅游产品和服务及价格等享有真实、完整的知情权，", "本分句依上下文确定的适用主体", "", "对旅游经营者及其从业人员的违法行为或者未按约定提供产品和服务进行举报、投诉", .right⟩
theorem rule_f9de6045d20c_30 (e : Evidence) :
    review check_f9de6045d20c_30 e = outcome check_f9de6045d20c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9de6045d20c_30.context = .yes ∧ e.party check_f9de6045d20c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9de6045d20c_30.action = .yes ∧ qualification check_f9de6045d20c_30 e = .yes :=
  review_iff check_f9de6045d20c_30 e
example : tests check_f9de6045d20c_30 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第八条（节选）　林地的所有权分为国家所有和集体所有。
分句前提与独立行权核查
-/
def check_2e959ad86fb5_8 : Rule :=
  ⟨"林地的所", "本分句依上下文确定的适用主体", "", "分为国家所有和集体所有", .right⟩
theorem rule_2e959ad86fb5_8 (e : Evidence) :
    review check_2e959ad86fb5_8 e = outcome check_2e959ad86fb5_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e959ad86fb5_8.context = .yes ∧ e.party check_2e959ad86fb5_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e959ad86fb5_8.action = .yes ∧ qualification check_2e959ad86fb5_8 e = .yes :=
  review_iff check_2e959ad86fb5_8 e
example : tests check_2e959ad86fb5_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
