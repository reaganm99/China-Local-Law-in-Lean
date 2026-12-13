import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第二十八条（节选）　违反本条例规定，埋坟造墓的，依据有关法律法规处理。
完整前件与适用依据分支
-/
def check_3672ba66ac04_28 : Rule :=
  ⟨"违反本条例规定，埋坟造墓的", "依据有关法律法规处理", .referral⟩
theorem rule_3672ba66ac04_28 (e : Evidence) :
    applyRule check_3672ba66ac04_28 e = result check_3672ba66ac04_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3672ba66ac04_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3672ba66ac04_28.response = .yes :=
  triggered_iff check_3672ba66ac04_28 e
example : tests check_3672ba66ac04_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第三十二条（节选）　对拒不改正的，由文物行政主管部门代为维护管理，所需费用由保护责任人承担。
完整前件与指定办理分支
-/
def check_316188302870_32 : Rule :=
  ⟨"对拒不改正的", "由文物行政主管部门代为维护管理，所需费用由保护责任人承担", .assignment⟩
theorem rule_316188302870_32 (e : Evidence) :
    applyRule check_316188302870_32 e = result check_316188302870_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_316188302870_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_316188302870_32.response = .yes :=
  triggered_iff check_316188302870_32 e
example : tests check_316188302870_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
