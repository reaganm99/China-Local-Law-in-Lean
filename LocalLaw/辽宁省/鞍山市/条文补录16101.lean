import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第二十七条（节选）　因支付拖欠劳动报酬、工伤医疗费、经济补偿或者赔偿金事项达成调解协议，用人单位在协议约定期限内不履行的，劳动者可以持调解协议书依法向人民法院申请支付令。
分句明示条件·完整前件与可选分支
-/
def check_64ea01b7d744_27 : Rule :=
  ⟨"因支付拖欠劳动报酬、工伤医疗费、经济补偿或者赔偿金事项达成调解协议，用人单位在协议约定期限内不履行的", "劳动者可以持调解协议书依法向人民法院申请支付令", .option⟩
theorem rule_64ea01b7d744_27 (e : Evidence) :
    applyRule check_64ea01b7d744_27 e = result check_64ea01b7d744_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_64ea01b7d744_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_64ea01b7d744_27.response = .yes :=
  triggered_iff check_64ea01b7d744_27 e
example : tests check_64ea01b7d744_27 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第二十五条（节选）　前一批残土排放造成路面污染未清除的，不予办理下一批残土排放手续。
分句明示条件·完整前件与排除分支
-/
def check_04c0d6be4552_25 : Rule :=
  ⟨"前一批残土排放造成路面污染未清除的", "不予办理下一批残土排放手续", .exclusion⟩
theorem rule_04c0d6be4552_25 (e : Evidence) :
    applyRule check_04c0d6be4552_25 e = result check_04c0d6be4552_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_04c0d6be4552_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_04c0d6be4552_25.response = .yes :=
  triggered_iff check_04c0d6be4552_25 e
example : tests check_04c0d6be4552_25 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第十八条（节选）　房屋所有人或者使用人需要改变房屋用途的，应向房产管理单位提出书面申请并提供有关房产资料，经房产管理单位初审后，凭建设、规划、环保等有关部门的批准手续到房产行政主管部门办理《房屋改变用途临时使用证》。
分句明示条件·完整前件与应办分支
-/
def check_0b7d940cc60a_18 : Rule :=
  ⟨"房屋所有人或者使用人需要改变房屋用途的", "应向房产管理单位提出书面申请并提供有关房产资料，经房产管理单位初审后，凭建设、规划、环保等有关部门的批准手续到房产行政主管部门办理《房屋改变用途临时使用证》", .duty⟩
theorem rule_0b7d940cc60a_18 (e : Evidence) :
    applyRule check_0b7d940cc60a_18 e = result check_0b7d940cc60a_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b7d940cc60a_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b7d940cc60a_18.response = .yes :=
  triggered_iff check_0b7d940cc60a_18 e
example : tests check_0b7d940cc60a_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第十四条（节选）　工业遗产核心物项损毁且无法修复，不再符合认定条件的，由工业遗产所有权人向所在地工业和信息化主管部门提出移除申请，经认定单位同意后，工业遗产所有权人及有关方面不得继续使用工业遗产相关字样及标志、标识。
分句明示条件·完整前件与禁止分支
-/
def check_217b2e9e0490_14 : Rule :=
  ⟨"工业遗产核心物项损毁且无法修复，不再符合认定条件的", "由工业遗产所有权人向所在地工业和信息化主管部门提出移除申请，经认定单位同意后，工业遗产所有权人及有关方面不得继续使用工业遗产相关字样及标志、标识", .ban⟩
theorem rule_217b2e9e0490_14 (e : Evidence) :
    applyRule check_217b2e9e0490_14 e = result check_217b2e9e0490_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_217b2e9e0490_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_217b2e9e0490_14.response = .yes :=
  triggered_iff check_217b2e9e0490_14 e
example : tests check_217b2e9e0490_14 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
