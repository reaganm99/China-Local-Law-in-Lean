import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第五十条（节选）　本条例没有设定处罚的违法行为，依照有关法律、法规的规定予以处罚。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_64efa20cae60_50 : Rule :=
  ⟨"本条例没有设定处罚的违法行为", "依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_64efa20cae60_50 (e : Evidence) :
    inspectCase check_64efa20cae60_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64efa20cae60_50.situation = .yes ∧ e.responseScope check_64efa20cae60_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64efa20cae60_50.branch e = .yes ∧
    e.record check_64efa20cae60_50.branch check_64efa20cae60_50.response = .yes :=
  documented_iff check_64efa20cae60_50 e
example : tests check_64efa20cae60_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
