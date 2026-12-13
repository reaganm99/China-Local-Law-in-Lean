import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第四十一条（节选）　违反本条例第十二条第六项规定，在小区的公共区域搭设灵棚、吹奏丧事鼓乐、抛撒冥纸、焚烧祭品的，由民政部门予以制止，公安、城市管理、物业管理等部门应当予以配合；
分句明示条件·完整前件与应办分支
-/
def check_ee2f43aacf4d_41 : Rule :=
  ⟨"违反本条例第十二条第六项规定，在小区的公共区域搭设灵棚、吹奏丧事鼓乐、抛撒冥纸、焚烧祭品的", "由民政部门予以制止，公安、城市管理、物业管理等部门应当予以配合", .duty⟩
theorem rule_ee2f43aacf4d_41 (e : Evidence) :
    applyRule check_ee2f43aacf4d_41 e = result check_ee2f43aacf4d_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee2f43aacf4d_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee2f43aacf4d_41.response = .yes :=
  triggered_iff check_ee2f43aacf4d_41 e
example : tests check_ee2f43aacf4d_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
