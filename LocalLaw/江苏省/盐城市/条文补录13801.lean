import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第四十一条（节选）　实行政务服务“好差评”制度，经营主体和社会公众可以通过线上线下渠道评价政务服务事项办理情况。
适用语境与选择办理
-/
def check_6933ba02e798_41 : Rule :=
  ⟨"实行政务服务“好差评”制度", "经营主体和社会公众", "", "通过线上线下渠道评价政务服务事项办理情况", .choice⟩
theorem rule_6933ba02e798_41 (e : Evidence) :
    review check_6933ba02e798_41 e = outcome check_6933ba02e798_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_6933ba02e798_41.context = .yes ∧ e.party check_6933ba02e798_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6933ba02e798_41.action = .yes ∧ qualification check_6933ba02e798_41 e = .yes :=
  review_iff check_6933ba02e798_41 e
example : tests check_6933ba02e798_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第二十条（节选）　向社会提供有偿停车服务的停车设施，经营管理者应当依法办理市场主体登记。
限定方式与履行义务
-/
def check_03b784ddc9c4_20 : Rule :=
  ⟨"向社会提供有偿停车服务的停车设施", "经营管理者", "依法", "办理市场主体登记", .duty⟩
theorem rule_03b784ddc9c4_20 (e : Evidence) :
    review check_03b784ddc9c4_20 e = outcome check_03b784ddc9c4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_03b784ddc9c4_20.context = .yes ∧ e.party check_03b784ddc9c4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03b784ddc9c4_20.action = .yes ∧ qualification check_03b784ddc9c4_20 e = .yes :=
  review_iff check_03b784ddc9c4_20 e
example : tests check_03b784ddc9c4_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第十三条（节选）　母犬繁育幼犬的，养犬人应当在幼犬出生满三个月前将超过限养数量的犬只自行妥善处理或者送交犬只留检机构。
适用语境与履行义务
-/
def check_4fa7f10b09c5_13 : Rule :=
  ⟨"母犬繁育幼犬的", "养犬人", "", "在幼犬出生满三个月前将超过限养数量的犬只自行妥善处理或者送交犬只留检机构", .duty⟩
theorem rule_4fa7f10b09c5_13 (e : Evidence) :
    review check_4fa7f10b09c5_13 e = outcome check_4fa7f10b09c5_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fa7f10b09c5_13.context = .yes ∧ e.party check_4fa7f10b09c5_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fa7f10b09c5_13.action = .yes ∧ qualification check_4fa7f10b09c5_13 e = .yes :=
  review_iff check_4fa7f10b09c5_13 e
example : tests check_4fa7f10b09c5_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第三条（节选）　安全生产工作应当坚持以人民为中心，树立安全发展理念，坚持安全第一、预防为主、综合治理的方针。
适用语境与履行义务
-/
def check_0919c8706069_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "坚持以人民为中心，树立安全发展理念，坚持安全第一、预防为主、综合治理的方针", .duty⟩
theorem rule_0919c8706069_3 (e : Evidence) :
    review check_0919c8706069_3 e = outcome check_0919c8706069_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0919c8706069_3.context = .yes ∧ e.party check_0919c8706069_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0919c8706069_3.action = .yes ∧ qualification check_0919c8706069_3 e = .yes :=
  review_iff check_0919c8706069_3 e
example : tests check_0919c8706069_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第十五条（节选）　生产经营单位使用的被派遣劳动者，应当计入从业人员总数。
适用语境与履行义务
-/
def check_0919c8706069_15 : Rule :=
  ⟨"生产经营单位使用的被派遣劳动者", "生产经营单位使用的被派遣劳动者", "", "计入从业人员总数", .duty⟩
theorem rule_0919c8706069_15 (e : Evidence) :
    review check_0919c8706069_15 e = outcome check_0919c8706069_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0919c8706069_15.context = .yes ∧ e.party check_0919c8706069_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0919c8706069_15.action = .yes ∧ qualification check_0919c8706069_15 e = .yes :=
  review_iff check_0919c8706069_15 e
example : tests check_0919c8706069_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第四十三条（节选）　残疾人可以携带有识别标识的服务犬乘坐出租汽车。
适用语境与选择办理
-/
def check_2b8fd40a3316_43 : Rule :=
  ⟨"残疾人", "残疾人", "", "携带有识别标识的服务犬乘坐出租汽车", .choice⟩
theorem rule_2b8fd40a3316_43 (e : Evidence) :
    review check_2b8fd40a3316_43 e = outcome check_2b8fd40a3316_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b8fd40a3316_43.context = .yes ∧ e.party check_2b8fd40a3316_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b8fd40a3316_43.action = .yes ∧ qualification check_2b8fd40a3316_43 e = .yes :=
  review_iff check_2b8fd40a3316_43 e
example : tests check_2b8fd40a3316_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
