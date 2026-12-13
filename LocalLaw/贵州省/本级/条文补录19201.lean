import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第十五条（节选）　企业职工有选举和被选举为职工代表大会代表的权利。
明文权利的行使记录
-/
def check_4217b32fbe9f_15 : Rule :=
  ⟨"企业职工", "本分句依上下文确定的适用主体", "", "选举和被选举为职工代表大会代表", .right⟩
theorem rule_4217b32fbe9f_15 (e : Evidence) :
    review check_4217b32fbe9f_15 e = outcome check_4217b32fbe9f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_4217b32fbe9f_15.context = .yes ∧ e.party check_4217b32fbe9f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4217b32fbe9f_15.action = .yes ∧ qualification check_4217b32fbe9f_15 e = .yes :=
  review_iff check_4217b32fbe9f_15 e
example : tests check_4217b32fbe9f_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第十四条（节选）　集体资产经营者的合法权益受法律保护，享有合同规定的权利，
明文权利的行使记录
-/
def check_32375b969118_14 : Rule :=
  ⟨"集体资产经营者的合法权益受法律保护，", "本分句依上下文确定的适用主体", "", "合同规定", .right⟩
theorem rule_32375b969118_14 (e : Evidence) :
    review check_32375b969118_14 e = outcome check_32375b969118_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_32375b969118_14.context = .yes ∧ e.party check_32375b969118_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32375b969118_14.action = .yes ∧ qualification check_32375b969118_14 e = .yes :=
  review_iff check_32375b969118_14 e
example : tests check_32375b969118_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第七条（节选）　单位和个人有享受整洁、优美城市市容和环境卫生的权利，
明文权利的行使记录
-/
def check_6e072db017af_7 : Rule :=
  ⟨"本条适用范围与共同条件", "单位和个人", "", "享受整洁、优美城市市容和环境卫生", .right⟩
theorem rule_6e072db017af_7 (e : Evidence) :
    review check_6e072db017af_7 e = outcome check_6e072db017af_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e072db017af_7.context = .yes ∧ e.party check_6e072db017af_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e072db017af_7.action = .yes ∧ qualification check_6e072db017af_7 e = .yes :=
  review_iff check_6e072db017af_7 e
example : tests check_6e072db017af_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第九条（节选）　消费者享有依法成立维护自身合法权益的社会组织的权利。
明文权利的行使记录
-/
def check_e89378e5bdcf_9 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "依法成立维护自身合法权益的社会组织", .right⟩
theorem rule_e89378e5bdcf_9 (e : Evidence) :
    review check_e89378e5bdcf_9 e = outcome check_e89378e5bdcf_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e89378e5bdcf_9.context = .yes ∧ e.party check_e89378e5bdcf_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e89378e5bdcf_9.action = .yes ∧ qualification check_e89378e5bdcf_9 e = .yes :=
  review_iff check_e89378e5bdcf_9 e
example : tests check_e89378e5bdcf_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第四条（节选）　所有单位和个人均有参加爱国卫生活动的义务，
明文义务的履行记录
-/
def check_75633743746a_4 : Rule :=
  ⟨"本条适用范围与共同条件", "所有单位和个人", "", "参加爱国卫生活动", .duty⟩
theorem rule_75633743746a_4 (e : Evidence) :
    review check_75633743746a_4 e = outcome check_75633743746a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_75633743746a_4.context = .yes ∧ e.party check_75633743746a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75633743746a_4.action = .yes ∧ qualification check_75633743746a_4 e = .yes :=
  review_iff check_75633743746a_4 e
example : tests check_75633743746a_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第十八条（节选）　探矿权人在登记的勘查区域内，享有勘查有关矿产资源并依法取得采矿权的权利。
明文权利的行使记录
-/
def check_7d8b127ab40a_18 : Rule :=
  ⟨"探矿权人在登记的勘查区域内，", "本分句依上下文确定的适用主体", "", "勘查有关矿产资源并依法取得采矿权", .right⟩
theorem rule_7d8b127ab40a_18 (e : Evidence) :
    review check_7d8b127ab40a_18 e = outcome check_7d8b127ab40a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d8b127ab40a_18.context = .yes ∧ e.party check_7d8b127ab40a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d8b127ab40a_18.action = .yes ∧ qualification check_7d8b127ab40a_18 e = .yes :=
  review_iff check_7d8b127ab40a_18 e
example : tests check_7d8b127ab40a_18 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
