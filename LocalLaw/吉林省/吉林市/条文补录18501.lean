import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第三十七条（节选）　存在明显险情需要采取排险措施的房屋，县（市）区房屋安全行政主管部门应当责令房屋所有权人或者使用人在建筑物显著位置设置危险警示标志，需要隔离、封闭的，应当及时采取相应措施。
按条内指引核对完整前件与应办分支
-/
def check_2b4bde82e44b_37 : Rule :=
  ⟨"存在明显险情需要采取排险措施的房屋，县（市）区房屋安全行政主管部门应当责令房屋所有权人或者使用人在建筑物显著位置设置危险警示标志，需要隔离、封闭的", "应当及时采取相应措施", .duty⟩
theorem rule_2b4bde82e44b_37 (e : Evidence) :
    applyRule check_2b4bde82e44b_37 e = result check_2b4bde82e44b_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b4bde82e44b_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b4bde82e44b_37.response = .yes :=
  triggered_iff check_2b4bde82e44b_37 e
example : tests check_2b4bde82e44b_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第二十四条（节选）　对因发生土地转让、场地出租、企业改制和改变土地用途后依法应当有偿使用的，可以实行租赁。
按条内指引核对完整前件与可选分支
-/
def check_a7efacf4f037_24 : Rule :=
  ⟨"对因发生土地转让、场地出租、企业改制和改变土地用途后依法应当有偿使用的", "可以实行租赁", .option⟩
theorem rule_a7efacf4f037_24 (e : Evidence) :
    applyRule check_a7efacf4f037_24 e = result check_a7efacf4f037_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a7efacf4f037_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a7efacf4f037_24.response = .yes :=
  triggered_iff check_a7efacf4f037_24 e
example : tests check_a7efacf4f037_24 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第二十九条（节选）　违反第二十一条、第二十二条第一款规定，未按照规定配备合格的能源计量器具的，或者能源计量器具未按照国家规定定期检定的，或者未取得生产许可证擅自生产高耗能产品和设备的，由市场监督管理部门依照有关规定分别进行处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_0939d49d0a2d_29 : Rule :=
  ⟨"违反第二十一条、第二十二条第一款规定，未按照规定配备合格的能源计量器具的，或者能源计量器具未按照国家规定定期检定的，或者未取得生产许可证擅自生产高耗能产品和设备的", "由市场监督管理部门依照有关规定分别进行处罚", .assignment⟩
theorem rule_0939d49d0a2d_29 (e : Evidence) :
    applyRule check_0939d49d0a2d_29 e = result check_0939d49d0a2d_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0939d49d0a2d_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0939d49d0a2d_29.response = .yes :=
  triggered_iff check_0939d49d0a2d_29 e
example : tests check_0939d49d0a2d_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第二十八条（节选）　因紧急抢修自来水、燃气、供热、通信、电力等设施必须挖掘道路时，有关单位应当立即通知市政设施行政主管部门和公安交通管理部门，并在二十四小时内补办手续，缴纳道路挖掘费。
按条内指引核对完整前件与应办分支
-/
def check_0ecadfda04d0_28 : Rule :=
  ⟨"因紧急抢修自来水、燃气、供热、通信、电力等设施必须挖掘道路时", "有关单位应当立即通知市政设施行政主管部门和公安交通管理部门，并在二十四小时内补办手续，缴纳道路挖掘费", .duty⟩
theorem rule_0ecadfda04d0_28 (e : Evidence) :
    applyRule check_0ecadfda04d0_28 e = result check_0ecadfda04d0_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ecadfda04d0_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ecadfda04d0_28.response = .yes :=
  triggered_iff check_0ecadfda04d0_28 e
example : tests check_0ecadfda04d0_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
