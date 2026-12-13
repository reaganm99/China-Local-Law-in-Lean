import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第二十八条（节选）　华侨和香港、澳门、台湾同胞在高新区投资兴办企业，除国家另有规定的，依照本条例执行。
完整前件与适用依据分支
-/
def check_e0ec2a3c178f_28 : Rule :=
  ⟨"华侨和香港、澳门、台湾同胞在高新区投资兴办企业，除国家另有规定的", "依照本条例执行", .referral⟩
theorem rule_e0ec2a3c178f_28 (e : Evidence) :
    applyRule check_e0ec2a3c178f_28 e = result check_e0ec2a3c178f_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e0ec2a3c178f_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e0ec2a3c178f_28.response = .yes :=
  triggered_iff check_e0ec2a3c178f_28 e
example : tests check_e0ec2a3c178f_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
