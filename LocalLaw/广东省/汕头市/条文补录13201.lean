import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第三十二条（节选）　法律、法规对违反本条例行为的法律责任另有规定的，按照法律、法规的规定执行。
完整前件与适用依据分支
-/
def check_cd6c3d1270a5_32 : Rule :=
  ⟨"法律、法规对违反本条例行为的法律责任另有规定的", "按照法律、法规的规定执行", .referral⟩
theorem rule_cd6c3d1270a5_32 (e : Evidence) :
    applyRule check_cd6c3d1270a5_32 e = result check_cd6c3d1270a5_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cd6c3d1270a5_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cd6c3d1270a5_32.response = .yes :=
  triggered_iff check_cd6c3d1270a5_32 e
example : tests check_cd6c3d1270a5_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
