import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第二十一条（节选）　（三）损坏毗邻管线的，应当立即停止施工，采取应急保护措施，并报告管线权属单位和有关部门；
同一事项的主体范围与履行义务
-/
def check_c7fd25d443ef_21 : Rule :=
  ⟨"（三）损坏毗邻管线的", "依原条核实的行为主体或事项", "立即", "停止施工，采取应急保护措施，并报告管线权属单位和有关部门", .duty⟩
theorem rule_c7fd25d443ef_21 (e : Evidence) :
    review check_c7fd25d443ef_21 e = outcome check_c7fd25d443ef_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7fd25d443ef_21.context = .yes ∧ e.party check_c7fd25d443ef_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7fd25d443ef_21.action = .yes ∧ qualification check_c7fd25d443ef_21 e = .yes :=
  review_iff check_c7fd25d443ef_21 e
example : tests check_c7fd25d443ef_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第三十八条（节选）　单位发生火灾后，应当委托具备相应资质的消防技术服务机构对消防设施、电气进行检测，对消防安全状况进行评估。
同一事项的主体范围与履行义务
-/
def check_7e20130375a1_38 : Rule :=
  ⟨"单位发生火灾后", "依原条核实的行为主体或事项", "", "委托具备相应资质的消防技术服务机构对消防设施、电气进行检测，对消防安全状况进行评估", .duty⟩
theorem rule_7e20130375a1_38 (e : Evidence) :
    review check_7e20130375a1_38 e = outcome check_7e20130375a1_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e20130375a1_38.context = .yes ∧ e.party check_7e20130375a1_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e20130375a1_38.action = .yes ∧ qualification check_7e20130375a1_38 e = .yes :=
  review_iff check_7e20130375a1_38 e
example : tests check_7e20130375a1_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第六十九条（节选）　物业服务人应当对物业服务区域内的电梯、消防设施、充电设施等易于发生安全风险的设施设备和部位进行日常巡查；
同一事项的主体范围与履行义务
-/
def check_a19fcb1ab656_69 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "物业服务人", "", "对物业服务区域内的电梯、消防设施、充电设施等易于发生安全风险的设施设备和部位进行日常巡查", .duty⟩
theorem rule_a19fcb1ab656_69 (e : Evidence) :
    review check_a19fcb1ab656_69 e = outcome check_a19fcb1ab656_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_a19fcb1ab656_69.context = .yes ∧ e.party check_a19fcb1ab656_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a19fcb1ab656_69.action = .yes ∧ qualification check_a19fcb1ab656_69 e = .yes :=
  review_iff check_a19fcb1ab656_69 e
example : tests check_a19fcb1ab656_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
