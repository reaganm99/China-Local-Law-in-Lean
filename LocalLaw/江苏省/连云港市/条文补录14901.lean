import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第四十三条（节选）　市、县（区）人民政府应当整合现有社区医疗和居家养老服务资源，推动社区护理院（站）嵌入社区居家养老服务中心，为社区失智、失能老年人提供集中或居家医养结合服务。
明示主体的整句履行义务
-/
def check_fa42ff21b7f9_43 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "整合现有社区医疗和居家养老服务资源，推动社区护理院（站）嵌入社区居家养老服务中心，为社区失智、失能老年人提供集中或居家医养结合服务", .duty⟩
theorem rule_fa42ff21b7f9_43 (e : Evidence) :
    review check_fa42ff21b7f9_43 e = outcome check_fa42ff21b7f9_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa42ff21b7f9_43.context = .yes ∧ e.party check_fa42ff21b7f9_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa42ff21b7f9_43.action = .yes ∧ qualification check_fa42ff21b7f9_43 e = .yes :=
  review_iff check_fa42ff21b7f9_43 e
example : tests check_fa42ff21b7f9_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第三十八条（节选）　消防救援机构、公安派出所、乡（镇）人民政府和街道办事处应当根据机关、团体、企业、事业等单位性质、建筑面积、火灾风险程度等差异性，实行分类分级消防监督管理。
明示主体的整句履行义务
-/
def check_e341f0e8bb79_38 : Rule :=
  ⟨"消防救援机构、公安派出所、乡（镇）人民政府和街道办事处", "消防救援机构、公安派出所、乡（镇）人民政府和街道办事处", "", "根据机关、团体、企业、事业等单位性质、建筑面积、火灾风险程度等差异性，实行分类分级消防监督管理", .duty⟩
theorem rule_e341f0e8bb79_38 (e : Evidence) :
    review check_e341f0e8bb79_38 e = outcome check_e341f0e8bb79_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_e341f0e8bb79_38.context = .yes ∧ e.party check_e341f0e8bb79_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e341f0e8bb79_38.action = .yes ∧ qualification check_e341f0e8bb79_38 e = .yes :=
  review_iff check_e341f0e8bb79_38 e
example : tests check_e341f0e8bb79_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第二十二条（节选）　管理责任人应当会同生活垃圾收集、运输单位，根据有关规定，制定应对突发公共卫生事件的生活垃圾分类投放、收集、运输应急方案。
明示主体的整句履行义务
-/
def check_27144837d422_22 : Rule :=
  ⟨"管理责任人", "管理责任人", "", "会同生活垃圾收集、运输单位，根据有关规定，制定应对突发公共卫生事件的生活垃圾分类投放、收集、运输应急方案", .duty⟩
theorem rule_27144837d422_22 (e : Evidence) :
    review check_27144837d422_22 e = outcome check_27144837d422_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_27144837d422_22.context = .yes ∧ e.party check_27144837d422_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27144837d422_22.action = .yes ∧ qualification check_27144837d422_22 e = .yes :=
  review_iff check_27144837d422_22 e
example : tests check_27144837d422_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
