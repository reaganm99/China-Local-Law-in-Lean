import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第六条（节选）　相关行政机关依法履行的其他行政管理职责，不因行政处罚权由城市管理综合执法机关行使而改变。
事项与原文指定办理方
-/
def check_cc21165aaf13_6 : Rule :=
  ⟨"相关行政机关依法履行的其他行政管理职责，不因行政处罚权", "由城市管理综合执法机关行使而改变", .assignment⟩
theorem rule_cc21165aaf13_6 (e : Evidence) :
    applyRule check_cc21165aaf13_6 e = result check_cc21165aaf13_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cc21165aaf13_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cc21165aaf13_6.response = .yes :=
  triggered_iff check_cc21165aaf13_6 e
example : tests check_cc21165aaf13_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第七条（节选）　见义勇为人员由发生地的市、区公安机关审核，报同级人民政府批准后发给确认证书。
事项与原文指定办理方
-/
def check_c3c0c3cf606d_7 : Rule :=
  ⟨"见义勇为人员", "由发生地的市、区公安机关审核，报同级人民政府批准后发给确认证书", .assignment⟩
theorem rule_c3c0c3cf606d_7 (e : Evidence) :
    applyRule check_c3c0c3cf606d_7 e = result check_c3c0c3cf606d_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c3c0c3cf606d_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c3c0c3cf606d_7.response = .yes :=
  triggered_iff check_c3c0c3cf606d_7 e
example : tests check_c3c0c3cf606d_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
