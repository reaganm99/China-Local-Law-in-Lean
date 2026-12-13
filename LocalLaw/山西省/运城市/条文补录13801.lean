import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第十一条（节选）　电动自行车及其蓄电池的生产者、销售者、维修者应当提供电动自行车废旧蓄电池更换、回收服务，建立回收台账。
适用语境与履行义务
-/
def check_d2a646298fb4_11 : Rule :=
  ⟨"电动自行车及其蓄电池的生产者、销售者、维修者", "电动自行车及其蓄电池的生产者、销售者、维修者", "", "提供电动自行车废旧蓄电池更换、回收服务，建立回收台账", .duty⟩
theorem rule_d2a646298fb4_11 (e : Evidence) :
    review check_d2a646298fb4_11 e = outcome check_d2a646298fb4_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2a646298fb4_11.context = .yes ∧ e.party check_d2a646298fb4_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2a646298fb4_11.action = .yes ∧ qualification check_d2a646298fb4_11 e = .yes :=
  review_iff check_d2a646298fb4_11 e
example : tests check_d2a646298fb4_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第三十九条（节选）　本条例施行前购置的未列入工业和信息化部公布的《道路机动车辆生产企业及产品公告》的电动摩托车、低速电动车等车辆，参照本条例第十七条第二款的规定实行限期退出，过渡期届满不得上道路行驶。
适用语境与禁止行为
-/
def check_d2a646298fb4_39 : Rule :=
  ⟨"本条例施行前购置的未列入工业和信息化部公布的《道路机动车辆生产企业及产品公告》的电动摩托车、低速电动车等车辆，参照本条例第十七条第二款的规定实行限期退出", "过渡期届满", "", "上道路行驶", .ban⟩
theorem rule_d2a646298fb4_39 (e : Evidence) :
    review check_d2a646298fb4_39 e = outcome check_d2a646298fb4_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2a646298fb4_39.context = .yes ∧ e.party check_d2a646298fb4_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2a646298fb4_39.action = .yes ∧ qualification check_d2a646298fb4_39 e = .yes :=
  review_iff check_d2a646298fb4_39 e
example : tests check_d2a646298fb4_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第十八条（节选）　电梯所有权人应当依法承担电梯安全运行的相应义务，并按照本条例的规定，明确电梯使用单位。
适用语境与履行义务
-/
def check_06d3b005f081_18 : Rule :=
  ⟨"电梯所有权人", "电梯所有权人", "", "依法承担电梯安全运行的相应义务，并按照本条例的规定，明确电梯使用单位", .duty⟩
theorem rule_06d3b005f081_18 (e : Evidence) :
    review check_06d3b005f081_18 e = outcome check_06d3b005f081_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_06d3b005f081_18.context = .yes ∧ e.party check_06d3b005f081_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06d3b005f081_18.action = .yes ∧ qualification check_06d3b005f081_18 e = .yes :=
  review_iff check_06d3b005f081_18 e
example : tests check_06d3b005f081_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第七条（节选）　在遗址保护范围内进行生产经营活动的管理使用单位，应当依法做好遗址保护相关工作。
限定方式与履行义务
-/
def check_66cb47dcb11d_7 : Rule :=
  ⟨"在遗址保护范围内进行生产经营活动的管理使用单位", "在遗址保护范围内进行生产经营活动的管理使用单位", "依法", "做好遗址保护相关工作", .duty⟩
theorem rule_66cb47dcb11d_7 (e : Evidence) :
    review check_66cb47dcb11d_7 e = outcome check_66cb47dcb11d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_66cb47dcb11d_7.context = .yes ∧ e.party check_66cb47dcb11d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66cb47dcb11d_7.action = .yes ∧ qualification check_66cb47dcb11d_7 e = .yes :=
  review_iff check_66cb47dcb11d_7 e
example : tests check_66cb47dcb11d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
