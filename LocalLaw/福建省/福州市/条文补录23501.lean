import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第九条（节选）　任何单位和个人都有维护消防安全、保护消防设施、预防火灾、报告火警的义务，发现消防安全违法行为，有权劝阻、举报和投诉。
同一事项的主体范围与行使权利
-/
def check_31bbeea1599a_9 : Rule :=
  ⟨"任何单位和个人都有维护消防安全、保护消防设施、预防火灾、报告火警的义务，发现消防安全违法行为", "依原条核实的行为主体或事项", "", "劝阻、举报和投诉", .right⟩
theorem rule_31bbeea1599a_9 (e : Evidence) :
    review check_31bbeea1599a_9 e = outcome check_31bbeea1599a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_31bbeea1599a_9.context = .yes ∧ e.party check_31bbeea1599a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31bbeea1599a_9.action = .yes ∧ qualification check_31bbeea1599a_9 e = .yes :=
  review_iff check_31bbeea1599a_9 e
example : tests check_31bbeea1599a_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第十六条（节选）　歌舞厅、网吧、宾馆等公众聚集场所应当在消防设施、器材所处的位置设置醒目的消防安全标识，标明其使用方法以及紧急情况下逃生自救的路线。
同一事项的主体范围与履行义务
-/
def check_31bbeea1599a_16 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "歌舞厅、网吧、宾馆等公众聚集场所", "", "在消防设施、器材所处的位置设置醒目的消防安全标识，标明其使用方法以及紧急情况下逃生自救的路线", .duty⟩
theorem rule_31bbeea1599a_16 (e : Evidence) :
    review check_31bbeea1599a_16 e = outcome check_31bbeea1599a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_31bbeea1599a_16.context = .yes ∧ e.party check_31bbeea1599a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31bbeea1599a_16.action = .yes ∧ qualification check_31bbeea1599a_16 e = .yes :=
  review_iff check_31bbeea1599a_16 e
example : tests check_31bbeea1599a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第二十二条（节选）　建筑物的产权人或者管理人应当按照建筑设计要求和国家标准规定的标识样式，明显标识消防设施、消防车通道、消防登高作业场地和消防救援窗，国家标准未作规定的标识样式由市消防救援机构统一规定。
同一事项的主体范围与履行义务
-/
def check_31bbeea1599a_22 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "建筑物的产权人或者管理人", "", "按照建筑设计要求和国家标准规定的标识样式，明显标识消防设施、消防车通道、消防登高作业场地和消防救援窗，国家标准未作规定的标识样式由市消防救援机构统一规定", .duty⟩
theorem rule_31bbeea1599a_22 (e : Evidence) :
    review check_31bbeea1599a_22 e = outcome check_31bbeea1599a_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_31bbeea1599a_22.context = .yes ∧ e.party check_31bbeea1599a_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31bbeea1599a_22.action = .yes ∧ qualification check_31bbeea1599a_22 e = .yes :=
  review_iff check_31bbeea1599a_22 e
example : tests check_31bbeea1599a_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第二十六条（节选）　禁止在居民住宅区或者商住楼内设置液化石油气、氧气、乙炔等易燃助燃气体、压缩气体以及汽油、煤油等易燃液体的经营点、储存点。
同一事项的主体范围与禁止行为
-/
def check_31bbeea1599a_26 : Rule :=
  ⟨"条文适用范围", "依原条核实的行为主体或事项", "", "在居民住宅区或者商住楼内设置液化石油气、氧气、乙炔等易燃助燃气体、压缩气体以及汽油、煤油等易燃液体的经营点、储存点", .ban⟩
theorem rule_31bbeea1599a_26 (e : Evidence) :
    review check_31bbeea1599a_26 e = outcome check_31bbeea1599a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_31bbeea1599a_26.context = .yes ∧ e.party check_31bbeea1599a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31bbeea1599a_26.action = .yes ∧ qualification check_31bbeea1599a_26 e = .yes :=
  review_iff check_31bbeea1599a_26 e
example : tests check_31bbeea1599a_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第二十五条（节选）　轨道交通运营单位的列车驾驶员、调度员、行车值班员应当经培训合格后，持证上岗。
同一事项的主体范围与履行义务
-/
def check_c1c8ed7b74ac_25 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "轨道交通运营单位的列车驾驶员、调度员、行车值班员", "", "经培训合格后，持证上岗", .duty⟩
theorem rule_c1c8ed7b74ac_25 (e : Evidence) :
    review check_c1c8ed7b74ac_25 e = outcome check_c1c8ed7b74ac_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1c8ed7b74ac_25.context = .yes ∧ e.party check_c1c8ed7b74ac_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1c8ed7b74ac_25.action = .yes ∧ qualification check_c1c8ed7b74ac_25 e = .yes :=
  review_iff check_c1c8ed7b74ac_25 e
example : tests check_c1c8ed7b74ac_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
