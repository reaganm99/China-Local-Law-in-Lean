import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第四十三条（节选）　在城市公共排水设施覆盖的区域，排水户应当按照规划将城市污水排入排水设施，由污水处理企业集中处理。
同一事项的主体范围与履行义务
-/
def check_e7d249ff2f7c_43 : Rule :=
  ⟨"在城市公共排水设施覆盖的区域", "排水户", "", "按照规划将城市污水排入排水设施，由污水处理企业集中处理", .duty⟩
theorem rule_e7d249ff2f7c_43 (e : Evidence) :
    review check_e7d249ff2f7c_43 e = outcome check_e7d249ff2f7c_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_43.context = .yes ∧ e.party check_e7d249ff2f7c_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_43.action = .yes ∧ qualification check_e7d249ff2f7c_43 e = .yes :=
  review_iff check_e7d249ff2f7c_43 e
example : tests check_e7d249ff2f7c_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第十七条（节选）　（三）每季度对排油烟管道、燃气管道至少进行一次全面检查和清理，检查、清理情况应当做好记录并存档备查。
同一事项的主体范围与履行义务
-/
def check_bb1b3e249e94_17 : Rule :=
  ⟨"（三）每季度对排油烟管道、燃气管道至少进行一次全面检查和清理", "检查、清理情况", "", "做好记录并存档备查", .duty⟩
theorem rule_bb1b3e249e94_17 (e : Evidence) :
    review check_bb1b3e249e94_17 e = outcome check_bb1b3e249e94_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb1b3e249e94_17.context = .yes ∧ e.party check_bb1b3e249e94_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb1b3e249e94_17.action = .yes ∧ qualification check_bb1b3e249e94_17 e = .yes :=
  review_iff check_bb1b3e249e94_17 e
example : tests check_bb1b3e249e94_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第十八条（节选）　（三）不得占用安全出口外的人员疏散场地；
同一事项的主体范围与禁止行为
-/
def check_bb1b3e249e94_18 : Rule :=
  ⟨"（三）", "依原条核实的行为主体或事项", "", "占用安全出口外的人员疏散场地", .ban⟩
theorem rule_bb1b3e249e94_18 (e : Evidence) :
    review check_bb1b3e249e94_18 e = outcome check_bb1b3e249e94_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb1b3e249e94_18.context = .yes ∧ e.party check_bb1b3e249e94_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb1b3e249e94_18.action = .yes ∧ qualification check_bb1b3e249e94_18 e = .yes :=
  review_iff check_bb1b3e249e94_18 e
example : tests check_bb1b3e249e94_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
