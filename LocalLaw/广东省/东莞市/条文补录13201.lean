import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第十四条（节选）　不能确定装修垃圾管理责任人的，由所在地镇人民政府（街道办事处）落实管理责任人。
完整前件与指定办理分支
-/
def check_cc5fd54fd3b5_14 : Rule :=
  ⟨"不能确定装修垃圾管理责任人的", "由所在地镇人民政府（街道办事处）落实管理责任人", .assignment⟩
theorem rule_cc5fd54fd3b5_14 (e : Evidence) :
    applyRule check_cc5fd54fd3b5_14 e = result check_cc5fd54fd3b5_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cc5fd54fd3b5_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cc5fd54fd3b5_14.response = .yes :=
  triggered_iff check_cc5fd54fd3b5_14 e
example : tests check_cc5fd54fd3b5_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第十四条（节选）　利用其他场所、空间、设施设置大型户外广告设施的，由场所、空间、设施的所有权人或者使用权人提出申请。
完整前件与指定办理分支
-/
def check_4e484efeb2e1_14 : Rule :=
  ⟨"利用其他场所、空间、设施设置大型户外广告设施的", "由场所、空间、设施的所有权人或者使用权人提出申请", .assignment⟩
theorem rule_4e484efeb2e1_14 (e : Evidence) :
    applyRule check_4e484efeb2e1_14 e = result check_4e484efeb2e1_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4e484efeb2e1_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4e484efeb2e1_14.response = .yes :=
  triggered_iff check_4e484efeb2e1_14 e
example : tests check_4e484efeb2e1_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第二十五条（节选）　生态环境部门和其他负有监督管理职责的部门及其工作人员发现零散工业废水产生单位和零散工业废水处理单位存在违法行为，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，由其所在单位、主管部门、上级机关或者监察机关对有关责任人员依法给予处理。
完整前件与指定办理分支
-/
def check_5075cc15ef91_25 : Rule :=
  ⟨"生态环境部门和其他负有监督管理职责的部门及其工作人员发现零散工业废水产生单位和零散工业废水处理单位存在违法行为，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的", "由其所在单位、主管部门、上级机关或者监察机关对有关责任人员依法给予处理", .assignment⟩
theorem rule_5075cc15ef91_25 (e : Evidence) :
    applyRule check_5075cc15ef91_25 e = result check_5075cc15ef91_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5075cc15ef91_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5075cc15ef91_25.response = .yes :=
  triggered_iff check_5075cc15ef91_25 e
example : tests check_5075cc15ef91_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第二十一条（节选）　因从市外引进优质水源，饮用水源保护区需要调整的，按照划定程序报经批准。
完整前件与适用依据分支
-/
def check_9e981f3d65a4_21 : Rule :=
  ⟨"因从市外引进优质水源，饮用水源保护区需要调整的", "按照划定程序报经批准", .referral⟩
theorem rule_9e981f3d65a4_21 (e : Evidence) :
    applyRule check_9e981f3d65a4_21 e = result check_9e981f3d65a4_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9e981f3d65a4_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9e981f3d65a4_21.response = .yes :=
  triggered_iff check_9e981f3d65a4_21 e
example : tests check_9e981f3d65a4_21 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
