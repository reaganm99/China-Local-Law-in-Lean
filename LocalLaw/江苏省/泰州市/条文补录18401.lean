import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第五十九条（节选）　报请批准的地方性法规，省人民代表大会常务委员会会议审议未予批准的，法制委员会可以根据省人民代表大会常务委员会提出的修改意见进行审议、修改，
首项明确行为的选择办理
-/
def check_d069e9d7b926_59 : Rule :=
  ⟨"报请批准的地方性法规，省人民代表大会常务委员会会议审议未予批准的", "法制委员会", "", "根据省人民代表大会常务委员会提出的修改意见进行审议、修改", .choice⟩
theorem rule_d069e9d7b926_59 (e : Evidence) :
    review check_d069e9d7b926_59 e = outcome check_d069e9d7b926_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_d069e9d7b926_59.context = .yes ∧ e.party check_d069e9d7b926_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d069e9d7b926_59.action = .yes ∧ qualification check_d069e9d7b926_59 e = .yes :=
  review_iff check_d069e9d7b926_59 e
example : tests check_d069e9d7b926_59 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《泰州市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
原文节选
第十一条（节选）　市交通运输部门应当会同市公安机关交通管理等部门建立快速救援清障联动机制，
首项明确行为的履行义务
-/
def check_1dec30e61c4c_11 : Rule :=
  ⟨"本条适用范围与共同条件", "市交通运输部门", "", "会同市公安机关交通管理等部门建立快速救援清障联动机制", .duty⟩
theorem rule_1dec30e61c4c_11 (e : Evidence) :
    review check_1dec30e61c4c_11 e = outcome check_1dec30e61c4c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1dec30e61c4c_11.context = .yes ∧ e.party check_1dec30e61c4c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1dec30e61c4c_11.action = .yes ∧ qualification check_1dec30e61c4c_11 e = .yes :=
  review_iff check_1dec30e61c4c_11 e
example : tests check_1dec30e61c4c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第十九条（节选）　利用居民住房提供养老、校外培训、托管服务的，应当落实防火分隔、安全疏散等消防安全措施，
首项明确行为的履行义务
-/
def check_4aaa91f4290a_19 : Rule :=
  ⟨"利用居民住房提供养老、校外培训、托管服务的，", "本分句依上下文确定的适用主体", "", "落实防火分隔、安全疏散等消防安全措施", .duty⟩
theorem rule_4aaa91f4290a_19 (e : Evidence) :
    review check_4aaa91f4290a_19 e = outcome check_4aaa91f4290a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4aaa91f4290a_19.context = .yes ∧ e.party check_4aaa91f4290a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4aaa91f4290a_19.action = .yes ∧ qualification check_4aaa91f4290a_19 e = .yes :=
  review_iff check_4aaa91f4290a_19 e
example : tests check_4aaa91f4290a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
