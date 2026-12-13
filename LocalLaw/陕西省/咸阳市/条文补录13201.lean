import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第五十七条（节选）　对大气污染防治，本条例未作规定的，依照《中华人民共和国大气污染防治法》等有关法律法规的规定执行。
完整前件与适用依据分支
-/
def check_56768805f4ca_57 : Rule :=
  ⟨"对大气污染防治，本条例未作规定的", "依照《中华人民共和国大气污染防治法》等有关法律法规的规定执行", .referral⟩
theorem rule_56768805f4ca_57 (e : Evidence) :
    applyRule check_56768805f4ca_57 e = result check_56768805f4ca_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_56768805f4ca_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_56768805f4ca_57.response = .yes :=
  triggered_iff check_56768805f4ca_57 e
example : tests check_56768805f4ca_57 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第三条（节选）　非物质文化遗产组成部分的实物和场所属于文物的，适用有关法律法规的规定。
完整前件与适用依据分支
-/
def check_f014826b5d4c_3 : Rule :=
  ⟨"非物质文化遗产组成部分的实物和场所属于文物的", "适用有关法律法规的规定", .referral⟩
theorem rule_f014826b5d4c_3 (e : Evidence) :
    applyRule check_f014826b5d4c_3 e = result check_f014826b5d4c_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f014826b5d4c_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f014826b5d4c_3.response = .yes :=
  triggered_iff check_f014826b5d4c_3 e
example : tests check_f014826b5d4c_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
