import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第五十五条（节选）　相关部门、机构应当依法履行职责，
首项明确行为的履行义务
-/
def check_e2d6534afc19_55 : Rule :=
  ⟨"本条适用范围与共同条件", "相关部门、机构", "依法", "履行职责", .duty⟩
theorem rule_e2d6534afc19_55 (e : Evidence) :
    review check_e2d6534afc19_55 e = outcome check_e2d6534afc19_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2d6534afc19_55.context = .yes ∧ e.party check_e2d6534afc19_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2d6534afc19_55.action = .yes ∧ qualification check_e2d6534afc19_55 e = .yes :=
  review_iff check_e2d6534afc19_55 e
example : tests check_e2d6534afc19_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第三十六条（节选）　民政部门应当会同自然资源和规划、住房和城乡建设、财政、卫生健康等部门，
首项明确行为的履行义务
-/
def check_4c8ef561e37f_36 : Rule :=
  ⟨"本条适用范围与共同条件", "民政部门", "", "会同自然资源和规划、住房和城乡建设、财政、卫生健康等部门", .duty⟩
theorem rule_4c8ef561e37f_36 (e : Evidence) :
    review check_4c8ef561e37f_36 e = outcome check_4c8ef561e37f_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c8ef561e37f_36.context = .yes ∧ e.party check_4c8ef561e37f_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c8ef561e37f_36.action = .yes ∧ qualification check_4c8ef561e37f_36 e = .yes :=
  review_iff check_4c8ef561e37f_36 e
example : tests check_4c8ef561e37f_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
