import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第四十八条（节选）　违反本条例第十九条第二款规定，互联网租赁自行车运营企业未及时规范车辆停放秩序或者清理回收废弃、破损车辆影响城镇容貌和环境卫生的，城镇容貌和环境卫生主管部门可以处每辆一百元的罚款。
同版引款前件
-/
def check_3d281de1720f_48 : Rule :=
  ⟨⟨"3d281de1720f", 19, 2, 0⟩, "互联网租赁自行车运营企业未及时规范车辆停放秩序或者清理回收废弃、破损车辆影响城镇容貌和环境卫生的，城镇容貌和环境卫生主管部门可以处每辆一百元的罚款"⟩
theorem rule_3d281de1720f_48 (e : Evidence) :
    review check_3d281de1720f_48 e = .triggerMatched ↔
      e.basis = check_3d281de1720f_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3d281de1720f_48.remainder = .yes :=
  trigger_iff check_3d281de1720f_48 e
example : tests check_3d281de1720f_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第三十八条（节选）　违反本条例第二十条规定的，由卫生健康主管部门或者有关行政部门对负有管理责任的单位处以一千元至三千元罚款，对个人处以二十元罚款。
同版引条前件
-/
def check_43baf589ed49_38 : Rule :=
  ⟨⟨"43baf589ed49", 20, 0, 0⟩, "由卫生健康主管部门或者有关行政部门对负有管理责任的单位处以一千元至三千元罚款，对个人处以二十元罚款"⟩
theorem rule_43baf589ed49_38 (e : Evidence) :
    review check_43baf589ed49_38 e = .triggerMatched ↔
      e.basis = check_43baf589ed49_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_43baf589ed49_38.remainder = .yes :=
  trigger_iff check_43baf589ed49_38 e
example : tests check_43baf589ed49_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
