import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第三十三条（节选）　违反本条例第二十三条第一款规定，损坏或者擅自占用、改动、挖掘、拆除海绵城市设施的，按照《城镇排水与污水处理条例》、《城市道路管理条例》、《宜昌市城区重点绿地保护条例》等有关法规规定予以处罚，并依法承担赔偿责任。
同版引款前件
-/
def check_1c53010df2f2_33 : Rule :=
  ⟨⟨"1c53010df2f2", 23, 1, 0⟩, "损坏或者擅自占用、改动、挖掘、拆除海绵城市设施的，按照《城镇排水与污水处理条例》、《城市道路管理条例》、《宜昌市城区重点绿地保护条例》等有关法规规定予以处罚，并依法承担赔偿责任"⟩
theorem rule_1c53010df2f2_33 (e : Evidence) :
    review check_1c53010df2f2_33 e = .triggerMatched ↔
      e.basis = check_1c53010df2f2_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1c53010df2f2_33.remainder = .yes :=
  trigger_iff check_1c53010df2f2_33 e
example : tests check_1c53010df2f2_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
