import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第二十九条（节选）　养老机构应当加强安全管理，
首项明确行为的履行义务
-/
def check_0b0128ef2a8e_29 : Rule :=
  ⟨"本条适用范围与共同条件", "养老机构", "", "加强安全管理", .duty⟩
theorem rule_0b0128ef2a8e_29 (e : Evidence) :
    review check_0b0128ef2a8e_29 e = outcome check_0b0128ef2a8e_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b0128ef2a8e_29.context = .yes ∧ e.party check_0b0128ef2a8e_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b0128ef2a8e_29.action = .yes ∧ qualification check_0b0128ef2a8e_29 e = .yes :=
  review_iff check_0b0128ef2a8e_29 e
example : tests check_0b0128ef2a8e_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第五十二条（节选）　报请批准的地方性法规，省人民代表大会常务委员会要求修改后另行报请批准的，法制委员会可以根据修改意见进行审议、修改，
首项明确行为的选择办理
-/
def check_87603b381bc0_52 : Rule :=
  ⟨"报请批准的地方性法规，省人民代表大会常务委员会要求修改后另行报请批准的", "法制委员会", "", "根据修改意见进行审议、修改", .choice⟩
theorem rule_87603b381bc0_52 (e : Evidence) :
    review check_87603b381bc0_52 e = outcome check_87603b381bc0_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_87603b381bc0_52.context = .yes ∧ e.party check_87603b381bc0_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87603b381bc0_52.action = .yes ∧ qualification check_87603b381bc0_52 e = .yes :=
  review_iff check_87603b381bc0_52 e
example : tests check_87603b381bc0_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第二十二条（节选）　新建、扩建、改建建设项目不得擅自填堵或者改变原有的防洪排涝体系，
首项明确行为的禁止行为
-/
def check_39f3af7ad3ce_22 : Rule :=
  ⟨"本条适用范围与共同条件", "新建、扩建、改建建设项目", "擅自", "填堵或者改变原有的防洪排涝体系", .ban⟩
theorem rule_39f3af7ad3ce_22 (e : Evidence) :
    review check_39f3af7ad3ce_22 e = outcome check_39f3af7ad3ce_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_39f3af7ad3ce_22.context = .yes ∧ e.party check_39f3af7ad3ce_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39f3af7ad3ce_22.action = .yes ∧ qualification check_39f3af7ad3ce_22 e = .yes :=
  review_iff check_39f3af7ad3ce_22 e
example : tests check_39f3af7ad3ce_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《南通市生态环境损害赔偿程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
原文节选
第六条（节选）　相关行政机关在查处违法行为过程中，应当同时收集与生态环境损害有关的证据，
首项明确行为的履行义务
-/
def check_7e454b7ad512_6 : Rule :=
  ⟨"相关行政机关在查处违法行为过程中，", "本分句依上下文确定的适用主体", "", "同时收集与生态环境损害有关的证据", .duty⟩
theorem rule_7e454b7ad512_6 (e : Evidence) :
    review check_7e454b7ad512_6 e = outcome check_7e454b7ad512_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e454b7ad512_6.context = .yes ∧ e.party check_7e454b7ad512_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e454b7ad512_6.action = .yes ∧ qualification check_7e454b7ad512_6 e = .yes :=
  review_iff check_7e454b7ad512_6 e
example : tests check_7e454b7ad512_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
