import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第二十六条（节选）　《中华人民共和国水污染防治法》等法律、法规有明确规定的，依照其规定执行。
完整前件与适用依据分支
-/
def check_474d8c5b5e06_26 : Rule :=
  ⟨"《中华人民共和国水污染防治法》等法律、法规有明确规定的", "依照其规定执行", .referral⟩
theorem rule_474d8c5b5e06_26 (e : Evidence) :
    applyRule check_474d8c5b5e06_26 e = result check_474d8c5b5e06_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_474d8c5b5e06_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_474d8c5b5e06_26.response = .yes :=
  triggered_iff check_474d8c5b5e06_26 e
example : tests check_474d8c5b5e06_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第四十一条（节选）　违反本条例第三十一条第二项规定，生活垃圾处置单位未按规定处置生活垃圾的，依据环境污染相关法律法规处理。
完整前件与适用依据分支
-/
def check_83e6d764a761_41 : Rule :=
  ⟨"违反本条例第三十一条第二项规定，生活垃圾处置单位未按规定处置生活垃圾的", "依据环境污染相关法律法规处理", .referral⟩
theorem rule_83e6d764a761_41 (e : Evidence) :
    applyRule check_83e6d764a761_41 e = result check_83e6d764a761_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_83e6d764a761_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_83e6d764a761_41.response = .yes :=
  triggered_iff check_83e6d764a761_41 e
example : tests check_83e6d764a761_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
