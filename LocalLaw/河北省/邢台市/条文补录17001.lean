import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第十四条（节选）　农业农村部门应当将确定的狂犬病免疫接种点向社会公布。
同一主体整组行为的履行义务
-/
def check_b4d157941a6c_14 : Rule :=
  ⟨"本条适用范围与共同条件", "农业农村部门", "", "将确定的狂犬病免疫接种点向社会公布", .duty⟩
theorem rule_b4d157941a6c_14 (e : Evidence) :
    review check_b4d157941a6c_14 e = outcome check_b4d157941a6c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4d157941a6c_14.context = .yes ∧ e.party check_b4d157941a6c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4d157941a6c_14.action = .yes ∧ qualification check_b4d157941a6c_14 e = .yes :=
  review_iff check_b4d157941a6c_14 e
example : tests check_b4d157941a6c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第三十一条（节选）　市、县级社会信用主管部门应当针对信用信息的归集、存储、查询、应用等活动，建立健全信用信息安全管理、应急处置、异议处理、信用修复和责任追究制度，保障信用主体合法权益。
同一主体整组行为的履行义务
-/
def check_14e16e130e0d_31 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县级社会信用主管部门", "", "针对信用信息的归集、存储、查询、应用等活动，建立健全信用信息安全管理、应急处置、异议处理、信用修复和责任追究制度，保障信用主体合法权益", .duty⟩
theorem rule_14e16e130e0d_31 (e : Evidence) :
    review check_14e16e130e0d_31 e = outcome check_14e16e130e0d_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_14e16e130e0d_31.context = .yes ∧ e.party check_14e16e130e0d_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14e16e130e0d_31.action = .yes ∧ qualification check_14e16e130e0d_31 e = .yes :=
  review_iff check_14e16e130e0d_31 e
example : tests check_14e16e130e0d_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
