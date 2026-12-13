import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海口市城市环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401682cfd8b66060f
原文节选
第二十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e38fa7fd1a7f_26 : Rule :=
  ⟨"构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_e38fa7fd1a7f_26 (e : Evidence) :
    applyRule check_e38fa7fd1a7f_26 e = result check_e38fa7fd1a7f_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e38fa7fd1a7f_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e38fa7fd1a7f_26.response = .yes :=
  triggered_iff check_e38fa7fd1a7f_26 e
example : tests check_e38fa7fd1a7f_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第二十五条（节选）　保修期满后，按照有关规定承担。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_bb1b3e249e94_25 : Rule :=
  ⟨"保修期满后", "按照有关规定承担", .referral⟩
theorem rule_bb1b3e249e94_25 (e : Evidence) :
    applyRule check_bb1b3e249e94_25 e = result check_bb1b3e249e94_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bb1b3e249e94_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bb1b3e249e94_25.response = .yes :=
  triggered_iff check_bb1b3e249e94_25 e
example : tests check_bb1b3e249e94_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
