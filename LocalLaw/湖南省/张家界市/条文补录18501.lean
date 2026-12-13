import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第三十八条（节选）　根据《湖南省城市综合管理条例》有关规定，在本市行政区域内的城市、县城建成区和市、区县人民政府确定的其他区域实施城市综合管理的，经市、区县人民政府确定后，应当由城市管理主管部门综合执法的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_9cc4ad6b4b80_38 : Rule :=
  ⟨"根据《湖南省城市综合管理条例》有关规定，在本市行政区域内的城市、县城建成区和市、区县人民政府确定的其他区域实施城市综合管理的，经市、区县人民政府确定后，应当由城市管理主管部门综合执法的", "从其规定", .referral⟩
theorem rule_9cc4ad6b4b80_38 (e : Evidence) :
    applyRule check_9cc4ad6b4b80_38 e = result check_9cc4ad6b4b80_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9cc4ad6b4b80_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9cc4ad6b4b80_38.response = .yes :=
  triggered_iff check_9cc4ad6b4b80_38 e
example : tests check_9cc4ad6b4b80_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
