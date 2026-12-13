import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第三十三条（节选）　情节严重的，依法追究法律责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_43572fc1f7f1_33 : Rule :=
  ⟨"情节严重的", "依法追究法律责任", .liability⟩
theorem rule_43572fc1f7f1_33 (e : Evidence) :
    inspectCase check_43572fc1f7f1_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43572fc1f7f1_33.situation = .yes ∧ e.responseScope check_43572fc1f7f1_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43572fc1f7f1_33.branch e = .yes ∧
    e.record check_43572fc1f7f1_33.branch check_43572fc1f7f1_33.response = .yes :=
  documented_iff check_43572fc1f7f1_33 e
example : tests check_43572fc1f7f1_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
