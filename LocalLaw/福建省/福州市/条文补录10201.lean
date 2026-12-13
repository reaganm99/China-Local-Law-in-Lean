import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第四十七条（节选）　违反本条例第三十条第一款规定，乘客有冒用他人证件、持伪造证件乘车等行为三次以上的，可以纳入政府建立的个人信用信息系统。
同版引款前件
-/
def check_c1c8ed7b74ac_47 : Rule :=
  ⟨⟨"c1c8ed7b74ac", 30, 1, 0⟩, "乘客有冒用他人证件、持伪造证件乘车等行为三次以上的，可以纳入政府建立的个人信用信息系统"⟩
theorem rule_c1c8ed7b74ac_47 (e : Evidence) :
    review check_c1c8ed7b74ac_47 e = .triggerMatched ↔
      e.basis = check_c1c8ed7b74ac_47.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c1c8ed7b74ac_47.remainder = .yes :=
  trigger_iff check_c1c8ed7b74ac_47 e
example : tests check_c1c8ed7b74ac_47 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
