import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第四十条（节选）　县级以上林业主管部门可以委托乡、镇人民政府实施本条例第三十五条、第三十七条规定的行政处罚。
适用语境与选择办理
-/
def check_0b15e21c1158_40 : Rule :=
  ⟨"县级以上林业主管部门", "县级以上林业主管部门", "", "委托乡、镇人民政府实施本条例第三十五条、第三十七条规定的行政处罚", .choice⟩
theorem rule_0b15e21c1158_40 (e : Evidence) :
    review check_0b15e21c1158_40 e = outcome check_0b15e21c1158_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b15e21c1158_40.context = .yes ∧ e.party check_0b15e21c1158_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b15e21c1158_40.action = .yes ∧ qualification check_0b15e21c1158_40 e = .yes :=
  review_iff check_0b15e21c1158_40 e
example : tests check_0b15e21c1158_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第二十五条（节选）　县级以上地方各级人民政府应当根据气象灾害防御工作的需要，建立统一协调的人工影响天气指挥和作业体系，明确相应机构或者人员，配备相关设备、设施，针对干旱、冰雹等，有组织、有计划地开展人工影响天气工作。
适用语境与履行义务
-/
def check_4be96bf117c6_25 : Rule :=
  ⟨"县级以上地方各级人民政府", "县级以上地方各级人民政府", "", "根据气象灾害防御工作的需要，建立统一协调的人工影响天气指挥和作业体系，明确相应机构或者人员，配备相关设备、设施，针对干旱、冰雹等，有组织、有计划地开展人工影响天气工作", .duty⟩
theorem rule_4be96bf117c6_25 (e : Evidence) :
    review check_4be96bf117c6_25 e = outcome check_4be96bf117c6_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4be96bf117c6_25.context = .yes ∧ e.party check_4be96bf117c6_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4be96bf117c6_25.action = .yes ∧ qualification check_4be96bf117c6_25 e = .yes :=
  review_iff check_4be96bf117c6_25 e
example : tests check_4be96bf117c6_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
