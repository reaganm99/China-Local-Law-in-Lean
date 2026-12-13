import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第十八条（节选）　连云港石化产业基地等化工园区应当加强应急管理、医疗、公安、生态环境、市场监督管理、消防救援等多部门一体化应急响应平台建设，
首项明确行为的履行义务
-/
def check_e341f0e8bb79_18 : Rule :=
  ⟨"连云港石化产业基地等化工园区", "本分句依上下文确定的适用主体", "", "加强应急管理、医疗、公安、生态环境、市场监督管理、消防救援等多部门一体化应急响应平台建设", .duty⟩
theorem rule_e341f0e8bb79_18 (e : Evidence) :
    review check_e341f0e8bb79_18 e = outcome check_e341f0e8bb79_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e341f0e8bb79_18.context = .yes ∧ e.party check_e341f0e8bb79_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e341f0e8bb79_18.action = .yes ∧ qualification check_e341f0e8bb79_18 e = .yes :=
  review_iff check_e341f0e8bb79_18 e
example : tests check_e341f0e8bb79_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第二十九条（节选）　生活垃圾分类收集、运输、处理单位发现接收的生活垃圾不符合分类标准的，可以要求管理责任人或者收集、运输单位重新分类，
首项明确行为的选择办理
-/
def check_27144837d422_29 : Rule :=
  ⟨"生活垃圾分类收集、运输、处理单位发现接收的生活垃圾不符合分类标准的，", "本分句依上下文确定的适用主体", "", "要求管理责任人或者收集、运输单位重新分类", .choice⟩
theorem rule_27144837d422_29 (e : Evidence) :
    review check_27144837d422_29 e = outcome check_27144837d422_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_27144837d422_29.context = .yes ∧ e.party check_27144837d422_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27144837d422_29.action = .yes ∧ qualification check_27144837d422_29 e = .yes :=
  review_iff check_27144837d422_29 e
example : tests check_27144837d422_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
