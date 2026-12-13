import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文节选
第三十三条（节选）　逾期不改正的，处一千元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_571dfc43995f_33 : Rule :=
  ⟨"逾期不改正的", "处一千元罚款", .impose⟩
theorem rule_571dfc43995f_33 (e : Evidence) :
    inspectCase check_571dfc43995f_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_571dfc43995f_33.situation = .yes ∧ e.responseScope check_571dfc43995f_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_571dfc43995f_33.branch e = .yes ∧
    e.record check_571dfc43995f_33.branch check_571dfc43995f_33.response = .yes :=
  documented_iff check_571dfc43995f_33 e
example : tests check_571dfc43995f_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
