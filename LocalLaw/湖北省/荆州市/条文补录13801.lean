import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第八条（节选）　停车设施规划应当根据城市发展、人口规模、商业设施等因素，科学确定停车设施的区域布局、设置规模、中长期建设计划、建设时序等内容。
适用语境与履行义务
-/
def check_e7e4a3396f0b_8 : Rule :=
  ⟨"停车设施规划", "停车设施规划", "", "根据城市发展、人口规模、商业设施等因素，科学确定停车设施的区域布局、设置规模、中长期建设计划、建设时序等内容", .duty⟩
theorem rule_e7e4a3396f0b_8 (e : Evidence) :
    review check_e7e4a3396f0b_8 e = outcome check_e7e4a3396f0b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7e4a3396f0b_8.context = .yes ∧ e.party check_e7e4a3396f0b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7e4a3396f0b_8.action = .yes ∧ qualification check_e7e4a3396f0b_8 e = .yes :=
  review_iff check_e7e4a3396f0b_8 e
example : tests check_e7e4a3396f0b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第十二条（节选）　设置道路临时停车泊位应当充分听取公众意见，定期组织评估，适时调整，并向社会公布。
适用语境与履行义务
-/
def check_e7e4a3396f0b_12 : Rule :=
  ⟨"设置道路临时停车泊位", "设置道路临时停车泊位", "", "充分听取公众意见，定期组织评估，适时调整，并向社会公布", .duty⟩
theorem rule_e7e4a3396f0b_12 (e : Evidence) :
    review check_e7e4a3396f0b_12 e = outcome check_e7e4a3396f0b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7e4a3396f0b_12.context = .yes ∧ e.party check_e7e4a3396f0b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7e4a3396f0b_12.action = .yes ∧ qualification check_e7e4a3396f0b_12 e = .yes :=
  review_iff check_e7e4a3396f0b_12 e
example : tests check_e7e4a3396f0b_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第三十五条（节选）　任何单位和个人未经批准，不得擅自引进、释放或者丢弃外来物种。
适用语境与禁止行为
-/
def check_da85bf6c716e_35 : Rule :=
  ⟨"任何单位和个人未经批准", "任何单位和个人未经批准", "", "擅自引进、释放或者丢弃外来物种", .ban⟩
theorem rule_da85bf6c716e_35 (e : Evidence) :
    review check_da85bf6c716e_35 e = outcome check_da85bf6c716e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_da85bf6c716e_35.context = .yes ∧ e.party check_da85bf6c716e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da85bf6c716e_35.action = .yes ∧ qualification check_da85bf6c716e_35 e = .yes :=
  review_iff check_da85bf6c716e_35 e
example : tests check_da85bf6c716e_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
