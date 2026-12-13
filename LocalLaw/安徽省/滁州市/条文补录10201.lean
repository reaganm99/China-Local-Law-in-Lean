import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第三十五条（节选）　违反本条例第十九条第三款规定，建设单位、施工单位未经批准或者未按照批准的城市绿化建设工程设计方案施工的，由城市绿化行政主管部门责令停止施工、限期改正或者采取其他补救措施，并按照建设工程管理有关法律法规的规定予以处罚。
同版引款前件
-/
def check_49cd2bc0ffd3_35 : Rule :=
  ⟨⟨"49cd2bc0ffd3", 19, 3, 0⟩, "建设单位、施工单位未经批准或者未按照批准的城市绿化建设工程设计方案施工的，由城市绿化行政主管部门责令停止施工、限期改正或者采取其他补救措施，并按照建设工程管理有关法律法规的规定予以处罚"⟩
theorem rule_49cd2bc0ffd3_35 (e : Evidence) :
    review check_49cd2bc0ffd3_35 e = .triggerMatched ↔
      e.basis = check_49cd2bc0ffd3_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_49cd2bc0ffd3_35.remainder = .yes :=
  trigger_iff check_49cd2bc0ffd3_35 e
example : tests check_49cd2bc0ffd3_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
