import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第五十一条（节选）　违反本条例第三十六条规定，拖欠奶户奶资的，应当从合同约定支付奶资之日起，按日支付拖欠金额1‰的违约金。
同版引条前件
-/
def check_0256bb63654b_51 : Rule :=
  ⟨⟨"0256bb63654b", 36, 0, 0⟩, "拖欠奶户奶资的，应当从合同约定支付奶资之日起，按日支付拖欠金额1‰的违约金"⟩
theorem rule_0256bb63654b_51 (e : Evidence) :
    review check_0256bb63654b_51 e = .triggerMatched ↔
      e.basis = check_0256bb63654b_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0256bb63654b_51.remainder = .yes :=
  trigger_iff check_0256bb63654b_51 e
example : tests check_0256bb63654b_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第三十四条（节选）　违反本条例第十三条规定的，由被委托机构通知其改正，未改正的，建议所有权人与其终止标志使用权。
同版引条前件
-/
def check_b37d833d52df_34 : Rule :=
  ⟨⟨"b37d833d52df", 13, 0, 0⟩, "由被委托机构通知其改正，未改正的，建议所有权人与其终止标志使用权"⟩
theorem rule_b37d833d52df_34 (e : Evidence) :
    review check_b37d833d52df_34 e = .triggerMatched ↔
      e.basis = check_b37d833d52df_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b37d833d52df_34.remainder = .yes :=
  trigger_iff check_b37d833d52df_34 e
example : tests check_b37d833d52df_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第三十六条（节选）　违反本条例第十七条第一款规定的，由生态环境部门依照有关法律法规规定进行处罚。
同版引款前件
-/
def check_b37d833d52df_36 : Rule :=
  ⟨⟨"b37d833d52df", 17, 1, 0⟩, "由生态环境部门依照有关法律法规规定进行处罚"⟩
theorem rule_b37d833d52df_36 (e : Evidence) :
    review check_b37d833d52df_36 e = .triggerMatched ↔
      e.basis = check_b37d833d52df_36.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b37d833d52df_36.remainder = .yes :=
  trigger_iff check_b37d833d52df_36 e
example : tests check_b37d833d52df_36 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
