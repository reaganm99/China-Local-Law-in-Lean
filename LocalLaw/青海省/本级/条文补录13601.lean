import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第十一条（节选）　常务委员会听取专项工作报告前，有关专门委员会或者常务委员会工作机构应当将视察、专题调查研究中发现的问题以及人民代表大会代表和人民群众等各方面对该项工作的意见进行汇总，由常务委员会办事机构以书面形式交由报告机关研究，报告机关应当在专项工作报告中作出回应。
指定事件之前的办理记录
-/
def check_29cdf146ee94_11 : Rule :=
  ⟨"常务委员会听取专项工作报告", "有关专门委员会或者常务委员会工作机构应当将视察、专题调查研究中发现的问题以及人民代表大会代表和人民群众等各方面对该项工作的意见进行汇总，由常务委员会办事机构以书面形式交由报告机关研究，报告机关应当在专项工作报告中作出回应", .before⟩
theorem rule_29cdf146ee94_11 (e : Evidence) :
    recordedInPhase check_29cdf146ee94_11 e = true ↔ e.sameCase = true ∧
    e.context check_29cdf146ee94_11.anchor = .yes ∧ e.occurrence check_29cdf146ee94_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_29cdf146ee94_11.mode e = true :=
  timing_iff check_29cdf146ee94_11 e
example : tests check_29cdf146ee94_11 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第二十七条（节选）　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的建设项目，建设单位在报送有关部门批准或者核准前，应当持建设项目选址申请书，需要批准、核准的建设项目的证明文件，标明拟选址位置的地形图和法律、法规规定的其他材料向城乡规划主管部门申请核发建设项目选址意见书。
指定事件之前的办理记录
-/
def check_06da40a84176_27 : Rule :=
  ⟨"按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的建设项目，建设单位在报送有关部门批准或者核准", "应当持建设项目选址申请书，需要批准、核准的建设项目的证明文件，标明拟选址位置的地形图和法律、法规规定的其他材料向城乡规划主管部门申请核发建设项目选址意见书", .before⟩
theorem rule_06da40a84176_27 (e : Evidence) :
    recordedInPhase check_06da40a84176_27 e = true ↔ e.sameCase = true ∧
    e.context check_06da40a84176_27.anchor = .yes ∧ e.occurrence check_06da40a84176_27.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_06da40a84176_27.mode e = true :=
  timing_iff check_06da40a84176_27 e
example : tests check_06da40a84176_27 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第二十九条（节选）　建设单位取得建设用地规划许可后，方可申请用地。
指定事件之后的办理记录
-/
def check_06da40a84176_29 : Rule :=
  ⟨"建设单位取得建设用地规划许可", "方可申请用地", .after⟩
theorem rule_06da40a84176_29 (e : Evidence) :
    recordedInPhase check_06da40a84176_29 e = true ↔ e.sameCase = true ∧
    e.context check_06da40a84176_29.anchor = .yes ∧ e.occurrence check_06da40a84176_29.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_06da40a84176_29.mode e = true :=
  timing_iff check_06da40a84176_29 e
example : tests check_06da40a84176_29 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
