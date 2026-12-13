import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第七条（节选）　编制中小学校、幼儿园布局专项规划，应当综合考虑常住人口、学龄人口变化趋势、交通、环境、新型城镇化发展和国家、本省办学标准等因素。
适用语境与履行义务
-/
def check_7629b2acbbe3_7 : Rule :=
  ⟨"编制中小学校、幼儿园布局专项规划", "编制中小学校、幼儿园布局专项规划", "", "综合考虑常住人口、学龄人口变化趋势、交通、环境、新型城镇化发展和国家、本省办学标准等因素", .duty⟩
theorem rule_7629b2acbbe3_7 (e : Evidence) :
    review check_7629b2acbbe3_7 e = outcome check_7629b2acbbe3_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7629b2acbbe3_7.context = .yes ∧ e.party check_7629b2acbbe3_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7629b2acbbe3_7.action = .yes ∧ qualification check_7629b2acbbe3_7 e = .yes :=
  review_iff check_7629b2acbbe3_7 e
example : tests check_7629b2acbbe3_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第二十二条（节选）　设置人应当在户外广告设施上公示日常维护责任人及其联系电话，接受社会监督。
适用语境与履行义务
-/
def check_3da722b0da77_22 : Rule :=
  ⟨"设置人", "设置人", "", "在户外广告设施上公示日常维护责任人及其联系电话，接受社会监督", .duty⟩
theorem rule_3da722b0da77_22 (e : Evidence) :
    review check_3da722b0da77_22 e = outcome check_3da722b0da77_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3da722b0da77_22.context = .yes ∧ e.party check_3da722b0da77_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3da722b0da77_22.action = .yes ∧ qualification check_3da722b0da77_22 e = .yes :=
  review_iff check_3da722b0da77_22 e
example : tests check_3da722b0da77_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第十八条（节选）　汀江流域饮用水水源一级保护区水质不得低于《地表水环境质量标准》Ⅱ类标准。
适用语境与禁止行为
-/
def check_e2176cbef33e_18 : Rule :=
  ⟨"汀江流域饮用水水源一级保护区水质", "汀江流域饮用水水源一级保护区水质", "", "低于《地表水环境质量标准》Ⅱ类标准", .ban⟩
theorem rule_e2176cbef33e_18 (e : Evidence) :
    review check_e2176cbef33e_18 e = outcome check_e2176cbef33e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2176cbef33e_18.context = .yes ∧ e.party check_e2176cbef33e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2176cbef33e_18.action = .yes ∧ qualification check_e2176cbef33e_18 e = .yes :=
  review_iff check_e2176cbef33e_18 e
example : tests check_e2176cbef33e_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第二十二条（节选）　电动自行车应当按照指定地点有序停放。
适用语境与履行义务
-/
def check_0d4b833aeb67_22 : Rule :=
  ⟨"电动自行车", "电动自行车", "", "按照指定地点有序停放", .duty⟩
theorem rule_0d4b833aeb67_22 (e : Evidence) :
    review check_0d4b833aeb67_22 e = outcome check_0d4b833aeb67_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d4b833aeb67_22.context = .yes ∧ e.party check_0d4b833aeb67_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d4b833aeb67_22.action = .yes ∧ qualification check_0d4b833aeb67_22 e = .yes :=
  review_iff check_0d4b833aeb67_22 e
example : tests check_0d4b833aeb67_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第二十一条（节选）　在饮用水水源保护区内，水政监察、渔政执法和水质监测、环境监测等公务船舶应当使用清洁能源。
适用语境与履行义务
-/
def check_c2062644816b_21 : Rule :=
  ⟨"在饮用水水源保护区内", "水政监察、渔政执法和水质监测、环境监测等公务船舶", "", "使用清洁能源", .duty⟩
theorem rule_c2062644816b_21 (e : Evidence) :
    review check_c2062644816b_21 e = outcome check_c2062644816b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2062644816b_21.context = .yes ∧ e.party check_c2062644816b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2062644816b_21.action = .yes ∧ qualification check_c2062644816b_21 e = .yes :=
  review_iff check_c2062644816b_21 e
example : tests check_c2062644816b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
