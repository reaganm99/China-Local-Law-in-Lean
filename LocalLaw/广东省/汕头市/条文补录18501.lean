import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
原文节选
第二十五条（节选）　违反本条例规定，有下列行为之一的，由气象主管机构责令改正，国家、省有关法律、法规和规章规定给予行政处罚的，依照有关规定进行处罚；
按条内指引核对完整前件与适用依据分支
-/
def check_07793d49dbc8_25 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由气象主管机构责令改正，国家、省有关法律、法规和规章规定给予行政处罚的", "依照有关规定进行处罚", .referral⟩
theorem rule_07793d49dbc8_25 (e : Evidence) :
    applyRule check_07793d49dbc8_25 e = result check_07793d49dbc8_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07793d49dbc8_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07793d49dbc8_25.response = .yes :=
  triggered_iff check_07793d49dbc8_25 e
example : tests check_07793d49dbc8_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
