import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第五十七条（节选）　交付自治州人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定的，可以按照本条例第三、四章规定的程序重新提出。
按条内指引核对完整前件与可选分支
-/
def check_f8464127ec6a_57 : Rule :=
  ⟨"交付自治州人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定的", "可以按照本条例第三、四章规定的程序重新提出", .option⟩
theorem rule_f8464127ec6a_57 (e : Evidence) :
    applyRule check_f8464127ec6a_57 e = result check_f8464127ec6a_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f8464127ec6a_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f8464127ec6a_57.response = .yes :=
  triggered_iff check_f8464127ec6a_57 e
example : tests check_f8464127ec6a_57 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第五十八条（节选）　自治州人民代表大会及其常务委员会全体会议表决通过的法规案，在自治区人民代表大会常务委员会批准前，因出现重大问题需要进一步研究的，由常务委员会主任会议决定是否向自治区人民代表大会常务委员会申请撤回。
按条内指引核对完整前件与指定办理分支
-/
def check_f8464127ec6a_58 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会全体会议表决通过的法规案，在自治区人民代表大会常务委员会批准前，因出现重大问题需要进一步研究的", "由常务委员会主任会议决定是否向自治区人民代表大会常务委员会申请撤回", .assignment⟩
theorem rule_f8464127ec6a_58 (e : Evidence) :
    applyRule check_f8464127ec6a_58 e = result check_f8464127ec6a_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f8464127ec6a_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f8464127ec6a_58.response = .yes :=
  triggered_iff check_f8464127ec6a_58 e
example : tests check_f8464127ec6a_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
