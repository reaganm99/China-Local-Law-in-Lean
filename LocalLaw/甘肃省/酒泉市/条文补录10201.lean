import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第三十六条（节选）　违反本条例第十八条第一款规定，建设单位未经批准或者未按照批准的附属城市绿地建设工程设计方案组织施工的，由城市绿化行政主管部门责令停止施工、限期改正或者采取其他补救措施。
同版引款前件
-/
def check_bd3a2edd12a5_36 : Rule :=
  ⟨⟨"bd3a2edd12a5", 18, 1, 0⟩, "建设单位未经批准或者未按照批准的附属城市绿地建设工程设计方案组织施工的，由城市绿化行政主管部门责令停止施工、限期改正或者采取其他补救措施"⟩
theorem rule_bd3a2edd12a5_36 (e : Evidence) :
    review check_bd3a2edd12a5_36 e = .triggerMatched ↔
      e.basis = check_bd3a2edd12a5_36.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_bd3a2edd12a5_36.remainder = .yes :=
  trigger_iff check_bd3a2edd12a5_36 e
example : tests check_bd3a2edd12a5_36 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
