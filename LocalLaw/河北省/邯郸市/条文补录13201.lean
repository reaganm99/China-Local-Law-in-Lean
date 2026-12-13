import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第二条（节选）　法律、行政法规、本省省级地方性法规和本市地方性法规对传统地方戏剧保护传承对象中属于文物、历史建筑、档案、数据等另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_16727c12d46f_2 : Rule :=
  ⟨"法律、行政法规、本省省级地方性法规和本市地方性法规对传统地方戏剧保护传承对象中属于文物、历史建筑、档案、数据等另有规定的", "从其规定", .referral⟩
theorem rule_16727c12d46f_2 (e : Evidence) :
    applyRule check_16727c12d46f_2 e = result check_16727c12d46f_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16727c12d46f_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16727c12d46f_2.response = .yes :=
  triggered_iff check_16727c12d46f_2 e
example : tests check_16727c12d46f_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第十二条（节选）　所有权人、使用人、管理人之间约定管理责任的，从其约定。
完整前件与适用依据分支
-/
def check_2b7615f24642_12 : Rule :=
  ⟨"所有权人、使用人、管理人之间约定管理责任的", "从其约定", .referral⟩
theorem rule_2b7615f24642_12 (e : Evidence) :
    applyRule check_2b7615f24642_12 e = result check_2b7615f24642_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b7615f24642_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b7615f24642_12.response = .yes :=
  triggered_iff check_2b7615f24642_12 e
example : tests check_2b7615f24642_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
