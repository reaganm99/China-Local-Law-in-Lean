import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第三十七条（节选）　依法查封现场或者强制拆除时，阻碍国家工作人员依法执行职务尚不构成犯罪的，由公安机关依照《中华人民共和国治安管理处罚法》予以治安管理处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_a47651b214d0_37 : Rule :=
  ⟨"依法查封现场或者强制拆除时，阻碍国家工作人员依法执行职务尚不构成犯罪的", "由公安机关依照《中华人民共和国治安管理处罚法》予以治安管理处罚", .assignment⟩
theorem rule_a47651b214d0_37 (e : Evidence) :
    applyRule check_a47651b214d0_37 e = result check_a47651b214d0_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a47651b214d0_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a47651b214d0_37.response = .yes :=
  triggered_iff check_a47651b214d0_37 e
example : tests check_a47651b214d0_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
