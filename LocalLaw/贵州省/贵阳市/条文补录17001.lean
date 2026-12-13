import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第三十条（节选）　社区戒毒康复人员离开执行地所在县级行政区域15日以上未变更执行地的，执行地县级禁毒委员会应当通知或者协调到达地的县级禁毒委员会、公安机关协助落实管理、帮教、吸毒检测，并且定期了解、收集社区戒毒康复情况和吸毒检测结果。
同一主体整组行为的履行义务
-/
def check_454554ce01c4_30 : Rule :=
  ⟨"社区戒毒康复人员离开执行地所在县级行政区域15日以上未变更执行地的", "执行地县级禁毒委员会", "", "通知或者协调到达地的县级禁毒委员会、公安机关协助落实管理、帮教、吸毒检测，并且定期了解、收集社区戒毒康复情况和吸毒检测结果", .duty⟩
theorem rule_454554ce01c4_30 (e : Evidence) :
    review check_454554ce01c4_30 e = outcome check_454554ce01c4_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_454554ce01c4_30.context = .yes ∧ e.party check_454554ce01c4_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_454554ce01c4_30.action = .yes ∧ qualification check_454554ce01c4_30 e = .yes :=
  review_iff check_454554ce01c4_30 e
example : tests check_454554ce01c4_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第三十六条（节选）　社区戒毒康复人员戒毒、康复期满前15日内，执行地乡（镇）人民政府、街道办事处应当对其出具期满评估报告并且提出意见。
同一主体整组行为的履行义务
-/
def check_454554ce01c4_36 : Rule :=
  ⟨"社区戒毒康复人员戒毒、康复期满前15日内", "执行地乡（镇）人民政府、街道办事处", "", "对其出具期满评估报告并且提出意见", .duty⟩
theorem rule_454554ce01c4_36 (e : Evidence) :
    review check_454554ce01c4_36 e = outcome check_454554ce01c4_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_454554ce01c4_36.context = .yes ∧ e.party check_454554ce01c4_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_454554ce01c4_36.action = .yes ∧ qualification check_454554ce01c4_36 e = .yes :=
  review_iff check_454554ce01c4_36 e
example : tests check_454554ce01c4_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第十三条（节选）　已投入使用的机动车道、非机动车道、人行道、道路停车泊位和交通安全设施因道路交通情况的变化，易导致交通拥堵、存在安全隐患和妨碍无障碍通行的，公安交通主管部门应当会同交通、自然资源和规划、城市管理（园林绿化）等主管部门，及时制定改进方案并组织整改。
同一主体整组行为的履行义务
-/
def check_ff29260a9f8b_13 : Rule :=
  ⟨"已投入使用的机动车道、非机动车道、人行道、道路停车泊位和交通安全设施因道路交通情况的变化，易导致交通拥堵、存在安全隐患和妨碍无障碍通行的", "公安交通主管部门", "", "会同交通、自然资源和规划、城市管理（园林绿化）等主管部门，及时制定改进方案并组织整改", .duty⟩
theorem rule_ff29260a9f8b_13 (e : Evidence) :
    review check_ff29260a9f8b_13 e = outcome check_ff29260a9f8b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff29260a9f8b_13.context = .yes ∧ e.party check_ff29260a9f8b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff29260a9f8b_13.action = .yes ∧ qualification check_ff29260a9f8b_13 e = .yes :=
  review_iff check_ff29260a9f8b_13 e
example : tests check_ff29260a9f8b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第二十九条（节选）　交通主管部门应当加强公路安全防护设施维护。
同一主体整组行为的履行义务
-/
def check_ff29260a9f8b_29 : Rule :=
  ⟨"本条适用范围与共同条件", "交通主管部门", "", "加强公路安全防护设施维护", .duty⟩
theorem rule_ff29260a9f8b_29 (e : Evidence) :
    review check_ff29260a9f8b_29 e = outcome check_ff29260a9f8b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff29260a9f8b_29.context = .yes ∧ e.party check_ff29260a9f8b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff29260a9f8b_29.action = .yes ∧ qualification check_ff29260a9f8b_29 e = .yes :=
  review_iff check_ff29260a9f8b_29 e
example : tests check_ff29260a9f8b_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
