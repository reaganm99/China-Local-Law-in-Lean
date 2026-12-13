import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第八条（节选）　住宅建设单位（以下简称建设单位）应当按照国家、省相关规定以及电梯安全技术规范、标准选择电梯，保证所选择的电梯与建筑结构、使用要求相适应。
同一事项的主体范围与履行义务
-/
def check_a3a0b2eb69ac_8 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "住宅建设单位（以下简称建设单位）", "", "按照国家、省相关规定以及电梯安全技术规范、标准选择电梯，保证所选择的电梯与建筑结构、使用要求相适应", .duty⟩
theorem rule_a3a0b2eb69ac_8 (e : Evidence) :
    review check_a3a0b2eb69ac_8 e = outcome check_a3a0b2eb69ac_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3a0b2eb69ac_8.context = .yes ∧ e.party check_a3a0b2eb69ac_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3a0b2eb69ac_8.action = .yes ∧ qualification check_a3a0b2eb69ac_8 e = .yes :=
  review_iff check_a3a0b2eb69ac_8 e
example : tests check_a3a0b2eb69ac_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第二十六条（节选）　（二）未建立电梯、消防设施设备专项维修资金或者该专项维修资金余额不足的，业主对电梯进行更新、改造、重大修理时，可以依法申请使用住宅专项维修资金；
同一事项的主体范围与选择办理
-/
def check_a3a0b2eb69ac_26 : Rule :=
  ⟨"（二）未建立电梯、消防设施设备专项维修资金或者该专项维修资金余额不足的，业主对电梯进行更新、改造、重大修理时", "依原条核实的行为主体或事项", "依法", "申请使用住宅专项维修资金", .choice⟩
theorem rule_a3a0b2eb69ac_26 (e : Evidence) :
    review check_a3a0b2eb69ac_26 e = outcome check_a3a0b2eb69ac_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3a0b2eb69ac_26.context = .yes ∧ e.party check_a3a0b2eb69ac_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3a0b2eb69ac_26.action = .yes ∧ qualification check_a3a0b2eb69ac_26 e = .yes :=
  review_iff check_a3a0b2eb69ac_26 e
example : tests check_a3a0b2eb69ac_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
