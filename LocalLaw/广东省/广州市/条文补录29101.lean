import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第四十三条（节选）　违反本条例第十条规定，
同一地方版本的明示违条条件
-/
def check_c559b71113f0_43 : Rule :=
  ⟨⟨"c559b71113f0", 10, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_c559b71113f0_43 (e : Evidence) :
    review check_c559b71113f0_43 e = .triggerMatched ↔
      e.basis = check_c559b71113f0_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c559b71113f0_43.remainder = .yes :=
  trigger_iff check_c559b71113f0_43 e
example : tests check_c559b71113f0_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第六十一条（节选）　违反本条例第三十五条第二款规定，
同一地方版本的明示违款条件
-/
def check_d74ff28c1361_61 : Rule :=
  ⟨⟨"d74ff28c1361", 35, 2, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_d74ff28c1361_61 (e : Evidence) :
    review check_d74ff28c1361_61 e = .triggerMatched ↔
      e.basis = check_d74ff28c1361_61.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d74ff28c1361_61.remainder = .yes :=
  trigger_iff check_d74ff28c1361_61 e
example : tests check_d74ff28c1361_61 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
