import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第十五条（节选）　禁止任何单位、个人无种畜禽生产经营许可证或者违反种畜禽生产经营许可证的规定生产经营种畜。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_07393a494025_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位、个人无种畜禽生产经营许可证或者违反种畜禽生产经营许可证的规定生产经营种畜", .ban⟩
theorem rule_07393a494025_15 (e : Evidence) :
    review check_07393a494025_15 e = outcome check_07393a494025_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_07393a494025_15.context = .yes ∧ e.party check_07393a494025_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07393a494025_15.action = .yes ∧ qualification check_07393a494025_15 e = .yes :=
  review_iff check_07393a494025_15 e
example : tests check_07393a494025_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第二十二条（节选）　流域内县级人民政府和兵团第二师各团镇应当加强农业生态公共设施建设，推广新能源和可再生能源技术和设施，推进农业生产废弃物和农村生活垃圾无害化、减量化和资源化处理，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_573fad5025a7_22 : Rule :=
  ⟨"流域内县级人民政府和兵团第二师各团镇", "本分句依上下文确定的适用主体", "", "加强农业生态公共设施建设，推广新能源和可再生能源技术和设施，推进农业生产废弃物和农村生活垃圾无害化、减量化和资源化处理", .duty⟩
theorem rule_573fad5025a7_22 (e : Evidence) :
    review check_573fad5025a7_22 e = outcome check_573fad5025a7_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_573fad5025a7_22.context = .yes ∧ e.party check_573fad5025a7_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573fad5025a7_22.action = .yes ∧ qualification check_573fad5025a7_22 e = .yes :=
  review_iff check_573fad5025a7_22 e
example : tests check_573fad5025a7_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
