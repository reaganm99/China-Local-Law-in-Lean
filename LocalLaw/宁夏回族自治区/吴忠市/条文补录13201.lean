import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第三十四条（节选）　市人民代表大会及其常务委员会制定的法规，需要修改或者废止的，适用法规制定程序。
完整前件与适用依据分支
-/
def check_de56739a2c3a_34 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规，需要修改或者废止的", "适用法规制定程序", .referral⟩
theorem rule_de56739a2c3a_34 (e : Evidence) :
    applyRule check_de56739a2c3a_34 e = result check_de56739a2c3a_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de56739a2c3a_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de56739a2c3a_34.response = .yes :=
  triggered_iff check_de56739a2c3a_34 e
example : tests check_de56739a2c3a_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第二十七条（节选）　市、县级国土空间总体规划确定的城镇开发边界内中心城区以外的工（农）业园区进行海绵城市建设的，参照执行本条例。
完整前件与适用依据分支
-/
def check_437c84a13893_27 : Rule :=
  ⟨"市、县级国土空间总体规划确定的城镇开发边界内中心城区以外的工（农）业园区进行海绵城市建设的", "参照执行本条例", .referral⟩
theorem rule_437c84a13893_27 (e : Evidence) :
    applyRule check_437c84a13893_27 e = result check_437c84a13893_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_437c84a13893_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_437c84a13893_27.response = .yes :=
  triggered_iff check_437c84a13893_27 e
example : tests check_437c84a13893_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
