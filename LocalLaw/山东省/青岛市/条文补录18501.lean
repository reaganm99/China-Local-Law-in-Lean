import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第五十九条（节选）　本章规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由城市管理行政执法部门处罚的，依照其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_9ebeece0cf03_59 : Rule :=
  ⟨"本章规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由城市管理行政执法部门处罚的", "依照其规定", .referral⟩
theorem rule_9ebeece0cf03_59 (e : Evidence) :
    applyRule check_9ebeece0cf03_59 e = result check_9ebeece0cf03_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ebeece0cf03_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ebeece0cf03_59.response = .yes :=
  triggered_iff check_9ebeece0cf03_59 e
example : tests check_9ebeece0cf03_59 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第五十三条（节选）　本章规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由城市管理行政执法部门处罚的，依照其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_73108cbece54_53 : Rule :=
  ⟨"本章规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由城市管理行政执法部门处罚的", "依照其规定", .referral⟩
theorem rule_73108cbece54_53 (e : Evidence) :
    applyRule check_73108cbece54_53 e = result check_73108cbece54_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_73108cbece54_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_73108cbece54_53.response = .yes :=
  triggered_iff check_73108cbece54_53 e
example : tests check_73108cbece54_53 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第五十条（节选）　本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城管执法部门行使的，依照其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_12abdb80a507_50 : Rule :=
  ⟨"本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城管执法部门行使的", "依照其规定", .referral⟩
theorem rule_12abdb80a507_50 (e : Evidence) :
    applyRule check_12abdb80a507_50 e = result check_12abdb80a507_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_12abdb80a507_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_12abdb80a507_50.response = .yes :=
  triggered_iff check_12abdb80a507_50 e
example : tests check_12abdb80a507_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第五十五条（节选）　本章规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由综合执法部门实施的，依照其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_4b3429cc2146_55 : Rule :=
  ⟨"本章规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由综合执法部门实施的", "依照其规定", .referral⟩
theorem rule_4b3429cc2146_55 (e : Evidence) :
    applyRule check_4b3429cc2146_55 e = result check_4b3429cc2146_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b3429cc2146_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b3429cc2146_55.response = .yes :=
  triggered_iff check_4b3429cc2146_55 e
example : tests check_4b3429cc2146_55 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第四十七条（节选）　有下列行为之一的，由市人民代表大会常务委员会给予通报，并责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_b6efe121ab1a_47 : Rule :=
  ⟨"有下列行为之一的", "由市人民代表大会常务委员会给予通报，并责令限期改正", .assignment⟩
theorem rule_b6efe121ab1a_47 (e : Evidence) :
    applyRule check_b6efe121ab1a_47 e = result check_b6efe121ab1a_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b6efe121ab1a_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b6efe121ab1a_47.response = .yes :=
  triggered_iff check_b6efe121ab1a_47 e
example : tests check_b6efe121ab1a_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
