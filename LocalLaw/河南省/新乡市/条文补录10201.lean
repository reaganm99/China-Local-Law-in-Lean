import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第四十三条（节选）　违反本条例第十三条规定，建设工程项目的绿地率未能达到标准的，由市、县（市）城市绿化行政主管部门责令停止施工、限期改正或者采取其他补救措施。
同版引条前件
-/
def check_bb090d543ca6_43 : Rule :=
  ⟨⟨"bb090d543ca6", 13, 0, 0⟩, "建设工程项目的绿地率未能达到标准的，由市、县（市）城市绿化行政主管部门责令停止施工、限期改正或者采取其他补救措施"⟩
theorem rule_bb090d543ca6_43 (e : Evidence) :
    review check_bb090d543ca6_43 e = .triggerMatched ↔
      e.basis = check_bb090d543ca6_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_bb090d543ca6_43.remainder = .yes :=
  trigger_iff check_bb090d543ca6_43 e
example : tests check_bb090d543ca6_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第四十四条（节选）　违反本条例第十五条规定，建设单位未按时完成绿化任务的，由市、县（市）城市绿化行政主管部门责令限期改正或者采取其他补救措施。
同版引条前件
-/
def check_bb090d543ca6_44 : Rule :=
  ⟨⟨"bb090d543ca6", 15, 0, 0⟩, "建设单位未按时完成绿化任务的，由市、县（市）城市绿化行政主管部门责令限期改正或者采取其他补救措施"⟩
theorem rule_bb090d543ca6_44 (e : Evidence) :
    review check_bb090d543ca6_44 e = .triggerMatched ↔
      e.basis = check_bb090d543ca6_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_bb090d543ca6_44.remainder = .yes :=
  trigger_iff check_bb090d543ca6_44 e
example : tests check_bb090d543ca6_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第四十七条（节选）　违反本条例第二十三条规定，绿地养护管理单位因未履行养护责任或者养护不当造成绿地严重损害的，由市、县（市）城市绿化行政主管部门责令限期改正或者采取其他补救措施。
同版引条前件
-/
def check_bb090d543ca6_47 : Rule :=
  ⟨⟨"bb090d543ca6", 23, 0, 0⟩, "绿地养护管理单位因未履行养护责任或者养护不当造成绿地严重损害的，由市、县（市）城市绿化行政主管部门责令限期改正或者采取其他补救措施"⟩
theorem rule_bb090d543ca6_47 (e : Evidence) :
    review check_bb090d543ca6_47 e = .triggerMatched ↔
      e.basis = check_bb090d543ca6_47.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_bb090d543ca6_47.remainder = .yes :=
  trigger_iff check_bb090d543ca6_47 e
example : tests check_bb090d543ca6_47 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
