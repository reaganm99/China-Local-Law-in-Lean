import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第十七条（节选）　聚居的少数民族多或者人口居住分散的县、自治县、乡、民族乡，经省人民代表大会常务委员会决定，代表名额可以另加百分之五。
适用语境与选择办理
-/
def check_b609e7393bec_17 : Rule :=
  ⟨"聚居的少数民族多或者人口居住分散的县、自治县、乡、民族乡，经省人民代表大会常务委员会决定", "代表名额", "", "另加百分之五", .choice⟩
theorem rule_b609e7393bec_17 (e : Evidence) :
    review check_b609e7393bec_17 e = outcome check_b609e7393bec_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b609e7393bec_17.context = .yes ∧ e.party check_b609e7393bec_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b609e7393bec_17.action = .yes ∧ qualification check_b609e7393bec_17 e = .yes :=
  review_iff check_b609e7393bec_17 e
example : tests check_b609e7393bec_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第五十三条（节选）　因故出缺的代表可以由原选区另行补选。
适用语境与选择办理
-/
def check_b609e7393bec_53 : Rule :=
  ⟨"因故出缺的代表", "因故出缺的代表", "", "由原选区另行补选", .choice⟩
theorem rule_b609e7393bec_53 (e : Evidence) :
    review check_b609e7393bec_53 e = outcome check_b609e7393bec_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_b609e7393bec_53.context = .yes ∧ e.party check_b609e7393bec_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b609e7393bec_53.action = .yes ∧ qualification check_b609e7393bec_53 e = .yes :=
  review_iff check_b609e7393bec_53 e
example : tests check_b609e7393bec_53 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第十五条（节选）　适龄女性儿童少年有权接受义务教育。
适用语境与行使权利
-/
def check_f642563e0525_15 : Rule :=
  ⟨"适龄女性儿童少年", "适龄女性儿童少年", "", "接受义务教育", .right⟩
theorem rule_f642563e0525_15 (e : Evidence) :
    review check_f642563e0525_15 e = outcome check_f642563e0525_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f642563e0525_15.context = .yes ∧ e.party check_f642563e0525_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f642563e0525_15.action = .yes ∧ qualification check_f642563e0525_15 e = .yes :=
  review_iff check_f642563e0525_15 e
example : tests check_f642563e0525_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第二十六条（节选）　经营者提供商品或者服务需要收集、使用消费者个人信息的，应当遵循合法、正当、必要的原则，明示收集、使用信息的目的、方式和范围，并征得消费者同意。
适用语境与履行义务
-/
def check_e9cd50e8c94a_26 : Rule :=
  ⟨"经营者提供商品或者服务需要收集、使用消费者个人信息的", "经营者提供商品或者服务需要收集、使用消费者个人信息的", "", "遵循合法、正当、必要的原则，明示收集、使用信息的目的、方式和范围，并征得消费者同意", .duty⟩
theorem rule_e9cd50e8c94a_26 (e : Evidence) :
    review check_e9cd50e8c94a_26 e = outcome check_e9cd50e8c94a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9cd50e8c94a_26.context = .yes ∧ e.party check_e9cd50e8c94a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9cd50e8c94a_26.action = .yes ∧ qualification check_e9cd50e8c94a_26 e = .yes :=
  review_iff check_e9cd50e8c94a_26 e
example : tests check_e9cd50e8c94a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第八十九条（节选）　业主、物业使用人不得违反法律、法规以及管理规约，将住宅改变为经营性用房。
适用语境与禁止行为
-/
def check_98bb4f2a7df6_89 : Rule :=
  ⟨"业主、物业使用人", "业主、物业使用人", "", "违反法律、法规以及管理规约，将住宅改变为经营性用房", .ban⟩
theorem rule_98bb4f2a7df6_89 (e : Evidence) :
    review check_98bb4f2a7df6_89 e = outcome check_98bb4f2a7df6_89.mode true ↔ e.sameEvent = true ∧
    e.applies check_98bb4f2a7df6_89.context = .yes ∧ e.party check_98bb4f2a7df6_89.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98bb4f2a7df6_89.action = .yes ∧ qualification check_98bb4f2a7df6_89 e = .yes :=
  review_iff check_98bb4f2a7df6_89 e
example : tests check_98bb4f2a7df6_89 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
