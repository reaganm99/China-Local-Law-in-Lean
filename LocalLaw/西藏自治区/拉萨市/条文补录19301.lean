import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第四十三条（节选）　拒不改正的，处一百元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_d62ee5de5ed7_43 : Rule :=
  ⟨"拒不改正的", "处一百元罚款", .impose⟩
theorem rule_d62ee5de5ed7_43 (e : Evidence) :
    inspectCase check_d62ee5de5ed7_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d62ee5de5ed7_43.situation = .yes ∧ e.responseScope check_d62ee5de5ed7_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d62ee5de5ed7_43.branch e = .yes ∧
    e.record check_d62ee5de5ed7_43.branch check_d62ee5de5ed7_43.response = .yes :=
  documented_iff check_d62ee5de5ed7_43 e
example : tests check_d62ee5de5ed7_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
