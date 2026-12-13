import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第十二条（节选）　劝阻不听的，依照本条例规定向市容和环境卫生行政主管部门举报。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_6c397e3ba8c3_12 : Rule :=
  ⟨"劝阻不听的", "依照本条例规定向市容和环境卫生行政主管部门举报", .referral⟩
theorem rule_6c397e3ba8c3_12 (e : Evidence) :
    applyRule check_6c397e3ba8c3_12 e = result check_6c397e3ba8c3_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c397e3ba8c3_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c397e3ba8c3_12.response = .yes :=
  triggered_iff check_6c397e3ba8c3_12 e
example : tests check_6c397e3ba8c3_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第十二条（节选）　不属于本部门和单位职责的，按照规定移送有权机关处理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_b447e5185fd3_12 : Rule :=
  ⟨"不属于本部门和单位职责的", "按照规定移送有权机关处理", .referral⟩
theorem rule_b447e5185fd3_12 (e : Evidence) :
    applyRule check_b447e5185fd3_12 e = result check_b447e5185fd3_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b447e5185fd3_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b447e5185fd3_12.response = .yes :=
  triggered_iff check_b447e5185fd3_12 e
example : tests check_b447e5185fd3_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第四十九条（节选）　水利、交通、电力等专业工程和城市园林绿化工程的监督管理，法律、法规另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_3cff60a6dfe5_49 : Rule :=
  ⟨"水利、交通、电力等专业工程和城市园林绿化工程的监督管理，法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_3cff60a6dfe5_49 (e : Evidence) :
    applyRule check_3cff60a6dfe5_49 e = result check_3cff60a6dfe5_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3cff60a6dfe5_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3cff60a6dfe5_49.response = .yes :=
  triggered_iff check_3cff60a6dfe5_49 e
example : tests check_3cff60a6dfe5_49 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第三十八条（节选）　违反本条例规定的行为，有关法律、法规已有处罚规定的，从其规定，没有处罚规定的，按照本条例规定执行。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_cb80a7714523_38 : Rule :=
  ⟨"违反本条例规定的行为，有关法律、法规已有处罚规定的，从其规定，没有处罚规定的", "按照本条例规定执行", .referral⟩
theorem rule_cb80a7714523_38 (e : Evidence) :
    applyRule check_cb80a7714523_38 e = result check_cb80a7714523_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb80a7714523_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb80a7714523_38.response = .yes :=
  triggered_iff check_cb80a7714523_38 e
example : tests check_cb80a7714523_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
