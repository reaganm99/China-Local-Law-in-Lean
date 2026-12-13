import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第二十一条（节选）　市、区人民政府应当组织应急管理、自然资源和规划、林业竹业、住房和城乡建设、城市管理行政执法等有关部门制定和完善森林火灾预防扑救，
首项明确行为的履行义务
-/
def check_351d3dfb8959_21 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区人民政府", "", "组织应急管理、自然资源和规划、林业竹业、住房和城乡建设、城市管理行政执法等有关部门制定和完善森林火灾预防扑救", .duty⟩
theorem rule_351d3dfb8959_21 (e : Evidence) :
    review check_351d3dfb8959_21 e = outcome check_351d3dfb8959_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_351d3dfb8959_21.context = .yes ∧ e.party check_351d3dfb8959_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_351d3dfb8959_21.action = .yes ∧ qualification check_351d3dfb8959_21 e = .yes :=
  review_iff check_351d3dfb8959_21 e
example : tests check_351d3dfb8959_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第三十三条（节选）　经审批同意的建设项目，山体修复治理应当与项目主体建设同步设计、同步实施、同步验收，
首项明确行为的履行义务
-/
def check_351d3dfb8959_33 : Rule :=
  ⟨"经审批同意的建设项目", "山体修复治理", "", "与项目主体建设同步设计、同步实施、同步验收", .duty⟩
theorem rule_351d3dfb8959_33 (e : Evidence) :
    review check_351d3dfb8959_33 e = outcome check_351d3dfb8959_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_351d3dfb8959_33.context = .yes ∧ e.party check_351d3dfb8959_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_351d3dfb8959_33.action = .yes ∧ qualification check_351d3dfb8959_33 e = .yes :=
  review_iff check_351d3dfb8959_33 e
example : tests check_351d3dfb8959_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第七条（节选）　任何单位和公民有权对文明行为促进工作提出意见和建议，
首项明确行为的行使权利
-/
def check_7271edafc76c_7 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和公民", "", "对文明行为促进工作提出意见和建议", .right⟩
theorem rule_7271edafc76c_7 (e : Evidence) :
    review check_7271edafc76c_7 e = outcome check_7271edafc76c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7271edafc76c_7.context = .yes ∧ e.party check_7271edafc76c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7271edafc76c_7.action = .yes ∧ qualification check_7271edafc76c_7 e = .yes :=
  review_iff check_7271edafc76c_7 e
example : tests check_7271edafc76c_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
