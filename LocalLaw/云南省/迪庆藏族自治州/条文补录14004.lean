import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第十一条（节选）　对确定的养护责任人有异议的，可以向州级古树名木行政主管部门申请复核。
完整前件与可选分支
-/
def check_20a2868f4a04_11 : Rule :=
  ⟨"对确定的养护责任人有异议的", "可以向州级古树名木行政主管部门申请复核", .option⟩
theorem rule_20a2868f4a04_11 (e : Evidence) :
    applyRule check_20a2868f4a04_11 e = result check_20a2868f4a04_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20a2868f4a04_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20a2868f4a04_11.response = .yes :=
  triggered_iff check_20a2868f4a04_11 e
example : tests check_20a2868f4a04_11 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用《中华人民共和国文物保护法》的有关规定。
完整前件与适用依据分支
-/
def check_5ec0b2def8e8_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用《中华人民共和国文物保护法》的有关规定", .referral⟩
theorem rule_5ec0b2def8e8_3 (e : Evidence) :
    applyRule check_5ec0b2def8e8_3 e = result check_5ec0b2def8e8_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ec0b2def8e8_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ec0b2def8e8_3.response = .yes :=
  triggered_iff check_5ec0b2def8e8_3 e
example : tests check_5ec0b2def8e8_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_5ec0b2def8e8_38 : Rule :=
  ⟨"违反本条例规定的其他行为，法律法规已有规定的", "从其规定", .referral⟩
theorem rule_5ec0b2def8e8_38 (e : Evidence) :
    applyRule check_5ec0b2def8e8_38 e = result check_5ec0b2def8e8_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ec0b2def8e8_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ec0b2def8e8_38.response = .yes :=
  triggered_iff check_5ec0b2def8e8_38 e
example : tests check_5ec0b2def8e8_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_1d9ccb0f1607_42 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有规定的", "从其规定", .referral⟩
theorem rule_1d9ccb0f1607_42 (e : Evidence) :
    applyRule check_1d9ccb0f1607_42 e = result check_1d9ccb0f1607_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d9ccb0f1607_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d9ccb0f1607_42.response = .yes :=
  triggered_iff check_1d9ccb0f1607_42 e
example : tests check_1d9ccb0f1607_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
