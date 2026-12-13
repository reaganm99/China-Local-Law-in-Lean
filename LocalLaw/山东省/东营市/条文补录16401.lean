import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第十七条（节选）　市、县（区）人民政府应当优化产业发展环境，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_23826127f011_17 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（区）人民政府", "", "优化产业发展环境", .duty⟩
theorem rule_23826127f011_17 (e : Evidence) :
    review check_23826127f011_17 e = outcome check_23826127f011_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_23826127f011_17.context = .yes ∧ e.party check_23826127f011_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23826127f011_17.action = .yes ∧ qualification check_23826127f011_17 e = .yes :=
  review_iff check_23826127f011_17 e
example : tests check_23826127f011_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第四十条（节选）　禁止随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、口香糖、塑料袋、饮料瓶（盒）等废弃物，以及其他破坏环境卫生的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3d281de1720f_40 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、口香糖、塑料袋、饮料瓶（盒）等废弃物，以及其他破坏环境卫生的行为", .ban⟩
theorem rule_3d281de1720f_40 (e : Evidence) :
    review check_3d281de1720f_40 e = outcome check_3d281de1720f_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d281de1720f_40.context = .yes ∧ e.party check_3d281de1720f_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d281de1720f_40.action = .yes ∧ qualification check_3d281de1720f_40 e = .yes :=
  review_iff check_3d281de1720f_40 e
example : tests check_3d281de1720f_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第三十三条（节选）　海洋开发作业活动应当做好与航道、锚地、交通管制区等的合理避让，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2e3bed6c48d0_33 : Rule :=
  ⟨"本条适用范围与共同条件", "海洋开发作业活动", "", "做好与航道、锚地、交通管制区等的合理避让", .duty⟩
theorem rule_2e3bed6c48d0_33 (e : Evidence) :
    review check_2e3bed6c48d0_33 e = outcome check_2e3bed6c48d0_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e3bed6c48d0_33.context = .yes ∧ e.party check_2e3bed6c48d0_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e3bed6c48d0_33.action = .yes ∧ qualification check_2e3bed6c48d0_33 e = .yes :=
  review_iff check_2e3bed6c48d0_33 e
example : tests check_2e3bed6c48d0_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
