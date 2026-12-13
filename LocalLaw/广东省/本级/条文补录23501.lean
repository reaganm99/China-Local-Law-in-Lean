import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第三条（节选）　农村集体资产由农村集体经济组织代表本组织全体成员行使所有权，并以本组织的名义依法自主经营管理。
同一事项的主体范围与行使权利
-/
def check_4726bd58a5b3_3 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "农村集体资产由农村集体经济组织代表本组织全体成员行使所", "", "，并以本组织的名义依法自主经营管理", .right⟩
theorem rule_4726bd58a5b3_3 (e : Evidence) :
    review check_4726bd58a5b3_3 e = outcome check_4726bd58a5b3_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4726bd58a5b3_3.context = .yes ∧ e.party check_4726bd58a5b3_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4726bd58a5b3_3.action = .yes ∧ qualification check_4726bd58a5b3_3 e = .yes :=
  review_iff check_4726bd58a5b3_3 e
example : tests check_4726bd58a5b3_3 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第十四条（节选）　商事主体的名称由行政区划、字号、行业或者经营特点、组织形式依次组成，可以将行政区划放在字号之后，组织形式之前。
同一事项的主体范围与选择办理
-/
def check_9722add26f57_14 : Rule :=
  ⟨"商事主体的名称由行政区划、字号、行业或者经营特点、组织形式依次组成", "依原条核实的行为主体或事项", "", "将行政区划放在字号之后，组织形式之前", .choice⟩
theorem rule_9722add26f57_14 (e : Evidence) :
    review check_9722add26f57_14 e = outcome check_9722add26f57_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9722add26f57_14.context = .yes ∧ e.party check_9722add26f57_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9722add26f57_14.action = .yes ∧ qualification check_9722add26f57_14 e = .yes :=
  review_iff check_9722add26f57_14 e
example : tests check_9722add26f57_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第十三条（节选）　（三）一地多名，一名多写，应当确定一个统一的名称和用字。
同一事项的主体范围与履行义务
-/
def check_de589094c9ee_13 : Rule :=
  ⟨"（三）一地多名，一名多写", "依原条核实的行为主体或事项", "", "确定一个统一的名称和用字", .duty⟩
theorem rule_de589094c9ee_13 (e : Evidence) :
    review check_de589094c9ee_13 e = outcome check_de589094c9ee_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_de589094c9ee_13.context = .yes ∧ e.party check_de589094c9ee_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de589094c9ee_13.action = .yes ∧ qualification check_de589094c9ee_13 e = .yes :=
  review_iff check_de589094c9ee_13 e
example : tests check_de589094c9ee_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第十九条（节选）　（二）不得编造、发布、传播虚假信息或者违法信息；
同一事项的主体范围与禁止行为
-/
def check_74e9b18dd9da_19 : Rule :=
  ⟨"（二）", "依原条核实的行为主体或事项", "", "编造、发布、传播虚假信息或者违法信息", .ban⟩
theorem rule_74e9b18dd9da_19 (e : Evidence) :
    review check_74e9b18dd9da_19 e = outcome check_74e9b18dd9da_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_74e9b18dd9da_19.context = .yes ∧ e.party check_74e9b18dd9da_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74e9b18dd9da_19.action = .yes ∧ qualification check_74e9b18dd9da_19 e = .yes :=
  review_iff check_74e9b18dd9da_19 e
example : tests check_74e9b18dd9da_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第八条（节选）　（七）新闻出版广播电视主管部门应当采取多种形式，开展全民健康和遵守社会卫生公德的宣传教育，加强舆论监督。
同一事项的主体范围与履行义务
-/
def check_27e71cb82a11_8 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（七）新闻出版广播电视主管部门", "", "采取多种形式，开展全民健康和遵守社会卫生公德的宣传教育，加强舆论监督", .duty⟩
theorem rule_27e71cb82a11_8 (e : Evidence) :
    review check_27e71cb82a11_8 e = outcome check_27e71cb82a11_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_27e71cb82a11_8.context = .yes ∧ e.party check_27e71cb82a11_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27e71cb82a11_8.action = .yes ∧ qualification check_27e71cb82a11_8 e = .yes :=
  review_iff check_27e71cb82a11_8 e
example : tests check_27e71cb82a11_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第六条（节选）　突发事件发生后，省人民政府和发生地的市、县（区）人民政府应当迅速成立由有关部门组成的突发事件应急处理指挥部（以下简称指挥部），由本级人民政府主要领导人担任总指挥，负责领导、指挥本行政区域内突发事件应急处理工作，按照突发事件应急预案，及时组织有关部门落实各项应急措施。
同一事项的主体范围与履行义务
-/
def check_e2a7e3873933_6 : Rule :=
  ⟨"突发事件发生后", "省人民政府和发生地的市、县（区）人民政府", "", "迅速成立由有关部门组成的突发事件应急处理指挥部（以下简称指挥部），由本级人民政府主要领导人担任总指挥，负责领导、指挥本行政区域内突发事件应急处理工作，按照突发事件应急预案，及时组织有关部门落实各项应急措施", .duty⟩
theorem rule_e2a7e3873933_6 (e : Evidence) :
    review check_e2a7e3873933_6 e = outcome check_e2a7e3873933_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2a7e3873933_6.context = .yes ∧ e.party check_e2a7e3873933_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2a7e3873933_6.action = .yes ∧ qualification check_e2a7e3873933_6 e = .yes :=
  review_iff check_e2a7e3873933_6 e
example : tests check_e2a7e3873933_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
