import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第七十七条（节选）　违反本条例第五十条规定，造成市政公用设施损毁的，除责令赔偿损失外，依据相关法律规定予以处罚。
同版引条前件
-/
def check_925c3ed63582_77 : Rule :=
  ⟨⟨"925c3ed63582", 50, 0, 0⟩, "造成市政公用设施损毁的，除责令赔偿损失外，依据相关法律规定予以处罚"⟩
theorem rule_925c3ed63582_77 (e : Evidence) :
    review check_925c3ed63582_77 e = .triggerMatched ↔
      e.basis = check_925c3ed63582_77.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_925c3ed63582_77.remainder = .yes :=
  trigger_iff check_925c3ed63582_77 e
example : tests check_925c3ed63582_77 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
