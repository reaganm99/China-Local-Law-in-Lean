import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第二十九条（节选）　科研基本设施建设项目，由科技行政部门会同有关部门审定。
事项与原文指定办理方
-/
def check_f1bcee1d83e9_29 : Rule :=
  ⟨"科研基本设施建设项目，", "由科技行政部门会同有关部门审定", .assignment⟩
theorem rule_f1bcee1d83e9_29 (e : Evidence) :
    applyRule check_f1bcee1d83e9_29 e = result check_f1bcee1d83e9_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f1bcee1d83e9_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f1bcee1d83e9_29.response = .yes :=
  triggered_iff check_f1bcee1d83e9_29 e
example : tests check_f1bcee1d83e9_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第二十五条（节选）　违反本条例规定，对检察建议、司法建议、监察建议、审计建议拒不整改的单位，由其上级机关或者主管部门责令限期改正；
事项与原文指定办理方
-/
def check_16219c7d61df_25 : Rule :=
  ⟨"违反本条例规定，对检察建议、司法建议、监察建议、审计建议拒不整改的单位，", "由其上级机关或者主管部门责令限期改正", .assignment⟩
theorem rule_16219c7d61df_25 (e : Evidence) :
    applyRule check_16219c7d61df_25 e = result check_16219c7d61df_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16219c7d61df_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16219c7d61df_25.response = .yes :=
  triggered_iff check_16219c7d61df_25 e
example : tests check_16219c7d61df_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
