import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第二十一条（节选）　建房户易地新建住房的，应当在新房竣工或者入住后，及时拆除原有住房并将宅基地退回村集体经济组织。
完整前件与应办分支
-/
def check_62e80ebdc2cd_21 : Rule :=
  ⟨"建房户易地新建住房的", "应当在新房竣工或者入住后，及时拆除原有住房并将宅基地退回村集体经济组织", .duty⟩
theorem rule_62e80ebdc2cd_21 (e : Evidence) :
    applyRule check_62e80ebdc2cd_21 e = result check_62e80ebdc2cd_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_62e80ebdc2cd_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_62e80ebdc2cd_21.response = .yes :=
  triggered_iff check_62e80ebdc2cd_21 e
example : tests check_62e80ebdc2cd_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
