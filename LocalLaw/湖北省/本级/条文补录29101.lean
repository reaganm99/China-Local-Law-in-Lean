import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第三十条（节选）　违反本办法第二十一条规定，
同一地方版本的明示违条条件
-/
def check_5354f9d80627_30 : Rule :=
  ⟨⟨"5354f9d80627", 21, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_5354f9d80627_30 (e : Evidence) :
    review check_5354f9d80627_30 e = .triggerMatched ↔
      e.basis = check_5354f9d80627_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5354f9d80627_30.remainder = .yes :=
  trigger_iff check_5354f9d80627_30 e
example : tests check_5354f9d80627_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第四十五条（节选）　违反本条例第二十九条第二款，
同一地方版本的明示违款条件
-/
def check_1b3e925060c1_45 : Rule :=
  ⟨⟨"1b3e925060c1", 29, 2, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_1b3e925060c1_45 (e : Evidence) :
    review check_1b3e925060c1_45 e = .triggerMatched ↔
      e.basis = check_1b3e925060c1_45.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1b3e925060c1_45.remainder = .yes :=
  trigger_iff check_1b3e925060c1_45 e
example : tests check_1b3e925060c1_45 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第五十四条（节选）　违反本条例第三十二条规定，
同一地方版本的明示违条条件
-/
def check_1bdfdbe77caf_54 : Rule :=
  ⟨⟨"1bdfdbe77caf", 32, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_1bdfdbe77caf_54 (e : Evidence) :
    review check_1bdfdbe77caf_54 e = .triggerMatched ↔
      e.basis = check_1bdfdbe77caf_54.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1bdfdbe77caf_54.remainder = .yes :=
  trigger_iff check_1bdfdbe77caf_54 e
example : tests check_1bdfdbe77caf_54 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
