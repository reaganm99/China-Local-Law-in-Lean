import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第三十五条（节选）　燃气、燃气器具经营企业有下列行为之一的，由燃气行政主管部门责令限期改正，并可处以500---5000元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_101afdfa5aa6_35 : Rule :=
  ⟨"燃气、燃气器具经营企业有下列行为之一的", "由燃气行政主管部门责令限期改正，并可处以500---5000元罚款", .impose⟩
theorem rule_101afdfa5aa6_35 (e : Evidence) :
    inspectCase check_101afdfa5aa6_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_101afdfa5aa6_35.situation = .yes ∧ e.responseScope check_101afdfa5aa6_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_101afdfa5aa6_35.branch e = .yes ∧
    e.record check_101afdfa5aa6_35.branch check_101afdfa5aa6_35.response = .yes :=
  documented_iff check_101afdfa5aa6_35 e
example : tests check_101afdfa5aa6_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
