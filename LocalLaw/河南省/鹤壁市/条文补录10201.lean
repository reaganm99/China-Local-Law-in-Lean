import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第五十条（节选）　违反本条例第二十四条规定，新建、改建、扩建固定资产投资项目不符合节能强制标准，擅自开工建设或者投入生产、使用的，由县级以上人民政府住房和城乡建设行政主管部门责令停止建设或者停止生产、使用，限期改正，并按照国家有关规定，依法追究相关责任人员的责任。
同版引条前件
-/
def check_815670e9a2aa_50 : Rule :=
  ⟨⟨"815670e9a2aa", 24, 0, 0⟩, "新建、改建、扩建固定资产投资项目不符合节能强制标准，擅自开工建设或者投入生产、使用的，由县级以上人民政府住房和城乡建设行政主管部门责令停止建设或者停止生产、使用，限期改正，并按照国家有关规定，依法追究相关责任人员的责任"⟩
theorem rule_815670e9a2aa_50 (e : Evidence) :
    review check_815670e9a2aa_50 e = .triggerMatched ↔
      e.basis = check_815670e9a2aa_50.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_815670e9a2aa_50.remainder = .yes :=
  trigger_iff check_815670e9a2aa_50 e
example : tests check_815670e9a2aa_50 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
