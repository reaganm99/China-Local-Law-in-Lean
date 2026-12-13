import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文节选
第二十四条（节选）　违反本条例第十三条规定，网格化服务管理人员侵犯公民、法人和其他组织合法权益造成损害的，依法承担法律责任。
同版引条前件
-/
def check_e11cdba5adc5_24 : Rule :=
  ⟨⟨"e11cdba5adc5", 13, 0, 0⟩, "网格化服务管理人员侵犯公民、法人和其他组织合法权益造成损害的，依法承担法律责任"⟩
theorem rule_e11cdba5adc5_24 (e : Evidence) :
    review check_e11cdba5adc5_24 e = .triggerMatched ↔
      e.basis = check_e11cdba5adc5_24.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e11cdba5adc5_24.remainder = .yes :=
  trigger_iff check_e11cdba5adc5_24 e
example : tests check_e11cdba5adc5_24 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
