import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第四十条（节选）　县（市）、乡（镇）人民政府因保护不力，导致已批准公布的传统村落列入濒危名单或者已批准公布的传统村落被除名的，由州人民政府予以通报批评，对直接主管人员和其他直接责任人员依法给予处分。
分句明示条件·完整前件与指定办理分支
-/
def check_7bc50d582a7c_40 : Rule :=
  ⟨"县（市）、乡（镇）人民政府因保护不力，导致已批准公布的传统村落列入濒危名单或者已批准公布的传统村落被除名的", "由州人民政府予以通报批评，对直接主管人员和其他直接责任人员依法给予处分", .assignment⟩
theorem rule_7bc50d582a7c_40 (e : Evidence) :
    applyRule check_7bc50d582a7c_40 e = result check_7bc50d582a7c_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7bc50d582a7c_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7bc50d582a7c_40.response = .yes :=
  triggered_iff check_7bc50d582a7c_40 e
example : tests check_7bc50d582a7c_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
