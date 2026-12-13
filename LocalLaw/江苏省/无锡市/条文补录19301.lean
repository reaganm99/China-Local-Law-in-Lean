import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第二十九条（节选）　违反安全警示规定的，依法承担相应责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_59f5b49100cd_29 : Rule :=
  ⟨"违反安全警示规定的", "依法承担相应责任", .liability⟩
theorem rule_59f5b49100cd_29 (e : Evidence) :
    inspectCase check_59f5b49100cd_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_59f5b49100cd_29.situation = .yes ∧ e.responseScope check_59f5b49100cd_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_59f5b49100cd_29.branch e = .yes ∧
    e.record check_59f5b49100cd_29.branch check_59f5b49100cd_29.response = .yes :=
  documented_iff check_59f5b49100cd_29 e
example : tests check_59f5b49100cd_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
