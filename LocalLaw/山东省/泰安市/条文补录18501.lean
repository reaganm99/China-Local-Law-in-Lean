import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第三十八条（节选）　违反本条例规定，应当由设置人自行拆除户外广告设施而逾期不拆除的，由城市管理行政主管部门或综合行政执法部门依法申请人民法院强制执行；
按条内指引核对完整前件与指定办理分支
-/
def check_95b86cd61084_38 : Rule :=
  ⟨"违反本条例规定，应当由设置人自行拆除户外广告设施而逾期不拆除的", "由城市管理行政主管部门或综合行政执法部门依法申请人民法院强制执行", .assignment⟩
theorem rule_95b86cd61084_38 (e : Evidence) :
    applyRule check_95b86cd61084_38 e = result check_95b86cd61084_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95b86cd61084_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95b86cd61084_38.response = .yes :=
  triggered_iff check_95b86cd61084_38 e
example : tests check_95b86cd61084_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
