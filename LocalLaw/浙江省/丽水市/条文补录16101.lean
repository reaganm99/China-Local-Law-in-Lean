import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第三十五条（节选）　相关主管部门及其工作人员违反本条例规定，在文明行为促进工作中存在滥用职权、徇私舞弊、玩忽职守等行为的，由有权机关对相关责任人员，依法给予处理。
分句明示条件·完整前件与指定办理分支
-/
def check_7526da03158f_35 : Rule :=
  ⟨"相关主管部门及其工作人员违反本条例规定，在文明行为促进工作中存在滥用职权、徇私舞弊、玩忽职守等行为的", "由有权机关对相关责任人员，依法给予处理", .assignment⟩
theorem rule_7526da03158f_35 (e : Evidence) :
    applyRule check_7526da03158f_35 e = result check_7526da03158f_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7526da03158f_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7526da03158f_35.response = .yes :=
  triggered_iff check_7526da03158f_35 e
example : tests check_7526da03158f_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《丽水市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e
原文节选
第八条（节选）　在主办单位依法向公安机关提出申请后，公安机关作出准予许可决定的，应当将许可燃放的时间、地点和种类、规格、数量等信息向社会公布。
分句明示条件·完整前件与应办分支
-/
def check_270a9c4cfc08_8 : Rule :=
  ⟨"在主办单位依法向公安机关提出申请后，公安机关作出准予许可决定的", "应当将许可燃放的时间、地点和种类、规格、数量等信息向社会公布", .duty⟩
theorem rule_270a9c4cfc08_8 (e : Evidence) :
    applyRule check_270a9c4cfc08_8 e = result check_270a9c4cfc08_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_270a9c4cfc08_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_270a9c4cfc08_8.response = .yes :=
  triggered_iff check_270a9c4cfc08_8 e
example : tests check_270a9c4cfc08_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
