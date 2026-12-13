import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第五十八条（节选）　违反本条例第二十三条第三款规定的，由城市管理主管部门依照《中华人民共和国广告法》、《城市市容和环境卫生管理条例》等法律、法规予以处罚。
同版引款前件
-/
def check_43dd72750018_58 : Rule :=
  ⟨⟨"43dd72750018", 23, 3, 0⟩, "由城市管理主管部门依照《中华人民共和国广告法》、《城市市容和环境卫生管理条例》等法律、法规予以处罚"⟩
theorem rule_43dd72750018_58 (e : Evidence) :
    review check_43dd72750018_58 e = .triggerMatched ↔
      e.basis = check_43dd72750018_58.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_43dd72750018_58.remainder = .yes :=
  trigger_iff check_43dd72750018_58 e
example : tests check_43dd72750018_58 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
