import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第五十一条（节选）　未交纳住宅专项维修资金的老旧小区，业主委员会、物业管理委员会、物业服务人或者其他相关主体可以先行垫付开展紧急修缮，并及时对修缮费用进行公示。
适用语境与选择办理
-/
def check_704841aea4cf_51 : Rule :=
  ⟨"未交纳住宅专项维修资金的老旧小区", "业主委员会、物业管理委员会、物业服务人或者其他相关主体", "", "先行垫付开展紧急修缮，并及时对修缮费用进行公示", .choice⟩
theorem rule_704841aea4cf_51 (e : Evidence) :
    review check_704841aea4cf_51 e = outcome check_704841aea4cf_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_704841aea4cf_51.context = .yes ∧ e.party check_704841aea4cf_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_704841aea4cf_51.action = .yes ∧ qualification check_704841aea4cf_51 e = .yes :=
  review_iff check_704841aea4cf_51 e
example : tests check_704841aea4cf_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
原文节选
第十一条（节选）　经营者应当依照法律法规规定以及与房屋所有权人的合同约定，合理使用房屋，并承担相应的安全责任。
适用语境与履行义务
-/
def check_5dbc1ac5490f_11 : Rule :=
  ⟨"经营者", "经营者", "", "依照法律法规规定以及与房屋所有权人的合同约定，合理使用房屋，并承担相应的安全责任", .duty⟩
theorem rule_5dbc1ac5490f_11 (e : Evidence) :
    review check_5dbc1ac5490f_11 e = outcome check_5dbc1ac5490f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dbc1ac5490f_11.context = .yes ∧ e.party check_5dbc1ac5490f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dbc1ac5490f_11.action = .yes ∧ qualification check_5dbc1ac5490f_11 e = .yes :=
  review_iff check_5dbc1ac5490f_11 e
example : tests check_5dbc1ac5490f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第二十三条（节选）　水土流失重点治理区应当加强水土保持重点工程建设，优先安排实施小流域综合治理提质增效、坡耕地综合治理、淤地坝建设、侵蚀沟综合治理等重点工程。
适用语境与履行义务
-/
def check_c433522ff25f_23 : Rule :=
  ⟨"水土流失重点治理区", "水土流失重点治理区", "", "加强水土保持重点工程建设，优先安排实施小流域综合治理提质增效、坡耕地综合治理、淤地坝建设、侵蚀沟综合治理等重点工程", .duty⟩
theorem rule_c433522ff25f_23 (e : Evidence) :
    review check_c433522ff25f_23 e = outcome check_c433522ff25f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c433522ff25f_23.context = .yes ∧ e.party check_c433522ff25f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c433522ff25f_23.action = .yes ∧ qualification check_c433522ff25f_23 e = .yes :=
  review_iff check_c433522ff25f_23 e
example : tests check_c433522ff25f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
