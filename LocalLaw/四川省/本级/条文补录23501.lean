import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第五十九条（节选）　设区的市和自治州人民代表大会及其常务委员会制定、修改和废止地方性法规，应当在本级人民代表大会或者常务委员会审议表决两个月前，将地方性法规草案送省人民代表大会法制委员会和常务委员会法制工作机构征询意见。
同一事项的主体范围与履行义务
-/
def check_1760ab9b4aa8_59 : Rule :=
  ⟨"设区的市和自治州人民代表大会及其常务委员会制定、修改和废止地方性法规", "依原条核实的行为主体或事项", "", "在本级人民代表大会或者常务委员会审议表决两个月前，将地方性法规草案送省人民代表大会法制委员会和常务委员会法制工作机构征询意见", .duty⟩
theorem rule_1760ab9b4aa8_59 (e : Evidence) :
    review check_1760ab9b4aa8_59 e = outcome check_1760ab9b4aa8_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_1760ab9b4aa8_59.context = .yes ∧ e.party check_1760ab9b4aa8_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1760ab9b4aa8_59.action = .yes ∧ qualification check_1760ab9b4aa8_59 e = .yes :=
  review_iff check_1760ab9b4aa8_59 e
example : tests check_1760ab9b4aa8_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第五十三条（节选）　跨越或者与水体并行的路桥两侧应当建设防撞栏、桥面径流收集系统等事故应急防护工程设施。
同一事项的主体范围与履行义务
-/
def check_2776517efd7d_53 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "跨越或者与水体并行的路桥两侧", "", "建设防撞栏、桥面径流收集系统等事故应急防护工程设施", .duty⟩
theorem rule_2776517efd7d_53 (e : Evidence) :
    review check_2776517efd7d_53 e = outcome check_2776517efd7d_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_2776517efd7d_53.context = .yes ∧ e.party check_2776517efd7d_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2776517efd7d_53.action = .yes ∧ qualification check_2776517efd7d_53 e = .yes :=
  review_iff check_2776517efd7d_53 e
example : tests check_2776517efd7d_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第七条（节选）　但属于本条例第九条所规定情形的，可以邀请招标。
同一事项的主体范围与选择办理
-/
def check_14484e8f536d_7 : Rule :=
  ⟨"但属于本条例第九条所规定情形的", "依原条核实的行为主体或事项", "", "邀请招标", .choice⟩
theorem rule_14484e8f536d_7 (e : Evidence) :
    review check_14484e8f536d_7 e = outcome check_14484e8f536d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_14484e8f536d_7.context = .yes ∧ e.party check_14484e8f536d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14484e8f536d_7.action = .yes ∧ qualification check_14484e8f536d_7 e = .yes :=
  review_iff check_14484e8f536d_7 e
example : tests check_14484e8f536d_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第二十三条（节选）　发现森林火灾隐患，县级以上地方人民政府林业行政主管部门应当及时向有关单位下达森林火灾隐患整改通知书，责令限期整改，消除隐患。
同一事项的主体范围与履行义务
-/
def check_b96fa3783d71_23 : Rule :=
  ⟨"发现森林火灾隐患", "县级以上地方人民政府林业行政主管部门", "", "及时向有关单位下达森林火灾隐患整改通知书，责令限期整改，消除隐患", .duty⟩
theorem rule_b96fa3783d71_23 (e : Evidence) :
    review check_b96fa3783d71_23 e = outcome check_b96fa3783d71_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b96fa3783d71_23.context = .yes ∧ e.party check_b96fa3783d71_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b96fa3783d71_23.action = .yes ∧ qualification check_b96fa3783d71_23 e = .yes :=
  review_iff check_b96fa3783d71_23 e
example : tests check_b96fa3783d71_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
