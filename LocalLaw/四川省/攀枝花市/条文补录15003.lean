import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第六十六条（节选）　市、安宁河流域县司法机关应当与相邻同级司法机关协同建立健全安宁河流域保护司法工作协作机制，加强行政执法与刑事司法的衔接工作，完善落实生态环境损害赔偿机制，支持和推动流域生态环境保护公益诉讼，共同预防和惩治安宁河流域破坏生态环境的各类违法犯罪活动。
明示主体的整句履行义务
-/
def check_bfeb50896226_66 : Rule :=
  ⟨"市、安宁河流域县司法机关", "市、安宁河流域县司法机关", "", "与相邻同级司法机关协同建立健全安宁河流域保护司法工作协作机制，加强行政执法与刑事司法的衔接工作，完善落实生态环境损害赔偿机制，支持和推动流域生态环境保护公益诉讼，共同预防和惩治安宁河流域破坏生态环境的各类违法犯罪活动", .duty⟩
theorem rule_bfeb50896226_66 (e : Evidence) :
    review check_bfeb50896226_66 e = outcome check_bfeb50896226_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfeb50896226_66.context = .yes ∧ e.party check_bfeb50896226_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfeb50896226_66.action = .yes ∧ qualification check_bfeb50896226_66 e = .yes :=
  review_iff check_bfeb50896226_66 e
example : tests check_bfeb50896226_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第三十七条（节选）　公安部门及林业和草原行政主管部门应当立即到场，开展火案线索排查等相关工作。
明示主体的整句履行义务
-/
def check_c23d817f35af_37 : Rule :=
  ⟨"公安部门及林业和草原行政主管部门", "公安部门及林业和草原行政主管部门", "", "立即到场，开展火案线索排查等相关工作", .duty⟩
theorem rule_c23d817f35af_37 (e : Evidence) :
    review check_c23d817f35af_37 e = outcome check_c23d817f35af_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_c23d817f35af_37.context = .yes ∧ e.party check_c23d817f35af_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c23d817f35af_37.action = .yes ∧ qualification check_c23d817f35af_37 e = .yes :=
  review_iff check_c23d817f35af_37 e
example : tests check_c23d817f35af_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文节选
第十八条（节选）　观音岩引水工程管理范围内的水域、已经征用或者相关部门确权的土地依法归观音岩引水工程运营管理单位使用，任何单位或者个人不得侵占。
适用语境与禁止行为
-/
def check_db7acd05272a_18 : Rule :=
  ⟨"观音岩引水工程管理范围内的水域、已经征用或者相关部门确权的土地依法归观音岩引水工程运营管理单位使用", "任何单位或者个人", "", "侵占", .ban⟩
theorem rule_db7acd05272a_18 (e : Evidence) :
    review check_db7acd05272a_18 e = outcome check_db7acd05272a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_db7acd05272a_18.context = .yes ∧ e.party check_db7acd05272a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db7acd05272a_18.action = .yes ∧ qualification check_db7acd05272a_18 e = .yes :=
  review_iff check_db7acd05272a_18 e
example : tests check_db7acd05272a_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
