import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第五十三条（节选）　经常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定的，可以按照本章规定的程序重新提出。
按条内指引核对完整前件与可选分支
-/
def check_995ca5643240_53 : Rule :=
  ⟨"经常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定的", "可以按照本章规定的程序重新提出", .option⟩
theorem rule_995ca5643240_53 (e : Evidence) :
    applyRule check_995ca5643240_53 e = result check_995ca5643240_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_995ca5643240_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_995ca5643240_53.response = .yes :=
  triggered_iff check_995ca5643240_53 e
example : tests check_995ca5643240_53 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第四十一条（节选）　违反本条例第二十条第一款规定，饲养、出售烈性犬的，由公安部门处警告；
按条内指引核对完整前件与指定办理分支
-/
def check_abde26052107_41 : Rule :=
  ⟨"违反本条例第二十条第一款规定，饲养、出售烈性犬的", "由公安部门处警告", .assignment⟩
theorem rule_abde26052107_41 (e : Evidence) :
    applyRule check_abde26052107_41 e = result check_abde26052107_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_abde26052107_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_abde26052107_41.response = .yes :=
  triggered_iff check_abde26052107_41 e
example : tests check_abde26052107_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
