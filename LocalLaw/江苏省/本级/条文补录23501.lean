import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第三十六条（节选）　（二）根据性别、年龄实行分类分区救助，对于无民事行为能力和限制民事行为能力的受害人应当安排适合其年龄、智力、心理的照顾；
同一事项的主体范围与履行义务
-/
def check_dd8c7fba045f_36 : Rule :=
  ⟨"（二）根据性别、年龄实行分类分区救助，对于无民事行为能力和限制民事行为能力的受害人", "依原条核实的行为主体或事项", "", "安排适合其年龄、智力、心理的照顾", .duty⟩
theorem rule_dd8c7fba045f_36 (e : Evidence) :
    review check_dd8c7fba045f_36 e = outcome check_dd8c7fba045f_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd8c7fba045f_36.context = .yes ∧ e.party check_dd8c7fba045f_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd8c7fba045f_36.action = .yes ∧ qualification check_dd8c7fba045f_36 e = .yes :=
  review_iff check_dd8c7fba045f_36 e
example : tests check_dd8c7fba045f_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第十九条（节选）　（二）不得拦阻车辆、阻塞交通、破坏交通工具和交通设施；
同一事项的主体范围与禁止行为
-/
def check_222e627e9f62_19 : Rule :=
  ⟨"（二）", "依原条核实的行为主体或事项", "", "拦阻车辆、阻塞交通、破坏交通工具和交通设施", .ban⟩
theorem rule_222e627e9f62_19 (e : Evidence) :
    review check_222e627e9f62_19 e = outcome check_222e627e9f62_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_222e627e9f62_19.context = .yes ∧ e.party check_222e627e9f62_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_222e627e9f62_19.action = .yes ∧ qualification check_222e627e9f62_19 e = .yes :=
  review_iff check_222e627e9f62_19 e
example : tests check_222e627e9f62_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第三十二条（节选）　工程造价应当以国家和省规定的工程量计算规则和计价方法为依据，根据定额规定的消耗量和相应的取费标准计算，由发包人与承包人在合同中约定。
同一事项的主体范围与履行义务
-/
def check_1c8035c2d78a_32 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "工程造价", "", "以国家和省规定的工程量计算规则和计价方法为依据，根据定额规定的消耗量和相应的取费标准计算，由发包人与承包人在合同中约定", .duty⟩
theorem rule_1c8035c2d78a_32 (e : Evidence) :
    review check_1c8035c2d78a_32 e = outcome check_1c8035c2d78a_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c8035c2d78a_32.context = .yes ∧ e.party check_1c8035c2d78a_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c8035c2d78a_32.action = .yes ∧ qualification check_1c8035c2d78a_32 e = .yes :=
  review_iff check_1c8035c2d78a_32 e
example : tests check_1c8035c2d78a_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第二条（节选）　在本省行政区域和管辖海域内从事野生动物的保护、猎捕、教学、科学研究、人工繁育、经营利用等活动，应当遵守本条例。
同一事项的主体范围与履行义务
-/
def check_cb938474e9d3_2 : Rule :=
  ⟨"在本省行政区域和管辖海域内从事野生动物的保护、猎捕、教学、科学研究、人工繁育、经营利用等活动", "依原条核实的行为主体或事项", "", "遵守本条例", .duty⟩
theorem rule_cb938474e9d3_2 (e : Evidence) :
    review check_cb938474e9d3_2 e = outcome check_cb938474e9d3_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb938474e9d3_2.context = .yes ∧ e.party check_cb938474e9d3_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb938474e9d3_2.action = .yes ∧ qualification check_cb938474e9d3_2 e = .yes :=
  review_iff check_cb938474e9d3_2 e
example : tests check_cb938474e9d3_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第二十四条（节选）　在禁猎（渔）区和禁猎（渔）期内，禁止猎捕、捕捉或者从事妨碍野生动物生息繁衍的活动。
同一事项的主体范围与禁止行为
-/
def check_cb938474e9d3_24 : Rule :=
  ⟨"在禁猎（渔）区和禁猎（渔）期内", "依原条核实的行为主体或事项", "", "猎捕、捕捉或者从事妨碍野生动物生息繁衍的活动", .ban⟩
theorem rule_cb938474e9d3_24 (e : Evidence) :
    review check_cb938474e9d3_24 e = outcome check_cb938474e9d3_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb938474e9d3_24.context = .yes ∧ e.party check_cb938474e9d3_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb938474e9d3_24.action = .yes ∧ qualification check_cb938474e9d3_24 e = .yes :=
  review_iff check_cb938474e9d3_24 e
example : tests check_cb938474e9d3_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第三十二条（节选）　禁止为非法猎捕、杀害、出售、购买、利用、加工、运输、储存、携带国家和省重点保护野生动物及其制品提供工具或者场所。
同一事项的主体范围与禁止行为
-/
def check_cb938474e9d3_32 : Rule :=
  ⟨"条文适用范围", "依原条核实的行为主体或事项", "", "为非法猎捕、杀害、出售、购买、利用、加工、运输、储存、携带国家和省重点保护野生动物及其制品提供工具或者场所", .ban⟩
theorem rule_cb938474e9d3_32 (e : Evidence) :
    review check_cb938474e9d3_32 e = outcome check_cb938474e9d3_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb938474e9d3_32.context = .yes ∧ e.party check_cb938474e9d3_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb938474e9d3_32.action = .yes ∧ qualification check_cb938474e9d3_32 e = .yes :=
  review_iff check_cb938474e9d3_32 e
example : tests check_cb938474e9d3_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第十八条（节选）　规划建设铁路客运车站，应当适应地方经济社会发展需要，符合相关安全技术规范要求，保障旅客出行安全、便利，与城市公共交通、道路客运等交通方式相衔接。
同一事项的主体范围与履行义务
-/
def check_3dd2126df802_18 : Rule :=
  ⟨"规划建设铁路客运车站", "依原条核实的行为主体或事项", "", "适应地方经济社会发展需要，符合相关安全技术规范要求，保障旅客出行安全、便利，与城市公共交通、道路客运等交通方式相衔接", .duty⟩
theorem rule_3dd2126df802_18 (e : Evidence) :
    review check_3dd2126df802_18 e = outcome check_3dd2126df802_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dd2126df802_18.context = .yes ∧ e.party check_3dd2126df802_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dd2126df802_18.action = .yes ∧ qualification check_3dd2126df802_18 e = .yes :=
  review_iff check_3dd2126df802_18 e
example : tests check_3dd2126df802_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第二十六条（节选）　已建场所、仓库不符合规定的安全防护距离的，应当依法予以整改。
同一事项的主体范围与履行义务
-/
def check_3dd2126df802_26 : Rule :=
  ⟨"已建场所、仓库不符合规定的安全防护距离的", "依原条核实的行为主体或事项", "依法", "予以整改", .duty⟩
theorem rule_3dd2126df802_26 (e : Evidence) :
    review check_3dd2126df802_26 e = outcome check_3dd2126df802_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dd2126df802_26.context = .yes ∧ e.party check_3dd2126df802_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dd2126df802_26.action = .yes ∧ qualification check_3dd2126df802_26 e = .yes :=
  review_iff check_3dd2126df802_26 e
example : tests check_3dd2126df802_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
