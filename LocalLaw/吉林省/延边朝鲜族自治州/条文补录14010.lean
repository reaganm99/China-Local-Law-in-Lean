import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第三十五条（节选）　违反本条例规定的行为，法律法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_ee8032f9c823_35 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已有规定的", "从其规定", .referral⟩
theorem rule_ee8032f9c823_35 (e : Evidence) :
    applyRule check_ee8032f9c823_35 e = result check_ee8032f9c823_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee8032f9c823_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee8032f9c823_35.response = .yes :=
  triggered_iff check_ee8032f9c823_35 e
example : tests check_ee8032f9c823_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_485532ed9ccc_47 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有规定的", "从其规定", .referral⟩
theorem rule_485532ed9ccc_47 (e : Evidence) :
    applyRule check_485532ed9ccc_47 e = result check_485532ed9ccc_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_485532ed9ccc_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_485532ed9ccc_47.response = .yes :=
  triggered_iff check_485532ed9ccc_47 e
example : tests check_485532ed9ccc_47 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_79ab1049284c_50 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有规定的", "从其规定", .referral⟩
theorem rule_79ab1049284c_50 (e : Evidence) :
    applyRule check_79ab1049284c_50 e = result check_79ab1049284c_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_79ab1049284c_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_79ab1049284c_50.response = .yes :=
  triggered_iff check_79ab1049284c_50 e
example : tests check_79ab1049284c_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
