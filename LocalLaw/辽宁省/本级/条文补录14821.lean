import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第三十七条（节选）　水利工程应当明确合理使用年限，工程施工、运行管理应满足工程耐久性设计要求。
适用语境与履行义务
-/
def check_9e757a629462_37 : Rule :=
  ⟨"水利工程", "水利工程", "", "明确合理使用年限，工程施工、运行管理应满足工程耐久性设计要求", .duty⟩
theorem rule_9e757a629462_37 (e : Evidence) :
    review check_9e757a629462_37 e = outcome check_9e757a629462_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e757a629462_37.context = .yes ∧ e.party check_9e757a629462_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e757a629462_37.action = .yes ∧ qualification check_9e757a629462_37 e = .yes :=
  review_iff check_9e757a629462_37 e
example : tests check_9e757a629462_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第十七条（节选）　经营者以有奖、附赠、打折等形式提供的商品或者服务，应当保证质量。
适用语境与履行义务
-/
def check_7a9adcfda7c8_17 : Rule :=
  ⟨"经营者以有奖、附赠、打折等形式提供的商品或者服务", "经营者以有奖、附赠、打折等形式提供的商品或者服务", "", "保证质量", .duty⟩
theorem rule_7a9adcfda7c8_17 (e : Evidence) :
    review check_7a9adcfda7c8_17 e = outcome check_7a9adcfda7c8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a9adcfda7c8_17.context = .yes ∧ e.party check_7a9adcfda7c8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a9adcfda7c8_17.action = .yes ∧ qualification check_7a9adcfda7c8_17 e = .yes :=
  review_iff check_7a9adcfda7c8_17 e
example : tests check_7a9adcfda7c8_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第二条（节选）　凡在我省辖区内从事与渔船相关活动的一切单位和个人，必须遵守本条例。
适用语境与履行义务
-/
def check_4b4d8eff6f11_2 : Rule :=
  ⟨"凡在我省辖区内从事与渔船相关活动的一切单位和个人", "凡在我省辖区内从事与渔船相关活动的一切单位和个人", "", "遵守本条例", .duty⟩
theorem rule_4b4d8eff6f11_2 (e : Evidence) :
    review check_4b4d8eff6f11_2 e = outcome check_4b4d8eff6f11_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b4d8eff6f11_2.context = .yes ∧ e.party check_4b4d8eff6f11_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b4d8eff6f11_2.action = .yes ∧ qualification check_4b4d8eff6f11_2 e = .yes :=
  review_iff check_4b4d8eff6f11_2 e
example : tests check_4b4d8eff6f11_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第十四条（节选）　渔船不得具有双重国籍。
适用语境与禁止行为
-/
def check_4b4d8eff6f11_14 : Rule :=
  ⟨"渔船", "渔船", "", "具有双重国籍", .ban⟩
theorem rule_4b4d8eff6f11_14 (e : Evidence) :
    review check_4b4d8eff6f11_14 e = outcome check_4b4d8eff6f11_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b4d8eff6f11_14.context = .yes ∧ e.party check_4b4d8eff6f11_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b4d8eff6f11_14.action = .yes ∧ qualification check_4b4d8eff6f11_14 e = .yes :=
  review_iff check_4b4d8eff6f11_14 e
example : tests check_4b4d8eff6f11_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第二十五条（节选）　从事外海、远洋作业的渔船必须严格遵守国际惯例、我国与有关国家签订的渔业协定和我国的有关规定。
适用语境与履行义务
-/
def check_4b4d8eff6f11_25 : Rule :=
  ⟨"从事外海、远洋作业的渔船", "从事外海、远洋作业的渔船", "", "严格遵守国际惯例、我国与有关国家签订的渔业协定和我国的有关规定", .duty⟩
theorem rule_4b4d8eff6f11_25 (e : Evidence) :
    review check_4b4d8eff6f11_25 e = outcome check_4b4d8eff6f11_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b4d8eff6f11_25.context = .yes ∧ e.party check_4b4d8eff6f11_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b4d8eff6f11_25.action = .yes ∧ qualification check_4b4d8eff6f11_25 e = .yes :=
  review_iff check_4b4d8eff6f11_25 e
example : tests check_4b4d8eff6f11_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第二十六条（节选）　渔船必须服从渔港监督机构对渔港水域交通安全秩序的管理。
适用语境与履行义务
-/
def check_4b4d8eff6f11_26 : Rule :=
  ⟨"渔船", "渔船", "", "服从渔港监督机构对渔港水域交通安全秩序的管理", .duty⟩
theorem rule_4b4d8eff6f11_26 (e : Evidence) :
    review check_4b4d8eff6f11_26 e = outcome check_4b4d8eff6f11_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b4d8eff6f11_26.context = .yes ∧ e.party check_4b4d8eff6f11_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b4d8eff6f11_26.action = .yes ∧ qualification check_4b4d8eff6f11_26 e = .yes :=
  review_iff check_4b4d8eff6f11_26 e
example : tests check_4b4d8eff6f11_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文节选
第二条（节选）　全社会应当尊重、理解、关爱精神障碍患者，依法保护精神障碍患者的人格尊严、人身和财产安全。
适用语境与履行义务
-/
def check_d502d5820df7_2 : Rule :=
  ⟨"全社会", "全社会", "", "尊重、理解、关爱精神障碍患者，依法保护精神障碍患者的人格尊严、人身和财产安全", .duty⟩
theorem rule_d502d5820df7_2 (e : Evidence) :
    review check_d502d5820df7_2 e = outcome check_d502d5820df7_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_d502d5820df7_2.context = .yes ∧ e.party check_d502d5820df7_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d502d5820df7_2.action = .yes ∧ qualification check_d502d5820df7_2 e = .yes :=
  review_iff check_d502d5820df7_2 e
example : tests check_d502d5820df7_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
