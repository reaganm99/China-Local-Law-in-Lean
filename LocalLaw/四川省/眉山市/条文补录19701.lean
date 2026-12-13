import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第三十七条（节选）　市、县（区）人民政府及其有关部门应当构建亲清新型政商关系，建立健全常态化政企沟通机制，通过多种渠道及时听取、分析研判市场主体的反映和诉求，针对乱收费、乱摊派、乱罚款、政务失信、高频检查、违规招标投标、设置隐形壁垒等问题以及其他反映强烈、影响企业正常生产经营等损害营商环境的行为，制定专项治理工作方案并组织实施，治理情况应当向社会公布。
分句前提与独立义务核查
-/
def check_3d593e3ad18e_37 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（区）人民政府及其有关部门", "", "构建亲清新型政商关系", .duty⟩
theorem rule_3d593e3ad18e_37 (e : Evidence) :
    review check_3d593e3ad18e_37 e = outcome check_3d593e3ad18e_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d593e3ad18e_37.context = .yes ∧ e.party check_3d593e3ad18e_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d593e3ad18e_37.action = .yes ∧ qualification check_3d593e3ad18e_37 e = .yes :=
  review_iff check_3d593e3ad18e_37 e
example : tests check_3d593e3ad18e_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
