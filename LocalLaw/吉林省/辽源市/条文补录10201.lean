import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第四十一条（节选）　违反本条例第十九条第一款规定，由有关行政主管部门依照土地管理、森林等有关法律、行政法规给予处罚。
同版引款前件
-/
def check_84ac870ae1df_41 : Rule :=
  ⟨⟨"84ac870ae1df", 19, 1, 0⟩, "由有关行政主管部门依照土地管理、森林等有关法律、行政法规给予处罚"⟩
theorem rule_84ac870ae1df_41 (e : Evidence) :
    review check_84ac870ae1df_41 e = .triggerMatched ↔
      e.basis = check_84ac870ae1df_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_84ac870ae1df_41.remainder = .yes :=
  trigger_iff check_84ac870ae1df_41 e
example : tests check_84ac870ae1df_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第四十三条（节选）　违反本条例第二十二条第三款规定的，由县（区）人民政府农业主管部门处以每枝十元罚款。
同版引款前件
-/
def check_70e8aa592c56_43 : Rule :=
  ⟨⟨"70e8aa592c56", 22, 3, 0⟩, "由县（区）人民政府农业主管部门处以每枝十元罚款"⟩
theorem rule_70e8aa592c56_43 (e : Evidence) :
    review check_70e8aa592c56_43 e = .triggerMatched ↔
      e.basis = check_70e8aa592c56_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_70e8aa592c56_43.remainder = .yes :=
  trigger_iff check_70e8aa592c56_43 e
example : tests check_70e8aa592c56_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第二十一条（节选）　违反本条例第九条规定的，由市、县级水行政主管部门根据有关法律、法规规定处罚。
同版引条前件
-/
def check_5e7102f40bf4_21 : Rule :=
  ⟨⟨"5e7102f40bf4", 9, 0, 0⟩, "由市、县级水行政主管部门根据有关法律、法规规定处罚"⟩
theorem rule_5e7102f40bf4_21 (e : Evidence) :
    review check_5e7102f40bf4_21 e = .triggerMatched ↔
      e.basis = check_5e7102f40bf4_21.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5e7102f40bf4_21.remainder = .yes :=
  trigger_iff check_5e7102f40bf4_21 e
example : tests check_5e7102f40bf4_21 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
