import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文节选
第十六条（节选）　蒙古族音乐类非物质文化遗产代表性传承人具有下列情形之一的，市、旗县级文化和旅游主管部门责令其限期改正；
本项后果与明列前提下的责令事项及前提核对
-/
def check_66e3dd7090ab_16 : Rule :=
  ⟨"蒙古族音乐类非物质文化遗产代表性传承人具有下列情形之一的", "市、旗县级文化和旅游主管部门责令其限期改正", .rectify⟩
theorem rule_66e3dd7090ab_16 (e : Evidence) :
    inspectCase check_66e3dd7090ab_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_66e3dd7090ab_16.situation = .yes ∧ e.responseScope check_66e3dd7090ab_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_66e3dd7090ab_16.branch e = .yes ∧
    e.record check_66e3dd7090ab_16.branch check_66e3dd7090ab_16.response = .yes :=
  documented_iff check_66e3dd7090ab_16 e
example : tests check_66e3dd7090ab_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文节选
第十七条（节选）　蒙古族音乐类非物质文化遗产代表性项目保护单位具有下列情形之一的，市、旗县级文化和旅游主管部门责令其限期改正；
本项后果与明列前提下的责令事项及前提核对
-/
def check_66e3dd7090ab_17 : Rule :=
  ⟨"蒙古族音乐类非物质文化遗产代表性项目保护单位具有下列情形之一的", "市、旗县级文化和旅游主管部门责令其限期改正", .rectify⟩
theorem rule_66e3dd7090ab_17 (e : Evidence) :
    inspectCase check_66e3dd7090ab_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_66e3dd7090ab_17.situation = .yes ∧ e.responseScope check_66e3dd7090ab_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_66e3dd7090ab_17.branch e = .yes ∧
    e.record check_66e3dd7090ab_17.branch check_66e3dd7090ab_17.response = .yes :=
  documented_iff check_66e3dd7090ab_17 e
example : tests check_66e3dd7090ab_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
