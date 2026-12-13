import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第三十一条（节选）　违反本条例第八条第二款规定，开发建设单位未按代建协议约定承担相应费用的，由有关行政机关责令开发建设单位整改，整改不到位的，暂停所有相关建设项目的报建审批和房地产项目的销售许可。
同版引款前件
-/
def check_25a9e8f2d5c8_31 : Rule :=
  ⟨⟨"25a9e8f2d5c8", 8, 2, 0⟩, "开发建设单位未按代建协议约定承担相应费用的，由有关行政机关责令开发建设单位整改，整改不到位的，暂停所有相关建设项目的报建审批和房地产项目的销售许可"⟩
theorem rule_25a9e8f2d5c8_31 (e : Evidence) :
    review check_25a9e8f2d5c8_31 e = .triggerMatched ↔
      e.basis = check_25a9e8f2d5c8_31.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_25a9e8f2d5c8_31.remainder = .yes :=
  trigger_iff check_25a9e8f2d5c8_31 e
example : tests check_25a9e8f2d5c8_31 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
