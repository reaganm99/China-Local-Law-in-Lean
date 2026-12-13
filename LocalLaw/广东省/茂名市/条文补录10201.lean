import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第五十一条（节选）　违反本条例第二十七条规定，临时用地期满之日起一年内未完成土地复垦的，依照《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》的规定处理。
同版引条前件
-/
def check_666a5303770d_51 : Rule :=
  ⟨⟨"666a5303770d", 27, 0, 0⟩, "临时用地期满之日起一年内未完成土地复垦的，依照《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》的规定处理"⟩
theorem rule_666a5303770d_51 (e : Evidence) :
    review check_666a5303770d_51 e = .triggerMatched ↔
      e.basis = check_666a5303770d_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_666a5303770d_51.remainder = .yes :=
  trigger_iff check_666a5303770d_51 e
example : tests check_666a5303770d_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
