import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第十一条（节选）　既有住宅二次供水设施不符合前款规定要求的，由市、区县（市）人民政府根据实际制定改造方案，供水单位应当按照国家有关规定及改造方案实施改造，用户应当予以配合。
按条内指引核对完整前件与指定办理分支
-/
def check_5631913bfe46_11 : Rule :=
  ⟨"既有住宅二次供水设施不符合前款规定要求的", "由市、区县（市）人民政府根据实际制定改造方案，供水单位应当按照国家有关规定及改造方案实施改造，用户应当予以配合", .assignment⟩
theorem rule_5631913bfe46_11 (e : Evidence) :
    applyRule check_5631913bfe46_11 e = result check_5631913bfe46_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5631913bfe46_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5631913bfe46_11.response = .yes :=
  triggered_iff check_5631913bfe46_11 e
example : tests check_5631913bfe46_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
