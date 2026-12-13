import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第四十二条（节选）　市、县级市（区）人民政府及其负有安全生产监督管理职责的部门根据需要，在重点行业、领域建立生产安全事故应急救援基地和应急救援队伍，也可以依托有条件的生产经营单位、社会组织共同建立生产安全事故应急救援队伍，
首项明确行为的选择办理
-/
def check_a9176b608e05_42 : Rule :=
  ⟨"市、县级市（区）人民政府及其负有安全生产监督管理职责的部门根据需要，在重点行业、领域建立生产安全事故应急救援基地和应急救援队伍，也", "本分句依上下文确定的适用主体", "", "依托有条件的生产经营单位、社会组织共同建立生产安全事故应急救援队伍", .choice⟩
theorem rule_a9176b608e05_42 (e : Evidence) :
    review check_a9176b608e05_42 e = outcome check_a9176b608e05_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9176b608e05_42.context = .yes ∧ e.party check_a9176b608e05_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9176b608e05_42.action = .yes ∧ qualification check_a9176b608e05_42 e = .yes :=
  review_iff check_a9176b608e05_42 e
example : tests check_a9176b608e05_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第二十三条（节选）　市、县级市（区）人民政府及其有关部门应当建立健全公共卫生应急管理体系，
首项明确行为的履行义务
-/
def check_9dab65973c46_23 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县级市（区）人民政府及其有关部门", "", "建立健全公共卫生应急管理体系", .duty⟩
theorem rule_9dab65973c46_23 (e : Evidence) :
    review check_9dab65973c46_23 e = outcome check_9dab65973c46_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dab65973c46_23.context = .yes ∧ e.party check_9dab65973c46_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dab65973c46_23.action = .yes ∧ qualification check_9dab65973c46_23 e = .yes :=
  review_iff check_9dab65973c46_23 e
example : tests check_9dab65973c46_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第三十五条（节选）　市、县级市（区）人民政府以及有关部门应当推进智能车联网产品和服务在公共交通、交通管控、治安巡逻、智慧停车等领域的应用，
首项明确行为的履行义务
-/
def check_e722230d3549_35 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县级市（区）人民政府以及有关部门", "", "推进智能车联网产品和服务在公共交通、交通管控、治安巡逻、智慧停车等领域的应用", .duty⟩
theorem rule_e722230d3549_35 (e : Evidence) :
    review check_e722230d3549_35 e = outcome check_e722230d3549_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e722230d3549_35.context = .yes ∧ e.party check_e722230d3549_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e722230d3549_35.action = .yes ∧ qualification check_e722230d3549_35 e = .yes :=
  review_iff check_e722230d3549_35 e
example : tests check_e722230d3549_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第九条（节选）　客货运输、运输辅助业经营者应当对营运车辆加强管理，
首项明确行为的履行义务
-/
def check_03489d847355_9 : Rule :=
  ⟨"本条适用范围与共同条件", "客货运输、运输辅助业经营者", "", "对营运车辆加强管理", .duty⟩
theorem rule_03489d847355_9 (e : Evidence) :
    review check_03489d847355_9 e = outcome check_03489d847355_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_03489d847355_9.context = .yes ∧ e.party check_03489d847355_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03489d847355_9.action = .yes ∧ qualification check_03489d847355_9 e = .yes :=
  review_iff check_03489d847355_9 e
example : tests check_03489d847355_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
