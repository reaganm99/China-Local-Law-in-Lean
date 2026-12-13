import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第四十九条（节选）　违反本办法规定，有下列行为之一，不构成犯罪的，依照《中华人民共和国治安管理处罚法》的规定给予处罚；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_b1dc87ef592f_49 : Rule :=
  ⟨"违反本办法规定，有下列行为之一，不构成犯罪的", "依照《中华人民共和国治安管理处罚法》的规定给予处罚", .impose⟩
theorem rule_b1dc87ef592f_49 (e : Evidence) :
    inspectCase check_b1dc87ef592f_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b1dc87ef592f_49.situation = .yes ∧ e.responseScope check_b1dc87ef592f_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b1dc87ef592f_49.branch e = .yes ∧
    e.record check_b1dc87ef592f_49.branch check_b1dc87ef592f_49.response = .yes :=
  documented_iff check_b1dc87ef592f_49 e
example : tests check_b1dc87ef592f_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
