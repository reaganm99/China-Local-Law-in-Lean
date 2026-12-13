import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第四十一条（节选）　违反本条例第二十三条第一款规定，在客家围龙屋保护范围或者建设控制地带内，建设污染客家围龙屋及其环境的设施的，由生态环境主管部门依照有关法律法规的规定给予处罚。
同版引款前件
-/
def check_45641bf89798_41 : Rule :=
  ⟨⟨"45641bf89798", 23, 1, 0⟩, "在客家围龙屋保护范围或者建设控制地带内，建设污染客家围龙屋及其环境的设施的，由生态环境主管部门依照有关法律法规的规定给予处罚"⟩
theorem rule_45641bf89798_41 (e : Evidence) :
    review check_45641bf89798_41 e = .triggerMatched ↔
      e.basis = check_45641bf89798_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_45641bf89798_41.remainder = .yes :=
  trigger_iff check_45641bf89798_41 e
example : tests check_45641bf89798_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第四十三条（节选）　违反本条例第三十一条第二款规定，以歪曲、贬损、丑化、低俗化等方式利用红色资源，扰乱公共秩序，损害公共利益的，依法承担法律责任。
同版引款前件
-/
def check_dc5c40e35aa3_43 : Rule :=
  ⟨⟨"dc5c40e35aa3", 31, 2, 0⟩, "以歪曲、贬损、丑化、低俗化等方式利用红色资源，扰乱公共秩序，损害公共利益的，依法承担法律责任"⟩
theorem rule_dc5c40e35aa3_43 (e : Evidence) :
    review check_dc5c40e35aa3_43 e = .triggerMatched ↔
      e.basis = check_dc5c40e35aa3_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_dc5c40e35aa3_43.remainder = .yes :=
  trigger_iff check_dc5c40e35aa3_43 e
example : tests check_dc5c40e35aa3_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
