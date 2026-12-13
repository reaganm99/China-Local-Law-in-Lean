import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第四十四条（节选）　（四）能源、通信主管部门应当做好电力、通信应急保障工作，保证突发性气象灾害应急处置的电力、通信畅通，组织有关单位立即抢修被破坏的电力、通信等公共设施；
同一事项的主体范围与履行义务
-/
def check_496f77c7568f_44 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（四）能源、通信主管部门", "", "做好电力、通信应急保障工作，保证突发性气象灾害应急处置的电力、通信畅通，组织有关单位立即抢修被破坏的电力、通信等公共设施", .duty⟩
theorem rule_496f77c7568f_44 (e : Evidence) :
    review check_496f77c7568f_44 e = outcome check_496f77c7568f_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_496f77c7568f_44.context = .yes ∧ e.party check_496f77c7568f_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_496f77c7568f_44.action = .yes ∧ qualification check_496f77c7568f_44 e = .yes :=
  review_iff check_496f77c7568f_44 e
example : tests check_496f77c7568f_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第三十九条（节选）　上述作业穿过轨道交通线路下方时，安全防护方案应当经审查论证。
同一事项的主体范围与履行义务
-/
def check_2ed894ca30c5_39 : Rule :=
  ⟨"上述作业穿过轨道交通线路下方时", "安全防护方案", "", "经审查论证", .duty⟩
theorem rule_2ed894ca30c5_39 (e : Evidence) :
    review check_2ed894ca30c5_39 e = outcome check_2ed894ca30c5_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ed894ca30c5_39.context = .yes ∧ e.party check_2ed894ca30c5_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ed894ca30c5_39.action = .yes ∧ qualification check_2ed894ca30c5_39 e = .yes :=
  review_iff check_2ed894ca30c5_39 e
example : tests check_2ed894ca30c5_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
